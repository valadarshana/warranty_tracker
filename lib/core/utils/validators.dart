import '../constants/app_strings.dart';

/// Form validation rules shared by the add and edit product forms.
/// Each returns an error message, or `null` when the value is valid.
abstract final class Validators {
  static String? productName(String? value) =>
      (value == null || value.trim().isEmpty) ? AppStrings.nameRequired : null;

  static String? purchaseDate(DateTime? value) =>
      value == null ? AppStrings.purchaseDateRequired : null;

  static String? expiryDate(DateTime? expiry, DateTime? purchase) {
    if (expiry == null) return AppStrings.expiryDateRequired;
    if (purchase != null && expiry.isBefore(purchase)) {
      return AppStrings.expiryBeforePurchase;
    }
    return null;
  }

  static String? billImage(String? path) =>
      (path == null || path.isEmpty) ? AppStrings.billRequired : null;

  /// Optional: empty is valid; otherwise must parse to a number >= 0.
  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final parsed = parsePrice(value);
    if (parsed == null || parsed < 0) return AppStrings.invalidPrice;
    return null;
  }

  /// Accepts "1,299.50" style input.
  static double? parsePrice(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final parsed = double.tryParse(value.trim().replaceAll(',', ''));
    if (parsed == null || parsed.isNaN || parsed.isInfinite) return null;
    return parsed;
  }
}
