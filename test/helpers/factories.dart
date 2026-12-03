import 'package:warranty_tracker/features/products/domain/entities/product.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_category.dart';

int _seq = 0;

Product makeProduct({
  String? id,
  String name = 'Product',
  DateTime? purchase,
  required DateTime expiry,
  DateTime? createdAt,
  ProductCategory? category,
  double? price,
}) {
  _seq++;
  final created =
      createdAt ?? DateTime(2026, 1, 1).add(Duration(minutes: _seq));
  return Product(
    id: id ?? 'id-$_seq',
    productName: name,
    category: category,
    purchaseDate: purchase ?? DateTime(2025, 1, 1),
    warrantyExpiryDate: expiry,
    billImagePath: 'bills/${id ?? 'id-$_seq'}_1.jpg',
    purchasePrice: price,
    createdAt: created,
    updatedAt: created,
  );
}
