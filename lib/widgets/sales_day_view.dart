import 'package:flutter/material.dart';
import '../data/database/database.dart';
import '../data/repositories/sales_repository.dart';
import 'confirm_dialog.dart';
import 'stat_card.dart';
import 'panel.dart';
import 'metrics_summary_card.dart';

class SalesDayView extends StatefulWidget {
  final AppDatabase db;
  final DateTime date;
  final String title;
  final String panelTitle;
  final Widget? actions;
  final Widget? topContent;
  final bool compact; // opt-in polished styling; false preserves original look
  final bool showTotalFooter;
  final bool dividedMetrics; // renders one divided metrics card instead of 3 grid StatCards


  const SalesDayView({
    super.key,
    required this.db,
    required this.date,
    required this.title,
    required this.panelTitle,
    this.actions,
    this.topContent,
    this.compact = false,
    this.showTotalFooter = false,
    this.dividedMetrics = false,
  });

  @override
  State<SalesDayView> createState() => SalesDayViewState();
}

class SalesDayViewState extends State<SalesDayView> {
  late final SalesRepository _repo = SalesRepository(widget.db);
  List<Sale> _sales = [];
  Map<int, List<SaleItem>> _itemsBySale = {};
  Map<int, Product> _productCache = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() async {
    final sales = await _repo.getSalesForDate(widget.date);
    final itemsBySale = <int, List<SaleItem>>{};
    final productIds = <int>{};
    for (final s in sales) {
      final items = await _repo.getItemsForSale(s.id);
      itemsBySale[s.id] = items;
      productIds.addAll(items.map((i) => i.productId));
    }
    final productCache = <int, Product>{};
    for (final id in productIds) {
      productCache[id] = await _repo.getProduct(id);
    }
    if (!mounted) return;
    setState(() {
      _sales = sales;
      _itemsBySale = itemsBySale;
      _productCache = productCache;
      _loading = false;
    });
  }

  String _productName(int id) => _productCache[id]?.name ?? 'Deleted product';

  Future<void> _editItem(SaleItem item) async {
    final quantityController = TextEditingController(text: '${item.quantity}');
    final priceController = TextEditingController(text: '${item.unitPrice}');
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Sale'),
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: TextField(
                controller: quantityController,
                decoration: const InputDecoration(labelText: 'Quantity'),
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Selling Price'),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save Changes')),
        ],
      ),
    );
    if (saved != true) return;
    try {
      await _repo.updateSaleItem(
        saleItemId: item.id,
        newQuantity: int.tryParse(quantityController.text) ?? item.quantity,
        newUnitPrice: int.tryParse(priceController.text) ?? item.unitPrice,
      );
      reload();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Future<void> _deleteSale(Sale sale) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Delete sale',
      message: 'This sale will be removed and its stock restored.',
      confirmLabel: 'Delete',
      tone: ConfirmTone.destructive,
      icon: Icons.delete_outline,
    );
    if (confirmed) {
      await _repo.deleteSale(sale.id);
      reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    final theme = Theme.of(context);
    final compact = widget.compact;

    final revenue = _sales.fold<int>(0, (sum, s) => sum + s.totalAmount);
    final profit = _sales.fold<int>(0, (sum, s) => sum + s.totalProfit);
    final items = _itemsBySale.values.expand((i) => i).fold<int>(0, (sum, i) => sum + i.quantity);

    final rows = <(Sale, SaleItem)>[];
    for (final s in _sales) {
      for (final item in _itemsBySale[s.id] ?? []) {
        rows.add((s, item));
      }
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.topContent != null) widget.topContent!,
          if (widget.dividedMetrics)
            MetricsSummaryCard(items: [
              MetricItem(label: 'Revenue', value: '$revenue DA', hint: '(${_sales.length} sales)', valueColor: const Color(0xFF0E7C7B)),
              MetricItem(label: 'Profit', value: '$profit DA', hint: 'FIFO', valueColor: const Color(0xFF16A34A)),
              MetricItem(label: 'Sold Items', value: '$items', hint: '(${_sales.length} sales)', valueColor: const Color(0xFFF2994A)),
            ])
          else
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: compact ? 12 : 16,
              crossAxisSpacing: compact ? 12 : 16,
              childAspectRatio: compact ? 3.3 : 2.4,
              children: [
                StatCard(label: 'Revenue', value: '$revenue DA', icon: Icons.account_balance_wallet_outlined, accentColor: const Color(0xFF0E7C7B), compact: compact),
                StatCard(label: 'Profit', value: '$profit DA', hint: 'FIFO batch cost', icon: Icons.trending_up, accentColor: const Color(0xFF16A34A), compact: compact),
                StatCard(label: 'Sold Items', value: '$items', hint: '${_sales.length} sales', icon: Icons.inventory_2_outlined, accentColor: const Color(0xFFF2A93B), compact: compact),
              ],
            ),
          SizedBox(height: compact ? 16 : 20),
          Panel(
            title: widget.panelTitle,
            description: '${_sales.length} transactions',
            actions: widget.actions,
            child: rows.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('No sales recorded on this day.'),
                  )
                : Column(
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minWidth: constraints.maxWidth),
                              child: DataTable(
                                headingRowColor: compact
                                    ? WidgetStateProperty.all(theme.colorScheme.primary.withValues(alpha: 0.05))
                                    : null,
                                headingRowHeight: compact ? 40 : null,
                                dataRowMinHeight: compact ? 44 : null,
                                dataRowMaxHeight: compact ? 48 : null,
                                dataRowColor: compact
                                    ? WidgetStateProperty.resolveWith((states) {
                                        if (states.contains(WidgetState.hovered)) {
                                          return theme.colorScheme.primary.withValues(alpha: 0.03);
                                        }
                                        return null;
                                      })
                                    : null,
                                columns: const [
                                  DataColumn(label: Text('Product')),
                                  DataColumn(label: Text('Quantity'), numeric: true),
                                  DataColumn(label: Text('Unit Price'), numeric: true),
                                  DataColumn(label: Text('Total'), numeric: true),
                                  DataColumn(label: Text('Actions')),
                                ],
                                rows: rows.map((pair) {
                                  final sale = pair.$1;
                                  final item = pair.$2;
                                  return DataRow(cells: [
                                    DataCell(Text(_productName(item.productId),
                                        style: TextStyle(fontWeight: compact ? FontWeight.w600 : FontWeight.normal))),
                                    DataCell(Text('${item.quantity}',
                                        style: compact ? TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6)) : null)),
                                    DataCell(Text('${item.unitPrice} DA',
                                        style: compact ? TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6)) : null)),
                                    DataCell(Text('${item.quantity * item.unitPrice} DA',
                                        style: const TextStyle(fontWeight: FontWeight.w700))),
                                    DataCell(Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit_outlined, size: 18),
                                          onPressed: () => _editItem(item),
                                        ),
                                        IconButton(
                                          icon: Icon(Icons.delete_outline, size: 18,
                                              color: compact ? theme.colorScheme.error : null),
                                          onPressed: () => _deleteSale(sale),
                                        ),
                                      ],
                                    )),
                                  ]);
                                }).toList(),
                              ),
                            ),
                          );
                        },
                      ),
                      if (widget.showTotalFooter) ...[
                        Divider(height: 1, color: theme.dividerColor),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('Total', style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                              )),
                              const SizedBox(width: 12),
                              Text('$revenue DA', style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0E7C7B),
                              )),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}