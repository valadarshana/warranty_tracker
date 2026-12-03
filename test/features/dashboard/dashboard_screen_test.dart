import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/features/dashboard/presentation/widgets/dashboard_card.dart';
import 'package:warranty_tracker/core/constants/app_strings.dart';
import 'package:warranty_tracker/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:warranty_tracker/features/products/domain/entities/product.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_query.dart';
import 'package:warranty_tracker/features/products/presentation/providers/products_providers.dart';

import '../../helpers/factories.dart';
import '../../helpers/test_app.dart';
import '../../helpers/fakes.dart';

class StreamRepo extends FakeRepo {
  StreamRepo(this.products);
  final List<Product> products;

  @override
  Stream<List<Product>> watchProducts(
    ProductQuery query, {
    required DateTime today,
  }) => Stream.value(products);
}

void main() {
  testWidgets('dashboard shows correct counts', (tester) async {
    final repo = StreamRepo([
      makeProduct(name: 'Expired TV', expiry: DateTime(2026, 11, 1)),
      makeProduct(
        name: 'Phone',
        expiry: DateTime(2026, 12, 20),
      ), // soon + this month
      makeProduct(
        name: 'Fridge',
        expiry: DateTime(2027, 1, 2),
      ), // soon (30 days)
      makeProduct(name: 'Car', expiry: DateTime(2029, 1, 1)), // active
    ]);

    await tester.pumpWidget(
      testApp(
        const DashboardScreen(),
        overrides: [productRepositoryProvider.overrideWithValue(repo)],
      ),
    );
    await tester.pumpAndSettle();

    String valueOf(String label) {
      final card = find.ancestor(
        of: find.text(label),
        matching: find.byType(DashboardCard),
      );
      final texts = tester.widgetList(
        find.descendant(of: card.first, matching: find.byType(Text)),
      );
      return texts.map((t) => (t as Text).data).firstWhere((s) => s != label)!;
    }

    expect(valueOf(AppStrings.totalProducts), '4');
    expect(valueOf(AppStrings.activeWarranties), '3');
    expect(valueOf(AppStrings.expiringSoon), '2');
    expect(valueOf(AppStrings.expiringThisMonth), '1');
    expect(valueOf(AppStrings.expired), '1');
    expect(find.text('Phone'), findsWidgets);
  });
}
