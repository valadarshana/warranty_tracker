import '../../domain/entities/product.dart';
import '../../domain/entities/product_query.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_datasource.dart';
import '../mappers/product_mapper.dart';

/// [ProductRepository] backed by the on-device Drift database.
class LocalProductRepository implements ProductRepository {
  LocalProductRepository(this._local, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final ProductLocalDataSource _local;
  final DateTime Function() _clock;

  @override
  Future<List<Product>> getProducts() async =>
      (await _local.getAll()).map((r) => r.toEntity()).toList();

  @override
  Future<Product?> getProductById(String id) async =>
      (await _local.getById(id))?.toEntity();

  @override
  Future<void> addProduct(Product product) =>
      _local.insert(product.toCompanion());

  @override
  Future<void> updateProduct(Product product) =>
      _local.update(product.toCompanion());

  @override
  Future<void> deleteProduct(String id) => _local.delete(id);

  @override
  Future<void> upsertProducts(List<Product> products) =>
      _local.upsertAll(products.map((p) => p.toCompanion()).toList());

  @override
  Future<List<Product>> searchProducts(String query) =>
      _query(ProductQuery(search: query, sort: ProductSort.nameAsc));

  @override
  Future<List<Product>> getProductsByMonth(int month, int year) => _query(
    ProductQuery(
      expiryMonth: MonthYear(year: year, month: month),
      sort: ProductSort.expiryDate,
    ),
  );

  @override
  Stream<List<Product>> watchProducts(
    ProductQuery query, {
    required DateTime today,
  }) => _local
      .watch(query, today: today)
      .map((rows) => rows.map((r) => r.toEntity()).toList());

  @override
  Stream<Product?> watchProduct(String id) =>
      _local.watchById(id).map((row) => row?.toEntity());

  Future<List<Product>> _query(ProductQuery q) async => (await _local.query(
    q,
    today: _clock(),
  )).map((r) => r.toEntity()).toList();
}
