import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../products/domain/entities/product_query.dart';
import '../../../products/presentation/providers/products_providers.dart';
import 'settings_providers.dart';

part 'notification_sync_provider.g.dart';

/// Keeps scheduled reminders in sync with the database and the user's
/// setting. It re-runs automatically after any add, edit, delete or restore.
@Riverpod(keepAlive: true)
Future<void> notificationSync(Ref ref) async {
  final enabled = ref.watch(
    settingsControllerProvider.select((s) => s.notificationsEnabled),
  );
  final service = ref.watch(notificationServiceProvider);
  final activeFuture = ref.watch(
    productsProvider(const ProductQuery(status: StatusFilter.active)).future,
  );

  if (!enabled) {
    await service.cancelAll();
    return;
  }
  final active = await activeFuture;
  if (active.isEmpty) {
    await service.cancelAll();
    return;
  }
  // The OS shows its prompt only once (right after the first product is
  // added); later calls just return the current permission.
  if (!await service.requestPermission()) return;
  await service.rescheduleAll(active);
}
