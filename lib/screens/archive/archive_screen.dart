import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/sales_repository.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../widgets/page_header.dart';
import '../../widgets/panel.dart';
import 'sales_day_detail_screen.dart';

class ArchiveScreen extends StatefulWidget {
  final AppDatabase db;
  const ArchiveScreen({super.key, required this.db});

  @override
  State<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchiveScreenState extends State<ArchiveScreen> {
  late final SalesRepository _repo = SalesRepository(widget.db);
  late Future<List<({DateTime date, int revenue, int profit, int count})>>
  _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getArchiveDays();
  }

  void _reload() {
    setState(() => _future = _repo.getArchiveDays());
  }

  String _formatDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _openDay(DateTime date) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SalesDayDetailScreen(db: widget.db, date: date),
      ),
    );
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<
      List<({DateTime date, int revenue, int profit, int count})>
    >(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return const Center(child: CircularProgressIndicator());
        final days = snapshot.data!;
        final l10n = AppLocalizations.of(context)!;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageHeader(
                title: l10n.archiveTitle,
                subtitle: l10n.archiveSubtitle,
              ),
              Panel(
                title: l10n.salesHistoryPanel,
                description: l10n.daysRecorded(days.length),
                child: days.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(l10n.noArchivedDaysYet),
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
                                showCheckboxColumn: false,
                                columns: [
                                  DataColumn(label: Text(l10n.colDate)),
                                  DataColumn(
                                    label: Text(l10n.statRevenue),
                                    numeric: true,
                                  ),
                                  DataColumn(
                                    label: Text(l10n.statProfit),
                                    numeric: true,
                                  ),
                                  DataColumn(
                                    label: Text(l10n.colSalesCount),
                                    numeric: true,
                                  ),
                                  const DataColumn(label: Text('')),
                                ],
                                rows: days.map((d) {
                                  return DataRow(
                                    onSelectChanged: (_) => _openDay(d.date),
                                    cells: [
                                      DataCell(Text(_formatDate(d.date))),
                                      DataCell(Text('${d.revenue} DA')),
                                      DataCell(
                                        Text(
                                          '${d.profit} DA',
                                          style: const TextStyle(
                                            color: Colors.green,
                                          ),
                                        ),
                                      ),
                                      DataCell(Text('${d.count}')),
                                      DataCell(
                                        TextButton.icon(
                                          onPressed: () => _openDay(d.date),
                                          icon: const Icon(
                                            Icons.chevron_right,
                                            size: 16,
                                          ),
                                          label: Text(l10n.openAction),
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
      },
    );
  }
}
