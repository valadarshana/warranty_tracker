import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/app_app_bar.dart';
import '../../../../core/widgets/responsive_center.dart';
import '../../../products/domain/entities/product_query.dart';
import '../../../products/presentation/widgets/month_year_picker.dart';
import '../../../products/presentation/widgets/product_list.dart';

/// Upcoming and expired warranties, plus a month/year browser. Reuses
/// [ProductList] with preset queries.
class WarrantyScreen extends StatelessWidget {
  const WarrantyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppAppBar(
          title: AppStrings.warranty,
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: AppStrings.expiringSoon),
              Tab(text: AppStrings.expiringThisMonth),
              Tab(text: AppStrings.expired),
              Tab(text: 'By month'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ProductList(
              query: ProductQuery(
                status: StatusFilter.expiringSoon,
                sort: ProductSort.expiryDate,
              ),
              emptyIcon: Icons.check_circle_outline,
              emptyTitle: 'Nothing expiring soon',
              emptyMessage: 'No warranties expire in the next 30 days.',
            ),
            ProductList(
              query: ProductQuery(
                status: StatusFilter.expiringThisMonth,
                sort: ProductSort.expiryDate,
              ),
              emptyIcon: Icons.event_available_outlined,
              emptyTitle: 'Nothing expires this month',
              emptyMessage:
                  'No active warranties end before the month is over.',
            ),
            ProductList(
              query: ProductQuery(
                status: StatusFilter.expired,
                sort: ProductSort.expiryDate,
              ),
              emptyIcon: Icons.verified_outlined,
              emptyTitle: 'No expired warranties',
              emptyMessage: 'All your products are still covered.',
            ),
            _ByMonthTab(),
          ],
        ),
      ),
    );
  }
}

class _ByMonthTab extends StatefulWidget {
  const _ByMonthTab();

  @override
  State<_ByMonthTab> createState() => _ByMonthTabState();
}

class _ByMonthTabState extends State<_ByMonthTab>
    with AutomaticKeepAliveClientMixin {
  MonthYear? _month = MonthYear(
    year: DateTime.now().year,
    month: DateTime.now().month,
  );

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        ResponsiveCenter(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: MonthYearPicker(
              value: _month,
              onChanged: (m) => setState(() => _month = m),
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ProductList(
            query: ProductQuery(
              expiryMonth: _month,
              sort: ProductSort.expiryDate,
            ),
            emptyIcon: Icons.event_busy_outlined,
            emptyTitle: _month == null ? null : 'No warranties end this month',
            emptyMessage: _month == null ? null : 'Pick another month or year.',
          ),
        ),
      ],
    );
  }
}
