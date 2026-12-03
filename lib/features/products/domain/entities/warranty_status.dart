/// Warranty status computed at runtime (never stored).
enum WarrantyStatus {
  /// Expiry is more than `expiringSoonDays` away.
  active('Active'),

  /// Active, and expires within the next `expiringSoonDays` days.
  expiringSoon('Expiring soon'),

  /// Expiry date is before today.
  expired('Expired');

  const WarrantyStatus(this.label);
  final String label;

  bool get isValid => this != expired;
}
