import 'package:drift/drift.dart';

/// `products` table. Dates are stored as Unix timestamps (Drift default) of
/// local-midnight values; warranty status is never stored.
@DataClassName('ProductRow')
@TableIndex(name: 'idx_products_name', columns: {#productName})
@TableIndex(name: 'idx_products_expiry', columns: {#warrantyExpiryDate})
class Products extends Table {
  TextColumn get id => text()();
  TextColumn get productName => text().named('product_name')();
  TextColumn get category => text().nullable()();
  DateTimeColumn get purchaseDate => dateTime().named('purchase_date')();
  DateTimeColumn get warrantyExpiryDate =>
      dateTime().named('warranty_expiry_date')();
  TextColumn get billImagePath => text().named('bill_image_path')();
  TextColumn get description => text().nullable()();
  TextColumn get sellerName => text().named('seller_name').nullable()();
  RealColumn get purchasePrice => real().named('purchase_price').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
