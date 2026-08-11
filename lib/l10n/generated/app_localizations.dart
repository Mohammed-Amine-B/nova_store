import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Nova Store'**
  String get appTitle;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get navProducts;

  /// No description provided for @navCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get navCategories;

  /// No description provided for @navTodaySales.
  ///
  /// In en, this message translates to:
  /// **'Today Sales'**
  String get navTodaySales;

  /// No description provided for @navArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get navArchive;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @dashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Store overview'**
  String get dashboardSubtitle;

  /// No description provided for @statProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get statProducts;

  /// No description provided for @statCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get statCategories;

  /// No description provided for @statTodaySales.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Sales'**
  String get statTodaySales;

  /// No description provided for @statLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get statLowStock;

  /// No description provided for @salesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} sales'**
  String salesCount(int count);

  /// No description provided for @lowStockPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Products'**
  String get lowStockPanelTitle;

  /// No description provided for @lowStockPanelDesc.
  ///
  /// In en, this message translates to:
  /// **'{count} products need restocking'**
  String lowStockPanelDesc(int count);

  /// No description provided for @noLowStockProducts.
  ///
  /// In en, this message translates to:
  /// **'No low stock products'**
  String get noLowStockProducts;

  /// No description provided for @unitsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String unitsLeft(int count);

  /// No description provided for @productsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @productsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your full shop catalogue'**
  String get productsSubtitle;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @editProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get editProduct;

  /// No description provided for @statTotalProducts.
  ///
  /// In en, this message translates to:
  /// **'Total Products'**
  String get statTotalProducts;

  /// No description provided for @statTotalUnits.
  ///
  /// In en, this message translates to:
  /// **'Total Units In Stock'**
  String get statTotalUnits;

  /// No description provided for @statStockValue.
  ///
  /// In en, this message translates to:
  /// **'Stock Value'**
  String get statStockValue;

  /// No description provided for @atBuyPrice.
  ///
  /// In en, this message translates to:
  /// **'At buy price'**
  String get atBuyPrice;

  /// No description provided for @allProductsPanel.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get allProductsPanel;

  /// No description provided for @shownOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total} shown'**
  String shownOfTotal(int shown, int total);

  /// No description provided for @searchProductsHint.
  ///
  /// In en, this message translates to:
  /// **'Search name, code, or barcode'**
  String get searchProductsHint;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get filterLowStock;

  /// No description provided for @filterOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get filterOutOfStock;

  /// No description provided for @colProductName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get colProductName;

  /// No description provided for @colBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get colBarcode;

  /// No description provided for @colCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get colCategory;

  /// No description provided for @colSellingPrice.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get colSellingPrice;

  /// No description provided for @colCurrentStock.
  ///
  /// In en, this message translates to:
  /// **'Current Stock'**
  String get colCurrentStock;

  /// No description provided for @colStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get colStatus;

  /// No description provided for @colActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get colActions;

  /// No description provided for @statusInStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get statusInStock;

  /// No description provided for @statusLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get statusLowStock;

  /// No description provided for @statusOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get statusOutOfStock;

  /// No description provided for @noProductsMatch.
  ///
  /// In en, this message translates to:
  /// **'No products match your filters.'**
  String get noProductsMatch;

  /// No description provided for @removeProductTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove product?'**
  String get removeProductTitle;

  /// No description provided for @removeProductMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be archived and hidden from the catalogue.'**
  String removeProductMessage(String name);

  /// No description provided for @removeAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeAction;

  /// No description provided for @productNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get productNameLabel;

  /// No description provided for @productCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get productCodeLabel;

  /// No description provided for @barcodeOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Barcode (optional)'**
  String get barcodeOptionalLabel;

  /// No description provided for @categoryOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Category (optional)'**
  String get categoryOptionalLabel;

  /// No description provided for @noneOption.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneOption;

  /// No description provided for @lowStockThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Low stock threshold'**
  String get lowStockThresholdLabel;

  /// No description provided for @productInfoPanel.
  ///
  /// In en, this message translates to:
  /// **'Product Information'**
  String get productInfoPanel;

  /// No description provided for @minimumStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum Stock'**
  String get minimumStockLabel;

  /// No description provided for @batchesLabel.
  ///
  /// In en, this message translates to:
  /// **'Batches'**
  String get batchesLabel;

  /// No description provided for @currentStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Stock'**
  String get currentStockLabel;

  /// No description provided for @sellingPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPriceLabel;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @batchesPanelDesc.
  ///
  /// In en, this message translates to:
  /// **'FIFO — oldest batch is sold first'**
  String get batchesPanelDesc;

  /// No description provided for @noBatchesYet.
  ///
  /// In en, this message translates to:
  /// **'No inventory yet. Use \"Add Stock\" to record the first batch.'**
  String get noBatchesYet;

  /// No description provided for @colBatch.
  ///
  /// In en, this message translates to:
  /// **'Batch'**
  String get colBatch;

  /// No description provided for @colBuyPrice.
  ///
  /// In en, this message translates to:
  /// **'Buy Price'**
  String get colBuyPrice;

  /// No description provided for @colRemainingQuantity.
  ///
  /// In en, this message translates to:
  /// **'Remaining Quantity'**
  String get colRemainingQuantity;

  /// No description provided for @colPurchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get colPurchaseDate;

  /// No description provided for @nextOutTag.
  ///
  /// In en, this message translates to:
  /// **'NEXT OUT'**
  String get nextOutTag;

  /// No description provided for @quickActionsPanel.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActionsPanel;

  /// No description provided for @addStock.
  ///
  /// In en, this message translates to:
  /// **'Add Stock'**
  String get addStock;

  /// No description provided for @viewStockMovements.
  ///
  /// In en, this message translates to:
  /// **'View Stock Movements'**
  String get viewStockMovements;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLabel;

  /// No description provided for @buyPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Buy Price'**
  String get buyPriceLabel;

  /// No description provided for @sellingPriceFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPriceFieldLabel;

  /// No description provided for @purchaseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get purchaseDateLabel;

  /// No description provided for @stockMovementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock Movements'**
  String get stockMovementsTitle;

  /// No description provided for @noMovementsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No movements recorded.'**
  String get noMovementsRecorded;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// No description provided for @categoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} categories'**
  String categoriesCount(int count);

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get addCategory;

  /// No description provided for @editCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get editCategory;

  /// No description provided for @allCategoriesPanel.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategoriesPanel;

  /// No description provided for @noCategoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get noCategoriesYet;

  /// No description provided for @categoryProductsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} products'**
  String categoryProductsCount(int count);

  /// No description provided for @categoryNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category Name'**
  String get categoryNameLabel;

  /// No description provided for @deleteCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete category?'**
  String get deleteCategoryTitle;

  /// No description provided for @deleteCategoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This can\'t be undone.'**
  String deleteCategoryMessage(String name);

  /// No description provided for @todaySalesTitle.
  ///
  /// In en, this message translates to:
  /// **'Today Sales'**
  String get todaySalesTitle;

  /// No description provided for @addProductLabel.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProductLabel;

  /// No description provided for @searchToSellHint.
  ///
  /// In en, this message translates to:
  /// **'Search a product to sell...'**
  String get searchToSellHint;

  /// No description provided for @salesTodayPanel.
  ///
  /// In en, this message translates to:
  /// **'Sales Today'**
  String get salesTodayPanel;

  /// No description provided for @colProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get colProduct;

  /// No description provided for @colQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get colQuantity;

  /// No description provided for @colUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get colUnitPrice;

  /// No description provided for @colTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get colTotal;

  /// No description provided for @statRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get statRevenue;

  /// No description provided for @statProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get statProfit;

  /// No description provided for @statSoldItems.
  ///
  /// In en, this message translates to:
  /// **'Sold Items'**
  String get statSoldItems;

  /// No description provided for @fifoHint.
  ///
  /// In en, this message translates to:
  /// **'FIFO'**
  String get fifoHint;

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalLabel;

  /// No description provided for @inStockCount.
  ///
  /// In en, this message translates to:
  /// **'{count} in stock'**
  String inStockCount(int count);

  /// No description provided for @addSaleAction.
  ///
  /// In en, this message translates to:
  /// **'Add Sale'**
  String get addSaleAction;

  /// No description provided for @enterValidQuantityPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid quantity and price'**
  String get enterValidQuantityPrice;

  /// No description provided for @archiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveTitle;

  /// No description provided for @archiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Past trading days'**
  String get archiveSubtitle;

  /// No description provided for @salesHistoryPanel.
  ///
  /// In en, this message translates to:
  /// **'Sales History'**
  String get salesHistoryPanel;

  /// No description provided for @daysRecorded.
  ///
  /// In en, this message translates to:
  /// **'{count} days recorded'**
  String daysRecorded(int count);

  /// No description provided for @noArchivedDaysYet.
  ///
  /// In en, this message translates to:
  /// **'No archived days yet.'**
  String get noArchivedDaysYet;

  /// No description provided for @colDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get colDate;

  /// No description provided for @colSalesCount.
  ///
  /// In en, this message translates to:
  /// **'Sales Count'**
  String get colSalesCount;

  /// No description provided for @openAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openAction;

  /// No description provided for @transactionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} transactions'**
  String transactionsCount(int count);

  /// No description provided for @noSalesRecordedToday.
  ///
  /// In en, this message translates to:
  /// **'No sales recorded on this day.'**
  String get noSalesRecordedToday;

  /// No description provided for @editSaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Sale'**
  String get editSaleTitle;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @deleteSaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete sale'**
  String get deleteSaleTitle;

  /// No description provided for @deleteSaleMessage.
  ///
  /// In en, this message translates to:
  /// **'This sale will be removed and its stock restored.'**
  String get deleteSaleMessage;

  /// No description provided for @salesForDate.
  ///
  /// In en, this message translates to:
  /// **'Sales — {date}'**
  String salesForDate(String date);

  /// No description provided for @salesPanel.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get salesPanel;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App and store preferences'**
  String get settingsSubtitle;

  /// No description provided for @shopNamePanel.
  ///
  /// In en, this message translates to:
  /// **'Shop Name'**
  String get shopNamePanel;

  /// No description provided for @shopNamePanelDesc.
  ///
  /// In en, this message translates to:
  /// **'Shown in the sidebar and used on receipts'**
  String get shopNamePanelDesc;

  /// No description provided for @themePanel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themePanel;

  /// No description provided for @themePanelDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose how Nova Store looks'**
  String get themePanelDesc;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @languagePanel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languagePanel;

  /// No description provided for @languagePanelDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose the app language'**
  String get languagePanelDesc;

  /// No description provided for @savedLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedLabel;

  /// No description provided for @viewArchived.
  ///
  /// In en, this message translates to:
  /// **'View Archived'**
  String get viewArchived;

  /// No description provided for @viewActive.
  ///
  /// In en, this message translates to:
  /// **'View Active'**
  String get viewActive;

  /// No description provided for @restoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreAction;

  /// No description provided for @statusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get statusArchived;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
