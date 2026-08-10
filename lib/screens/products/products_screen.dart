import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/repositories/category_repository.dart';
import '../../data/repositories/product_status.dart';
import '../../widgets/page_header.dart';
import '../../widgets/panel.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/status_badge.dart';
import 'product_form_dialog.dart';
import 'product_detail_screen.dart';
import '../../widgets/category_chip.dart';

enum StockFilter { all, low, out }

class ProductsScreen extends StatefulWidget {
  final AppDatabase db;
  const ProductsScreen({super.key, required this.db});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final ProductRepository _repo = ProductRepository(widget.db);
  late final CategoryRepository _categoryRepo = CategoryRepository(widget.db);

  List<Product> _all = [];
  List<Category> _categories = [];
  int _stockValue = 0;
  bool _loading = true;

  final _searchController = TextEditingController();
  int? _categoryFilter;
  StockFilter _stockFilter = StockFilter.all;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final all = await _repo.getAllActive();
    final cats = await _categoryRepo.getAllWithCounts();
    final stockValue = await _repo.stockValueAtBuyPrice();
    if (!mounted) return;
    setState(() {
      _all = all;
      _categories = cats.map((c) => c.category).toList();
      _stockValue = stockValue;
      _loading = false;
    });
  }

  List<Product> get _filtered {
    final q = _searchController.text.trim().toLowerCase();
    return _all.where((p) {
      if (q.isNotEmpty) {
        final matches =
            p.name.toLowerCase().contains(q) ||
            p.code.toLowerCase().contains(q) ||
            (p.barcode ?? '').toLowerCase().contains(q);
        if (!matches) return false;
      }
      if (_categoryFilter != null && p.categoryId != _categoryFilter)
        return false;
      final status = statusOf(p);
      if (_stockFilter == StockFilter.low && status != ProductStatus.lowStock)
        return false;
      if (_stockFilter == StockFilter.out && status != ProductStatus.outOfStock)
        return false;
      return true;
    }).toList();
  }

  String _categoryName(int? id) => _categories
      .firstWhere(
        (c) => c.id == id,
        orElse: () => Category(id: -1, name: '—', createdAt: DateTime.now()),
      )
      .name;

  Future<void> _openAddDialog({Product? editing}) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => ProductFormDialog(
        repo: _repo,
        categories: _categories,
        editing: editing,
      ),
    );
    if (saved == true) _load();
  }

  Future<void> _confirmDelete(Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove product?'),
        content: Text(
          '"${product.name}" will be archived and hidden from the catalogue.',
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
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repo.archive(product.id);
      _load();
    }
  }

  Future<void> _openDetail(Product product) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>
            ProductDetailScreen(db: widget.db, productId: product.id),
      ),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    final rows = _filtered;
    final totalUnits = _all.fold<int>(0, (sum, p) => sum + p.stockQuantity);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: 'Products',
            subtitle: 'Your full shop catalogue',
            actions: FilledButton.icon(
              onPressed: () => _openAddDialog(),
              icon: const Icon(Icons.add),
              label: const Text('Add Product'),
            ),
          ),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 2.2,
            children: [
              StatCard(label: 'Total Products', value: '${_all.length}', icon: Icons.inventory_2_outlined, accentColor: const Color(0xFF0E7C7B)),
StatCard(label: 'Total Units In Stock', value: '$totalUnits', icon: Icons.widgets_outlined, accentColor: const Color(0xFFF2A93B)),
StatCard(label: 'Stock Value', value: '$_stockValue DA', hint: 'At buy price', icon: Icons.account_balance_wallet_outlined, accentColor: const Color(0xFF16A34A)),
            ],
          ),
          const SizedBox(height: 24),
          Panel(
            title: 'All Products',
            description: '${rows.length} of ${_all.length} shown',
            actions: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 220,
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      isDense: true,
                      prefixIcon: Icon(Icons.search, size: 18),
                      hintText: 'Search name, code, or barcode',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                SizedBox(
                  width: 180,
                  child: DropdownButtonFormField<int?>(
                    initialValue: _categoryFilter,
                    isDense: true,
                    isExpanded: true, // <-- add this, fixes the overflow
                    decoration: const InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All categories'),
                      ),
                      ..._categories.map(
                        (c) =>
                            DropdownMenuItem(value: c.id, child: Text(c.name)),
                      ),
                    ],
                    onChanged: (v) => setState(() => _categoryFilter = v),
                  ),
                ),
                SegmentedButton<StockFilter>(
                  segments: const [
                    ButtonSegment(value: StockFilter.all, label: Text('All')),
                    ButtonSegment(
                      value: StockFilter.low,
                      label: Text('Low Stock'),
                    ),
                    ButtonSegment(
                      value: StockFilter.out,
                      label: Text('Out of Stock'),
                    ),
                  ],
                  selected: {_stockFilter},
                  onSelectionChanged: (s) =>
                      setState(() => _stockFilter = s.first),
                ),
              ],
            ),
            
