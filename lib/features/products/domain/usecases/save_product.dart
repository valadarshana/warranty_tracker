import 'package:uuid/uuid.dart';

import '../../../../core/utils/date_utils.dart';
import '../entities/product.dart';
import '../entities/product_category.dart';
import '../repositories/bill_image_storage.dart';
import '../repositories/product_repository.dart';

/// Raw values collected by the product form.
class ProductInput {
  const ProductInput({
    required this.productName,
    required this.purchaseDate,
    required this.warrantyExpiryDate,
    required this.billImagePath,
    required this.billImageIsNew,
    this.category,
    this.description,
    this.sellerName,
    this.purchasePrice,
  });

  final String productName;
  final DateTime purchaseDate;
  final DateTime warrantyExpiryDate;

  /// Either an already-stored relative path ([billImageIsNew] false) or a
  /// temporary absolute path of a freshly picked image.
  final String billImagePath;
  final bool billImageIsNew;
  final ProductCategory? category;
  final String? description;
  final String? sellerName;
  final double? purchasePrice;
}

/// Adds a new product or updates an existing one, including safe handling of
/// the bill image: the new image is stored first, the record is written, and
/// only then is the old image deleted. If the write fails, the new image is
/// removed so no orphan file is left behind.
class SaveProduct {
  SaveProduct(
    this._repository,
    this._images, {
    Uuid? uuid,
    DateTime Function()? clock,
  }) : _uuid = uuid ?? const Uuid(),
       _clock = clock ?? DateTime.now;

  final ProductRepository _repository;
  final BillImageStorage _images;
  final Uuid _uuid;
  final DateTime Function() _clock;

  Future<Product> call(ProductInput input, {Product? existing}) async {
    final now = _clock();
    final id = existing?.id ?? _uuid.v4();

    String imagePath = input.billImagePath;
    if (input.billImageIsNew) {
      imagePath = await _images.saveBill(input.billImagePath, productId: id);
    }

    final product = Product(
      id: id,
      productName: input.productName.trim(),
      category: input.category,
      purchaseDate: input.purchaseDate.dateOnly,
      warrantyExpiryDate: input.warrantyExpiryDate.dateOnly,
      billImagePath: imagePath,
      description: _clean(input.description),
      sellerName: _clean(input.sellerName),
      purchasePrice: input.purchasePrice,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    try {
      if (existing == null) {
        await _repository.addProduct(product);
      } else {
        await _repository.updateProduct(product);
      }
    } catch (_) {
      if (input.billImageIsNew) await _images.deleteBill(imagePath);
      rethrow;
    }

    if (existing != null && existing.billImagePath != imagePath) {
      await _images.deleteBill(existing.billImagePath);
    }
    return product;
  }

  static String? _clean(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
