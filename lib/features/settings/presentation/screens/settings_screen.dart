import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_app_bar.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../providers/settings_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() task) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await task();
    } catch (e) {
      if (mounted) context.showSnack('$e', error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() => _run(() async {
    final file = await ref.read(backupServiceProvider).export();
    await ref
        .read(shareServiceProvider)
        .shareFile(file.path, subject: '${AppConstants.appName} backup');
    if (mounted) context.showSnack(AppStrings.backupExported);
  });

  Future<void> _import() => _run(() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: AppStrings.importBackup,
      type: FileType.custom,
      allowedExtensions: const ['zip'],
    );
    final path = files.isEmpty ? null : files.first.path;
    if (path == null || !mounted) return;
    final confirmed = await AppDialog.confirm(
      context,
      title: AppStrings.importBackup,
      message:
          'Products from the backup will be added. Products with the same '
          'ID on this device will be replaced by the backup copy.',
      confirmLabel: 'Import',
      icon: Icons.restore,
    );
    if (!confirmed) return;
    final count = await ref.read(backupServiceProvider).import(File(path));
    if (mounted) context.showSnack(AppStrings.backupImported(count));
  });

  Future<void> _toggleNotifications(bool enabled) async {
    final ok = await ref
        .read(settingsControllerProvider.notifier)
        .setNotificationsEnabled(enabled);
    if (!ok && mounted) {
      context.showSnack(AppStrings.notificationsDenied, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsControllerProvider);
    final theme = Theme.of(context);

    Widget header(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );

    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.settings),
      body: ResponsiveCenter(
        child: ListView(
          children: [
            if (_busy) const LinearProgressIndicator(),
            header(AppStrings.appearance),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text(AppStrings.themeSystem),
                    icon: Icon(Icons.brightness_auto_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text(AppStrings.themeLight),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text(AppStrings.themeDark),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (s) => ref
                    .read(settingsControllerProvider.notifier)
                    .setThemeMode(s.first),
              ),
            ),
            header(AppStrings.notifications),
            SwitchListTile(
              secondary: const Icon(Icons.notifications_active_outlined),
              title: const Text(AppStrings.warrantyReminders),
              subtitle: const Text(AppStrings.remindersSubtitle),
              value: settings.notificationsEnabled,
              onChanged: _toggleNotifications,
            ),
            header(AppStrings.backup),
            ListTile(
              leading: const Icon(Icons.upload_file_outlined),
              title: const Text(AppStrings.exportBackup),
              subtitle: const Text(AppStrings.exportBackupSubtitle),
              enabled: !_busy,
              onTap: _export,
            ),
            ListTile(
              leading: const Icon(Icons.restore),
              title: const Text(AppStrings.importBackup),
              subtitle: const Text(AppStrings.importBackupSubtitle),
              enabled: !_busy,
              onTap: _import,
            ),
            header(AppStrings.about),
            const ListTile(
              leading: Icon(Icons.offline_pin_outlined),
              title: Text(AppConstants.appName),
              subtitle: Text(AppStrings.offlineNote),
            ),
          ],
        ),
      ),
    );
  }
}
