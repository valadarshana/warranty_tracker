import '../entities/product.dart';
import '../entities/product_query.dart';

/// Contract for product storage. The UI and business logic depend only on
/// this interface: today it is backed by a local database
/// (`LocalProductRepository`); later an `ApiProductRepository` can implement
/// the same contract without changing screens or providers.
abstract interface class ProductRepository {
  Future<List<Product>> getProducts();

  Future<Product?> getProductById(String id);

  Future<void> addProduct(Product product);

  Future<void> updateProduct(Product product);

  Future<void> deleteProduct(String id);

  Future<List<Product>> searchProducts(String query);

  Future<List<Product>> getProductsByMonth(int month, int year);

  /// Inserts or replaces many products at once (used by backup restore).
  Future<void> upsertProducts(List<Product> products);

  /// Emits the products matching [query] now and again whenever data changes.
  /// [today] is needed to evaluate status filters.
  Stream<List<Product>> watchProducts(
    ProductQuery query, {
    required DateTime today,
  });

  /// Emits a single product, or `null` once it is deleted.
  Stream<Product?> watchProduct(String id);
}
