/// Contract for storing bill photos outside the database. Paths exchanged
/// with this interface are *relative* to the app's private storage, so they
/// stay valid when the absolute app container path changes (iOS updates,
/// restores).
abstract interface class BillImageStorage {
  /// Compresses the image at [sourcePath], stores it with a thumbnail and
  /// returns the relative path of the stored full-size image.
  Future<String> saveBill(String sourcePath, {required String productId});

  /// Deletes a stored bill (and its thumbnail). Missing files are ignored.
  Future<void> deleteBill(String relativePath);

  /// Absolute path for a stored relative path.
  String resolve(String relativePath);

  /// Absolute path of the thumbnail for a stored relative path.
  String resolveThumbnail(String relativePath);

  /// Removes stored files that none of [referencedPaths] point to.
  Future<int> deleteUnreferenced(Set<String> referencedPaths);
}
