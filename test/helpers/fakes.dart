import 'package:warranty_tracker/features/products/domain/entities/product.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_query.dart';
import 'package:warranty_tracker/features/products/domain/repositories/bill_image_storage.dart';
import 'package:warranty_tracker/features/products/domain/repositories/product_repository.dart';

class FakeImages implements BillImageStorage {
  final stored = <String>{};
  final deleted = <String>[];
  int _n = 0;

  @override
  Future<String> saveBill(
    String sourcePath, {
    required String productId,
  }) async {
    final path = 'bills/${productId}_${_n++}.jpg';
    stored.add(path);
    return path;
  }

  @override
  Future<void> deleteBill(String relativePath) async {
    stored.remove(relativePath);
    deleted.add(relativePath);
  }

  @override
  String resolve(String relativePath) => '/root/$relativePath';
  @override
  String resolveThumbnail(String relativePath) => '/root/$relativePath.thumb';
  @override
  Future<int> deleteUnreferenced(Set<String> referencedPaths) async => 0;
}

class FakeRepo implements ProductRepository {
  final items = <String, Product>{};
  bool failWrites = false;

  @override
  Future<void> addProduct(Product product) async {
    if (failWrites) throw Exception('disk full');
    items[product.id] = product;
  }

  @override
  Future<void> updateProduct(Product product) async {
    if (failWrites) throw Exception('disk full');
    items[product.id] = product;
  }

  @override
  Future<void> deleteProduct(String id) async => items.remove(id);
  @override
  Future<Product?> getProductById(String id) async => items[id];
  @override
  Future<List<Product>> getProducts() async => items.values.toList();
  @override
  Future<List<Product>> getProductsByMonth(int month, int year) =>
      throw UnimplementedError();
  @override
  Future<List<Product>> searchProducts(String query) =>
      throw UnimplementedError();
  @override
  Future<void> upsertProducts(List<Product> products) =>
      throw UnimplementedError();
  @override
  Stream<Product?> watchProduct(String id) => throw UnimplementedError();
  @override
  Stream<List<Product>> watchProducts(
    ProductQuery query, {
    required DateTime today,
  }) => throw UnimplementedError();
}
