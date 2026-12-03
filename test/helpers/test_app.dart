import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:warranty_tracker/core/providers/core_providers.dart';
import 'package:warranty_tracker/core/theme/app_theme.dart';

class FixedToday extends Today {
  FixedToday(this.value);
  final DateTime value;
  @override
  DateTime build() => value;
}

/// Wraps [child] with the providers and theme a screen needs in tests.
Widget testApp(
  Widget child, {
  List<Override> overrides = const [],
  DateTime? today,
}) {
  return ProviderScope(
    overrides: [
      appDirectoriesProvider.overrideWithValue(
        AppDirectories(
          documents: Directory.systemTemp,
          temporary: Directory.systemTemp,
        ),
      ),
      todayProvider.overrideWith(
        () => FixedToday(today ?? DateTime(2026, 12, 3)),
      ),
      ...overrides,
    ],
    child: MaterialApp(theme: AppTheme.light, home: child),
  );
}
