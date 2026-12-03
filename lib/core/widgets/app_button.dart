import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';

enum AppButtonVariant { primary, secondary, text, danger }

/// The one button used across the app. Shows a spinner while [loading].
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.loading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool loading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final onTap = loading ? null : onPressed;
    final child = loading
        ? const SizedBox.square(
            dimension: AppSizes.iconSm + 4,
            child: CircularProgressIndicator(strokeWidth: 2.4),
          )
        : Text(label);
    final iconWidget = (icon != null && !loading) ? Icon(icon) : null;

    final Widget button = switch (variant) {
      AppButtonVariant.primary =>
        iconWidget == null
            ? FilledButton(onPressed: onTap, child: child)
            : FilledButton.icon(
                onPressed: onTap,
                icon: iconWidget,
                label: child,
              ),
      AppButtonVariant.danger => FilledButton.icon(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: scheme.error,
          foregroundColor: scheme.onError,
        ),
        icon: iconWidget ?? const SizedBox.shrink(),
        label: child,
      ),
      AppButtonVariant.secondary =>
        iconWidget == null
            ? OutlinedButton(onPressed: onTap, child: child)
            : OutlinedButton.icon(
                onPressed: onTap,
                icon: iconWidget,
                label: child,
              ),
      AppButtonVariant.text =>
        iconWidget == null
            ? TextButton(onPressed: onTap, child: child)
            : TextButton.icon(onPressed: onTap, icon: iconWidget, label: child),
    };

    if (expand || variant == AppButtonVariant.text) return button;
    return IntrinsicWidth(child: button);
  }
}
