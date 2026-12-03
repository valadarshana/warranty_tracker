import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/entities/product_query.dart';
import '../../../products/presentation/providers/products_providers.dart';
import '../../../products/presentation/widgets/product_card.dart';
import '../../domain/dashboard_stats.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/dashboard_card.dart';

/// Overview of all products and their warranty status.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(dashboardProvider);
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: async.when(
        skipLoadingOnReload: true,
        loading: () => const AppLoader(),
        error: (e, _) => AppErrorWidget(
          error: e,
          onRetry: () => ref.invalidate(dashboardProvider),
        ),
        data: (stats) => stats.total == 0
            ? AppEmptyState(
                icon: Icons.receipt_long_outlined,
                title: AppStrings.noProductsTitle,
                message: AppStrings.noProductsMessage,
                action: AppButton(
                  label: AppStrings.addProduct,
                  icon: Icons.add,
                  expand: false,
                  onPressed: () => context.push(AppRoutes.addProduct),
                ),
              )
            : ResponsiveCenter(child: _DashboardBody(stats: stats)),
      ),
    );
  }
}

class _DashboardBody extends ConsumerWidget {
  const _DashboardBody({required this.stats});

  final DashboardStats stats;

  void _openList(BuildContext context, WidgetRef ref, StatusFilter status) {
    ref.read(productListQueryProvider.notifier).showOnly(status);
    context.go(AppRoutes.products);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.statusColors;
    final scheme = Theme.of(context).colorScheme;

    final cards = [
      DashboardCard(
        label: AppStrings.totalProducts,
        value: '${stats.total}',
        icon: Icons.inventory_2_outlined,
        color: scheme.primary,
        background: scheme.primaryContainer,
        onTap: () => _openList(context, ref, StatusFilter.all),
      ),
      DashboardCard(
        label: AppStrings.activeWarranties,
        value: '${stats.active}',
        icon: Icons.verified_outlined,
        color: colors.active,
        background: colors.activeContainer,
        onTap: () => _openList(context, ref, StatusFilter.active),
      ),
      DashboardCard(
        label: AppStrings.expiringSoon,
        value: '${stats.expiringSoon}',
        icon: Icons.schedule,
        color: colors.expiring,
        background: colors.expiringContainer,
        onTap: () => _openList(context, ref, StatusFilter.expiringSoon),
      ),
      DashboardCard(
        label: AppStrings.expiringThisMonth,
        value: '${stats.expiringThisMonth}',
        icon: Icons.calendar_month_outlined,
        color: colors.expiring,
        background: colors.expiringContainer,
        onTap: () => _openList(context, ref, StatusFilter.expiringThisMonth),
      ),
      DashboardCard(
        label: AppStrings.expired,
        value: '${stats.expired}',
        icon: Icons.cancel_outlined,
        color: colors.expired,
        background: colors.expiredContainer,
        onTap: () => _openList(context, ref, StatusFilter.expired),
      ),
      DashboardCard(
        label: AppStrings.totalValue,
        value: NumberFormat.compact().format(stats.totalValue),
        icon: Icons.payments_outlined,
        color: scheme.tertiary,
        background: scheme.tertiaryContainer,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= AppSizes.wideLayoutBreakpoint;
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xxxl * 2,
          ),
          children: [
            GridView.count(
              crossAxisCount: wide ? 3 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.sm,
              crossAxisSpacing: AppSpacing.sm,
              childAspectRatio: wide ? 2.6 : 2.0,
              children: cards,
            ),
            SectionHeader(
              title: AppStrings.upcomingExpirations,
              actionLabel: stats.expiringSoon > 0 ? AppStrings.viewAll : null,
              onAction: () =>
                  _openList(context, ref, StatusFilter.expiringSoon),
            ),
            if (stats.upcoming.isEmpty)
              const _InlineNote(
                icon: Icons.check_circle_outline,
                text: 'No warranties expire in the next 30 days.',
              )
            else
              ..._cards(context, stats.upcoming),
            SectionHeader(
              title: AppStrings.recentPurchases,
              actionLabel: AppStrings.viewAll,
              onAction: () {
                ref
                    .read(productListQueryProvider.notifier)
                    .showOnly(StatusFilter.all);
                ref
                    .read(productListQueryProvider.notifier)
                    .setSort(ProductSort.recentlyAdded);
                context.go(AppRoutes.products);
              },
            ),
            ..._cards(context, stats.recent),
          ],
        );
      },
    );
  }

  Iterable<Widget> _cards(BuildContext context, List<Product> products) sync* {
    for (final p in products) {
      yield Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: ProductCard(
          product: p,
          onTap: () => context.push(AppRoutes.productDetail(p.id)),
        ),
      );
    }
  }
}

class _InlineNote extends StatelessWidget {
  const _InlineNote({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        leading: Icon(icon, color: context.statusColors.active),
        title: Text(text, style: theme.textTheme.bodyMedium),
      ),
    );
  }
}
