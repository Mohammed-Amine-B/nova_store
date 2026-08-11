// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'نوفا ستور';

  @override
  String get navDashboard => 'لوحة التحكم';

  @override
  String get navProducts => 'المنتجات';

  @override
  String get navCategories => 'التصنيفات';

  @override
  String get navTodaySales => 'مبيعات اليوم';

  @override
  String get navArchive => 'الأرشيف';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get close => 'إغلاق';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get dashboardSubtitle => 'نظرة عامة على المحل';

  @override
  String get statProducts => 'المنتجات';

  @override
  String get statCategories => 'التصنيفات';

  @override
  String get statTodaySales => 'مبيعات اليوم';

  @override
  String get statLowStock => 'مخزون منخفض';

  @override
  String salesCount(int count) {
    return '$count عملية بيع';
  }

  @override
  String get lowStockPanelTitle => 'منتجات ذات مخزون منخفض';

  @override
  String lowStockPanelDesc(int count) {
    return '$count منتج يحتاج إلى تزويد';
  }

  @override
  String get noLowStockProducts => 'لا توجد منتجات ذات مخزون منخفض';

  @override
  String unitsLeft(int count) {
    return 'متبقي $count';
  }

  @override
  String get productsTitle => 'المنتجات';

  @override
  String get productsSubtitle => 'كامل كتالوج المحل';

  @override
  String get addProduct => 'إضافة منتج';

  @override
  String get editProduct => 'تعديل المنتج';

  @override
  String get statTotalProducts => 'إجمالي المنتجات';

  @override
  String get statTotalUnits => 'إجمالي الوحدات في المخزون';

  @override
  String get statStockValue => 'قيمة المخزون';

  @override
  String get atBuyPrice => 'بسعر الشراء';

  @override
  String get allProductsPanel => 'كل المنتجات';

  @override
  String shownOfTotal(int shown, int total) {
    return '$shown من $total معروض';
  }

  @override
  String get searchProductsHint => 'البحث بالاسم أو الرمز أو الباركود';

  @override
  String get allCategories => 'كل التصنيفات';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterLowStock => 'مخزون منخفض';

  @override
  String get filterOutOfStock => 'نفذ من المخزون';

  @override
  String get colProductName => 'اسم المنتج';

  @override
  String get colBarcode => 'الباركود';

  @override
  String get colCategory => 'التصنيف';

  @override
  String get colSellingPrice => 'سعر البيع';

  @override
  String get colCurrentStock => 'المخزون الحالي';

  @override
  String get colStatus => 'الحالة';

  @override
  String get colActions => 'الإجراءات';

  @override
  String get statusInStock => 'متوفر';

  @override
  String get statusLowStock => 'مخزون منخفض';

  @override
  String get statusOutOfStock => 'نفذ من المخزون';

  @override
  String get noProductsMatch => 'لا توجد منتجات مطابقة للفلاتر.';

  @override
  String get removeProductTitle => 'إزالة المنتج؟';

  @override
  String removeProductMessage(String name) {
    return 'سيتم أرشفة \"$name\" وإخفاؤه من الكتالوج.';
  }

  @override
  String get removeAction => 'إزالة';

  @override
  String get productNameLabel => 'الاسم';

  @override
  String get productCodeLabel => 'الرمز';

  @override
  String get barcodeOptionalLabel => 'الباركود (اختياري)';

  @override
  String get categoryOptionalLabel => 'التصنيف (اختياري)';

  @override
  String get noneOption => 'بدون';

  @override
  String get lowStockThresholdLabel => 'حد المخزون المنخفض';

  @override
  String get productInfoPanel => 'معلومات المنتج';

  @override
  String get minimumStockLabel => 'الحد الأدنى للمخزون';

  @override
  String get batchesLabel => 'الدفعات';

  @override
  String get currentStockLabel => 'المخزون الحالي';

  @override
  String get sellingPriceLabel => 'سعر البيع';

  @override
  String get notSet => 'غير محدد';

  @override
  String get batchesPanelDesc => 'FIFO — الدفعة الأقدم تُباع أولًا';

  @override
  String get noBatchesYet =>
      'لا يوجد مخزون بعد. استخدم \"إضافة مخزون\" لتسجيل أول دفعة.';

  @override
  String get colBatch => 'الدفعة';

  @override
  String get colBuyPrice => 'سعر الشراء';

  @override
  String get colRemainingQuantity => 'الكمية المتبقية';

  @override
  String get colPurchaseDate => 'تاريخ الشراء';

  @override
  String get nextOutTag => 'التالي للبيع';

  @override
  String get quickActionsPanel => 'إجراءات سريعة';

  @override
  String get addStock => 'إضافة مخزون';

  @override
  String get viewStockMovements => 'عرض حركات المخزون';

  @override
  String get quantityLabel => 'الكمية';

  @override
  String get buyPriceLabel => 'سعر الشراء';

  @override
  String get sellingPriceFieldLabel => 'سعر البيع';

  @override
  String get purchaseDateLabel => 'تاريخ الشراء';

  @override
  String get stockMovementsTitle => 'حركات المخزون';

  @override
  String get noMovementsRecorded => 'لا توجد حركات مسجلة.';

  @override
  String get categoriesTitle => 'التصنيفات';

  @override
  String categoriesCount(int count) {
    return '$count تصنيف';
  }

  @override
  String get addCategory => 'إضافة تصنيف';

  @override
  String get editCategory => 'تعديل التصنيف';

  @override
  String get allCategoriesPanel => 'كل التصنيفات';

  @override
  String get noCategoriesYet => 'لا توجد تصنيفات بعد';

  @override
  String categoryProductsCount(int count) {
    return '$count منتج';
  }

  @override
  String get categoryNameLabel => 'اسم التصنيف';

  @override
  String get deleteCategoryTitle => 'حذف التصنيف؟';

  @override
  String deleteCategoryMessage(String name) {
    return 'حذف \"$name\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get todaySalesTitle => 'مبيعات اليوم';

  @override
  String get addProductLabel => 'إضافة منتج';

  @override
  String get searchToSellHint => 'ابحث عن منتج للبيع...';

  @override
  String get salesTodayPanel => 'مبيعات اليوم';

  @override
  String get colProduct => 'المنتج';

  @override
  String get colQuantity => 'الكمية';

  @override
  String get colUnitPrice => 'سعر الوحدة';

  @override
  String get colTotal => 'الإجمالي';

  @override
  String get statRevenue => 'الإيرادات';

  @override
  String get statProfit => 'الربح';

  @override
  String get statSoldItems => 'الوحدات المباعة';

  @override
  String get fifoHint => 'FIFO';

  @override
  String get totalLabel => 'الإجمالي';

  @override
  String inStockCount(int count) {
    return '$count في المخزون';
  }

  @override
  String get addSaleAction => 'إضافة عملية بيع';

  @override
  String get enterValidQuantityPrice => 'أدخل كمية وسعرًا صحيحين';

  @override
  String get archiveTitle => 'الأرشيف';

  @override
  String get archiveSubtitle => 'أيام البيع السابقة';

  @override
  String get salesHistoryPanel => 'سجل المبيعات';

  @override
  String daysRecorded(int count) {
    return '$count يوم مسجل';
  }

  @override
  String get noArchivedDaysYet => 'لا توجد أيام مؤرشفة بعد.';

  @override
  String get colDate => 'التاريخ';

  @override
  String get colSalesCount => 'عدد المبيعات';

  @override
  String get openAction => 'فتح';

  @override
  String transactionsCount(int count) {
    return '$count معاملة';
  }

  @override
  String get noSalesRecordedToday => 'لا توجد مبيعات مسجلة في هذا اليوم.';

  @override
  String get editSaleTitle => 'تعديل عملية البيع';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get deleteSaleTitle => 'حذف عملية البيع';

  @override
  String get deleteSaleMessage => 'سيتم حذف عملية البيع هذه واسترجاع المخزون.';

  @override
  String salesForDate(String date) {
    return 'المبيعات — $date';
  }

  @override
  String get salesPanel => 'المبيعات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsSubtitle => 'إعدادات التطبيق والمحل';

  @override
  String get shopNamePanel => 'اسم المحل';

  @override
  String get shopNamePanelDesc =>
      'يظهر في الشريط الجانبي ويُستخدم في الإيصالات';

  @override
  String get themePanel => 'المظهر';

  @override
  String get themePanelDesc => 'اختر شكل نوفا ستور';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'تلقائي';

  @override
  String get languagePanel => 'اللغة';

  @override
  String get languagePanelDesc => 'اختر لغة التطبيق';

  @override
  String get savedLabel => 'تم الحفظ';

  @override
  String get viewArchived => 'عرض المؤرشف';

  @override
  String get viewActive => 'عرض النشط';

  @override
  String get restoreAction => 'استعادة';

  @override
  String get statusArchived => 'مؤرشف';
}
