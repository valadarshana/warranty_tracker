import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../../domain/entities/product_query.dart';
import '../providers/products_providers.dart';
import 'product_card.dart';

/// Reusable, lazily built list of products for any [ProductQuery]. Handles
/// loading, error and the two empty states ("no products" / "no matches").
class ProductList extends ConsumerWidget {
  const ProductList({
    super.key,
    required this.query,
    this.emptyIcon = Icons.inventory_2_outlined,
    this.emptyTitle,
    this.emptyMessage,
    this.onClearFilters,
  });

  final ProductQuery query;
  final IconData emptyIcon;
  final String? emptyTitle;
  final String? emptyMessage;
  final VoidCallback? onClearFilters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(productsProvider(query));
    return async.when(
      skipLoadingOnReload: true,
      loading: () => const AppLoader(),
      error: (e, _) => AppErrorWidget(
        error: e,
        onRetry: () => ref.invalidate(productsProvider(query)),
      ),
      data: (products) {
        if (products.isEmpty) {
          final filtered = query.hasSearchOrFilters;
          return AppEmptyState(
            icon: filtered ? Icons.search_off : emptyIcon,
            title:
                emptyTitle ??
                (filtered
                    ? AppStrings.noMatchesTitle
                    : AppStrings.noProductsTitle),
            message:
                emptyMessage ??
                (filtered
                    ? AppStrings.noMatchesMessage
                    : AppStrings.noProductsMessage),
            action: filtered && onClearFilters != null
                ? AppButton(
                    label: AppStrings.clearAll,
                    onPressed: onClearFilters,
                    variant: AppButtonVariant.secondary,
                    expand: false,
                  )
                : null,
          );
        }
        return ResponsiveCenter(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              // Room for the floating action button.
              AppSpacing.xxxl * 2,
            ),
            itemCount: products.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, i) {
              final product = products[i];
              return ProductCard(
                key: ValueKey(product.id),
                product: product,
                onTap: () => context.push(AppRoutes.productDetail(product.id)),
              );
            },
          ),
        );
      },
    );
  }
}
