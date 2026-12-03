import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../features/products/domain/entities/product.dart';
import '../constants/app_constants.dart';
import '../utils/date_utils.dart';

/// One reminder to be scheduled.
@immutable
class PlannedReminder {
  const PlannedReminder({
    required this.when,
    required this.title,
    required this.body,
    required this.productId,
  });

  final DateTime when;
  final String title;
  final String body;
  final String productId;
}

/// Schedules warranty reminders as local notifications (no backend).
class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  /// Serializes cancel/schedule runs so overlapping calls never interleave.
  Future<void> _queue = Future.value();

  Future<T> _serialized<T>(Future<T> Function() task) {
    final result = _queue.then((_) => task());
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  static const _channelId = 'warranty_reminders';
  static const _channelName = 'Warranty reminders';
  static const _channelDescription =
      'Reminders before a product warranty expires';

  Future<void> initialize() async {
    if (_initialized) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // Fall back to UTC if the device zone is unknown to the tz database.
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _initialized = true;
  }

  /// Asks the OS for permission. Returns whether notifications are allowed.
  Future<bool> requestPermission() async {
    await initialize();
    if (Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await android?.requestNotificationsPermission() ?? false;
    }
    if (Platform.isIOS) {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      return await ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }
    return false;
  }

  /// Replaces all pending reminders with the nearest upcoming ones for
  /// [products]. Scheduling everything from scratch keeps IDs simple and
  /// avoids stale reminders after edits, deletes or restores.
  Future<int> rescheduleAll(List<Product> products, {DateTime? now}) =>
      _serialized(() => _rescheduleAll(products, now: now));

  Future<int> _rescheduleAll(List<Product> products, {DateTime? now}) async {
    await initialize();
    await _plugin.cancelAllPendingNotifications();
    final reminders = planReminders(products, now: now ?? DateTime.now());
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );
    for (var i = 0; i < reminders.length; i++) {
      final r = reminders[i];
      await _plugin.zonedSchedule(
        id: i,
        title: r.title,
        body: r.body,
        scheduledDate: tz.TZDateTime(
          tz.local,
          r.when.year,
          r.when.month,
          r.when.day,
          r.when.hour,
        ),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: r.productId,
      );
    }
    return reminders.length;
  }

  Future<void> cancelAll() => _serialized(() async {
    await initialize();
    await _plugin.cancelAllPendingNotifications();
  });

  Future<int> pendingCount() async =>
      (await _plugin.pendingNotificationRequests()).length;

  /// Pure planning step (unit-tested): every future reminder time for each
  /// product, soonest first, capped at the iOS-safe limit.
  @visibleForTesting
  static List<PlannedReminder> planReminders(
    List<Product> products, {
    required DateTime now,
  }) {
    final planned = <PlannedReminder>[];
    for (final p in products) {
      final expiry = p.warrantyExpiryDate.dateOnly;
      for (final offset in AppConstants.reminderOffsetsDays) {
        final day = DateTime(expiry.year, expiry.month, expiry.day - offset);
        final when = DateTime(
          day.year,
          day.month,
          day.day,
          AppConstants.reminderHour,
        );
        if (!when.isAfter(now)) continue;
        planned.add(
          PlannedReminder(
            when: when,
            title: p.productName,
            body: _message(offset, expiry),
            productId: p.id,
          ),
        );
      }
    }
    planned.sort((a, b) => a.when.compareTo(b.when));
    return planned.take(AppConstants.maxScheduledNotifications).toList();
  }

  static String _message(int daysBefore, DateTime expiry) {
    final date = AppDateUtils.format(expiry);
    return switch (daysBefore) {
      0 => 'Warranty expires today ($date)',
      1 => 'Warranty expires tomorrow ($date)',
      _ => 'Warranty expires in $daysBefore days ($date)',
    };
  }
}
