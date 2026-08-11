import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/repositories/settings_repository.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../widgets/page_header.dart';
import '../../widgets/panel.dart';

class SettingsScreen extends StatefulWidget {
  final AppDatabase db;
  final ValueChanged<String> onThemeModeChanged; // 'light' | 'dark' | 'system'
  final ValueChanged<String> onShopNameChanged;
  final ValueChanged<String> onLanguageChanged; // 'en' | 'ar' | 'fr'

  const SettingsScreen({
    super.key,
    required this.db,
    required this.onThemeModeChanged,
    required this.onShopNameChanged,
    required this.onLanguageChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final SettingsRepository _repo = SettingsRepository(widget.db);
  final _shopNameController = TextEditingController();
  String _themeMode = 'system';
  String _language = 'en';
  bool _loading = true;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = await _repo.getSettings();
    if (!mounted) return;
    setState(() {
      _shopNameController.text = settings.shopName;
      _themeMode = settings.themeMode;
      _language = settings.language;
      _loading = false;
    });
  }

  Future<void> _saveShopName() async {
    await _repo.updateShopName(_shopNameController.text);
    widget.onShopNameChanged(_shopNameController.text.trim());
    _flashSaved();
  }

  Future<void> _onThemeChanged(String mode) async {
    setState(() => _themeMode = mode);
    await _repo.updateThemeMode(mode);
    widget.onThemeModeChanged(mode);
    _flashSaved();
  }

  Future<void> _onLanguageChanged(String code) async {
    setState(() => _language = code);
    await _repo.updateLanguage(code);
    widget.onLanguageChanged(code);
    _flashSaved();
  }

  void _flashSaved() {
    setState(() => _saved = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _saved = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: l10n.settingsTitle,
            subtitle: l10n.settingsSubtitle,
          ),
          Panel(
            title: l10n.shopNamePanel,
            description: l10n.shopNamePanelDesc,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _shopNameController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: _saveShopName,
                    child: Text(l10n.save),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Panel(
            title: l10n.themePanel,
            description: l10n.themePanelDesc,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'light',
                    label: Text(l10n.themeLight),
                    icon: const Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: 'dark',
                    label: Text(l10n.themeDark),
                    icon: const Icon(Icons.dark_mode_outlined),
                  ),
                  ButtonSegment(
                    value: 'system',
                    label: Text(l10n.themeSystem),
                    icon: const Icon(Icons.brightness_auto_outlined),
                  ),
                ],
                selected: {_themeMode},
                onSelectionChanged: (s) => _onThemeChanged(s.first),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Panel(
            title: l10n.languagePanel,
            description: l10n.languagePanelDesc,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'en', label: Text('English')),
                  ButtonSegment(value: 'ar', label: Text('العربية')),
                  ButtonSegment(value: 'fr', label: Text('Français')),
                ],
                selected: {_language},
                onSelectionChanged: (s) => _onLanguageChanged(s.first),
              ),
            ),
          ),
          if (_saved) ...[
            const SizedBox(height: 12),
            Text(
              l10n.savedLabel,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
          ],
        ],
      ),
    );
  }
}
