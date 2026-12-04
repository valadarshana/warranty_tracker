import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:warranty_tracker/core/database/app_database.dart';
import 'package:warranty_tracker/core/services/backup_service.dart';
import 'package:warranty_tracker/core/services/image_service.dart';
import 'package:warranty_tracker/features/products/data/datasources/product_local_datasource.dart';
import 'package:warranty_tracker/features/products/data/repositories/local_product_repository.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_category.dart';

import '../helpers/factories.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test(
    'export then import into an empty install restores products and images',
    () async {
      final tmp = await Directory.systemTemp.createTemp('backup_test');
      addTearDown(() => tmp.delete(recursive: true));

      // Source "device".
      final srcRoot = await Directory(p.join(tmp.path, 'src')).create();
      final srcDb = AppDatabase(NativeDatabase.memory());
      final srcRepo = LocalProductRepository(ProductLocalDataSource(srcDb));
      final srcImages = ImageService(rootDirectory: srcRoot);
      final product = makeProduct(
        id: 'p1',
        name: 'Camera',
        expiry: DateTime(2027, 6, 30),
        category: ProductCategory.electronics,
        price: 450,
      );
      final bill = await File(
        srcImages.resolve(product.billImagePath),
      ).create(recursive: true);
      await bill.writeAsBytes([1, 2, 3]);
      await File(
        srcImages.resolveThumbnail(product.billImagePath),
      ).writeAsBytes([4]);
      await srcRepo.addProduct(product);

      final zip = await BackupService(
        repository: srcRepo,
        images: srcImages,
        tempDirectory: tmp,
      ).export();
      await srcDb.close();

      // Target "device".
      final dstRoot = await Directory(p.join(tmp.path, 'dst')).create();
      final dstDb = AppDatabase(NativeDatabase.memory());
      addTearDown(dstDb.close);
      final dstRepo = LocalProductRepository(ProductLocalDataSource(dstDb));
      final dstImages = ImageService(rootDirectory: dstRoot);
      final count = await BackupService(
        repository: dstRepo,
        images: dstImages,
        tempDirectory: tmp,
      ).import(zip);

      expect(count, 1);
      final restored = await dstRepo.getProductById('p1');
      expect(restored!.productName, 'Camera');
      expect(restored.warrantyExpiryDate, DateTime(2027, 6, 30));
      expect(restored.category, ProductCategory.electronics);
      expect(restored.purchasePrice, 450);
      expect(
        File(dstImages.resolve(restored.billImagePath)).readAsBytesSync(),
        [1, 2, 3],
      );
      expect(
        File(dstImages.resolveThumbnail(restored.billImagePath)).existsSync(),
        isTrue,
      );
    },
  );

  test('rejects files that are not backups', () async {
    final tmp = await Directory.systemTemp.createTemp('backup_bad');
    addTearDown(() => tmp.delete(recursive: true));
    final bad = await File(p.join(tmp.path, 'x.zip')).writeAsString('nope');
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final service = BackupService(
      repository: LocalProductRepository(ProductLocalDataSource(db)),
      images: ImageService(rootDirectory: tmp),
      tempDirectory: tmp,
    );
    expect(() => service.import(bad), throwsA(isA<BackupException>()));
    expect(
      () => service.importBytes(const [1, 2, 3]),
      throwsA(isA<BackupException>()),
    );
  });

  test('importBytes restores a backup read without a file path', () async {
    final tmp = await Directory.systemTemp.createTemp('backup_bytes');
    addTearDown(() => tmp.delete(recursive: true));
    final srcDb = AppDatabase(NativeDatabase.memory());
    final srcRepo = LocalProductRepository(ProductLocalDataSource(srcDb));
    await srcRepo.addProduct(
      makeProduct(id: 'b1', name: 'Kettle', expiry: DateTime(2027)),
    );
    final zip = await BackupService(
      repository: srcRepo,
      images: ImageService(rootDirectory: tmp),
      tempDirectory: tmp,
    ).export();
    await srcDb.close();

    final dstDb = AppDatabase(NativeDatabase.memory());
    addTearDown(dstDb.close);
    final dstRepo = LocalProductRepository(ProductLocalDataSource(dstDb));
    final count = await BackupService(
      repository: dstRepo,
      images: ImageService(rootDirectory: tmp),
      tempDirectory: tmp,
    ).importBytes(await zip.readAsBytes());
    expect(count, 1);
    expect((await dstRepo.getProductById('b1'))!.productName, 'Kettle');
  });

  test('deleteUnreferenced removes only orphan files', () async {
    final tmp = await Directory.systemTemp.createTemp('orphans');
    addTearDown(() => tmp.delete(recursive: true));
    final images = ImageService(rootDirectory: tmp);
    for (final rel in [
      'bills/keep_1.jpg',
      'bills/keep_1_thumb.jpg',
      'bills/old_2.jpg',
    ]) {
      await File(images.resolve(rel)).create(recursive: true);
    }
    final deleted = await images.deleteUnreferenced({'bills/keep_1.jpg'});
    expect(deleted, 1);
    expect(File(images.resolve('bills/old_2.jpg')).existsSync(), isFalse);
    expect(File(images.resolve('bills/keep_1_thumb.jpg')).existsSync(), isTrue);
  });
}
