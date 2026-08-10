import 'package:drift/drift.dart';

class Sales extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()(); // trading day this sale counts toward
  IntColumn get totalAmount => integer().withDefault(const Constant(0))();
  IntColumn get totalProfit => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}