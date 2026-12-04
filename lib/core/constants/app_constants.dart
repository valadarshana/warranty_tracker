/// App-wide constant values. Business rules live here so they are not
/// hardcoded across the codebase.
abstract final class AppConstants {
  static const appName = 'Warranty Tracker';

  /// A warranty is "expiring soon" when it expires within this many days.
  static const expiringSoonDays = 30;

  /// A single reminder is sent this many days before the expiry date.
  static const reminderDaysBefore = 1;

  /// Local hour of day at which reminders fire.
  static const reminderHour = 9;

  /// iOS keeps at most 64 pending local notifications; stay below that.
  static const maxScheduledNotifications = 60;

  /// Folder (inside the app documents directory) that holds bill images.
  static const billsDirectory = 'bills';

  static const billImageMaxDimension = 1600;
  static const billImageQuality = 80;
  static const thumbnailMaxDimension = 320;
  static const thumbnailQuality = 70;

  static const recentProductsLimit = 5;
  static const upcomingProductsLimit = 5;

  static const searchDebounce = Duration(milliseconds: 300);

  static const backupSchemaVersion = 1;
  static const databaseName = 'warranty_tracker';
}
