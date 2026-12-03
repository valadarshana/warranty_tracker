import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/core/constants/app_strings.dart';
import 'package:warranty_tracker/features/products/presentation/widgets/product_form.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('shows validation errors when saving an empty form', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      testApp(Scaffold(body: ProductForm(onSaved: (_) {}))),
    );
    await tester.tap(find.text(AppStrings.save));
    await tester.pump();

    expect(find.text(AppStrings.billRequired), findsOneWidget);
    expect(find.text(AppStrings.nameRequired), findsOneWidget);
    expect(find.text(AppStrings.expiryDateRequired), findsOneWidget);
    // Purchase date defaults to today, so it has no error.
    expect(find.text(AppStrings.purchaseDateRequired), findsNothing);
  });

  testWidgets('quick duration chip sets expiry and shows the duration', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      testApp(Scaffold(body: ProductForm(onSaved: (_) {}))),
    );
    await tester.tap(find.text('+1 year'));
    await tester.pump();

    expect(find.text('${AppStrings.warrantyDuration}: 1 year'), findsOneWidget);
  });
}
