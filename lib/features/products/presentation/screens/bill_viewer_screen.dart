import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/widgets/app_loader.dart';
import '../providers/products_providers.dart';

/// Full-screen bill photo with pinch-to-zoom (SRS: BillImageViewer).
class BillViewerScreen extends ConsumerWidget {
  const BillViewerScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = ref.watch(productDetailProvider(productId)).value;
    final images = ref.watch(imageServiceProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(product?.productName ?? ''),
        actions: [
          if (product != null)
            IconButton(
              tooltip: AppStrings.shareBill,
              icon: const Icon(Icons.share_outlined),
              onPressed: () => ref
                  .read(shareServiceProvider)
                  .shareBillImage(
                    images.resolve(product.billImagePath),
                    productName: product.productName,
                  ),
            ),
        ],
      ),
      body: product == null
          ? const AppLoader()
          : InteractiveViewer(
              minScale: 1,
              maxScale: 6,
              child: Center(
                child: Hero(
                  tag: 'bill_${product.id}',
                  child: Image.file(
                    File(images.resolve(product.billImagePath)),
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white54,
                      size: 64,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
