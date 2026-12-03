import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/products/presentation/providers/products_providers.dart';
import 'features/settings/presentation/providers/notification_sync_provider.dart';
import 'features/settings/presentation/providers/settings_providers.dart';

class WarrantyTrackerApp extends ConsumerWidget {
  const WarrantyTrackerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Background jobs: keep reminders in sync and clean up orphan images.
    // `listen` keeps them alive without rebuilding the app.
    ref.listen(notificationSyncProvider, (_, _) {});
    ref.listen(orphanImageCleanupProvider, (_, _) {});

    final themeMode = ref.watch(
      settingsControllerProvider.select((s) => s.themeMode),
    );
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
