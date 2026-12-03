import 'package:drift/drift.dart';

/// Schema migrations. When changing the schema:
/// 1. bump `AppDatabase.schemaVersion`,
/// 2. add a step below (`if (from < N) { ... }`),
/// 3. never edit an existing step.
MigrationStrategy buildMigrationStrategy(GeneratedDatabase db) {
  return MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Example for a future version 2:
      // if (from < 2) {
      //   await m.addColumn(products, products.someNewColumn);
      // }
    },
    beforeOpen: (details) async {
      await db.customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
