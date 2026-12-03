import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/app_database.dart';
import '../services/image_service.dart';
import '../services/notification_service.dart';
import '../services/share_service.dart';
import '../utils/date_utils.dart';

part 'core_providers.g.dart';

/// Platform directories resolved once at startup.
class AppDirectories {
  const AppDirectories({required this.documents, required this.temporary});
  final Directory documents;
  final Directory temporary;
}

/// Overridden in `main()` with the real instance.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('sharedPreferencesProvider must be overridden');

/// Overridden in `main()` with the real directories.
@Riverpod(keepAlive: true)
AppDirectories appDirectories(Ref ref) =>
    throw UnimplementedError('appDirectoriesProvider must be overridden');

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
ImageService imageService(Ref ref) =>
    ImageService(rootDirectory: ref.watch(appDirectoriesProvider).documents);

@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) => NotificationService();

@Riverpod(keepAlive: true)
ShareService shareService(Ref ref) => const ShareService();

/// Today's date (local midnight). Updates at midnight and whenever the app
/// returns to the foreground, so every warranty status recalculates even if
/// the app stays open for days.
@Riverpod(keepAlive: true)
class Today extends _$Today {
  Timer? _midnightTimer;
  AppLifecycleListener? _lifecycle;

  @override
  DateTime build() {
    _lifecycle = AppLifecycleListener(onResume: refresh);
    ref.onDispose(() {
      _midnightTimer?.cancel();
      _lifecycle?.dispose();
    });
    final now = DateTime.now();
    _scheduleMidnight(now);
    return now.dateOnly;
  }

  void refresh() {
    final now = DateTime.now();
    final today = now.dateOnly;
    if (today != state) state = today;
    _scheduleMidnight(now);
  }

  void _scheduleMidnight(DateTime now) {
    _midnightTimer?.cancel();
    final next = DateTime(now.year, now.month, now.day + 1, 0, 0, 5);
    _midnightTimer = Timer(next.difference(now), refresh);
  }
}
