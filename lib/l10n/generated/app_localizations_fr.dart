// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Nova Store';

  @override
  String get navDashboard => 'Tableau de bord';

  @override
  String get navProducts => 'Produits';

  @override
  String get navCategories => 'Catégories';

  @override
  String get navTodaySales => 'Ventes du jour';

  @override
  String get navArchive => 'Archives';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get edit => 'Modifier';

  @override
  String get close => 'Fermer';

  @override
  String get dashboardTitle => 'Tableau de bord';

  @override
  String get dashboardSubtitle => 'Vue d\'ensemble du magasin';

  @override
  String get statProducts => 'Produits';

  @override
  String get statCategories => 'Catégories';

  @override
  String get statTodaySales => 'Ventes du jour';

  @override
  String get statLowStock => 'Stock faible';

  @override
  String salesCount(int count) {
    return '$count ventes';
  }

  @override
  String get lowStockPanelTitle => 'Produits en stock faible';

  @override
  String lowStockPanelDesc(int count) {
    return '$count produits à réapprovisionner';
  }

  @override
  String get noLowStockProducts => 'Aucun produit en stock faible';

  @override
  String unitsLeft(int count) {
    return '$count restants';
  }

  @override
  String get productsTitle => 'Produits';

  @override
  String get productsSubtitle => 'Votre catalogue complet';

  @override
  String get addProduct => 'Ajouter un produit';

  @override
  String get editProduct => 'Modifier le produit';

  @override
  String get statTotalProducts => 'Total des produits';

  @override
  String get statTotalUnits => 'Unités en stock';

  @override
  String get statStockValue => 'Valeur du stock';

  @override
  String get atBuyPrice => 'Au prix d\'achat';

  @override
  String get allProductsPanel => 'Tous les produits';

  @override
  String shownOfTotal(int shown, int total) {
    return '$shown sur $total affichés';
  }

  @override
  String get searchProductsHint => 'Rechercher par nom, code ou code-barres';

  @override
  String get allCategories => 'Toutes les catégories';

  @override
  String get filterAll => 'Tous';

  @override
  String get filterLowStock => 'Stock faible';

  @override
  String get filterOutOfStock => 'Rupture de stock';

  @override
  String get colProductName => 'Nom du produit';

  @override
  String get colBarcode => 'Code-barres';

  @override
  String get colCategory => 'Catégorie';

  @override
  String get colSellingPrice => 'Prix de vente';

  @override
  String get colCurrentStock => 'Stock actuel';

  @override
  String get colStatus => 'Statut';

  @override
  String get colActions => 'Actions';

  @override
  String get statusInStock => 'En stock';

  @override
  String get statusLowStock => 'Stock faible';

  @override
  String get statusOutOfStock => 'Rupture de stock';

  @override
  String get noProductsMatch => 'Aucun produit ne correspond aux filtres.';

  @override
  String get removeProductTitle => 'Retirer le produit ?';

  @override
  String removeProductMessage(String name) {
    return '\"$name\" sera archivé et masqué du catalogue.';
  }

  @override
  String get removeAction => 'Retirer';

  @override
  String get productNameLabel => 'Nom';

  @override
  String get productCodeLabel => 'Code';

  @override
  String get barcodeOptionalLabel => 'Code-barres (facultatif)';

  @override
  String get categoryOptionalLabel => 'Catégorie (facultatif)';

  @override
  String get noneOption => 'Aucune';

  @override
  String get lowStockThresholdLabel => 'Seuil de stock faible';

  @override
  String get productInfoPanel => 'Informations du produit';

  @override
  String get minimumStockLabel => 'Stock minimum';

  @override
  String get batchesLabel => 'Lots';

  @override
  String get currentStockLabel => 'Stock actuel';

  @override
  String get sellingPriceLabel => 'Prix de vente';

  @override
  String get notSet => 'Non défini';

  @override
  String get batchesPanelDesc =>
      'FIFO — le lot le plus ancien est vendu en premier';

  @override
  String get noBatchesYet =>
      'Aucun stock pour l\'instant. Utilisez « Ajouter du stock » pour enregistrer le premier lot.';

  @override
  String get colBatch => 'Lot';

  @override
  String get colBuyPrice => 'Prix d\'achat';

  @override
  String get colRemainingQuantity => 'Quantité restante';

  @override
  String get colPurchaseDate => 'Date d\'achat';

  @override
  String get nextOutTag => 'PROCHAIN À VENDRE';

  @override
  String get quickActionsPanel => 'Actions rapides';

  @override
  String get addStock => 'Ajouter du stock';

  @override
  String get viewStockMovements => 'Voir les mouvements de stock';

  @override
  String get quantityLabel => 'Quantité';

  @override
  String get buyPriceLabel => 'Prix d\'achat';

  @override
  String get sellingPriceFieldLabel => 'Prix de vente';

  @override
  String get purchaseDateLabel => 'Date d\'achat';

  @override
  String get stockMovementsTitle => 'Mouvements de stock';

  @override
  String get noMovementsRecorded => 'Aucun mouvement enregistré.';

  @override
  String get categoriesTitle => 'Catégories';

  @override
  String categoriesCount(int count) {
    return '$count catégories';
  }

  @override
  String get addCategory => 'Ajouter une catégorie';

  @override
  String get editCategory => 'Modifier la catégorie';

  @override
  String get allCategoriesPanel => 'Toutes les catégories';

  @override
  String get noCategoriesYet => 'Aucune catégorie pour l\'instant';

  @override
  String categoryProductsCount(int count) {
    return '$count produits';
  }

  @override
  String get categoryNameLabel => 'Nom de la catégorie';

  @override
  String get deleteCategoryTitle => 'Supprimer la catégorie ?';

  @override
  String deleteCategoryMessage(String name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String get todaySalesTitle => 'Ventes du jour';

  @override
  String get addProductLabel => 'Ajouter un produit';

  @override
  String get searchToSellHint => 'Rechercher un produit à vendre...';

  @override
  String get salesTodayPanel => 'Ventes du jour';

  @override
  String get colProduct => 'Produit';

  @override
  String get colQuantity => 'Quantité';

  @override
  String get colUnitPrice => 'Prix unitaire';

  @override
  String get colTotal => 'Total';

  @override
  String get statRevenue => 'Revenus';

  @override
  String get statProfit => 'Profit';

  @override
  String get statSoldItems => 'Articles vendus';

  @override
  String get fifoHint => 'FIFO';

  @override
  String get totalLabel => 'Total';

  @override
  String inStockCount(int count) {
    return '$count en stock';
  }

  @override
  String get addSaleAction => 'Ajouter la vente';

  @override
  String get enterValidQuantityPrice =>
      'Entrez une quantité et un prix valides';

  @override
  String get archiveTitle => 'Archives';

  @override
  String get archiveSubtitle => 'Journées de vente passées';

  @override
  String get salesHistoryPanel => 'Historique des ventes';

  @override
  String daysRecorded(int count) {
    return '$count jours enregistrés';
  }

  @override
  String get noArchivedDaysYet => 'Aucune journée archivée pour l\'instant.';

  @override
  String get colDate => 'Date';

  @override
  String get colSalesCount => 'Nombre de ventes';

  @override
  String get openAction => 'Ouvrir';

  @override
  String transactionsCount(int count) {
    return '$count transactions';
  }

  @override
  String get noSalesRecordedToday => 'Aucune vente enregistrée ce jour-là.';

  @override
  String get editSaleTitle => 'Modifier la vente';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get deleteSaleTitle => 'Supprimer la vente';

  @override
  String get deleteSaleMessage =>
      'Cette vente sera supprimée et le stock sera restauré.';

  @override
  String salesForDate(String date) {
    return 'Ventes — $date';
  }

  @override
  String get salesPanel => 'Ventes';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsSubtitle => 'Paramètres de l\'application et du magasin';

  @override
  String get shopNamePanel => 'Nom du magasin';

  @override
  String get shopNamePanelDesc =>
      'Affiché dans la barre latérale et sur les reçus';

  @override
  String get themePanel => 'Thème';

  @override
  String get themePanelDesc => 'Choisissez l\'apparence de Nova Store';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get languagePanel => 'Langue';

  @override
  String get languagePanelDesc => 'Choisissez la langue de l\'application';

  @override
  String get savedLabel => 'Enregistré';

  @override
  String get viewArchived => 'Voir les archivés';

  @override
  String get viewActive => 'Voir les actifs';

  @override
  String get restoreAction => 'Restaurer';

  @override
  String get statusArchived => 'Archivé';
}
