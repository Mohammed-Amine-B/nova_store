import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/category_repository.dart';
import '../../widgets/confirm_dialog.dart';
import '../../widgets/page_header.dart';
import '../../widgets/panel.dart';

class CategoriesScreen extends StatefulWidget {
  final AppDatabase db;
  const CategoriesScreen({super.key, required this.db});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late final CategoryRepository _repo = CategoryRepository(widget.db);
  late Future<List<CategoryWithCount>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getAllWithCounts(); // no setState needed on first load
  }

 void _reload() {
  setState(() {
    _future = _repo.getAllWithCounts();
  });
}

  Future<void> _showAddDialog({Category? editing}) async {
    final controller = TextEditingController(text: editing?.name ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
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
              child: Icon(Icons.category_outlined, color: Theme.of(context).colorScheme.primary, size: 22),
            ),
            const SizedBox(height: 14),
            Text(editing == null ? 'Add Category' : 'Edit Category',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
        content: SizedBox(
          width: 320,
          child: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Category Name', border: OutlineInputBorder()),
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result == null || result.trim().isEmpty) return;
    try {
      if (editing == null) {
        await _repo.add(result);
      } else {
        await _repo.update(editing.id, result);
      }
      _reload();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Future<void> _confirmDelete(Category category) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Delete category?',
      message: 'Delete "${category.name}"? This can\'t be undone.',
      confirmLabel: 'Delete',
      tone: ConfirmTone.destructive,
      icon: Icons.delete_outline,
    );
    if (confirmed) {
      try {
        await _repo.delete(category.id);
        _reload();
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CategoryWithCount>>(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final items = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'Categories',
              subtitle: '${items.length} categories',
              actions: FilledButton.icon(
                onPressed: () => _showAddDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Add Category'),
              ),
            ),
            Expanded(
              child: Panel(
                title: 'All Categories',
                child: items.isEmpty
                    ? const Padding(padding: EdgeInsets.all(32), child: Text('No categories yet'))
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, i) {
                          final item = items[i];
                          return ListTile(
                            title: Text(item.category.name),
                            subtitle: Text('${item.productCount} products'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, size: 20),
                                  onPressed: () => _showAddDialog(editing: item.category),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, size: 20),
                                  onPressed: () => _confirmDelete(item.category),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}