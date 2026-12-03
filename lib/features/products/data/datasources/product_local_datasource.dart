import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/product_query.dart';
import '../../domain/services/warranty_calculator.dart';

/// All Drift queries for products. Works only with database rows; mapping to
/// domain entities happens in the repository.
class ProductLocalDataSource {
  ProductLocalDataSource(this._db);

  final AppDatabase _db;

  $ProductsTable get _t => _db.products;

  Future<List<ProductRow>> getAll() =>
      (_db.select(_t)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();

  Future<ProductRow?> getById(String id) =>
      (_db.select(_t)..where((t) => t.id.equals(id))).getSingleOrNull();

  Stream<ProductRow?> watchById(String id) =>
      (_db.select(_t)..where((t) => t.id.equals(id))).watchSingleOrNull();

  Future<void> insert(ProductsCompanion row) => _db.into(_t).insert(row);

  Future<void> update(ProductsCompanion row) async {
    final count = await (_db.update(
      _t,
    )..where((t) => t.id.equals(row.id.value))).write(row);
    if (count == 0) {
      throw StateError('Product ${row.id.value} not found');
    }
  }

  Future<void> delete(String id) =>
      (_db.delete(_t)..where((t) => t.id.equals(id))).go();

  Future<void> upsertAll(List<ProductsCompanion> rows) =>
      _db.batch((b) => b.insertAllOnConflictUpdate(_t, rows));

  Future<List<ProductRow>> query(ProductQuery q, {required DateTime today}) =>
      _build(q, today).get();

  Stream<List<ProductRow>> watch(ProductQuery q, {required DateTime today}) =>
      _build(q, today).watch();

  /// Translates a [ProductQuery] into one SQL statement. Search, status,
  /// month/year, date range and category are combined with AND.
  SimpleSelectStatement<$ProductsTable, ProductRow> _build(
    ProductQuery q,
    DateTime today,
  ) {
    final select = _db.select(_t);

    final search = q.search.trim().toLowerCase();
    if (search.isNotEmpty) {
      final pattern = '%${_escapeLike(search)}%';
      select.where(
        (t) => t.productName.lower().like(pattern, escapeChar: r'\'),
      );
    }

    final bounds = WarrantyCalculator(today).boundsFor(q.status);
    _whereExpiry(select, bounds.from, bounds.to);

    final month = q.expiryMonth;
    if (month != null) {
      _whereExpiry(
        select,
        AppDateUtils.startOfMonth(month.year, month.month),
        AppDateUtils.endOfMonth(month.year, month.month),
      );
    }

    final range = q.expiryRange;
    if (range != null) {
      _whereExpiry(select, range.start.dateOnly, range.end.dateOnly);
    }

    final category = q.category;
    if (category != null) {
      select.where((t) => t.category.equals(category.name));
    }

    select.orderBy([
      switch (q.sort) {
        ProductSort.recentlyAdded => (t) => OrderingTerm.desc(t.createdAt),
        ProductSort.oldestAdded => (t) => OrderingTerm.asc(t.createdAt),
        ProductSort.nameAsc => (t) => OrderingTerm.asc(t.productName.lower()),
        ProductSort.nameDesc => (t) => OrderingTerm.desc(t.productName.lower()),
        ProductSort.purchaseDate => (t) => OrderingTerm.desc(t.purchaseDate),
        ProductSort.expiryDate => (t) => OrderingTerm.asc(t.warrantyExpiryDate),
      },
      // Stable tie-breaker.
      (t) => OrderingTerm.desc(t.createdAt),
    ]);

    if (q.limit != null) select.limit(q.limit!);
    return select;
  }

  /// Inclusive bounds on the expiry *date*. Stored values are local
  /// midnights, so `to` is compared against the start of the next day.
  void _whereExpiry(
    SimpleSelectStatement<$ProductsTable, ProductRow> select,
    DateTime? from,
    DateTime? to,
  ) {
    if (from != null) {
      select.where(
        (t) => t.warrantyExpiryDate.isBiggerOrEqualValue(from.dateOnly),
      );
    }
    if (to != null) {
      final nextDay = DateTime(to.year, to.month, to.day + 1);
      select.where((t) => t.warrantyExpiryDate.isSmallerThanValue(nextDay));
    }
  }

  static String _escapeLike(String input) => input
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');
}
