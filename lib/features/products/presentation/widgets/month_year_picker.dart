import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/product_query.dart';

/// Year selector plus a 12-month grid. Selecting the chosen month again
/// clears it ("All months").
class MonthYearPicker extends StatefulWidget {
  const MonthYearPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final MonthYear? value;
  final ValueChanged<MonthYear?> onChanged;

  @override
  State<MonthYearPicker> createState() => _MonthYearPickerState();
}

class _MonthYearPickerState extends State<MonthYearPicker> {
  late int _year = widget.value?.year ?? DateTime.now().year;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = widget.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => _year--),
              icon: const Icon(Icons.chevron_left),
              tooltip: 'Previous year',
            ),
            Expanded(
              child: Text(
                '$_year',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
            ),
            IconButton(
              onPressed: () => setState(() => _year++),
              icon: const Icon(Icons.chevron_right),
              tooltip: 'Next year',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth > 420 ? 6 : 4;
            final width =
                (constraints.maxWidth - AppSpacing.sm * (columns - 1)) /
                columns;
            return Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (var m = 1; m <= 12; m++)
                  SizedBox(
                    width: width,
                    child: ChoiceChip(
                      showCheckmark: false,
                      label: SizedBox(
                        width: double.infinity,
                        child: Text(
                          AppDateUtils.monthName(m).substring(0, 3),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      selected: selected?.year == _year && selected?.month == m,
                      onSelected: (on) => widget.onChanged(
                        on ? MonthYear(year: _year, month: m) : null,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          selected == null
              ? AppStrings.allMonths
              : AppDateUtils.formatMonthYear(
                  DateTime(selected.year, selected.month),
                ),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
