// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nova Store';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navProducts => 'Products';

  @override
  String get navCategories => 'Categories';

  @override
  String get navTodaySales => 'Today Sales';

  @override
  String get navArchive => 'Archive';

  @override
  String get navSettings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get close => 'Close';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardSubtitle => 'Store overview';

  @override
  String get statProducts => 'Products';

  @override
  String get statCategories => 'Categories';

  @override
  String get statTodaySales => 'Today\'s Sales';

  @override
  String get statLowStock => 'Low Stock';

  @override
  String salesCount(int count) {
    return '$count sales';
  }

  @override
  String get lowStockPanelTitle => 'Low Stock Products';

  @override
  String lowStockPanelDesc(int count) {
    return '$count products need restocking';
  }

  @override
  String get noLowStockProducts => 'No low stock products';

  @override
  String unitsLeft(int count) {
    return '$count left';
  }

  @override
  String get productsTitle => 'Products';

  @override
  String get productsSubtitle => 'Your full shop catalogue';

  @override
  String get addProduct => 'Add Product';

  @override
  String get editProduct => 'Edit Product';

  @override
  String get statTotalProducts => 'Total Products';

  @override
  String get statTotalUnits => 'Total Units In Stock';

  @override
  String get statStockValue => 'Stock Value';

  @override
  String get atBuyPrice => 'At buy price';

  @override
  String get allProductsPanel => 'All Products';

  @override
  String shownOfTotal(int shown, int total) {
    return '$shown of $total shown';
  }

  @override
  String get searchProductsHint => 'Search name, code, or barcode';

  @override
  String get allCategories => 'All categories';

  @override
  String get filterAll => 'All';

  @override
  String get filterLowStock => 'Low Stock';

  @override
  String get filterOutOfStock => 'Out of Stock';

  @override
  String get colProductName => 'Product Name';

  @override
  String get colBarcode => 'Barcode';

  @override
  String get colCategory => 'Category';

  @override
  String get colSellingPrice => 'Selling Price';

  @override
  String get colCurrentStock => 'Current Stock';

  @override
  String get colStatus => 'Status';

  @override
  String get colActions => 'Actions';

  @override
  String get statusInStock => 'In Stock';

  @override
  String get statusLowStock => 'Low Stock';

  @override
  String get statusOutOfStock => 'Out of Stock';

  @override
  String get noProductsMatch => 'No products match your filters.';

  @override
  String get removeProductTitle => 'Remove product?';

  @override
  String removeProductMessage(String name) {
    return '\"$name\" will be archived and hidden from the catalogue.';
  }

  @override
  String get removeAction => 'Remove';

  @override
  String get productNameLabel => 'Name';

  @override
  String get productCodeLabel => 'Code';

  @override
  String get barcodeOptionalLabel => 'Barcode (optional)';

  @override
  String get categoryOptionalLabel => 'Category (optional)';

  @override
  String get noneOption => 'None';

  @override
  String get lowStockThresholdLabel => 'Low stock threshold';

  @override
  String get productInfoPanel => 'Product Information';

  @override
  String get minimumStockLabel => 'Minimum Stock';

  @override
  String get batchesLabel => 'Batches';

  @override
  String get currentStockLabel => 'Current Stock';

  @override
  String get sellingPriceLabel => 'Selling Price';

  @override
  String get notSet => 'Not set';

  @override
  String get batchesPanelDesc => 'FIFO — oldest batch is sold first';

  @override
  String get noBatchesYet =>
      'No inventory yet. Use \"Add Stock\" to record the first batch.';

  @override
  String get colBatch => 'Batch';

  @override
  String get colBuyPrice => 'Buy Price';

  @override
  String get colRemainingQuantity => 'Remaining Quantity';

  @override
  String get colPurchaseDate => 'Purchase Date';

  @override
  String get nextOutTag => 'NEXT OUT';

  @override
  String get quickActionsPanel => 'Quick Actions';

  @override
  String get addStock => 'Add Stock';

  @override
  String get viewStockMovements => 'View Stock Movements';

  @override
  String get quantityLabel => 'Quantity';

  @override
  String get buyPriceLabel => 'Buy Price';

  @override
  String get sellingPriceFieldLabel => 'Selling Price';

  @override
  String get purchaseDateLabel => 'Purchase Date';

  @override
  String get stockMovementsTitle => 'Stock Movements';

  @override
  String get noMovementsRecorded => 'No movements recorded.';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String categoriesCount(int count) {
    return '$count categories';
  }

  @override
  String get addCategory => 'Add Category';

  @override
  String get editCategory => 'Edit Category';

  @override
  String get allCategoriesPanel => 'All Categories';

  @override
  String get noCategoriesYet => 'No categories yet';

  @override
  String categoryProductsCount(int count) {
    return '$count products';
  }

  @override
  String get categoryNameLabel => 'Category Name';

  @override
  String get deleteCategoryTitle => 'Delete category?';

  @override
  String deleteCategoryMessage(String name) {
    return 'Delete \"$name\"? This can\'t be undone.';
  }

  @override
  String get todaySalesTitle => 'Today Sales';

  @override
  String get addProductLabel => 'Add Product';

  @override
  String get searchToSellHint => 'Search a product to sell...';

  @override
  String get salesTodayPanel => 'Sales Today';

  @override
  String get colProduct => 'Product';

  @override
  String get colQuantity => 'Quantity';

  @override
  String get colUnitPrice => 'Unit Price';

  @override
  String get colTotal => 'Total';

  @override
  String get statRevenue => 'Revenue';

  @override
  String get statProfit => 'Profit';

  @override
  String get statSoldItems => 'Sold Items';

  @override
  String get fifoHint => 'FIFO';

  @override
  String get totalLabel => 'Total';

  @override
  String inStockCount(int count) {
    return '$count in stock';
  }

  @override
  String get addSaleAction => 'Add Sale';

  @override
  String get enterValidQuantityPrice => 'Enter a valid quantity and price';

  @override
  String get archiveTitle => 'Archive';

  @override
  String get archiveSubtitle => 'Past trading days';

  @override
  String get salesHistoryPanel => 'Sales History';

  @override
  String daysRecorded(int count) {
    return '$count days recorded';
  }

  @override
  String get noArchivedDaysYet => 'No archived days yet.';

  @override
  String get colDate => 'Date';

  @override
  String get colSalesCount => 'Sales Count';

  @override
  String get openAction => 'Open';

  @override
  String transactionsCount(int count) {
    return '$count transactions';
  }

  @override
  String get noSalesRecordedToday => 'No sales recorded on this day.';

  @override
  String get editSaleTitle => 'Edit Sale';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get deleteSaleTitle => 'Delete sale';

  @override
  String get deleteSaleMessage =>
      'This sale will be removed and its stock restored.';

  @override
  String salesForDate(String date) {
    return 'Sales — $date';
  }

  @override
  String get salesPanel => 'Sales';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'App and store preferences';

  @override
  String get shopNamePanel => 'Shop Name';

  @override
  String get shopNamePanelDesc => 'Shown in the sidebar and used on receipts';

  @override
  String get themePanel => 'Theme';

  @override
  String get themePanelDesc => 'Choose how Nova Store looks';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get languagePanel => 'Language';

  @override
  String get languagePanelDesc => 'Choose the app language';

  @override
  String get savedLabel => 'Saved';

  @override
  String get viewArchived => 'View Archived';

  @override
  String get viewActive => 'View Active';

  @override
  String get restoreAction => 'Restore';

  @override
  String get statusArchived => 'Archived';
}
