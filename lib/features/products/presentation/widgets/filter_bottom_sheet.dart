import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/product_category.dart';
import '../../domain/entities/product_query.dart';
import 'category_icon.dart';
import 'month_year_picker.dart';

/// Status, month/year, custom range and category filters (SRS:
/// FilterBottomSheet). Returns the chosen filters, or `null` if dismissed.
class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key, required this.initial});

  final ProductQuery initial;

  static Future<ProductQuery?> show(
    BuildContext context,
    ProductQuery initial,
  ) {
    return showModalBottomSheet<ProductQuery>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => FilterBottomSheet(initial: initial),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late ProductQuery _q = widget.initial;

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final range = _q.expiryRange;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 30),
      lastDate: DateTime(now.year + 30),
      initialDateRange: range == null
          ? null
          : DateTimeRange(start: range.start, end: range.end),
      helpText: AppStrings.customRange,
    );
    if (picked != null) {
      setState(
        () => _q = _q.copyWith(
          expiryRange: DateRangeFilter(
            start: picked.start.dateOnly,
            end: picked.end.dateOnly,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget title(String text) => Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.sm),
      child: Text(text, style: theme.textTheme.titleSmall),
    );
    final range = _q.expiryRange;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.filters,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                TextButton(
                  onPressed: () => setState(
                    () => _q = ProductQuery(search: _q.search, sort: _q.sort),
                  ),
                  child: const Text(AppStrings.clearAll),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              children: [
                title(AppStrings.status),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final s in StatusFilter.values)
                      ChoiceChip(
                        label: Text(s.label),
                        selected: _q.status == s,
                        onSelected: (_) =>
                            setState(() => _q = _q.copyWith(status: s)),
                      ),
                  ],
                ),
                title(AppStrings.expiryMonth),
                MonthYearPicker(
                  value: _q.expiryMonth,
                  onChanged: (m) =>
                      setState(() => _q = _q.copyWith(expiryMonth: m)),
                ),
                title(AppStrings.customRange),
                OutlinedButton.icon(
                  onPressed: _pickRange,
                  icon: const Icon(Icons.date_range_outlined),
                  label: Text(
                    range == null
                        ? AppStrings.selectDate
                        : '${AppDateUtils.format(range.start)} – ${AppDateUtils.format(range.end)}',
                  ),
                ),
                if (range != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () =>
                          setState(() => _q = _q.copyWith(expiryRange: null)),
                      child: const Text(AppStrings.remove),
                    ),
                  ),
                title(AppStrings.category),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    ChoiceChip(
                      label: const Text(AppStrings.all),
                      selected: _q.category == null,
                      onSelected: (_) =>
                          setState(() => _q = _q.copyWith(category: null)),
                    ),
                    for (final c in ProductCategory.values)
                      ChoiceChip(
                        avatar: Icon(c.icon, size: 18),
                        label: Text(c.label),
                        selected: _q.category == c,
                        onSelected: (_) =>
                            setState(() => _q = _q.copyWith(category: c)),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AppButton(
                label: AppStrings.apply,
                onPressed: () => Navigator.of(context).pop(_q),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
