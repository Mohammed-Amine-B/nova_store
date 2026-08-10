import '../database/database.dart';

enum ProductStatus { inStock, lowStock, outOfStock }

ProductStatus statusOf(Product p) {
  if (p.stockQuantity <= 0) return ProductStatus.outOfStock;
  if (p.stockQuantity <= p.minStock) return ProductStatus.lowStock;
  return ProductStatus.inStock;
}

String statusLabel(ProductStatus s) => switch (s) {
      ProductStatus.inStock => 'In Stock',
      ProductStatus.lowStock => 'Low Stock',
      ProductStatus.outOfStock => 'Out of Stock',
    };