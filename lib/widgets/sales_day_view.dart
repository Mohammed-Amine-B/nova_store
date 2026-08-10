import 'package:flutter/material.dart';
import '../data/database/database.dart';
import '../data/repositories/sales_repository.dart';
import 'stat_card.dart';
import 'panel.dart';

class SalesDayView extends StatefulWidget {
  final AppDatabase db;
  final DateTime date;
  final String title;
  final String panelTitle;
  final Widget? actions;
  final Widget? topContent; // e.g. Quick Add bar, only used by Today Sales

  const SalesDayView({
    super.key,
    required this.db,
    required this.date,
    required this.title,
    required this.panelTitle,
    this.actions,
    this.topContent,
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
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save Changes'),
          ),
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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Future<void> _deleteSale(Sale sale) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete sale'),
        content: const Text(
          'This sale will be removed and its stock restored.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repo.deleteSale(sale.id);
      reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    final revenue = _sales.fold<int>(0, (sum, s) => sum + s.totalAmount);
    final profit = _sales.fold<int>(0, (sum, s) => sum + s.totalProfit);
    final items = _itemsBySale.values
        .expand((i) => i)
        .fold<int>(0, (sum, i) => sum + i.quantity);

    // Flatten sales -> one row per sale_item, matching the Lovable table (one row per line).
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
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 2.4,
            children: [
              StatCard(
                label: 'Revenue',
                value: '$revenue DA',
                icon: Icons.account_balance_wallet_outlined,
                accentColor: const Color(0xFF0E7C7B),
              ),
              StatCard(
                label: 'Profit',
                value: '$profit DA',
                hint: 'FIFO batch cost',
                icon: Icons.trending_up,
                accentColor: const Color(0xFF16A34A),
              ),
              StatCard(
                label: 'Sold Items',
                value: '$items',
                hint: '${_sales.length} sales',
                icon: Icons.inventory_2_outlined,
                accentColor: const Color(0xFFF2A93B),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Panel(
            title: widget.panelTitle,
            description: '${_sales.length} transactions',
            actions: widget.actions,
            child: rows.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('No sales recorded on this day.'),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: constraints.maxWidth,
                          ),
                          child: DataTable(
                            columns: const [
                              DataColumn(label: Text('Product')),
                              DataColumn(
                                label: Text('Quantity'),
                                numeric: true,
                              ),
                              DataColumn(
                                label: Text('Unit Price'),
                                numeric: true,
                              ),
                              DataColumn(label: Text('Total'), numeric: true),
                              DataColumn(label: Text('Actions')),
                            ],
                            rows: rows.map((pair) {
                              final sale = pair.$1;
                              final item = pair.$2;
                              return DataRow(
                                cells: [
                                  DataCell(Text(_productName(item.productId))),
                                  DataCell(Text('${item.quantity}')),
                                  DataCell(Text('${item.unitPrice} DA')),
                                  DataCell(
                                    Text(
                                      '${item.quantity * item.unitPrice} DA',
                                    ),
                                  ),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.edit_outlined,
                                            size: 18,
                                          ),
                                          onPressed: () => _editItem(item),
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete_outline,
                                            size: 18,
                                          ),
                                          onPressed: () => _deleteSale(sale),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
