import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/repositories/category_repository.dart';
import '../../data/repositories/product_status.dart';
import '../../widgets/panel.dart';
import '../../widgets/status_badge.dart';

class ProductDetailScreen extends StatefulWidget {
  final AppDatabase db;
  final int productId;
  const ProductDetailScreen({
    super.key,
    required this.db,
    required this.productId,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final ProductRepository _repo = ProductRepository(widget.db);
  late final CategoryRepository _categoryRepo = CategoryRepository(widget.db);

  Product? _product;
  List<ProductBatche> _batches = [];
  String _categoryName = '—';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final product = await _repo.getById(widget.productId);
    final batches = await _repo.getBatches(widget.productId);
    String categoryName = '—';
    if (product?.categoryId != null) {
      final categories = await _categoryRepo.getAllWithCounts();
      categoryName = categories
          .firstWhere(
            (c) => c.category.id == product!.categoryId,
            orElse: () => CategoryWithCount(
              Category(id: -1, name: '—', createdAt: DateTime.now()),
              0,
            ),
          )
          .category
          .name;
    }
    if (!mounted) return;
    setState(() {
      _product = product;
      _batches = batches;
      _categoryName = categoryName;
      _loading = false;
    });
  }

  Future<void> _openAddStock() async {
    final added = await showDialog<bool>(
      context: context,
      builder: (context) => _AddStockDialog(repo: _repo, product: _product!),
    );
    if (added == true) _load();
  }

  void _openMovements() {
    showDialog(
      context: context,
      builder: (context) => _MovementsDialog(repo: _repo, product: _product!),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final product = _product;
    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Product Detail')),
        body: const Center(child: Text('This product no longer exists.')),
      );
    }

    final status = statusOf(product);
    final tone = switch (status) {
      ProductStatus.inStock => BadgeTone.success,
      ProductStatus.lowStock => BadgeTone.warning,
      ProductStatus.outOfStock => BadgeTone.destructive,
    };

    return Scaffold(
      appBar: AppBar(title: Text(product.name), leading: const BackButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '$_categoryName · Barcode ${product.barcode ?? "—"}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                StatusBadge(label: statusLabel(status), tone: tone),
              ],
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final narrow = constraints.maxWidth < 800;
                final left = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Panel(
                      title: 'Product Information',
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 32,
                              runSpacing: 16,
                              children: [
                                _InfoField('Category', _categoryName),
                                _InfoField('Barcode', product.barcode ?? '—'),
                                _InfoField(
                                  'Minimum Stock',
                                  '${product.minStock}',
                                ),
                                _InfoField('Batches', '${_batches.length}'),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                Expanded(
                                  child: _HighlightBox(
                                    'Current Stock',
                                    '${product.stockQuantity} units',
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _HighlightBox(
                                    'Selling Price',
                                    product.sellingPrice != null
                                        ? '${product.sellingPrice} DA'
                                        : 'Not set',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Panel(
                      title: 'Batches',
                      description: 'FIFO — oldest batch is sold first',
                      child: _batches.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(32),
                              child: Text(
                                'No inventory yet. Use "Add Stock" to record the first batch.',
                              ),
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
                                        DataColumn(label: Text('Batch')),
                                        DataColumn(
                                          label: Text('Buy Price'),
                                          numeric: true,
                                        ),
                                        DataColumn(
                                          label: Text('Remaining Quantity'),
                                          numeric: true,
                                        ),
                                        DataColumn(
                                          label: Text('Purchase Date'),
                                        ),
                                      ],
                                      rows: _batches.asMap().entries.map((
                                        entry,
                                      ) {
                                        final i = entry.key;
                                        final b = entry.value;
                                        return DataRow(
                                          cells: [
                                            DataCell(
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text('Batch #${i + 1}'),
                                                  if (i == 0) ...[
                                                    const SizedBox(width: 8),
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 6,
                                                            vertical: 2,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                            .colorScheme
                                                            .primary
                                                            .withValues(
                                                              alpha: 0.1,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              4,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        'NEXT OUT',
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .labelSmall
                                                            ?.copyWith(
                                                              color:
                                                                  Theme.of(
                                                                        context,
                                                                      )
                                                                      .colorScheme
                                                                      .primary,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                            DataCell(Text('${b.buyPrice} DA')),
                                            DataCell(Text('${b.quantity}')),
                                            DataCell(
                                              Text(
                                                '${b.purchaseDate.year}-${b.purchaseDate.month.toString().padLeft(2, '0')}-${b.purchaseDate.day.toString().padLeft(2, '0')}',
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
                );

                final right = Panel(
                  title: 'Quick Actions',
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _openAddStock,
                            icon: const Icon(Icons.add_box_outlined),
                            label: const Text('Add Stock'),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _openMovements,
                            icon: const Icon(Icons.history),
                            label: const Text('View Stock Movements'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );

                if (narrow) {
                  return Column(
                    children: [left, const SizedBox(height: 20), right],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: left),
                    const SizedBox(width: 20),
                    SizedBox(width: 320, child: right),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoField extends StatelessWidget {
  final String label;
  final String value;
  const _InfoField(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _HighlightBox extends StatelessWidget {
  final String label;
  final String value;
  const _HighlightBox(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddStockDialog extends StatefulWidget {
  final ProductRepository repo;
  final Product product;
  const _AddStockDialog({required this.repo, required this.product});

  @override
  State<_AddStockDialog> createState() => _AddStockDialogState();
}

class _AddStockDialogState extends State<_AddStockDialog> {
  final _quantityController = TextEditingController();
  final _buyPriceController = TextEditingController();
  late final _sellingPriceController = TextEditingController(
    text: widget.product.sellingPrice?.toString() ?? '',
  );
  DateTime _purchaseDate = DateTime.now();
  bool _saving = false;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _purchaseDate = picked);
  }

  Future<void> _save() async {
    final quantity = int.tryParse(_quantityController.text) ?? 0;
    final buyPrice = int.tryParse(_buyPriceController.text) ?? 0;
    final sellingPrice = int.tryParse(_sellingPriceController.text) ?? 0;
    if (quantity <= 0 || buyPrice <= 0 || sellingPrice <= 0) return;

    setState(() => _saving = true);
    await widget.repo.addStock(
      productId: widget.product.id,
      quantity: quantity,
      buyPrice: buyPrice,
      purchaseDate: _purchaseDate,
      sellingPrice: sellingPrice,
    );
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF16A34A).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.add_box_outlined, color: Color(0xFF16A34A), size: 22),
          ),
          const SizedBox(height: 14),
          Text('Add Stock', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    decoration: const InputDecoration(labelText: 'Quantity', border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _buyPriceController,
                    decoration: const InputDecoration(labelText: 'Buy Price', border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _sellingPriceController,
              decoration: const InputDecoration(labelText: 'Selling Price', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Purchase Date', border: OutlineInputBorder()),
                child: Text(
                    '${_purchaseDate.year}-${_purchaseDate.month.toString().padLeft(2, '0')}-${_purchaseDate.day.toString().padLeft(2, '0')}'),
              ),
            ),
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
          onPressed: _saving ? null : _save,
          child: const Text('Add Stock'),
        ),
      ],
    );
  }
}

class _MovementsDialog extends StatelessWidget {
  final ProductRepository repo;
  final Product product;
  const _MovementsDialog({required this.repo, required this.product});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Stock Movements'),
      content: SizedBox(
        width: 480,
        height: 400,
        child: FutureBuilder<List<StockMovement>>(
          future: repo.getMovements(product.id),
          builder: (context, snapshot) {
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final movements = snapshot.data!;
            if (movements.isEmpty)
              return const Center(child: Text('No movements recorded.'));
            return ListView.separated(
              itemCount: movements.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final m = movements[i];
                final isOut = m.direction == 'out';
                return ListTile(
                  leading: Icon(
                    isOut ? Icons.arrow_downward : Icons.arrow_upward,
                    color: isOut
                        ? Theme.of(context).colorScheme.error
                        : Colors.green,
                  ),
                  title: Text(m.note ?? m.type),
                  subtitle: Text(
                    '${m.createdAt.year}-${m.createdAt.month.toString().padLeft(2, '0')}-${m.createdAt.day.toString().padLeft(2, '0')}',
                  ),
                  trailing: Text(isOut ? '-${m.quantity}' : '+${m.quantity}'),
                );
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
