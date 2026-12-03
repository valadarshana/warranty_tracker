import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

import '../../features/products/domain/repositories/bill_image_storage.dart';
import '../constants/app_constants.dart';

/// Thrown when an image cannot be processed or stored.
class ImageStorageException implements Exception {
  ImageStorageException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Picks bill photos and stores them in app-private storage as
/// `bills/<productId>_<timestamp>.jpg` plus a `_thumb.jpg` thumbnail.
class ImageService implements BillImageStorage {
  ImageService({required this.rootDirectory, ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  /// App documents directory; stored paths are relative to this.
  final Directory rootDirectory;
  final ImagePicker _picker;

  Directory get billsDirectory =>
      Directory(p.join(rootDirectory.path, AppConstants.billsDirectory));

  /// Opens the camera or gallery. Returns a temporary path, or `null` if the
  /// user cancelled.
  Future<String?> pick({required bool fromCamera}) async {
    final file = await _picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      requestFullMetadata: false,
    );
    return file?.path;
  }

  @override
  Future<String> saveBill(
    String sourcePath, {
    required String productId,
  }) async {
    await billsDirectory.create(recursive: true);
    final stamp = DateTime.now().microsecondsSinceEpoch;
    final fileName = '${productId}_$stamp.jpg';
    final relative = p.join(AppConstants.billsDirectory, fileName);
    final target = resolve(relative);
    final thumbTarget = resolveThumbnail(relative);

    try {
      final full = await FlutterImageCompress.compressAndGetFile(
        sourcePath,
        target,
        minWidth: AppConstants.billImageMaxDimension,
        minHeight: AppConstants.billImageMaxDimension,
        quality: AppConstants.billImageQuality,
      );
      if (full == null) {
        // Fall back to a plain copy if the platform cannot compress.
        await File(sourcePath).copy(target);
      }
      final thumb = await FlutterImageCompress.compressAndGetFile(
        target,
        thumbTarget,
        minWidth: AppConstants.thumbnailMaxDimension,
        minHeight: AppConstants.thumbnailMaxDimension,
        quality: AppConstants.thumbnailQuality,
      );
      if (thumb == null) await File(target).copy(thumbTarget);
    } catch (e) {
      await deleteBill(relative);
      throw ImageStorageException('Could not save the bill photo: $e');
    }
    return relative;
  }

  /// Copies an already-processed file into storage under its given relative
  /// path (used by backup restore). Existing files are kept.
  Future<void> restoreFile(String relativePath, List<int> bytes) async {
    final file = File(resolve(relativePath));
    if (await file.exists()) return;
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
  }

  @override
  Future<void> deleteBill(String relativePath) async {
    for (final path in [
      resolve(relativePath),
      resolveThumbnail(relativePath),
    ]) {
      final file = File(path);
      try {
        if (await file.exists()) await file.delete();
      } on FileSystemException {
        // Ignore: a leftover file is cleaned up by deleteUnreferenced later.
      }
    }
  }

  @override
  String resolve(String relativePath) => p.isAbsolute(relativePath)
      ? relativePath
      : p.join(rootDirectory.path, relativePath);

  @override
  String resolveThumbnail(String relativePath) {
    final full = resolve(relativePath);
    return p.join(
      p.dirname(full),
      '${p.basenameWithoutExtension(full)}_thumb.jpg',
    );
  }

  /// Relative paths of all stored full-size bills and thumbnails.
  Future<List<String>> listStoredFiles() async {
    if (!await billsDirectory.exists()) return const [];
    return billsDirectory
        .list()
        .where((e) => e is File)
        .map((e) => p.relative(e.path, from: rootDirectory.path))
        .toList();
  }

  @override
  Future<int> deleteUnreferenced(Set<String> referencedPaths) async {
    final keep = <String>{
      for (final r in referencedPaths) ...[
        p.normalize(resolve(r)),
        p.normalize(resolveThumbnail(r)),
      ],
    };
    var deleted = 0;
    for (final relative in await listStoredFiles()) {
      final abs = p.normalize(resolve(relative));
      if (!keep.contains(abs)) {
        try {
          await File(abs).delete();
          deleted++;
        } on FileSystemException {
          // Ignore and retry on the next sweep.
        }
      }
    }
    return deleted;
  }
}
