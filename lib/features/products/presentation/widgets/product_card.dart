import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/product.dart';
import '../providers/products_providers.dart';
import 'product_thumbnail.dart';
import 'warranty_progress_bar.dart';
import 'warranty_status_chip.dart';

/// One product in a list: thumbnail, name, dates, status and time left.
class ProductCard extends ConsumerWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.trailing,
  });

  final Product product;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calc = ref.watch(warrantyCalculatorProvider);
    final status = calc.statusOf(product);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductThumbnail(billImagePath: product.billImagePath),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.productName,
                            style: theme.textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        WarrantyStatusChip(status: status),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Bought ${AppDateUtils.format(product.purchaseDate)}'
                      '  •  Expires ${AppDateUtils.format(product.warrantyExpiryDate)}',
                      style: muted,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    WarrantyProgressBar(
                      elapsed: calc.elapsedFraction(product),
                      status: status,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      calc.remainingText(product),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: status.color(context),
                      ),
                    ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
