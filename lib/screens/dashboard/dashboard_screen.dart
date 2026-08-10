import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../../widgets/page_header.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/panel.dart';

class DashboardScreen extends StatefulWidget {
  final AppDatabase db;
  const DashboardScreen({super.key, required this.db});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final DashboardRepository _repo = DashboardRepository(widget.db);
  late Future<DashboardSummary> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getSummary();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DashboardSummary>(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeader(title: 'Dashboard', subtitle: 'Store overview'),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.6,
                children: [
                  StatCard(label: 'Products', value: '${data.productCount}', icon: Icons.inventory_2_outlined, accentColor: const Color(0xFF0E7C7B)),
StatCard(label: 'Categories', value: '${data.categoryCount}', icon: Icons.category_outlined, accentColor: const Color(0xFFF2A93B)),
StatCard(label: "Today's Sales", value: '${data.todaySalesTotal} DA', hint: '${data.todaySalesCount} sales', icon: Icons.point_of_sale_outlined, accentColor: const Color(0xFF16A34A)),
StatCard(label: 'Low Stock', value: '${data.lowStockProducts.length}', icon: Icons.warning_amber_outlined, accentColor: const Color(0xFFE4572E)),
                ],
              ),
              const SizedBox(height: 24),
              Panel(
                title: 'Low Stock Products',
                description: '${data.lowStockProducts.length} products need restocking',
                child: Column(
                  children: data.lowStockProducts.isEmpty
                      ? [const Padding(padding: EdgeInsets.all(24), child: Text('No low stock products'))]
                      : data.lowStockProducts.map((p) => ListTile(
                            title: Text(p.name),
                            trailing: Text('${p.stockQuantity} left'),
                          )).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}