import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/app_app_bar.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../../domain/entities/product_query.dart';
import '../providers/products_providers.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/product_list.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/sort_menu.dart';

/// All products with search, filters and sorting.
class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(productListQueryProvider);
    final notifier = ref.read(productListQueryProvider.notifier);

    Future<void> openFilters() async {
      final result = await FilterBottomSheet.show(context, query);
      if (result != null) notifier.applyFilters(result);
    }

    return Scaffold(
      appBar: AppAppBar(
        title: AppStrings.products,
        actions: [SortMenu(value: query.sort, onChanged: notifier.setSort)],
      ),
      body: Column(
        children: [
          ResponsiveCenter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: SearchBarWidget(
                initialValue: query.search,
                onChanged: notifier.setSearch,
                trailing: [
                  IconButton(
                    tooltip: AppStrings.filters,
                    onPressed: openFilters,
                    icon: Badge(
                      isLabelVisible: query.activeFilterCount > 0,
                      label: Text('${query.activeFilterCount}'),
                      child: const Icon(Icons.tune),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (query.activeFilterCount > 0)
            _ActiveFilters(query: query, onEdit: openFilters),
          Expanded(
            child: ProductList(
              query: query,
              onClearFilters: () {
                notifier.clearFilters();
                notifier.setSearch('');
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Removable chips for the filters currently applied.
class _ActiveFilters extends ConsumerWidget {
  const _ActiveFilters({required this.query, required this.onEdit});

  final ProductQuery query;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(productListQueryProvider.notifier);
    final month = query.expiryMonth;
    final range = query.expiryRange;
    final chips = <Widget>[
      if (query.status != StatusFilter.all)
        InputChip(
          label: Text(query.status.label),
          onPressed: onEdit,
          onDeleted: () => notifier.setStatus(StatusFilter.all),
        ),
      if (month != null)
        InputChip(
          label: Text(
            AppDateUtils.formatMonthYear(DateTime(month.year, month.month)),
          ),
          onPressed: onEdit,
          onDeleted: () => notifier.setExpiryMonth(null),
        ),
      if (range != null)
        InputChip(
          label: Text(
            '${AppDateUtils.format(range.start)} – ${AppDateUtils.format(range.end)}',
          ),
          onPressed: onEdit,
          onDeleted: () =>
              notifier.applyFilters(query.copyWith(expiryRange: null)),
        ),
      if (query.category != null)
        InputChip(
          label: Text(query.category!.label),
          onPressed: onEdit,
          onDeleted: () => notifier.setCategory(null),
        ),
    ];
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        itemCount: chips.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (_, i) => i < chips.length
            ? Center(child: chips[i])
            : Center(
                child: TextButton(
                  onPressed: notifier.clearFilters,
                  child: const Text(AppStrings.clearAll),
                ),
              ),
      ),
    );
  }
}
