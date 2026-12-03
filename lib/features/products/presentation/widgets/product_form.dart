import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_date_picker.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_category.dart';
import '../../domain/usecases/save_product.dart';
import '../providers/products_providers.dart';
import 'bill_image_picker.dart';
import 'category_icon.dart';

/// The single form used by both Add and Edit. Passing [initial] switches it
/// to edit mode; everything else (fields, validation, saving) is shared.
class ProductForm extends ConsumerStatefulWidget {
  const ProductForm({super.key, this.initial, required this.onSaved});

  final Product? initial;
  final ValueChanged<Product> onSaved;

  @override
  ConsumerState<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends ConsumerState<ProductForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _seller;
  late final TextEditingController _price;
  late final TextEditingController _description;
  DateTime? _purchaseDate;
  DateTime? _expiryDate;
  ProductCategory? _category;
  BillImageSelection? _bill;

  bool get _isEdit => widget.initial != null;

  static const _quickDurations = <(String, int)>[
    ('6 months', 6),
    ('1 year', 12),
    ('2 years', 24),
    ('3 years', 36),
    ('5 years', 60),
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.initial;
    _name = TextEditingController(text: p?.productName);
    _seller = TextEditingController(text: p?.sellerName);
    _price = TextEditingController(
      text: p?.purchasePrice == null ? '' : _formatPrice(p!.purchasePrice!),
    );
    _description = TextEditingController(text: p?.description);
    _purchaseDate = p?.purchaseDate ?? DateTime.now().dateOnly;
    _expiryDate = p?.warrantyExpiryDate;
    _category = p?.category;
    _bill = p == null
        ? null
        : BillImageSelection(path: p.billImagePath, isNew: false);
  }

  @override
  void dispose() {
    _name.dispose();
    _seller.dispose();
    _price.dispose();
    _description.dispose();
    super.dispose();
  }

  static String _formatPrice(double value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(2);

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final input = ProductInput(
      productName: _name.text,
      purchaseDate: _purchaseDate!,
      warrantyExpiryDate: _expiryDate!,
      billImagePath: _bill!.path,
      billImageIsNew: _bill!.isNew,
      category: _category,
      sellerName: _seller.text,
      description: _description.text,
      purchasePrice: Validators.parsePrice(_price.text),
    );
    try {
      final saved = await ref
          .read(productActionsProvider.notifier)
          .save(input, existing: widget.initial);
      if (!mounted) return;
      context.showSnack(
        _isEdit ? AppStrings.productUpdated : AppStrings.productSaved,
      );
      widget.onSaved(saved);
    } catch (e) {
      if (mounted) {
        context.showSnack('${AppStrings.somethingWentWrong}: $e', error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final saving = ref.watch(productActionsProvider).isLoading;
    final theme = Theme.of(context);
    const gap = SizedBox(height: AppSpacing.lg);

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          BillImagePicker(
            value: _bill,
            validator: (v) => Validators.billImage(v?.path),
            onChanged: (v) => setState(() => _bill = v),
          ),
          gap,
          AppTextField(
            label: AppStrings.productName,
            controller: _name,
            prefixIcon: Icons.inventory_2_outlined,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            validator: Validators.productName,
            maxLength: 120,
          ),
          gap,
          AppDropdown<ProductCategory>(
            label: AppStrings.category,
            items: ProductCategory.values,
            value: _category,
            allowNone: true,
            noneLabel: AppStrings.none,
            prefixIcon: Icons.category_outlined,
            itemLabel: (c) => c.label,
            itemIcon: (c) => c.icon,
            onChanged: (c) => setState(() => _category = c),
          ),
          gap,
          AppDatePicker(
            label: AppStrings.purchaseDate,
            value: _purchaseDate,
            icon: Icons.shopping_bag_outlined,
            lastDate: DateTime.now().add(const Duration(days: 1)),
            validator: Validators.purchaseDate,
            onChanged: (d) {
              setState(() => _purchaseDate = d);
              // Re-check expiry against the new purchase date.
              _formKey.currentState?.validate();
            },
          ),
          gap,
          AppDatePicker(
            label: AppStrings.warrantyExpiryDate,
            value: _expiryDate,
            icon: Icons.event_available_outlined,
            firstDate: _purchaseDate,
            validator: (v) => Validators.expiryDate(v, _purchaseDate),
            onChanged: (d) => setState(() => _expiryDate = d),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              for (final (label, months) in _quickDurations)
                ActionChip(
                  label: Text('+$label'),
                  onPressed: _purchaseDate == null
                      ? null
                      : () => setState(
                          () => _expiryDate = AppDateUtils.addMonths(
                            _purchaseDate!,
                            months,
                          ),
                        ),
                ),
            ],
          ),
          if (_purchaseDate != null &&
              _expiryDate != null &&
              !_expiryDate!.isBefore(_purchaseDate!)) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.timelapse,
                  size: AppSizes.iconSm,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  '${AppStrings.warrantyDuration}: '
                  '${AppDateUtils.describeSpan(_purchaseDate!, _expiryDate!)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ],
          gap,
          AppTextField(
            label: AppStrings.sellerName,
            controller: _seller,
            prefixIcon: Icons.storefront_outlined,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          gap,
          AppTextField(
            label: AppStrings.purchasePrice,
            controller: _price,
            prefixIcon: Icons.payments_outlined,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            textInputAction: TextInputAction.next,
            validator: Validators.price,
          ),
          gap,
          AppTextField(
            label: AppStrings.description,
            controller: _description,
            prefixIcon: Icons.notes_outlined,
            maxLines: 4,
            minLines: 2,
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: _isEdit ? AppStrings.saveChanges : AppStrings.save,
            icon: Icons.check,
            loading: saving,
            onPressed: _submit,
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
