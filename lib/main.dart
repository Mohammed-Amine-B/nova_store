import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nova_store/l10n/generated/app_localizations.dart';
import 'theme/app_theme.dart';
import 'widgets/app_scaffold.dart';
import 'data/database/database.dart';
import 'data/repositories/settings_repository.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/categories/categories_screen.dart';
import 'screens/products/products_screen.dart';
import 'screens/today_sales/today_sales_screen.dart';
import 'screens/archive/archive_screen.dart';
import 'screens/settings/settings_screen.dart';

void main() {
  runApp(NovaStoreApp(db: AppDatabase()));
}

class NovaStoreApp extends StatefulWidget {
  final AppDatabase db;
  const NovaStoreApp({super.key, required this.db});

  @override
  State<NovaStoreApp> createState() => _NovaStoreAppState();
}

class _NovaStoreAppState extends State<NovaStoreApp> {
  late final SettingsRepository _settingsRepo = SettingsRepository(widget.db);
  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('en');
  String _shopName = 'Nova Store';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await _settingsRepo.getSettings();
    if (!mounted) return;
    setState(() {
      _shopName = settings.shopName;
      _themeMode = _parseThemeMode(settings.themeMode);
      _locale = Locale(settings.language);
      _loading = false;
    });
  }

  ThemeMode _parseThemeMode(String mode) => switch (mode) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  void _onThemeModeChanged(String mode) {
    setState(() => _themeMode = _parseThemeMode(mode));
  }

  void _onShopNameChanged(String name) {
    setState(() => _shopName = name);
  }

  void _onLanguageChanged(String languageCode) {
    setState(() => _locale = Locale(languageCode));
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const MaterialApp(home: Scaffold(body: Center(child: CircularProgressIndicator())));
    }
    final isArabic = _locale.languageCode == 'ar';
    return MaterialApp(
      theme: isArabic
          ? AppTheme.light.copyWith(
              textTheme: AppTheme.light.textTheme.apply(fontFamily: 'Amiri'),
            )
          : AppTheme.light,
      darkTheme: isArabic
          ? AppTheme.dark.copyWith(
              textTheme: AppTheme.dark.textTheme.apply(fontFamily: 'Amiri'),
            )
          : AppTheme.dark,
      themeMode: _themeMode,
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ar'), Locale('fr')],
      home: AppScaffold(
        shopName: _shopName,
        pages: [
          DashboardScreen(db: widget.db),
          ProductsScreen(db: widget.db),
          CategoriesScreen(db: widget.db),
          TodaySalesScreen(db: widget.db),
          ArchiveScreen(db: widget.db),
          SettingsScreen(
            db: widget.db,
            onThemeModeChanged: _onThemeModeChanged,
            onShopNameChanged: _onShopNameChanged,
            onLanguageChanged: _onLanguageChanged,
          ),
        ],
      ),
    );
  }
}