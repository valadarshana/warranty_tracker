import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../products/domain/entities/product_query.dart';
import '../../../products/presentation/providers/products_providers.dart';
import '../../domain/dashboard_stats.dart';

part 'dashboard_provider.g.dart';

/// Reactive dashboard statistics: recomputed whenever products change or the
/// date rolls over.
@riverpod
Future<DashboardStats> dashboard(Ref ref) async {
  final calc = ref.watch(warrantyCalculatorProvider);
  final products = await ref.watch(
    productsProvider(const ProductQuery()).future,
  );
  return DashboardStats.from(
    products,
    calc,
    upcomingLimit: AppConstants.upcomingProductsLimit,
    recentLimit: AppConstants.recentProductsLimit,
  );
}
