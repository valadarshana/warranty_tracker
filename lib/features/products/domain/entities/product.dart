import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_category.dart';

part 'product.freezed.dart';

/// Domain entity for a purchased product. It is independent of the database
/// (Drift) and of any API format; mappers in the data layer convert to and
/// from those representations.
///
/// Warranty status is intentionally **not** a field: it is derived from
/// [warrantyExpiryDate] and the current date by `WarrantyCalculator`.
@freezed
abstract class Product with _$Product {
  const factory Product({
    required String id,
    required String productName,
    ProductCategory? category,
    required DateTime purchaseDate,
    required DateTime warrantyExpiryDate,

    /// Path relative to the app documents directory, e.g. `bills/<id>.jpg`.
    required String billImagePath,
    String? description,
    String? sellerName,
    double? purchasePrice,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Product;
}
