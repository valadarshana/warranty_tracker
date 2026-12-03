import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/product_query.dart';

/// Sort selector shown as an icon button with a popup menu.
class SortMenu extends StatelessWidget {
  const SortMenu({super.key, required this.value, required this.onChanged});

  final ProductSort value;
  final ValueChanged<ProductSort> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<ProductSort>(
      tooltip: AppStrings.sort,
      icon: const Icon(Icons.sort),
      initialValue: value,
      onSelected: onChanged,
      itemBuilder: (_) => [
        for (final s in ProductSort.values)
          CheckedPopupMenuItem(
            value: s,
            checked: s == value,
            child: Text(s.label),
          ),
      ],
    );
  }
}
