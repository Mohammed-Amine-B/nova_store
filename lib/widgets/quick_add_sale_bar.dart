import 'package:flutter/material.dart';
import '../data/database/database.dart';
import '../data/repositories/sales_repository.dart';

class QuickAddSaleBar extends StatefulWidget {
  final AppDatabase db;
  final DateTime date;
  final VoidCallback onAdded;

  const QuickAddSaleBar({
    super.key,
    required this.db,
    required this.date,
    required this.onAdded,
  });

  @override
  State<QuickAddSaleBar> createState() => _QuickAddSaleBarState();
}

class _QuickAddSaleBarState extends State<QuickAddSaleBar> {
  late final SalesRepository _repo = SalesRepository(widget.db);
  final _searchController = TextEditingController();
  final _layerLink = LayerLink();
  final _fieldKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  List<Product> _matches = [];

  void _showOverlay() {
    _removeOverlay();
    final renderBox = _fieldKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final width = renderBox.size.width;
    final height = renderBox.size.height;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, height + 4),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(6),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 260),
              child: ListView(
                shrinkWrap: true,
                children: _matches.map((p) {
                  final outOfStock = p.stockQuantity <= 0;
                  return ListTile(
                    dense: true,
                    title: Text(p.name),
                    subtitle: Text('${p.barcode ?? p.code} · ${p.stockQuantity} in stock'),
                    textColor: outOfStock ? Theme.of(context).colorScheme.error : null,
                    onTap: () => _pick(p),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  Future<void> _onSearchChanged(String query) async {
    final matches = await _repo.searchProducts(query);
    if (!mounted) return;
    setState(() => _matches = matches);
    if (matches.isNotEmpty) {
      _showOverlay();
    } else {
      _removeOverlay();
    }
  }

  Future<void> _pick(Product p) async {
    _removeOverlay();
    setState(() {
      _searchController.clear();
      _matches = [];
    });

    final quantityController = TextEditingController(text: '1');
    final priceController = TextEditingController(text: '${p.sellingPrice ?? 0}');
    String? error;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(p.name),
          content: SizedBox(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${p.stockQuantity} in stock',
                    style: TextStyle(
                      color: p.stockQuantity <= 0 ? Theme.of(context).colorScheme.error : null,
                    )),
                const SizedBox(height: 16),
                if (error != null) ...[
                  Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  const SizedBox(height: 8),
                ],
                Row(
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
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final quantity = int.tryParse(quantityController.text) ?? 0;
                final price = int.tryParse(priceController.text) ?? 0;
                if (quantity <= 0 || price <= 0) {
                  setDialogState(() => error = 'Enter a valid quantity and price');
                  return;
                }
                try {
                  await _repo.createSale(
                    date: widget.date,
                    lines: [SaleLineInput(productId: p.id, quantity: quantity, unitPrice: price)],
                  );
                  if (context.mounted) Navigator.pop(context, true);
                } catch (e) {
                  setDialogState(() => error = e.toString());
                }
              },
              child: const Text('Add Sale'),
            ),
          ],
        ),
      ),
    );

    if (confirmed == true) widget.onAdded();
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quick Add Product',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text('Search by name, code, or barcode, then pick to add a sale',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                ],
              ),
            ),
            Divider(height: 1, color: theme.dividerColor),
            Padding(
              padding: const EdgeInsets.all(16),
              child: CompositedTransformTarget(
                link: _layerLink,
                child: TextField(
                  key: _fieldKey,
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Search Product',
                    prefixIcon: Icon(Icons.search, size: 18),
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: _onSearchChanged,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}