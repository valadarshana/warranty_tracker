import 'package:flutter/material.dart';

import '../../../../core/theme/app_dimensions.dart';
import '../../domain/entities/warranty_status.dart';
import 'warranty_status_chip.dart';

/// Thin bar showing how much of the warranty period has been used.
class WarrantyProgressBar extends StatelessWidget {
  const WarrantyProgressBar({
    super.key,
    required this.elapsed,
    required this.status,
  });

  /// 0 (just bought) to 1 (expired).
  final double elapsed;
  final WarrantyStatus status;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: LinearProgressIndicator(
        value: status == WarrantyStatus.expired ? 1 : 1 - elapsed,
        minHeight: AppSizes.progressBarHeight,
        color: status.color(context),
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
    );
  }
}
