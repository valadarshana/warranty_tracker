import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/providers/core_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final (prefs, documents, temporary) = await (
    SharedPreferences.getInstance(),
    getApplicationDocumentsDirectory(),
    getTemporaryDirectory(),
  ).wait;

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appDirectoriesProvider.overrideWithValue(
          AppDirectories(documents: documents, temporary: temporary),
        ),
      ],
      child: const WarrantyTrackerApp(),
    ),
  );
}
