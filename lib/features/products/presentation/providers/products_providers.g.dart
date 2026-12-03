// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The single place that decides which repository implementation is used.
/// Swap `LocalProductRepository` for an API implementation here later.

@ProviderFor(productRepository)
final productRepositoryProvider = ProductRepositoryProvider._();

/// The single place that decides which repository implementation is used.
/// Swap `LocalProductRepository` for an API implementation here later.

final class ProductRepositoryProvider
    extends
        $FunctionalProvider<
          ProductRepository,
          ProductRepository,
          ProductRepository
        >
    with $Provider<ProductRepository> {
  /// The single place that decides which repository implementation is used.
  /// Swap `LocalProductRepository` for an API implementation here later.
  ProductRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProductRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductRepository create(Ref ref) {
    return productRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductRepository>(value),
    );
  }
}

String _$productRepositoryHash() => r'b3f1390ac923c12aebaead9d4f73aaab0f0b6c07';

@ProviderFor(saveProductUseCase)
final saveProductUseCaseProvider = SaveProductUseCaseProvider._();

final class SaveProductUseCaseProvider
    extends $FunctionalProvider<SaveProduct, SaveProduct, SaveProduct>
    with $Provider<SaveProduct> {
  SaveProductUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveProductUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveProductUseCaseHash();

  @$internal
  @override
  $ProviderElement<SaveProduct> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SaveProduct create(Ref ref) {
    return saveProductUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveProduct value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveProduct>(value),
    );
  }
}

String _$saveProductUseCaseHash() =>
    r'50c21919b10bceb8f81761a31a4e4aa42d8de478';

@ProviderFor(deleteProductUseCase)
final deleteProductUseCaseProvider = DeleteProductUseCaseProvider._();

final class DeleteProductUseCaseProvider
    extends $FunctionalProvider<DeleteProduct, DeleteProduct, DeleteProduct>
    with $Provider<DeleteProduct> {
  DeleteProductUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteProductUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteProductUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteProduct> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeleteProduct create(Ref ref) {
    return deleteProductUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteProduct value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteProduct>(value),
    );
  }
}

String _$deleteProductUseCaseHash() =>
    r'23a92f9a3203938f33d909c996cc101803a0d4f2';

/// Warranty rules evaluated against today's date.

@ProviderFor(warrantyCalculator)
final warrantyCalculatorProvider = WarrantyCalculatorProvider._();

/// Warranty rules evaluated against today's date.

final class WarrantyCalculatorProvider
    extends
        $FunctionalProvider<
          WarrantyCalculator,
          WarrantyCalculator,
          WarrantyCalculator
        >
    with $Provider<WarrantyCalculator> {
  /// Warranty rules evaluated against today's date.
  WarrantyCalculatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'warrantyCalculatorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$warrantyCalculatorHash();

  @$internal
  @override
  $ProviderElement<WarrantyCalculator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WarrantyCalculator create(Ref ref) {
    return warrantyCalculator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WarrantyCalculator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WarrantyCalculator>(value),
    );
  }
}

String _$warrantyCalculatorHash() =>
    r'31d7ae64807d52bdbe75ac8d52d91eb4cd5c13a0';

/// Products matching [query]. Used by the Products tab, the Warranty tab
/// and the dashboard with different queries.

@ProviderFor(products)
final productsProvider = ProductsFamily._();

/// Products matching [query]. Used by the Products tab, the Warranty tab
/// and the dashboard with different queries.

