import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../../core/services/backup_service.dart';
import '../../../products/presentation/providers/products_providers.dart';
import '../../data/settings_repository.dart';
import '../../domain/app_settings.dart';

part 'settings_providers.g.dart';

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    SettingsRepository(ref.watch(sharedPreferencesProvider));

@Riverpod(keepAlive: true)
class SettingsController extends _$SettingsController {
  @override
  AppSettings build() => ref.watch(settingsRepositoryProvider).load();

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await ref.read(settingsRepositoryProvider).setThemeMode(mode);
  }

  /// Turning reminders on asks for OS permission first. Returns `false` if
  /// permission was denied (the setting then stays off).
  Future<bool> setNotificationsEnabled(bool enabled) async {
    if (enabled) {
      final granted = await ref
          .read(notificationServiceProvider)
          .requestPermission();
      if (!granted) return false;
    }
    state = state.copyWith(notificationsEnabled: enabled);
    await ref.read(settingsRepositoryProvider).setNotificationsEnabled(enabled);
    return true;
  }
}

@riverpod
BackupService backupService(Ref ref) => BackupService(
  repository: ref.watch(productRepositoryProvider),
  images: ref.watch(imageServiceProvider),
  tempDirectory: ref.watch(appDirectoriesProvider).temporary,
);
