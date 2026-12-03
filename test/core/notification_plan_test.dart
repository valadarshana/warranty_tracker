import 'package:flutter_test/flutter_test.dart';
import 'package:warranty_tracker/core/constants/app_constants.dart';
import 'package:warranty_tracker/core/services/notification_service.dart';

import '../helpers/factories.dart';

void main() {
  test(
    'plans 30/15/7/1/0-day reminders at the reminder hour, skipping the past',
    () {
      final now = DateTime(2026, 12, 3, 12);
      final p = makeProduct(name: 'TV', expiry: DateTime(2026, 12, 20));
      final plan = NotificationService.planReminders([p], now: now);
      // 30 days before (Nov 20) is past; 15 (Dec 5), 7 (Dec 13), 1 (Dec 19), 0 (Dec 20).
      expect(plan.map((r) => r.when), [
        DateTime(2026, 12, 5, AppConstants.reminderHour),
        DateTime(2026, 12, 13, AppConstants.reminderHour),
        DateTime(2026, 12, 19, AppConstants.reminderHour),
        DateTime(2026, 12, 20, AppConstants.reminderHour),
      ]);
      expect(plan.last.body, startsWith('Warranty expires today'));
      expect(plan[2].body, startsWith('Warranty expires tomorrow'));
    },
  );

  test('caps at the iOS-safe limit, keeping the soonest', () {
    final now = DateTime(2026, 1, 1);
    final products = [
      for (var i = 0; i < 30; i++)
        makeProduct(expiry: DateTime(2026, 6, 1 + i)),
    ];
    final plan = NotificationService.planReminders(products, now: now);
    expect(plan, hasLength(AppConstants.maxScheduledNotifications));
    for (var i = 1; i < plan.length; i++) {
      expect(plan[i].when.isBefore(plan[i - 1].when), isFalse);
    }
  });
}
