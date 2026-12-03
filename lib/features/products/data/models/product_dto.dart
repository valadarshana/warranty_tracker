import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/product.dart';
import '../../domain/entities/product_category.dart';

part 'product_dto.g.dart';

/// JSON representation of a product, used for backup files today and for a
/// REST API later. Dates are ISO-8601 calendar dates / timestamps.
@JsonSerializable()
class ProductDto {
  const ProductDto({
    required this.id,
    required this.productName,
    this.category,
    required this.purchaseDate,
    required this.warrantyExpiryDate,
    required this.billImagePath,
    this.description,
    this.sellerName,
    this.purchasePrice,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);

  factory ProductDto.fromEntity(Product p) => ProductDto(
    id: p.id,
    productName: p.productName,
    category: p.category?.name,
    purchaseDate: _date(p.purchaseDate),
    warrantyExpiryDate: _date(p.warrantyExpiryDate),
    billImagePath: p.billImagePath,
    description: p.description,
    sellerName: p.sellerName,
    purchasePrice: p.purchasePrice,
    createdAt: p.createdAt.toUtc().toIso8601String(),
    updatedAt: p.updatedAt.toUtc().toIso8601String(),
  );

  final String id;
  final String productName;
  final String? category;

  /// `yyyy-MM-dd`
  final String purchaseDate;

  /// `yyyy-MM-dd`
  final String warrantyExpiryDate;
  final String billImagePath;
  final String? description;
  final String? sellerName;
  final double? purchasePrice;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$ProductDtoToJson(this);

  Product toEntity() => Product(
    id: id,
    productName: productName,
    category: ProductCategory.fromName(category),
    purchaseDate: _parseDate(purchaseDate),
    warrantyExpiryDate: _parseDate(warrantyExpiryDate),
    billImagePath: billImagePath,
    description: description,
    sellerName: sellerName,
    purchasePrice: purchasePrice,
    createdAt: DateTime.parse(createdAt).toLocal(),
    updatedAt: DateTime.parse(updatedAt).toLocal(),
  );

  static String _date(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// Parses `yyyy-MM-dd` as a local calendar date.
  static DateTime _parseDate(String s) {
    final d = DateTime.parse(s);
    return DateTime(d.year, d.month, d.day);
  }
}
