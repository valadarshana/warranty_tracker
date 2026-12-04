import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;

import '../../features/products/data/models/product_dto.dart';
import '../../features/products/domain/entities/product.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../constants/app_constants.dart';
import '../utils/date_utils.dart';
import 'image_service.dart';

class BackupException implements Exception {
  BackupException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Exports all products and bill images to a single `.zip`, and restores
/// them. The archive contains `manifest.json`, `products.json` and the
/// `bills/` folder. Products are stored as JSON DTOs (not a raw database
/// file), so backups keep working across schema changes.
class BackupService {
  BackupService({
    required this.repository,
    required this.images,
    required this.tempDirectory,
  });

  final ProductRepository repository;
  final ImageService images;
  final Directory tempDirectory;

  static const _manifestFile = 'manifest.json';
  static const _productsFile = 'products.json';
  static const _format = 'warranty_tracker_backup';

  static const mimeType = 'application/zip';

  /// Writes a backup and returns the zip file.
  Future<File> export({DateTime? now}) async {
    final products = await repository.getProducts();
    final archive = Archive();

    final manifest = {
      'format': _format,
      'schemaVersion': AppConstants.backupSchemaVersion,
      'exportedAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
      'productCount': products.length,
    };
    _addJson(archive, _manifestFile, manifest);
    _addJson(
      archive,
      _productsFile,
      products.map((p) => ProductDto.fromEntity(p).toJson()).toList(),
    );

    for (final product in products) {
      for (final abs in [
        images.resolve(product.billImagePath),
        images.resolveThumbnail(product.billImagePath),
      ]) {
        final file = File(abs);
        if (await file.exists()) {
          final name = p.posix.joinAll(
            p.split(p.relative(abs, from: images.rootDirectory.path)),
          );
          archive.addFile(
            ArchiveFile(name, await file.length(), await file.readAsBytes()),
          );
        }
      }
    }

    final bytes = ZipEncoder().encodeBytes(archive);
    final stamp = AppDateUtils.fileStamp(now ?? DateTime.now());
    final out = File(p.join(tempDirectory.path, 'warranty_backup_$stamp.zip'));
    await out.writeAsBytes(bytes, flush: true);
    return out;
  }

  /// Restores products from [zipFile]. See [importBytes].
  Future<int> import(File zipFile) async =>
      importBytes(await zipFile.readAsBytes());

  /// Restores products from the bytes of a backup zip, merging by id
  /// (existing products with the same id are replaced). Returns the number
  /// of products restored. The content is validated, so the file's name or
  /// MIME type does not matter.
  Future<int> importBytes(List<int> bytes) async {
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes);
    } catch (_) {
      throw BackupException('This file is not a valid backup.');
    }

    final manifest = _readJson(archive, _manifestFile);
    if (manifest is! Map || manifest['format'] != _format) {
      throw BackupException('This file is not a Warranty Tracker backup.');
    }
    final version = manifest['schemaVersion'];
    if (version is! int || version > AppConstants.backupSchemaVersion) {
      throw BackupException(
        'This backup was made by a newer version of the app. Please update.',
      );
    }

    final rawProducts = _readJson(archive, _productsFile);
    if (rawProducts is! List) {
      throw BackupException('The backup has no product data.');
    }

    final products = <Product>[];
    try {
      for (final item in rawProducts) {
        final product = ProductDto.fromJson(
          Map<String, dynamic>.from(item as Map),
        ).toEntity();
        // Only accept image paths inside our bills folder, so a crafted
        // backup cannot make the app read or later delete other files.
        final path = p.posix.normalize(product.billImagePath);
        if (!path.startsWith('${AppConstants.billsDirectory}/') ||
            path.contains('..')) {
          continue;
        }
        products.add(product);
      }
    } catch (_) {
      throw BackupException('The backup product data is damaged.');
    }

    // Restore images first so no record points to a missing file.
    final billsPrefix = '${AppConstants.billsDirectory}/';
    for (final entry in archive) {
      if (!entry.isFile || !entry.name.startsWith(billsPrefix)) continue;
      final name = p.posix.normalize(entry.name);
      if (name.contains('..')) continue; // Guard against path traversal.
      final bytes = entry.readBytes();
      if (bytes == null) continue;
      await images.restoreFile(p.joinAll(p.posix.split(name)), bytes);
    }

    await repository.upsertProducts(products);
    return products.length;
  }

  void _addJson(Archive archive, String name, Object data) {
    final bytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(data));
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  }

  Object? _readJson(Archive archive, String name) {
    final file = archive.findFile(name);
    final bytes = file?.readBytes();
    if (bytes == null) return null;
    try {
      return jsonDecode(utf8.decode(bytes));
    } catch (_) {
      return null;
    }
  }
}
