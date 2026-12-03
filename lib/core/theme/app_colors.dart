import 'package:flutter/material.dart';

/// Centralized color palette. Screens use `Theme.of(context).colorScheme`
/// for general colors and [AppColors] / [StatusColors] for semantic ones.
abstract final class AppColors {
  static const seed = Color(0xFF4F46E5);

  static const success = Color(0xFF16A34A);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFDC2626);
  static const info = Color(0xFF2563EB);
}

/// Semantic warranty-status colors, registered as a [ThemeExtension] so they
/// adapt to light and dark themes.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.active,
    required this.activeContainer,
    required this.expiring,
    required this.expiringContainer,
    required this.expired,
    required this.expiredContainer,
  });

  final Color active;
  final Color activeContainer;
  final Color expiring;
  final Color expiringContainer;
  final Color expired;
  final Color expiredContainer;

  static const light = StatusColors(
    active: Color(0xFF15803D),
    activeContainer: Color(0xFFDCFCE7),
    expiring: Color(0xFFB45309),
    expiringContainer: Color(0xFFFEF3C7),
    expired: Color(0xFFB91C1C),
    expiredContainer: Color(0xFFFEE2E2),
  );

  static const dark = StatusColors(
    active: Color(0xFF86EFAC),
    activeContainer: Color(0xFF14532D),
    expiring: Color(0xFFFCD34D),
    expiringContainer: Color(0xFF78350F),
    expired: Color(0xFFFCA5A5),
    expiredContainer: Color(0xFF7F1D1D),
  );

  @override
  StatusColors copyWith({
    Color? active,
    Color? activeContainer,
    Color? expiring,
    Color? expiringContainer,
    Color? expired,
    Color? expiredContainer,
  }) {
    return StatusColors(
      active: active ?? this.active,
      activeContainer: activeContainer ?? this.activeContainer,
      expiring: expiring ?? this.expiring,
      expiringContainer: expiringContainer ?? this.expiringContainer,
      expired: expired ?? this.expired,
      expiredContainer: expiredContainer ?? this.expiredContainer,
    );
  }

  @override
  StatusColors lerp(StatusColors? other, double t) {
    if (other == null) return this;
    return StatusColors(
      active: Color.lerp(active, other.active, t)!,
      activeContainer: Color.lerp(activeContainer, other.activeContainer, t)!,
      expiring: Color.lerp(expiring, other.expiring, t)!,
      expiringContainer: Color.lerp(
        expiringContainer,
        other.expiringContainer,
        t,
      )!,
      expired: Color.lerp(expired, other.expired, t)!,
      expiredContainer: Color.lerp(
        expiredContainer,
        other.expiredContainer,
        t,
      )!,
    );
  }
}

extension StatusColorsX on BuildContext {
  StatusColors get statusColors =>
      Theme.of(this).extension<StatusColors>() ?? StatusColors.light;
}
