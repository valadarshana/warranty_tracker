import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/app_dimensions.dart';

/// Small bill thumbnail. Falls back to the full image, then to an icon.
class ProductThumbnail extends ConsumerWidget {
  const ProductThumbnail({
    super.key,
    required this.billImagePath,
    this.size = AppSizes.thumbnail,
    this.fallbackIcon = Icons.receipt_long_outlined,
  });

  final String billImagePath;
  final double size;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = ref.watch(imageServiceProvider);
    final scheme = Theme.of(context).colorScheme;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final placeholder = Container(
      color: scheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: scheme.onSurfaceVariant),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: SizedBox.square(
        dimension: size,
        child: Image.file(
          File(images.resolveThumbnail(billImagePath)),
          fit: BoxFit.cover,
          cacheWidth: (size * dpr).round(),
          errorBuilder: (_, _, _) => Image.file(
            File(images.resolve(billImagePath)),
            fit: BoxFit.cover,
            cacheWidth: (size * dpr).round(),
            errorBuilder: (_, _, _) => placeholder,
          ),
        ),
      ),
    );
  }
}