child: rows.isEmpty
    ? const Padding(
        padding: EdgeInsets.all(32),
        child: Text('No products match your filters.'),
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
                headingRowColor: WidgetStateProperty.all(
                  Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: 0.06),
                ),
                dataRowColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.hovered)) {
                    return Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.04);
                  }
                  return null;
                }),
                columnSpacing: 28,
                horizontalMargin: 20,
                dataRowMinHeight: 56,
                dataRowMaxHeight: 64,
                columns: const [
                  DataColumn(label: Text('Product Name')),
                  DataColumn(label: Text('Barcode')),
                  DataColumn(label: Text('Category')),
                  DataColumn(
                    label: Text('Selling Price'),
                    numeric: true,
                  ),
                  DataColumn(
                    label: Text('Current Stock'),
                    numeric: true,
                  ),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: rows.map((p) {
                  final status = statusOf(p);

                  final tone = switch (status) {
                    ProductStatus.inStock => BadgeTone.success,
                    ProductStatus.lowStock => BadgeTone.warning,
                    ProductStatus.outOfStock => BadgeTone.destructive,
                  };

                  final stockColor = switch (status) {
                    ProductStatus.inStock => const Color(0xFF16A34A),
                    ProductStatus.lowStock => const Color(0xFFF2994A),
                    ProductStatus.outOfStock => const Color(0xFFE4572E),
                  };

                  final avatarColor = colorForCategory(p.name);

                  return DataRow(
                    cells: [
                      DataCell(
                        InkWell(
                          onTap: () => _openDetail(p),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundColor:
                                    avatarColor.withValues(alpha: 0.15),
                                child: Text(
                                  p.name.isNotEmpty
                                      ? p.name[0].toUpperCase()
                                      : '?',
                                  style: TextStyle(
                                    color: avatarColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                p.name,
                                style: TextStyle(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      DataCell(
                        Text(p.barcode ?? '—'),
                      ),
                      DataCell(
                        CategoryChip(
                          name: _categoryName(p.categoryId),
                        ),
                      ),
                      DataCell(
                        Text(
                          p.sellingPrice != null
                              ? '${p.sellingPrice} DA'
                              : '—',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0E7C7B),
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          '${p.stockQuantity}',
                          style: TextStyle(
                            color: stockColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataCell(
                        StatusBadge(
                          label: statusLabel(status),
                          tone: tone,
                        ),
                      ),
                      DataCell(
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.visibility_outlined,
                                size: 18,
                              ),
                              color: const Color(0xFF0E7C7B),
                              onPressed: () => _openDetail(p),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.edit_outlined,
                                size: 18,
                              ),
                              color: const Color(0xFFF2A93B),
                              onPressed: () =>
                                  _openAddDialog(editing: p),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                size: 18,
                              ),
                              color: const Color(0xFFE4572E),
                              onPressed: () => _confirmDelete(p),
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
