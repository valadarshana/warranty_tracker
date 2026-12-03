import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/datasources/product_local_datasource.dart';
import '../../data/repositories/local_product_repository.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_category.dart';
import '../../domain/entities/product_query.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/services/warranty_calculator.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/save_product.dart';

part 'products_providers.g.dart';

// ---------------------------------------------------------------------------
// Dependency injection
// ---------------------------------------------------------------------------

/// The single place that decides which repository implementation is used.
/// Swap `LocalProductRepository` for an API implementation here later.
@Riverpod(keepAlive: true)
ProductRepository productRepository(Ref ref) => LocalProductRepository(
  ProductLocalDataSource(ref.watch(appDatabaseProvider)),
);

@riverpod
SaveProduct saveProductUseCase(Ref ref) => SaveProduct(
  ref.watch(productRepositoryProvider),
  ref.watch(imageServiceProvider),
);

@riverpod
DeleteProduct deleteProductUseCase(Ref ref) => DeleteProduct(
  ref.watch(productRepositoryProvider),
  ref.watch(imageServiceProvider),
);

/// Warranty rules evaluated against today's date.
@riverpod
WarrantyCalculator warrantyCalculator(Ref ref) =>
    WarrantyCalculator(ref.watch(todayProvider));

// ---------------------------------------------------------------------------
// Queries (reactive: they re-emit whenever the database changes)
// ---------------------------------------------------------------------------

/// Products matching [query]. Used by the Products tab, the Warranty tab
/// and the dashboard with different queries.
@riverpod
Stream<List<Product>> products(Ref ref, ProductQuery query) {
  final today = ref.watch(todayProvider);
  return ref
      .watch(productRepositoryProvider)
      .watchProducts(query, today: today);
}

@riverpod
Stream<Product?> productDetail(Ref ref, String id) =>
    ref.watch(productRepositoryProvider).watchProduct(id);

// ---------------------------------------------------------------------------
// UI state
// ---------------------------------------------------------------------------

/// Search, filters and sort of the Products tab. Kept alive so the user's
/// filters survive switching tabs.
@Riverpod(keepAlive: true)
class ProductListQuery extends _$ProductListQuery {
  @override
  ProductQuery build() => const ProductQuery();

  void setSearch(String value) => state = state.copyWith(search: value);

  void setSort(ProductSort sort) => state = state.copyWith(sort: sort);

  void setStatus(StatusFilter status) => state = state.copyWith(status: status);

  void setExpiryMonth(MonthYear? month) =>
      state = state.copyWith(expiryMonth: month);

  void setCategory(ProductCategory? category) =>
      state = state.copyWith(category: category);

  /// Applies the filters chosen in the filter sheet, keeping search and sort.
  void applyFilters(ProductQuery filters) => state = state.copyWith(
    status: filters.status,
    expiryMonth: filters.expiryMonth,
    expiryRange: filters.expiryRange,
    category: filters.category,
  );

  void clearFilters() =>
      state = ProductQuery(search: state.search, sort: state.sort);

  /// Replaces search and filters, e.g. when opening the list from a
  /// dashboard card.
  void showOnly(StatusFilter status) =>
      state = ProductQuery(status: status, sort: state.sort);
}

// ---------------------------------------------------------------------------
// Commands
// ---------------------------------------------------------------------------

/// Add, update and delete. Lists and the dashboard refresh automatically
/// because they watch the database.
@riverpod
class ProductActions extends _$ProductActions {
  @override
  FutureOr<void> build() {}

  Future<Product> save(ProductInput input, {Product? existing}) async {
    state = const AsyncLoading();
    try {
      final product = await ref
          .read(saveProductUseCaseProvider)
          .call(input, existing: existing);
      if (ref.mounted) state = const AsyncData(null);
      return product;
    } catch (e, st) {
      if (ref.mounted) state = AsyncError(e, st);
      rethrow;
    }
  }

  Future<void> delete(Product product) async {
    state = const AsyncLoading();
    try {
      await ref.read(deleteProductUseCaseProvider).call(product);
      if (ref.mounted) state = const AsyncData(null);
    } catch (e, st) {
      if (ref.mounted) state = AsyncError(e, st);
      rethrow;
    }
  }
}

// ---------------------------------------------------------------------------
// Background maintenance
// ---------------------------------------------------------------------------

/// Deletes bill images that no product references (e.g. left behind by a
/// crash mid-save). Run once at startup.
@Riverpod(keepAlive: true)
Future<int> orphanImageCleanup(Ref ref) async {
  final products = await ref.read(productRepositoryProvider).getProducts();
  return ref
      .read(imageServiceProvider)
      .deleteUnreferenced(products.map((p) => p.billImagePath).toSet());
}
