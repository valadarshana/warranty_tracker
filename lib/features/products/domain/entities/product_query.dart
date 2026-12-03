import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_category.dart';

part 'product_query.freezed.dart';

/// Status filter options shown in the filter sheet.
enum StatusFilter {
  all('All'),
  active('Active'),
  expiringSoon('Expiring soon'),
  expiringThisMonth('Expiring this month'),
  expired('Expired');

  const StatusFilter(this.label);
  final String label;
}

/// Sort options for product lists.
enum ProductSort {
  recentlyAdded('Recently added'),
  oldestAdded('Oldest added'),
  nameAsc('Name A–Z'),
  nameDesc('Name Z–A'),
  purchaseDate('Purchase date (newest)'),
  expiryDate('Warranty expiry (earliest)');

  const ProductSort(this.label);
  final String label;
}

/// A calendar month in a specific year (filtering by month alone would mix
/// products from different years).
@freezed
abstract class MonthYear with _$MonthYear {
  const factory MonthYear({required int year, required int month}) = _MonthYear;
}

/// Inclusive range of calendar dates.
@freezed
abstract class DateRangeFilter with _$DateRangeFilter {
  const factory DateRangeFilter({
    required DateTime start,
    required DateTime end,
  }) = _DateRangeFilter;
}

/// Everything that narrows or orders a product list. Search and all filters
/// are combined with AND, and the whole query is executed in the database.
@freezed
abstract class ProductQuery with _$ProductQuery {
  const ProductQuery._();

  const factory ProductQuery({
    @Default('') String search,
    @Default(StatusFilter.all) StatusFilter status,
    MonthYear? expiryMonth,
    DateRangeFilter? expiryRange,
    ProductCategory? category,
    @Default(ProductSort.recentlyAdded) ProductSort sort,
    int? limit,
  }) = _ProductQuery;

  /// Number of active filters, excluding search, sort and limit.
  int get activeFilterCount => [
    status != StatusFilter.all,
    expiryMonth != null,
    expiryRange != null,
    category != null,
  ].where((active) => active).length;

  bool get hasSearchOrFilters =>
      search.trim().isNotEmpty || activeFilterCount > 0;
}
