# Warranty Tracker

An offline-first Flutter app (Android & iOS) for recording purchases, storing bill photos and tracking warranty expiry. No account, no backend: all data stays on the device.

## Features

- Add and edit products with one shared form: bill photo (camera or gallery), name, category, purchase date, expiry date, seller, price, notes. Quick chips (+6 months … +5 years) fill in the expiry date, and the warranty duration is calculated automatically.
- Dashboard: total, active, expiring soon (≤ 30 days), expiring this month, expired, total value, upcoming expirations, recently added. Tap any card to open the matching filtered list.
- Product list: case-insensitive partial search combined with filters for status, expiry month **and year**, custom date range and category, plus 6 sort orders.
- Warranty tab: expiring soon, this month, expired, and a by-month browser.
- Details screen: full-screen pinch-to-zoom bill viewer, share the bill image or the product details, delete with confirmation (the bill image files are removed too).
- Local reminders 30/15/7/1 days before expiry and on the expiry day (09:00), with an on/off switch.
- Backup and restore of all products and bill photos to or from a `.zip` file.
- Light, dark and system themes.

## Architecture

Clean Architecture with the Repository pattern, organized by feature:

```
lib/
  core/        constants, theme, router, database (Drift), services, utils, shared widgets
  features/
    products/  domain (entities, repository contracts, use cases, WarrantyCalculator)
               data (Drift datasource, mappers, DTOs, LocalProductRepository)
               presentation (Riverpod providers, screens, widgets)
    dashboard/ warranty/ settings/
```

- **The UI depends only on `ProductRepository`.** `productRepositoryProvider` in `features/products/presentation/providers/products_providers.dart` is the only place that chooses the implementation. Add an `ApiProductRepository` later and change that one line.
- **Warranty status is never stored.** `WarrantyCalculator` computes it from the expiry date and `todayProvider`, which updates at midnight and when the app returns to the foreground. A warranty that expires today counts as valid through today.
- **Reactive data.** Lists and the dashboard watch Drift queries, so they refresh by themselves after any add, edit, delete or restore.
- **Images** are compressed (about 1600 px) and stored with a thumbnail (about 320 px) in app-private storage. The database stores *relative* paths (`bills/<id>_<ts>.jpg`), so the paths survive iOS container changes. When a photo is replaced, the new file is written before the old one is deleted. A startup sweep removes any orphan files.
- **Search and every filter** are translated into a single SQL query (`ProductLocalDataSource._build`).

## Development

Requires Flutter 3.44 (Dart 3.12).

```bash
flutter pub get
```

```bash
dart run build_runner build
```

```bash
flutter test
```

```bash
flutter run
```

Run `build_runner` again after changing any file with `@riverpod`, `@freezed`, `@JsonSerializable` or the Drift tables. Generated files (`*.g.dart`, `*.freezed.dart`) are committed, so a fresh clone builds without running it.

### Database changes

Bump `AppDatabase.schemaVersion` and add a step to `core/database/database_migrations.dart`. Never edit an existing step.

### Platform notes

- iOS minimum version is 14.0 (required by `file_picker`).
- Android uses AGP 9.1.1, compileSdk 37 and core library desugaring, as `flutter_local_notifications` 23 requires.
- Change the app ID (`com.example.warranty_tracker`) before release.
