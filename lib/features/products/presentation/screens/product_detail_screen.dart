import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../../domain/entities/product.dart';
import '../providers/products_providers.dart';
import '../widgets/category_icon.dart';
import '../widgets/warranty_progress_bar.dart';
import '../widgets/warranty_status_chip.dart';

enum _ShareAction { bill, details }

/// Full product information with edit, delete, view and share actions.
class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Product product,
  ) async {
    final confirmed = await AppDialog.confirm(
      context,
      title: AppStrings.deleteTitle,
      message: AppStrings.deleteMessage,
      confirmLabel: AppStrings.delete,
      destructive: true,
      icon: Icons.delete_outline,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(productActionsProvider.notifier).delete(product);
      if (!context.mounted) return;
      context.showSnack(AppStrings.productDeleted);
      context.pop();
    } catch (e) {
      if (context.mounted) {
        context.showSnack('${AppStrings.somethingWentWrong}: $e', error: true);
      }
    }
  }

  Future<void> _share(
    WidgetRef ref,
    Product product,
    _ShareAction action,
  ) async {
    final share = ref.read(shareServiceProvider);
    switch (action) {
      case _ShareAction.bill:
        await share.shareBillImage(
          ref.read(imageServiceProvider).resolve(product.billImagePath),
          productName: product.productName,
        );
      case _ShareAction.details:
        await share.shareProduct(product, today: ref.read(todayProvider));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(productDetailProvider(productId));
    final product = async.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(product?.productName ?? ''),
        actions: product == null
            ? null
            : [
                IconButton(
                  tooltip: AppStrings.edit,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () =>
                      context.push(AppRoutes.editProduct(product.id)),
                ),
                PopupMenuButton<_ShareAction>(
                  tooltip: 'Share',
                  icon: const Icon(Icons.share_outlined),
                  onSelected: (a) => _share(ref, product, a),
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: _ShareAction.bill,
                      child: ListTile(
                        leading: Icon(Icons.image_outlined),
                        title: Text(AppStrings.shareBill),
                      ),
                    ),
                    PopupMenuItem(
                      value: _ShareAction.details,
                      child: ListTile(
                        leading: Icon(Icons.text_snippet_outlined),
                        title: Text(AppStrings.shareDetails),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  tooltip: AppStrings.delete,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _delete(context, ref, product),
                ),
              ],
      ),
      body: async.when(
        loading: () => const AppLoader(),
        error: (e, _) => AppErrorWidget(error: e),
        data: (p) => p == null
            ? const AppEmptyState(
                icon: Icons.search_off,
                title: AppStrings.productNotFound,
                message: '',
              )
            : ResponsiveCenter(child: _DetailBody(product: p)),
      ),
    );
  }
}

class _DetailBody extends ConsumerWidget {
  const _DetailBody({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calc = ref.watch(warrantyCalculatorProvider);
    final images = ref.watch(imageServiceProvider);
    final status = calc.statusOf(product);
    final theme = Theme.of(context);
    final days = calc.daysRemaining(product);
    void openBill() => context.push(AppRoutes.billViewer(product.id));

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        GestureDetector(
          onTap: openBill,
          child: Hero(
            tag: 'bill_${product.id}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: SizedBox(
                height: AppSizes.billPreviewHeight,
                width: double.infinity,
                child: Image.file(
                  File(images.resolve(product.billImagePath)),
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: theme.colorScheme.surfaceContainerHighest,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.broken_image_outlined,
                      size: AppSizes.iconLg,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.productName,
                    style: theme.textTheme.headlineSmall,
                  ),
                  if (product.category != null) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(
                          product.category!.icon,
                          size: AppSizes.iconSm,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          product.category!.label,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            WarrantyStatusChip(status: status),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        calc.remainingText(product),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: status.color(context),
                        ),
                      ),
                    ),
                    if (days >= 0)
                      Text(
                        '$days ${days == 1 ? 'day' : 'days'}',
                        style: theme.textTheme.labelLarge,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                WarrantyProgressBar(
                  elapsed: calc.elapsedFraction(product),
                  status: status,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Column(
            children: [
              _InfoTile(
                icon: Icons.shopping_bag_outlined,
                label: AppStrings.purchased,
                value: AppDateUtils.format(product.purchaseDate),
              ),
              _InfoTile(
                icon: Icons.event_available_outlined,
                label: AppStrings.expires,
                value: AppDateUtils.format(product.warrantyExpiryDate),
              ),
              _InfoTile(
                icon: Icons.timelapse,
                label: AppStrings.warrantyDuration,
                value: AppDateUtils.describeSpan(
                  product.purchaseDate,
                  product.warrantyExpiryDate,
                ),
              ),
              if (product.purchasePrice != null)
                _InfoTile(
                  icon: Icons.payments_outlined,
                  label: AppStrings.price,
                  value: product.purchasePrice!.toStringAsFixed(2),
                ),
              if (product.sellerName != null)
                _InfoTile(
                  icon: Icons.storefront_outlined,
                  label: AppStrings.seller,
                  value: product.sellerName!,
                ),
            ],
          ),
        ),
        if (product.description != null) ...[
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.notes, style: theme.textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.sm),
                  Text(product.description!, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: AppStrings.viewBill,
          icon: Icons.receipt_long_outlined,
          onPressed: openBill,
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(
        label,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      subtitle: Text(value, style: theme.textTheme.bodyLarge),
    );
  }
}
