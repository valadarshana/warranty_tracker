import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_category.dart';

/// Converts between Drift rows and the domain [Product].
extension ProductRowMapper on ProductRow {
  Product toEntity() => Product(
    id: id,
    productName: productName,
    category: ProductCategory.fromName(category),
    purchaseDate: purchaseDate,
    warrantyExpiryDate: warrantyExpiryDate,
    billImagePath: billImagePath,
    description: description,
    sellerName: sellerName,
    purchasePrice: purchasePrice,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension ProductEntityMapper on Product {
  ProductsCompanion toCompanion() => ProductsCompanion(
    id: Value(id),
    productName: Value(productName),
    category: Value(category?.name),
    purchaseDate: Value(purchaseDate),
    warrantyExpiryDate: Value(warrantyExpiryDate),
    billImagePath: Value(billImagePath),
    description: Value(description),
    sellerName: Value(sellerName),
    purchasePrice: Value(purchasePrice),
    createdAt: Value(createdAt),
    updatedAt: Value(updatedAt),
  );
}
