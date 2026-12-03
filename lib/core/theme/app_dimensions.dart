/// Spacing, radius and size tokens. Use these instead of literal numbers.
abstract final class AppSpacing {
  static const xxs = 2.0;
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
}

abstract final class AppRadius {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const pill = 999.0;
}

abstract final class AppSizes {
  static const buttonHeight = 52.0;
  static const thumbnail = 64.0;
  static const iconSm = 16.0;
  static const iconMd = 24.0;
  static const iconLg = 32.0;
  static const emptyStateIcon = 72.0;
  static const billPreviewHeight = 220.0;
  static const progressBarHeight = 6.0;

  /// Content is centered and capped at this width on tablets.
  static const maxContentWidth = 720.0;

  /// Width at which dashboard cards switch to a wider grid.
  static const wideLayoutBreakpoint = 600.0;
}
