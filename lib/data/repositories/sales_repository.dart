import 'package:drift/drift.dart';
import '../database/database.dart';

class SaleLineInput {
  final int productId;
  final int quantity;
  final int unitPrice;
  SaleLineInput({required this.productId, required this.quantity, required this.unitPrice});
}

class InsufficientStockException implements Exception {
  final String productName;
  final int requested;
  final int available;
  InsufficientStockException(this.productName, this.requested, this.available);

  @override
  String toString() =>
      'Not enough stock for $productName: requested $requested, only $available available';
}

class SalesRepository {
  final AppDatabase db;
  SalesRepository(this.db);

  Future<List<Sale>> getSalesForDate(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (db.select(db.sales)
          ..where((s) => s.date.isBiggerOrEqualValue(start) & s.date.isSmallerThanValue(end))
          ..orderBy([(s) => OrderingTerm.desc(s.createdAt)]))
        .get();
  }

  Future<List<SaleItem>> getItemsForSale(int saleId) async {
    return (db.select(db.saleItems)..where((i) => i.saleId.equals(saleId))).get();
  }

  /// Pre-validates that every line has enough stock, throwing InsufficientStockException
  /// on the first line that doesn't. Called before starting the write transaction.
  Future<void> _validateStock(List<SaleLineInput> lines) async {
    for (final line in lines) {
      final product = await (db.select(db.products)..where((p) => p.id.equals(line.productId))).getSingle();
      if (product.stockQuantity < line.quantity) {
        throw InsufficientStockException(product.name, line.quantity, product.stockQuantity);
      }
    }
  }

  /// Consumes `quantity` units from a product's batches, oldest first (FIFO).
  /// Returns the list of (batchId, quantityTaken, buyPrice) consumed, and the blended unit cost.
  Future<({List<(int, int, int)> consumed, int unitCost})> _consumeFifo(
    int productId,
    int quantity,
  ) async {
    final batches = await (db.select(db.productBatches)
          ..where((b) => b.productId.equals(productId) & b.quantity.isBiggerThanValue(0))
          ..orderBy([(b) => OrderingTerm.asc(b.createdAt)]))
        .get();

    var remaining = quantity;
    var totalCost = 0;
    final consumed = <(int, int, int)>[];

    for (final batch in batches) {
      if (remaining <= 0) break;
      final take = remaining < batch.quantity ? remaining : batch.quantity;
      consumed.add((batch.id, take, batch.buyPrice));
      totalCost += take * batch.buyPrice;
      remaining -= take;

      await (db.update(db.productBatches)..where((b) => b.id.equals(batch.id)))
          .write(ProductBatchesCompanion(quantity: Value(batch.quantity - take)));
    }

    final unitCost = quantity > 0 ? (totalCost / quantity).round() : 0;
    return (consumed: consumed, unitCost: unitCost);
  }

  /// Creates a sale with one or more lines, atomically. Validates stock for ALL
  /// lines before touching anything, so a bad line never partially applies.
  Future<int> createSale({
    required DateTime date,
    required List<SaleLineInput> lines,
  }) async {
    await _validateStock(lines);

    return db.transaction(() async {
      var totalAmount = 0;
      var totalProfit = 0;

      final saleId = await db.into(db.sales).insert(SalesCompanion.insert(date: date));

      for (final line in lines) {
        final result = await _consumeFifo(line.productId, line.quantity);

        final saleItemId = await db.into(db.saleItems).insert(SaleItemsCompanion.insert(
              saleId: saleId,
              productId: line.productId,
              quantity: line.quantity,
              unitPrice: line.unitPrice,
              unitCost: result.unitCost,
            ));

        for (final (batchId, qty, buyPrice) in result.consumed) {
          await db.into(db.saleItemBatches).insert(SaleItemBatchesCompanion.insert(
                saleItemId: saleItemId,
                batchId: batchId,
                quantity: qty,
                buyPrice: buyPrice,
              ));
        }

        final product = await (db.select(db.products)..where((p) => p.id.equals(line.productId))).getSingle();
        await (db.update(db.products)..where((p) => p.id.equals(line.productId))).write(
          ProductsCompanion(stockQuantity: Value(product.stockQuantity - line.quantity)),
        );

        await db.into(db.stockMovements).insert(StockMovementsCompanion.insert(
              productId: line.productId,
              direction: 'out',
              type: 'sale',
              quantity: line.quantity,
              note: Value('Sold ${line.quantity} units'),
            ));

        totalAmount += line.quantity * line.unitPrice;
        totalProfit += line.quantity * (line.unitPrice - result.unitCost);
      }

      await (db.update(db.sales)..where((s) => s.id.equals(saleId))).write(
        SalesCompanion(totalAmount: Value(totalAmount), totalProfit: Value(totalProfit)),
      );

      return saleId;
    });
  }

