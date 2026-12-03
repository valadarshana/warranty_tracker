import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/features/products/domain/usecases/delete_product.dart';
import 'package:warranty_tracker/features/products/domain/usecases/save_product.dart';

import '../../helpers/fakes.dart';

void main() {
  late FakeRepo repo;
  late FakeImages images;
  late SaveProduct save;
  final now = DateTime(2026, 12, 3, 10);

  ProductInput input({String bill = '/tmp/pick.jpg', bool isNew = true}) =>
      ProductInput(
        productName: '  Dell Laptop  ',
        purchaseDate: DateTime(2026, 12, 1, 18),
        warrantyExpiryDate: DateTime(2027, 12, 1),
        billImagePath: bill,
        billImageIsNew: isNew,
        sellerName: '   ',
        description: ' Office ',
      );

  setUp(() {
    repo = FakeRepo();
    images = FakeImages();
    save = SaveProduct(repo, images, clock: () => now);
  });

  test('add stores the image, trims fields and normalizes dates', () async {
    final p = await save(input());
    expect(p.productName, 'Dell Laptop');
    expect(p.sellerName, isNull);
    expect(p.description, 'Office');
    expect(p.purchaseDate, DateTime(2026, 12, 1));
    expect(p.billImagePath, startsWith('bills/${p.id}_'));
    expect(images.stored, {p.billImagePath});
    expect(repo.items[p.id], p);
  });

  test('edit with a new image deletes the old one only after saving', () async {
    final original = await save(input());
    final edited = await save(input(bill: '/tmp/new.jpg'), existing: original);
    expect(edited.id, original.id);
    expect(edited.createdAt, original.createdAt);
    expect(edited.billImagePath, isNot(original.billImagePath));
    expect(images.stored, {edited.billImagePath});
    expect(images.deleted, [original.billImagePath]);
  });

  test('edit keeping the image does not touch files', () async {
    final original = await save(input());
    await save(
      input(bill: original.billImagePath, isNew: false),
      existing: original,
    );
    expect(images.deleted, isEmpty);
    expect(images.stored, {original.billImagePath});
  });

  test('failed write removes the newly stored image', () async {
    repo.failWrites = true;
    await expectLater(save(input()), throwsException);
    expect(images.stored, isEmpty);
  });

  test('delete removes record and image', () async {
    final p = await save(input());
    await DeleteProduct(repo, images)(p);
    expect(repo.items, isEmpty);
    expect(images.stored, isEmpty);
  });
}
