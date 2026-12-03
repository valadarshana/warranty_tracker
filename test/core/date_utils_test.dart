import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/core/utils/date_utils.dart';

void main() {
  group('AppDateUtils', () {
    test('endOfMonth handles February in leap and normal years', () {
      expect(AppDateUtils.endOfMonth(2028, 2), DateTime(2028, 2, 29));
      expect(AppDateUtils.endOfMonth(2026, 2), DateTime(2026, 2, 28));
      expect(AppDateUtils.endOfMonth(2026, 12), DateTime(2026, 12, 31));
    });

    test('addMonths clamps to the end of shorter months', () {
      expect(
        AppDateUtils.addMonths(DateTime(2026, 1, 31), 1),
        DateTime(2026, 2, 28),
      );
      expect(
        AppDateUtils.addMonths(DateTime(2026, 3, 15), 12),
        DateTime(2027, 3, 15),
      );
      expect(
        AppDateUtils.addMonths(DateTime(2028, 2, 29), 12),
        DateTime(2029, 2, 28),
      );
    });

    test('daysBetween ignores time of day and DST', () {
      expect(
        AppDateUtils.daysBetween(
          DateTime(2026, 3, 1, 23),
          DateTime(2026, 3, 2, 1),
        ),
        1,
      );
      expect(
        AppDateUtils.daysBetween(DateTime(2026, 3, 10), DateTime(2026, 3, 1)),
        -9,
      );
      expect(
        AppDateUtils.daysBetween(DateTime(2026, 1, 1), DateTime(2027, 1, 1)),
        365,
      );
    });

    test('describeSpan', () {
      expect(
        AppDateUtils.describeSpan(DateTime(2026, 1, 1), DateTime(2027, 1, 1)),
        '1 year',
      );
      expect(
        AppDateUtils.describeSpan(DateTime(2026, 1, 1), DateTime(2028, 3, 1)),
        '2 years 2 months',
      );
      expect(
        AppDateUtils.describeSpan(DateTime(2026, 1, 1), DateTime(2026, 2, 6)),
        '1 month 5 days',
      );
      expect(
        AppDateUtils.describeSpan(DateTime(2026, 1, 1), DateTime(2026, 1, 13)),
        '12 days',
      );
      expect(
        AppDateUtils.describeSpan(DateTime(2026, 1, 1), DateTime(2026, 1, 1)),
        '0 days',
      );
      expect(
        AppDateUtils.describeSpan(DateTime(2026, 1, 31), DateTime(2026, 2, 28)),
        '1 month',
      );
    });
  });
}
