import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/core/constants/app_constants.dart';
import 'package:warranty_tracker/core/services/notification_service.dart';

import '../helpers/factories.dart';

void main() {
  test(
    'plans exactly one reminder, 1 day before expiry at the reminder hour',
    () {
      final now = DateTime(2026, 12, 3, 12);
      final p = makeProduct(name: 'TV', expiry: DateTime(2026, 12, 20));
      final plan = NotificationService.planReminders([p], now: now);
      expect(plan, hasLength(1));
      expect(
        plan.single.when,
        DateTime(2026, 12, 19, AppConstants.reminderHour),
      );
      expect(plan.single.title, 'TV');
      expect(plan.single.body, startsWith('Warranty expires tomorrow'));
    },
  );

  test('works across month and year boundaries', () {
    final now = DateTime(2026, 12, 3);
    final plan = NotificationService.planReminders([
      makeProduct(expiry: DateTime(2027, 1, 1)),
    ], now: now);
    expect(plan.single.when, DateTime(2026, 12, 31, AppConstants.reminderHour));
  });

  test('skips reminders already in the past', () {
    final now = DateTime(2026, 12, 19, AppConstants.reminderHour + 1);
    final plan = NotificationService.planReminders([
      makeProduct(expiry: DateTime(2026, 12, 20)), // reminder was this morning
      makeProduct(expiry: DateTime(2026, 12, 19)), // expires today
      makeProduct(expiry: DateTime(2026, 11, 1)), // already expired
    ], now: now);
    expect(plan, isEmpty);
  });

  test('caps at the iOS-safe limit, keeping the soonest', () {
    final now = DateTime(2026, 1, 1);
    final products = [
      for (var i = 0; i < 80; i++)
        makeProduct(expiry: DateTime(2026, 6, 1 + i)),
    ];
    final plan = NotificationService.planReminders(products, now: now);
    expect(plan, hasLength(AppConstants.maxScheduledNotifications));
    expect(plan.first.when, DateTime(2026, 5, 31, AppConstants.reminderHour));
    for (var i = 1; i < plan.length; i++) {
      expect(plan[i].when.isBefore(plan[i - 1].when), isFalse);
    }
  });
}
