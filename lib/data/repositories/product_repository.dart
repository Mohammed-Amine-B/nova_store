import 'package:drift/drift.dart';
import '../database/database.dart';
import 'product_code_generator.dart';

class ProductRepository {
  final AppDatabase db;
  ProductRepository(this.db);

  /// Search across name, code, and barcode. Empty query returns all active products.
  Future<List<Product>> search(String query, {int? categoryId}) async {
    final q = query.trim().toLowerCase();
    final stmt = db.select(db.products)
      ..where((p) => p.isArchived.equals(false));
    if (categoryId != null) {
      stmt.where((p) => p.categoryId.equals(categoryId));
    }
    if (q.isNotEmpty) {
      stmt.where((p) =>
          p.name.lower().like('%$q%') |
          p.code.lower().like('%$q%') |
          p.barcode.lower().like('%$q%'));
    }
    return stmt.get();
  }

  /// Generates a unique code from the product name, appending -2, -3, ... on collision.
  Future<String> suggestCode(String name) async {
    final base = generateProductCode(name);
    var candidate = base;
    var suffix = 2;
    while (await _codeExists(candidate)) {
      candidate = '$base-$suffix';
      suffix++;
    }
    return candidate;
  }

  Future<bool> _codeExists(String code) async {
    final existing = await (db.select(db.products)
          ..where((p) => p.code.lower().equals(code.toLowerCase())))
        .getSingleOrNull();
    return existing != null;
  }

  Future<int> add({
    required String name,
    required String code,
    int? categoryId,
    String? barcode,
    required int minStock,
  }) async {
    return db.into(db.products).insert(ProductsCompanion.insert(
          name: name.trim(),
          code: code.trim(),
          categoryId: Value(categoryId),
          barcode: Value(barcode?.trim()),
          minStock: Value(minStock),
        ));
  }

  Future<void> update({
    required int id,
    required String name,
    required String code,
    int? categoryId,
    String? barcode,
    required int minStock,
  }) async {
    await (db.update(db.products)..where((p) => p.id.equals(id))).write(
      ProductsCompanion(
        name: Value(name.trim()),
        code: Value(code.trim()),
        categoryId: Value(categoryId),
        barcode: Value(barcode?.trim()),
        minStock: Value(minStock),
      ),
    );
  }

  /// Products are archived, never hard-deleted.
  Future<void> archive(int id) async {
    await (db.update(db.products)..where((p) => p.id.equals(id)))
        .write(const ProductsCompanion(isArchived: Value(true)));
  }

  Future<List<Product>> getAllActive() async {
    return (db.select(db.products)..where((p) => p.isArchived.equals(false))).get();
  }

  Future<int> stockValueAtBuyPrice() async {
    final rows = await (db.selectOnly(db.productBatches)
          ..addColumns([db.productBatches.buyPrice, db.productBatches.quantity]))
        .get();
    var total = 0;
    for (final row in rows) {
      final price = row.read(db.productBatches.buyPrice) ?? 0;
      final qty = row.read(db.productBatches.quantity) ?? 0;
      total += price * qty;
    }
    return total;
  }

  Future<Product?> getById(int id) async {
    return (db.select(db.products)..where((p) => p.id.equals(id))).getSingleOrNull();
  }

  /// Oldest first — matches FIFO consumption order.
  Future<List<ProductBatche>> getBatches(int productId) async {
    return (db.select(db.productBatches)
          ..where((b) => b.productId.equals(productId))
          ..orderBy([(b) => OrderingTerm.asc(b.createdAt)]))
        .get();
  }

  /// Most recent first — for the movements log view.
  Future<List<StockMovement>> getMovements(int productId) async {
    return (db.select(db.stockMovements)
          ..where((m) => m.productId.equals(productId))
          ..orderBy([(m) => OrderingTerm.desc(m.createdAt)]))
        .get();
  }

  /// Adds stock via FIFO batch rules, updates cached stock, logs the movement,
  /// and always updates the selling price (per Add Stock flow decision).
  Future<void> addStock({
    required int productId,
    required int quantity,
    required int buyPrice,
    required DateTime purchaseDate,
    required int sellingPrice,
  }) async {
    await db.transaction(() async {
      final product = await (db.select(db.products)..where((p) => p.id.equals(productId))).getSingle();
      final latestBatch = await (db.select(db.productBatches)
            ..where((b) => b.productId.equals(productId))
            ..orderBy([(b) => OrderingTerm.desc(b.createdAt)])
            ..limit(1))
          .getSingleOrNull();

      int batchId;
      if (latestBatch != null && latestBatch.buyPrice == buyPrice) {
        // Top up the existing latest batch instead of creating a new one.
        batchId = latestBatch.id;
        await (db.update(db.productBatches)..where((b) => b.id.equals(batchId)))
            .write(ProductBatchesCompanion(quantity: Value(latestBatch.quantity + quantity)));
      } else {
        batchId = await db.into(db.productBatches).insert(ProductBatchesCompanion.insert(
              productId: productId,
              buyPrice: buyPrice,
              quantity: quantity,
              purchaseDate: purchaseDate,
            ));
      }

      // Update cached stock total.
      await (db.update(db.products)..where((p) => p.id.equals(productId))).write(
        ProductsCompanion(stockQuantity: Value(product.stockQuantity + quantity)),
      );

      // Build the movement note, flagging a price change if one happened.
      String note = 'Added $quantity units @ $buyPrice DA';
      final priceChanged = product.sellingPrice != sellingPrice;
      if (priceChanged) {
        note += ' — price changed ${product.sellingPrice ?? "unset"} → $sellingPrice DA';
      }

      // Always set the selling price (Add Stock always prompts for it, per decision).
      await (db.update(db.products)..where((p) => p.id.equals(productId)))
          .write(ProductsCompanion(sellingPrice: Value(sellingPrice)));

      await db.into(db.stockMovements).insert(StockMovementsCompanion.insert(
            productId: productId,
            batchId: Value(batchId),
            direction: 'in',
            type: 'stock_add',
            quantity: quantity,
            note: Value(note),
          ));
    });
  }

  Future<List<Product>> getArchived() async {
    return (db.select(db.products)..where((p) => p.isArchived.equals(true))).get();
  }

  Future<void> unarchive(int id) async {
    await (db.update(db.products)..where((p) => p.id.equals(id)))
        .write(const ProductsCompanion(isArchived: Value(false)));
  }
}