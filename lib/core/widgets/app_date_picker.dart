import 'package:flutter/material.dart';

import '../utils/date_utils.dart';

/// A form field that opens the Material date picker. Works with [Form]
/// validation like any other field.
class AppDatePicker extends FormField<DateTime> {
  AppDatePicker({
    super.key,
    required String label,
    required DateTime? value,
    required ValueChanged<DateTime> onChanged,
    DateTime? firstDate,
    DateTime? lastDate,
    IconData icon = Icons.calendar_today_outlined,
    super.validator,
  }) : super(
         initialValue: value,
         autovalidateMode: AutovalidateMode.onUserInteraction,
         builder: (field) {
           final context = field.context;
           Future<void> pick() async {
             final now = DateTime.now();
             final first = firstDate ?? DateTime(now.year - 30);
             final last = lastDate ?? DateTime(now.year + 30);
             var initial = field.value ?? now;
             if (initial.isBefore(first)) initial = first;
             if (initial.isAfter(last)) initial = last;
             final picked = await showDatePicker(
               context: context,
               initialDate: initial,
               firstDate: first,
               lastDate: last,
               helpText: label,
             );
             if (picked != null) {
               field.didChange(picked.dateOnly);
               onChanged(picked.dateOnly);
             }
           }

           return InkWell(
             onTap: pick,
             borderRadius: BorderRadius.circular(12),
             child: InputDecorator(
               isEmpty: field.value == null,
               decoration: InputDecoration(
                 labelText: label,
                 errorText: field.errorText,
                 prefixIcon: Icon(icon),
                 suffixIcon: const Icon(Icons.arrow_drop_down),
               ),
               // When empty, the label sits inside the field as the hint.
               child: Text(
                 field.value == null ? '' : AppDateUtils.format(field.value!),
                 style: Theme.of(context).textTheme.bodyLarge,
               ),
             ),
           );
         },
       );

  @override
  FormFieldState<DateTime> createState() => _AppDatePickerState();
}

class _AppDatePickerState extends FormFieldState<DateTime> {
  @override
  void didUpdateWidget(covariant AppDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Keep the field in sync when the parent changes the value (e.g. the
    // quick "+1 year" chips).
    if (widget.initialValue != value) setValue(widget.initialValue);
  }
}
