import 'package:drift/drift.dart';
import '../database/database.dart';

class SettingsRepository {
  final AppDatabase db;
  SettingsRepository(this.db);

  /// Returns the single settings row, creating it with defaults if it doesn't exist yet.
  Future<Setting> getSettings() async {
    final existing = await (db.select(db.settings)..where((s) => s.id.equals(1))).getSingleOrNull();
    if (existing != null) return existing;

    await db.into(db.settings).insert(
          SettingsCompanion.insert(id: const Value(1)),
        );
    return (db.select(db.settings)..where((s) => s.id.equals(1))).getSingle();
  }

  Future<void> updateShopName(String name) async {
    await (db.update(db.settings)..where((s) => s.id.equals(1)))
        .write(SettingsCompanion(shopName: Value(name.trim())));
  }

  Future<void> updateThemeMode(String mode) async {
    await (db.update(db.settings)..where((s) => s.id.equals(1)))
        .write(SettingsCompanion(themeMode: Value(mode)));
  }

  Future<void> updateLanguage(String code) async {
    await (db.update(db.settings)..where((s) => s.id.equals(1)))
        .write(SettingsCompanion(language: Value(code)));
  }
}