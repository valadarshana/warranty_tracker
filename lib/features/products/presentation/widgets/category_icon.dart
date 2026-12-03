import 'package:flutter/material.dart';

import '../../domain/entities/product_category.dart';

/// UI icon for each category (kept out of the domain enum so the domain has
/// no Flutter dependency).
extension ProductCategoryIcon on ProductCategory {
  IconData get icon => switch (this) {
    ProductCategory.electronics => Icons.devices_other_outlined,
    ProductCategory.mobile => Icons.smartphone_outlined,
    ProductCategory.computers => Icons.laptop_mac_outlined,
    ProductCategory.appliances => Icons.local_laundry_service_outlined,
    ProductCategory.kitchen => Icons.kitchen_outlined,
    ProductCategory.furniture => Icons.chair_outlined,
    ProductCategory.automobile => Icons.directions_car_outlined,
    ProductCategory.tools => Icons.handyman_outlined,
    ProductCategory.fashion => Icons.watch_outlined,
    ProductCategory.sports => Icons.sports_basketball_outlined,
    ProductCategory.other => Icons.category_outlined,
  };
}
