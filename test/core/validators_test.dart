import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/core/constants/app_strings.dart';
import 'package:warranty_tracker/core/utils/validators.dart';

void main() {
  test('product name cannot be empty or blank', () {
    expect(Validators.productName(''), AppStrings.nameRequired);
    expect(Validators.productName('   '), AppStrings.nameRequired);
    expect(Validators.productName('Laptop'), isNull);
  });

  test('expiry cannot be before purchase; same day is allowed', () {
    final purchase = DateTime(2026, 5, 10);
    expect(
      Validators.expiryDate(null, purchase),
      AppStrings.expiryDateRequired,
    );
    expect(
      Validators.expiryDate(DateTime(2026, 5, 9), purchase),
      AppStrings.expiryBeforePurchase,
    );
    expect(Validators.expiryDate(DateTime(2026, 5, 10), purchase), isNull);
  });

  test('bill photo is required', () {
    expect(Validators.billImage(null), AppStrings.billRequired);
    expect(Validators.billImage('bills/a.jpg'), isNull);
  });

  test('price is optional, must be a number >= 0', () {
    expect(Validators.price(''), isNull);
    expect(Validators.price('0'), isNull);
    expect(Validators.price('1,299.50'), isNull);
    expect(Validators.price('-1'), AppStrings.invalidPrice);
    expect(Validators.price('abc'), AppStrings.invalidPrice);
    expect(Validators.parsePrice('1,299.50'), 1299.5);
  });
}
