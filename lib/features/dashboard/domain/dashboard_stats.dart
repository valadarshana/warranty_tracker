import '../../products/domain/entities/product.dart';
import '../../products/domain/services/warranty_calculator.dart';

/// Dashboard numbers, derived from the product list and today's date.
class DashboardStats {
  const DashboardStats({
    required this.total,
    required this.active,
    required this.expiringSoon,
    required this.expiringThisMonth,
    required this.expired,
    required this.totalValue,
    required this.upcoming,
    required this.recent,
  });

  factory DashboardStats.from(
    List<Product> products,
    WarrantyCalculator calc, {
    int upcomingLimit = 5,
    int recentLimit = 5,
  }) {
    final upcoming = products.where(calc.isExpiringSoon).toList()
      ..sort((a, b) => a.warrantyExpiryDate.compareTo(b.warrantyExpiryDate));
    final recent = [...products]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return DashboardStats(
      total: products.length,
      active: products.where(calc.isActive).length,
      expiringSoon: upcoming.length,
      expiringThisMonth: products.where(calc.isExpiringThisMonth).length,
      expired: products.where(calc.isExpired).length,
      totalValue: products.fold(0, (sum, p) => sum + (p.purchasePrice ?? 0)),
      upcoming: upcoming.take(upcomingLimit).toList(),
      recent: recent.take(recentLimit).toList(),
    );
  }

  final int total;
  final int active;
  final int expiringSoon;
  final int expiringThisMonth;
  final int expired;
  final double totalValue;
  final List<Product> upcoming;
  final List<Product> recent;
}
