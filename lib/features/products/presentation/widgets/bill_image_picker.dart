import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_dialog.dart';

/// Selected bill image in the form. [isNew] means [path] is a temporary
/// absolute path that still has to be stored; otherwise [path] is an
/// already-stored relative path.
@immutable
class BillImageSelection {
  const BillImageSelection({required this.path, required this.isNew});
  final String path;
  final bool isNew;
}

/// Camera / gallery picker with preview, replace and remove (SRS:
/// BillImagePicker). Integrates with [Form] validation.
class BillImagePicker extends FormField<BillImageSelection> {
  BillImagePicker({
    super.key,
    required BillImageSelection? value,
    required ValueChanged<BillImageSelection?> onChanged,
    super.validator,
  }) : super(
         initialValue: value,
         builder: (field) => _BillImagePickerBody(
           selection: field.value,
           errorText: field.errorText,
           onChanged: (selection) {
             field.didChange(selection);
             onChanged(selection);
           },
         ),
       );
}

class _BillImagePickerBody extends ConsumerWidget {
  const _BillImagePickerBody({
    required this.selection,
    required this.errorText,
    required this.onChanged,
  });

  final BillImageSelection? selection;
  final String? errorText;
  final ValueChanged<BillImageSelection?> onChanged;

  Future<void> _pick(
    BuildContext context,
    WidgetRef ref,
    bool fromCamera,
  ) async {
    try {
      final path = await ref
          .read(imageServiceProvider)
          .pick(fromCamera: fromCamera);
      if (path != null) onChanged(BillImageSelection(path: path, isNew: true));
    } catch (e) {
      if (context.mounted) {
        context.showSnack('Could not open the image: $e', error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final images = ref.watch(imageServiceProvider);
    final current = selection;
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.billPhoto, style: theme.textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        if (current == null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: scheme.primaryContainer.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: hasError ? scheme.error : scheme.outlineVariant,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.add_photo_alternate_outlined,
                  size: AppSizes.iconLg,
                  color: scheme.primary,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  AppStrings.addBillPhoto,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () => _pick(context, ref, true),
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: const Text(AppStrings.camera),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _pick(context, ref, false),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text(AppStrings.gallery),
                    ),
                  ],
                ),
              ],
            ),
          )
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Stack(
              children: [
                SizedBox(
                  height: AppSizes.billPreviewHeight,
                  width: double.infinity,
                  child: Image.file(
                    File(
                      current.isNew
                          ? current.path
                          : images.resolve(current.path),
                    ),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: scheme.surfaceContainerHighest,
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image_outlined),
                    ),
                  ),
                ),
                Positioned(
                  right: AppSpacing.sm,
                  bottom: AppSpacing.sm,
                  child: Row(
                    children: [
                      _OverlayButton(
                        icon: Icons.photo_camera_outlined,
                        tooltip: '${AppStrings.replace} (${AppStrings.camera})',
                        onTap: () => _pick(context, ref, true),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _OverlayButton(
                        icon: Icons.photo_library_outlined,
                        tooltip:
                            '${AppStrings.replace} (${AppStrings.gallery})',
                        onTap: () => _pick(context, ref, false),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _OverlayButton(
                        icon: Icons.delete_outline,
                        tooltip: AppStrings.remove,
                        onTap: () => onChanged(null),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.xs,
              left: AppSpacing.md,
            ),
            child: Text(
              errorText!,
              style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
            ),
          ),
      ],
    );
  }
}

class _OverlayButton extends StatelessWidget {
  const _OverlayButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onTap,
      tooltip: tooltip,
      icon: Icon(icon),
    );
  }
}
