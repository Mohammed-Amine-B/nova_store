import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/product_repository.dart';

class ProductFormDialog extends StatefulWidget {
  final ProductRepository repo;
  final List<Category> categories;
  final Product? editing;

  const ProductFormDialog({
    super.key,
    required this.repo,
    required this.categories,
    this.editing,
  });

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  late final _nameController = TextEditingController(text: widget.editing?.name ?? '');
  late final _codeController = TextEditingController(text: widget.editing?.code ?? '');
  late final _barcodeController = TextEditingController(text: widget.editing?.barcode ?? '');
  late final _minStockController =
      TextEditingController(text: '${widget.editing?.minStock ?? 5}');
  int? _categoryId;
  bool _codeManuallyEdited = false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.editing?.categoryId;
    _codeManuallyEdited = widget.editing != null; // don't auto-overwrite code when editing
  }

  Future<void> _onNameChanged(String name) async {
    if (_codeManuallyEdited || name.trim().isEmpty) return;
    final suggested = await widget.repo.suggestCode(name);
    if (mounted && !_codeManuallyEdited) {
      _codeController.text = suggested;
    }
  }

  Future<void> _save() async {
    if (_nameController.text.trim().isEmpty || _codeController.text.trim().isEmpty) return;
    final minStock = int.tryParse(_minStockController.text) ?? 0;
    if (widget.editing == null) {
      await widget.repo.add(
        name: _nameController.text,
        code: _codeController.text,
        categoryId: _categoryId,
        barcode: _barcodeController.text.isEmpty ? null : _barcodeController.text,
        minStock: minStock,
      );
    } else {
      await widget.repo.update(
        id: widget.editing!.id,
        name: _nameController.text,
        code: _codeController.text,
        categoryId: _categoryId,
        barcode: _barcodeController.text.isEmpty ? null : _barcodeController.text,
        minStock: minStock,
      );
    }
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
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.inventory_2_outlined, color: Theme.of(context).colorScheme.primary, size: 22),
          ),
          const SizedBox(height: 14),
          Text(widget.editing == null ? 'Add Product' : 'Edit Product',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
              onChanged: _onNameChanged,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _codeController,
                    decoration: const InputDecoration(labelText: 'Code', border: OutlineInputBorder()),
                    onChanged: (_) => _codeManuallyEdited = true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _barcodeController,
                    decoration: const InputDecoration(labelText: 'Barcode (optional)', border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<int?>(
              initialValue: _categoryId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Category (optional)', border: OutlineInputBorder()),
              items: [
                const DropdownMenuItem(value: null, child: Text('None')),
                ...widget.categories.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))),
              ],
              onChanged: (v) => setState(() => _categoryId = v),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _minStockController,
              decoration: const InputDecoration(labelText: 'Low stock threshold', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}