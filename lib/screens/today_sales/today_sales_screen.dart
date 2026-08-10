import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../widgets/page_header.dart';
import '../../widgets/sales_day_view.dart';
import '../../widgets/quick_add_sale_bar.dart';

class TodaySalesScreen extends StatefulWidget {
  final AppDatabase db;
  const TodaySalesScreen({super.key, required this.db});

  @override
  State<TodaySalesScreen> createState() => _TodaySalesScreenState();
}

class _TodaySalesScreenState extends State<TodaySalesScreen> {
  final _viewKey = GlobalKey<SalesDayViewState>();
  late final DateTime _today = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeader(title: 'Today Sales', subtitle: 'Live sales for today'),
          QuickAddSaleBar(
            db: widget.db,
            date: _today,
            onAdded: () => _viewKey.currentState?.reload(),
          ),
          SalesDayView(
            key: _viewKey,
            db: widget.db,
            date: _today,
            title: '',
            panelTitle: 'Sales Today',
          ),
        ],
      ),
    );
  }
}