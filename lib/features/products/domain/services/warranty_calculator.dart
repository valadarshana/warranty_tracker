import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/date_utils.dart';
import '../entities/product.dart';
import '../entities/product_query.dart';
import '../entities/warranty_status.dart';

/// Inclusive bounds on the warranty expiry date. `null` means unbounded.
typedef ExpiryBounds = ({DateTime? from, DateTime? to});

/// All warranty business rules, computed against an explicit [today] so they
/// are pure and easy to test.
///
/// Rule: a warranty that expires *today* is still valid through today.
class WarrantyCalculator {
  WarrantyCalculator(DateTime today) : today = today.dateOnly;

  final DateTime today;

  int daysRemaining(Product p) =>
      AppDateUtils.daysBetween(today, p.warrantyExpiryDate);

  bool isExpired(Product p) => daysRemaining(p) < 0;

  bool isActive(Product p) => !isExpired(p);

  bool isExpiringSoon(Product p) {
    final days = daysRemaining(p);
    return days >= 0 && days <= AppConstants.expiringSoonDays;
  }

  /// Active and expires on or before the last day of the current month.
  bool isExpiringThisMonth(Product p) {
    final expiry = p.warrantyExpiryDate.dateOnly;
    return isActive(p) &&
        !expiry.isAfter(AppDateUtils.endOfMonth(today.year, today.month));
  }

  WarrantyStatus statusOf(Product p) {
    if (isExpired(p)) return WarrantyStatus.expired;
    if (isExpiringSoon(p)) return WarrantyStatus.expiringSoon;
    return WarrantyStatus.active;
  }

  /// Fraction of the warranty period already used, from 0 to 1.
  double elapsedFraction(Product p) {
    final total = AppDateUtils.daysBetween(
      p.purchaseDate,
      p.warrantyExpiryDate,
    );
    if (total <= 0) return isExpired(p) ? 1 : 0;
    final used = AppDateUtils.daysBetween(p.purchaseDate, today);
    return (used / total).clamp(0.0, 1.0);
  }

  /// Short text such as "5 months left", "Expires today", "Expired 3 days ago".
  String remainingText(Product p) {
    final days = daysRemaining(p);
    if (days == 0) return 'Expires today';
    if (days == 1) return 'Expires tomorrow';
    if (days < 0) {
      final ago = -days;
      return ago == 1 ? 'Expired yesterday' : 'Expired ${_ago(ago)} ago';
    }
    return '${AppDateUtils.describeSpan(today, p.warrantyExpiryDate)} left';
  }

  String _ago(int days) => days < 31
      ? '$days days'
      : AppDateUtils.describeSpan(today.subtract(Duration(days: days)), today);

  /// Expiry-date bounds that implement a [StatusFilter]. Used by the data
  /// layer to filter inside the database instead of in memory.
  ExpiryBounds boundsFor(StatusFilter filter) {
    switch (filter) {
      case StatusFilter.all:
        return (from: null, to: null);
      case StatusFilter.active:
        return (from: today, to: null);
      case StatusFilter.expiringSoon:
        return (
          from: today,
          to: today
              .add(const Duration(days: AppConstants.expiringSoonDays))
              .dateOnly,
        );
      case StatusFilter.expiringThisMonth:
        return (
          from: today,
          to: AppDateUtils.endOfMonth(today.year, today.month),
        );
      case StatusFilter.expired:
        return (
          from: null,
          to: today.subtract(const Duration(days: 1)).dateOnly,
        );
    }
  }
}
