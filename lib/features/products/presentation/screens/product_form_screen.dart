import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_app_bar.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../providers/products_providers.dart';
import '../widgets/product_form.dart';

/// Hosts [ProductForm] for both adding ([productId] null) and editing.
class ProductFormScreen extends ConsumerWidget {
  const ProductFormScreen({super.key, this.productId});

  final String? productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = productId;
    final title = id == null ? AppStrings.addProduct : AppStrings.editProduct;

    Widget body;
    if (id == null) {
      body = ProductForm(onSaved: (_) => context.pop());
    } else {
      body = ref
          .watch(productDetailProvider(id))
          .when(
            loading: () => const AppLoader(),
            error: (e, _) => AppErrorWidget(error: e),
            data: (product) => product == null
                ? const AppEmptyState(
                    icon: Icons.search_off,
                    title: AppStrings.productNotFound,
                    message: '',
                  )
                : ProductForm(
                    key: ValueKey(product.id),
                    initial: product,
                    onSaved: (_) => context.pop(),
                  ),
          );
    }

    return Scaffold(
      appBar: AppAppBar(title: title),
      body: ResponsiveCenter(child: body),
    );
  }
}