  /// Edits a sale line: reverts its old stock consumption, then reapplies with
  /// the new quantity/price. Only quantity and unitPrice are editable.
  Future<void> updateSaleItem({
    required int saleItemId,
    required int newQuantity,
    required int newUnitPrice,
  }) async {
    final item = await (db.select(db.saleItems)..where((i) => i.id.equals(saleItemId))).getSingle();

    // Pre-validate the new quantity will fit, accounting for what we're about to give back.
    final oldBatches = await (db.select(db.saleItemBatches)..where((b) => b.saleItemId.equals(saleItemId))).get();
    final product = await (db.select(db.products)..where((p) => p.id.equals(item.productId))).getSingle();
    final hypotheticalAvailable = product.stockQuantity + item.quantity; // as if reverted
    if (hypotheticalAvailable < newQuantity) {
      throw InsufficientStockException(product.name, newQuantity, hypotheticalAvailable);
    }

    await db.transaction(() async {
      // Revert: give quantity back to each batch it came from.
      for (final b in oldBatches) {
        final batch = await (db.select(db.productBatches)..where((pb) => pb.id.equals(b.batchId))).getSingle();
        await (db.update(db.productBatches)..where((pb) => pb.id.equals(b.batchId)))
            .write(ProductBatchesCompanion(quantity: Value(batch.quantity + b.quantity)));
      }
      await (db.delete(db.saleItemBatches)..where((b) => b.saleItemId.equals(saleItemId))).go();
      await (db.update(db.products)..where((p) => p.id.equals(item.productId))).write(
        ProductsCompanion(stockQuantity: Value(product.stockQuantity + item.quantity)),
      );

      // Reapply with new quantity/price.
      final result = await _consumeFifo(item.productId, newQuantity);
      for (final (batchId, qty, buyPrice) in result.consumed) {
        await db.into(db.saleItemBatches).insert(SaleItemBatchesCompanion.insert(
              saleItemId: saleItemId,
              batchId: batchId,
              quantity: qty,
              buyPrice: buyPrice,
            ));
      }

      final refreshedProduct = await (db.select(db.products)..where((p) => p.id.equals(item.productId))).getSingle();
      await (db.update(db.products)..where((p) => p.id.equals(item.productId))).write(
        ProductsCompanion(stockQuantity: Value(refreshedProduct.stockQuantity - newQuantity)),
      );

      await (db.update(db.saleItems)..where((i) => i.id.equals(saleItemId))).write(
        SaleItemsCompanion(
          quantity: Value(newQuantity),
          unitPrice: Value(newUnitPrice),
          unitCost: Value(result.unitCost),
        ),
      );

      await db.into(db.stockMovements).insert(StockMovementsCompanion.insert(
            productId: item.productId,
            direction: 'out',
            type: 'sale',
            quantity: newQuantity,
            note: Value('Sale edited: now $newQuantity units @ $newUnitPrice DA'),
          ));

      // Recompute sale totals from all items.
      await _recomputeSaleTotals(item.saleId);
    });
  }

  /// Deletes a sale entirely: restores stock, logs sale_delete movements, hard-deletes rows.
  Future<void> deleteSale(int saleId) async {
    await db.transaction(() async {
      final items = await (db.select(db.saleItems)..where((i) => i.saleId.equals(saleId))).get();

      for (final item in items) {
        final batches = await (db.select(db.saleItemBatches)..where((b) => b.saleItemId.equals(item.id))).get();
        for (final b in batches) {
          final batch = await (db.select(db.productBatches)..where((pb) => pb.id.equals(b.batchId))).getSingle();
          await (db.update(db.productBatches)..where((pb) => pb.id.equals(b.batchId)))
              .write(ProductBatchesCompanion(quantity: Value(batch.quantity + b.quantity)));
        }
        final product = await (db.select(db.products)..where((p) => p.id.equals(item.productId))).getSingle();
        await (db.update(db.products)..where((p) => p.id.equals(item.productId))).write(
          ProductsCompanion(stockQuantity: Value(product.stockQuantity + item.quantity)),
        );
        await db.into(db.stockMovements).insert(StockMovementsCompanion.insert(
              productId: item.productId,
              direction: 'in',
              type: 'sale_delete',
              quantity: item.quantity,
              note: Value('Sale deleted — ${item.quantity} units restored'),
            ));
      }

      await (db.delete(db.saleItemBatches)
            ..where((b) => b.saleItemId.isInQuery(
                db.selectOnly(db.saleItems)..addColumns([db.saleItems.id])
                  ..where(db.saleItems.saleId.equals(saleId)))))
          .go();
      await (db.delete(db.saleItems)..where((i) => i.saleId.equals(saleId))).go();
      await (db.delete(db.sales)..where((s) => s.id.equals(saleId))).go();
    });
  }

  Future<void> _recomputeSaleTotals(int saleId) async {
    final items = await (db.select(db.saleItems)..where((i) => i.saleId.equals(saleId))).get();
    final totalAmount = items.fold<int>(0, (sum, i) => sum + i.quantity * i.unitPrice);
    final totalProfit = items.fold<int>(0, (sum, i) => sum + i.quantity * (i.unitPrice - i.unitCost));
    await (db.update(db.sales)..where((s) => s.id.equals(saleId))).write(
      SalesCompanion(totalAmount: Value(totalAmount), totalProfit: Value(totalProfit)),
    );
  }

  Future<Product> getProduct(int productId) async {
    return (db.select(db.products)..where((p) => p.id.equals(productId))).getSingle();
  }

  Future<List<Product>> searchProducts(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return [];
    return (db.select(db.products)
          ..where((p) =>
              p.isArchived.equals(false) &
              (p.name.lower().like('%$q%') |
                  p.code.lower().like('%$q%') |
                  p.barcode.lower().like('%$q%')))
          ..limit(6))
        .get();
  }

  /// Groups all past sales by day (excluding today), newest first.
  Future<List<({DateTime date, int revenue, int profit, int count})>> getArchiveDays() async {
    final allSales = await db.select(db.sales).get();
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    final map = <DateTime, (int, int, int)>{}; // dayKey -> (revenue, profit, count)
    for (final s in allSales) {
      final dayKey = DateTime(s.date.year, s.date.month, s.date.day);
      if (dayKey == todayStart) continue;
      final existing = map[dayKey] ?? (0, 0, 0);
      map[dayKey] = (existing.$1 + s.totalAmount, existing.$2 + s.totalProfit, existing.$3 + 1);
    }

    final result = map.entries
        .map((e) => (date: e.key, revenue: e.value.$1, profit: e.value.$2, count: e.value.$3))
        .toList();
    result.sort((a, b) => b.date.compareTo(a.date)); // newest first
    return result;
  }
}