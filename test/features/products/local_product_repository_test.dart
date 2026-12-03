import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/core/database/app_database.dart';
import 'package:warranty_tracker/features/products/data/datasources/product_local_datasource.dart';
import 'package:warranty_tracker/features/products/data/repositories/local_product_repository.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_category.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_query.dart';

import '../../helpers/factories.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final today = DateTime(2026, 12, 3);
  late AppDatabase db;
  late LocalProductRepository repo;

  Future<List<String>> names(ProductQuery q) async =>
      (await repo.watchProducts(q, today: today).first)
          .map((p) => p.productName)
          .toList();

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = LocalProductRepository(
      ProductLocalDataSource(db),
      clock: () => today,
    );
  });
  tearDown(() => db.close());

  test('add, get, update, delete', () async {
    final p = makeProduct(
      id: 'a',
      name: 'Dell Laptop',
      expiry: DateTime(2027, 5, 1),
      price: 999.5,
    );
    await repo.addProduct(p);
    expect(await repo.getProductById('a'), p);

    final updated = p.copyWith(productName: 'Dell XPS', sellerName: 'Store');
    await repo.updateProduct(updated);
    expect((await repo.getProductById('a'))!.productName, 'Dell XPS');
    expect((await repo.getProductById('a'))!.sellerName, 'Store');

    await repo.deleteProduct('a');
    expect(await repo.getProductById('a'), isNull);
    expect(await repo.getProducts(), isEmpty);
  });

  test('update of a missing product throws', () async {
    expect(
      () => repo.updateProduct(
        makeProduct(id: 'missing', expiry: DateTime(2027)),
      ),
      throwsStateError,
    );
  });

  test('search is case-insensitive, partial and escapes wildcards', () async {
    for (final n in [
      'Dell Laptop',
      'HP laptop',
      'Lenovo LAPTOP',
      'Fridge',
      '100% Cotton',
    ]) {
      await repo.addProduct(makeProduct(name: n, expiry: DateTime(2027)));
    }
    expect((await repo.searchProducts('laptop')).map((p) => p.productName), [
      'Dell Laptop',
      'HP laptop',
      'Lenovo LAPTOP',
    ]);
    expect(await names(const ProductQuery(search: 'APTO')), hasLength(3));
    expect(await names(const ProductQuery(search: '%')), ['100% Cotton']);
    expect(await names(const ProductQuery(search: 'xyz')), isEmpty);
  });

  test(
    'month/year filter includes 1st and 31st and excludes other years',
    () async {
      await repo.addProduct(
        makeProduct(name: 'first', expiry: DateTime(2026, 12, 1)),
      );
      await repo.addProduct(
        makeProduct(name: 'last', expiry: DateTime(2026, 12, 31)),
      );
      await repo.addProduct(
        makeProduct(name: 'prev year', expiry: DateTime(2025, 12, 15)),
      );
      await repo.addProduct(
        makeProduct(name: 'next month', expiry: DateTime(2027, 1, 1)),
      );
      await repo.addProduct(
        makeProduct(name: 'prev month', expiry: DateTime(2026, 11, 30)),
      );

      final result = await repo.getProductsByMonth(12, 2026);
      expect(result.map((p) => p.productName), ['first', 'last']);
    },
  );

  test('search and month filter combine', () async {
    await repo.addProduct(
      makeProduct(name: 'Dell Laptop', expiry: DateTime(2026, 12, 20)),
    );
    await repo.addProduct(
      makeProduct(name: 'HP Laptop', expiry: DateTime(2027, 2, 1)),
    );
    await repo.addProduct(
      makeProduct(name: 'Fridge', expiry: DateTime(2026, 12, 20)),
    );

    expect(
      await names(
        const ProductQuery(
          search: 'laptop',
          expiryMonth: MonthYear(year: 2026, month: 12),
        ),
      ),
      ['Dell Laptop'],
    );
  });

  test('status filters, range and category', () async {
    await repo.addProduct(
      makeProduct(name: 'expired', expiry: DateTime(2026, 12, 2)),
    );
    await repo.addProduct(
      makeProduct(
        name: 'today',
        expiry: DateTime(2026, 12, 3),
        category: ProductCategory.mobile,
      ),
    );
    await repo.addProduct(
      makeProduct(name: 'month end', expiry: DateTime(2026, 12, 31)),
    );
    await repo.addProduct(
      makeProduct(name: 'in 30d', expiry: DateTime(2027, 1, 2)),
    );
    await repo.addProduct(
      makeProduct(name: 'in 31d', expiry: DateTime(2027, 1, 3)),
    );

    Future<List<String>> byStatus(StatusFilter s) =>
        names(ProductQuery(status: s, sort: ProductSort.expiryDate));

    expect(await byStatus(StatusFilter.expired), ['expired']);
    expect(await byStatus(StatusFilter.active), [
      'today',
      'month end',
      'in 30d',
      'in 31d',
    ]);
    expect(await byStatus(StatusFilter.expiringSoon), [
      'today',
      'month end',
      'in 30d',
    ]);
    expect(await byStatus(StatusFilter.expiringThisMonth), [
      'today',
      'month end',
    ]);
    expect(
      await names(
        ProductQuery(
          expiryRange: DateRangeFilter(
            start: DateTime(2026, 12, 3),
            end: DateTime(2026, 12, 31),
          ),
          sort: ProductSort.expiryDate,
        ),
      ),
      ['today', 'month end'],
    );
    expect(await names(const ProductQuery(category: ProductCategory.mobile)), [
      'today',
    ]);
  });

  test('every sort order', () async {
    await repo.addProduct(
      makeProduct(
        name: 'banana',
        purchase: DateTime(2025, 6, 1),
        expiry: DateTime(2027, 3, 1),
        createdAt: DateTime(2026, 1, 2),
      ),
    );
    await repo.addProduct(
      makeProduct(
        name: 'Apple',
        purchase: DateTime(2025, 1, 1),
        expiry: DateTime(2028, 1, 1),
        createdAt: DateTime(2026, 1, 3),
      ),
    );
    await repo.addProduct(
      makeProduct(
        name: 'cherry',
        purchase: DateTime(2025, 9, 1),
        expiry: DateTime(2026, 12, 10),
        createdAt: DateTime(2026, 1, 1),
      ),
    );

    Future<List<String>> sorted(ProductSort s) => names(ProductQuery(sort: s));
    expect(await sorted(ProductSort.recentlyAdded), [
      'Apple',
      'banana',
      'cherry',
    ]);
    expect(await sorted(ProductSort.oldestAdded), [
      'cherry',
      'banana',
      'Apple',
    ]);
    expect(await sorted(ProductSort.nameAsc), ['Apple', 'banana', 'cherry']);
    expect(await sorted(ProductSort.nameDesc), ['cherry', 'banana', 'Apple']);
    expect(await sorted(ProductSort.purchaseDate), [
      'cherry',
      'banana',
      'Apple',
    ]);
    expect(await sorted(ProductSort.expiryDate), ['cherry', 'banana', 'Apple']);
  });

  test('watchProducts emits again after changes', () async {
    final stream = repo.watchProducts(const ProductQuery(), today: today);
    final expectation = expectLater(
      stream.map((l) => l.length),
      emitsInOrder([0, 1, 0]),
    );
    await pumpEventQueue();
    final p = makeProduct(id: 'w', expiry: DateTime(2027));
    await repo.addProduct(p);
    await pumpEventQueue();
    await repo.deleteProduct('w');
    await expectation;
  });

  test('upsertProducts inserts and replaces', () async {
    await repo.addProduct(
      makeProduct(id: 'x', name: 'old', expiry: DateTime(2027)),
    );
    await repo.upsertProducts([
      makeProduct(id: 'x', name: 'new', expiry: DateTime(2027)),
      makeProduct(id: 'y', name: 'other', expiry: DateTime(2027)),
    ]);
    final all = await repo.getProducts();
    expect(all, hasLength(2));
    expect((await repo.getProductById('x'))!.productName, 'new');
  });
}
