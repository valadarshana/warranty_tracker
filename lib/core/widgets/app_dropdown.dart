import 'package:flutter/material.dart';

/// Labeled dropdown used for every selection list. Pass [allowNone] to add
/// a "None" entry that maps to `null`.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.itemLabel,
    this.itemIcon,
    this.prefixIcon,
    this.allowNone = false,
    this.noneLabel = 'None',
  });

  final String label;
  final List<T> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String Function(T item) itemLabel;
  final IconData Function(T item)? itemIcon;
  final IconData? prefixIcon;
  final bool allowNone;
  final String noneLabel;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T?>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
      ),
      items: [
        if (allowNone)
          DropdownMenuItem<T?>(value: null, child: Text(noneLabel)),
        for (final item in items)
          DropdownMenuItem<T?>(
            value: item,
            child: Row(
              children: [
                if (itemIcon != null) ...[
                  Icon(itemIcon!(item), size: 20),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(itemLabel(item), overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }
}
