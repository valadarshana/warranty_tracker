import '../entities/product.dart';
import '../repositories/bill_image_storage.dart';
import '../repositories/product_repository.dart';

/// Deletes a product record and then its bill image (each image belongs to
/// exactly one product, so it is no longer referenced).
class DeleteProduct {
  DeleteProduct(this._repository, this._images);

  final ProductRepository _repository;
  final BillImageStorage _images;

  Future<void> call(Product product) async {
    await _repository.deleteProduct(product.id);
    await _images.deleteBill(product.billImagePath);
  }
}
