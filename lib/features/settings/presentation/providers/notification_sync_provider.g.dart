// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_sync_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keeps scheduled reminders in sync with the database and the user's
/// setting. It re-runs automatically after any add, edit, delete or restore.

@ProviderFor(notificationSync)
final notificationSyncProvider = NotificationSyncProvider._();

/// Keeps scheduled reminders in sync with the database and the user's
/// setting. It re-runs automatically after any add, edit, delete or restore.

final class NotificationSyncProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Keeps scheduled reminders in sync with the database and the user's
  /// setting. It re-runs automatically after any add, edit, delete or restore.
  NotificationSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSyncHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return notificationSync(ref);
  }
}

String _$notificationSyncHash() => r'4a1d3b5026cc7770edf0ecdb02af1f9d9c08062c';
