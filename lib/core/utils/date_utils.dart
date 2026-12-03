import 'package:intl/intl.dart';

/// Date helpers. All warranty logic works on *calendar dates* (no time of
/// day), so every date is normalized with [DateOnly.dateOnly] first.
extension DateOnly on DateTime {
  /// This date at local midnight.
  DateTime get dateOnly => DateTime(year, month, day);
}

abstract final class AppDateUtils {
  static final _display = DateFormat('d MMM yyyy');
  static final _monthYear = DateFormat('MMMM yyyy');
  static final _fileStamp = DateFormat('yyyyMMdd_HHmm');

  static String format(DateTime date) => _display.format(date);
  static String formatMonthYear(DateTime date) => _monthYear.format(date);
  static String fileStamp(DateTime date) => _fileStamp.format(date);
  static String monthName(int month) =>
      DateFormat.MMMM().format(DateTime(2000, month));

  static DateTime startOfMonth(int year, int month) => DateTime(year, month);

  /// Last calendar day of the month (local midnight).
  static DateTime endOfMonth(int year, int month) =>
      DateTime(year, month + 1, 0);

  /// Whole calendar days from [from] to [to]; negative if [to] is earlier.
  /// Uses UTC so daylight-saving changes never produce off-by-one results.
  static int daysBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }

  /// Adds calendar months, clamping the day to the end of the target month
  /// (e.g. 31 Jan + 1 month = 28/29 Feb).
  static DateTime addMonths(DateTime date, int months) {
    final firstOfTarget = DateTime(date.year, date.month + months);
    final lastDay = endOfMonth(firstOfTarget.year, firstOfTarget.month).day;
    final day = date.day > lastDay ? lastDay : date.day;
    return DateTime(firstOfTarget.year, firstOfTarget.month, day);
  }

  /// Human readable span such as "1 year 2 months", "3 months 5 days" or
  /// "12 days".
  static String describeSpan(DateTime from, DateTime to) {
    final start = from.dateOnly;
    final end = to.dateOnly;
    if (end.isBefore(start)) return '0 days';

    var months = (end.year - start.year) * 12 + end.month - start.month;
    if (addMonths(start, months).isAfter(end)) months--;
    final days = daysBetween(addMonths(start, months), end);
    final years = months ~/ 12;
    final remMonths = months % 12;

    final parts = <String>[
      if (years > 0) _plural(years, 'year'),
      if (remMonths > 0) _plural(remMonths, 'month'),
      if (days > 0 && years == 0) _plural(days, 'day'),
    ];
    return parts.isEmpty ? '0 days' : parts.join(' ');
  }

  static String _plural(int n, String unit) => '$n $unit${n == 1 ? '' : 's'}';
}