final class ProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Product>>,
          List<Product>,
          Stream<List<Product>>
        >
    with $FutureModifier<List<Product>>, $StreamProvider<List<Product>> {
  /// Products matching [query]. Used by the Products tab, the Warranty tab
  /// and the dashboard with different queries.
  ProductsProvider._({
    required ProductsFamily super.from,
    required ProductQuery super.argument,
  }) : super(
         retry: null,
         name: r'productsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productsHash();

  @override
  String toString() {
    return r'productsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Product>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Product>> create(Ref ref) {
    final argument = this.argument as ProductQuery;
    return products(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productsHash() => r'd2b949c50d6353a210803555e488f4277711d576';

/// Products matching [query]. Used by the Products tab, the Warranty tab
/// and the dashboard with different queries.

final class ProductsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Product>>, ProductQuery> {
  ProductsFamily._()
    : super(
        retry: null,
        name: r'productsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Products matching [query]. Used by the Products tab, the Warranty tab
  /// and the dashboard with different queries.

  ProductsProvider call(ProductQuery query) =>
      ProductsProvider._(argument: query, from: this);

  @override
  String toString() => r'productsProvider';
}

@ProviderFor(productDetail)
final productDetailProvider = ProductDetailFamily._();

final class ProductDetailProvider
    extends
        $FunctionalProvider<AsyncValue<Product?>, Product?, Stream<Product?>>
    with $FutureModifier<Product?>, $StreamProvider<Product?> {
  ProductDetailProvider._({
    required ProductDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'productDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productDetailHash();

  @override
  String toString() {
    return r'productDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Product?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Product?> create(Ref ref) {
    final argument = this.argument as String;
    return productDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productDetailHash() => r'f3f21ba9eb046c3cf83a73e2ce84a8d736f92c96';

final class ProductDetailFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Product?>, String> {
  ProductDetailFamily._()
    : super(
        retry: null,
        name: r'productDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductDetailProvider call(String id) =>
      ProductDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'productDetailProvider';
}

/// Search, filters and sort of the Products tab. Kept alive so the user's
/// filters survive switching tabs.

@ProviderFor(ProductListQuery)
final productListQueryProvider = ProductListQueryProvider._();

/// Search, filters and sort of the Products tab. Kept alive so the user's
/// filters survive switching tabs.
final class ProductListQueryProvider
    extends $NotifierProvider<ProductListQuery, ProductQuery> {
  /// Search, filters and sort of the Products tab. Kept alive so the user's
  /// filters survive switching tabs.
  ProductListQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productListQueryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productListQueryHash();

  @$internal
  @override
  ProductListQuery create() => ProductListQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductQuery>(value),
    );
  }
}

String _$productListQueryHash() => r'0c8fabd6c4e2f4869d1cf3dc9270163253e1ea68';

/// Search, filters and sort of the Products tab. Kept alive so the user's
/// filters survive switching tabs.

abstract class _$ProductListQuery extends $Notifier<ProductQuery> {
  ProductQuery build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProductQuery, ProductQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProductQuery, ProductQuery>,
              ProductQuery,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Add, update and delete. Lists and the dashboard refresh automatically
/// because they watch the database.

@ProviderFor(ProductActions)
final productActionsProvider = ProductActionsProvider._();

/// Add, update and delete. Lists and the dashboard refresh automatically
/// because they watch the database.
final class ProductActionsProvider
    extends $AsyncNotifierProvider<ProductActions, void> {
  /// Add, update and delete. Lists and the dashboard refresh automatically
  /// because they watch the database.
  ProductActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productActionsHash();

  @$internal
  @override
  ProductActions create() => ProductActions();
}

String _$productActionsHash() => r'34a7405add4f4ca448c1782256c0fc7102faff45';

/// Add, update and delete. Lists and the dashboard refresh automatically
/// because they watch the database.

abstract class _$ProductActions extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Deletes bill images that no product references (e.g. left behind by a
/// crash mid-save). Run once at startup.

@ProviderFor(orphanImageCleanup)
final orphanImageCleanupProvider = OrphanImageCleanupProvider._();

/// Deletes bill images that no product references (e.g. left behind by a
/// crash mid-save). Run once at startup.

final class OrphanImageCleanupProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Deletes bill images that no product references (e.g. left behind by a
  /// crash mid-save). Run once at startup.
  OrphanImageCleanupProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orphanImageCleanupProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orphanImageCleanupHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return orphanImageCleanup(ref);
  }
}

String _$orphanImageCleanupHash() =>
    r'297be40e54c972ab9d857a7fae10c3f24b86b63f';
