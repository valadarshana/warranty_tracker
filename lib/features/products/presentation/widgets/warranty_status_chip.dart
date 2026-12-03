import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../domain/entities/warranty_status.dart';

/// Colored pill showing a warranty status.
class WarrantyStatusChip extends StatelessWidget {
  const WarrantyStatusChip({super.key, required this.status});

  final WarrantyStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.statusColors;
    final (fg, bg, icon) = switch (status) {
      WarrantyStatus.active => (
        colors.active,
        colors.activeContainer,
        Icons.verified_outlined,
      ),
      WarrantyStatus.expiringSoon => (
        colors.expiring,
        colors.expiringContainer,
        Icons.schedule,
      ),
      WarrantyStatus.expired => (
        colors.expired,
        colors.expiredContainer,
        Icons.cancel_outlined,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: AppSpacing.xs),
          Text(
            status.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Status → main color, shared by chips and progress bars.
extension WarrantyStatusColor on WarrantyStatus {
  Color color(BuildContext context) {
    final colors = context.statusColors;
    return switch (this) {
      WarrantyStatus.active => colors.active,
      WarrantyStatus.expiringSoon => colors.expiring,
      WarrantyStatus.expired => colors.expired,
    };
  }
}
