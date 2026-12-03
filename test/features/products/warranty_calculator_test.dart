import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/features/products/domain/entities/product_query.dart';
import 'package:warranty_tracker/features/products/domain/entities/warranty_status.dart';
import 'package:warranty_tracker/features/products/domain/services/warranty_calculator.dart';

import '../../helpers/factories.dart';

void main() {
  final today = DateTime(2026, 12, 3, 15, 30); // time of day is ignored
  final calc = WarrantyCalculator(today);

  test('expiry today is still active (valid through that date)', () {
    final p = makeProduct(expiry: DateTime(2026, 12, 3));
    expect(calc.isExpired(p), isFalse);
    expect(calc.isActive(p), isTrue);
    expect(calc.daysRemaining(p), 0);
    expect(calc.statusOf(p), WarrantyStatus.expiringSoon);
    expect(calc.remainingText(p), 'Expires today');
  });

  test('expiry yesterday is expired', () {
    final p = makeProduct(expiry: DateTime(2026, 12, 2));
    expect(calc.statusOf(p), WarrantyStatus.expired);
    expect(calc.remainingText(p), 'Expired yesterday');
  });

  test('30-day boundary for expiring soon', () {
    expect(
      calc.isExpiringSoon(makeProduct(expiry: DateTime(2027, 1, 2))),
      isTrue,
    ); // 30 days
    expect(
      calc.isExpiringSoon(makeProduct(expiry: DateTime(2027, 1, 3))),
      isFalse,
    ); // 31 days
    expect(
      calc.statusOf(makeProduct(expiry: DateTime(2027, 1, 3))),
      WarrantyStatus.active,
    );
  });

  test('expiring this month = active and on/before month end', () {
    expect(
      calc.isExpiringThisMonth(makeProduct(expiry: DateTime(2026, 12, 31))),
      isTrue,
    );
    expect(
      calc.isExpiringThisMonth(makeProduct(expiry: DateTime(2027, 1, 1))),
      isFalse,
    );
    expect(
      calc.isExpiringThisMonth(makeProduct(expiry: DateTime(2026, 12, 1))),
      isFalse,
    ); // expired
  });

  test('elapsed fraction', () {
    final p = makeProduct(
      purchase: DateTime(2026, 12, 1),
      expiry: DateTime(2026, 12, 5),
    );
    expect(calc.elapsedFraction(p), closeTo(0.5, 0.001));
    expect(
      calc.elapsedFraction(
        makeProduct(purchase: DateTime(2020), expiry: DateTime(2021)),
      ),
      1,
    );
  });

  test('status filter bounds', () {
    expect(calc.boundsFor(StatusFilter.all), (from: null, to: null));
    expect(calc.boundsFor(StatusFilter.active), (
      from: DateTime(2026, 12, 3),
      to: null,
    ));
    expect(calc.boundsFor(StatusFilter.expired), (
      from: null,
      to: DateTime(2026, 12, 2),
    ));
    expect(calc.boundsFor(StatusFilter.expiringSoon), (
      from: DateTime(2026, 12, 3),
      to: DateTime(2027, 1, 2),
    ));
    expect(calc.boundsFor(StatusFilter.expiringThisMonth), (
      from: DateTime(2026, 12, 3),
      to: DateTime(2026, 12, 31),
    ));
  });
}
