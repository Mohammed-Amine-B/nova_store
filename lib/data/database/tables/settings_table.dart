import 'package:drift/drift.dart';

// language: 'en' | 'ar' | 'fr'
// themeMode: 'light' | 'dark' | 'system'
class Settings extends Table {
  IntColumn get id => integer()(); // always 1, single row
  TextColumn get shopName => text().withDefault(const Constant('Nova Store'))();
  TextColumn get language => text().withDefault(const Constant('ar'))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();

  @override
  Set<Column> get primaryKey => {id};
}
