import 'package:hive_flutter/hive_flutter.dart';

class DbService {
  static const String settingsBox = 'settings';
  static const String productsBox = 'products';
  static const String walletsBox = 'wallets';
  static const String operationsBox = 'operations';
  static const String debtsBox = 'debts';
  static const String cardsBox = 'cards';
  static const String expensesBox = 'expenses';
  static const String machinesBox = 'machines';

  static double get cash {
    final box = Hive.box(settingsBox);
    return (box.get('cash', defaultValue: 0) as num).toDouble();
  }

  static Future<void> setCash(double v) async {
    await Hive.box(settingsBox).put('cash', v);
  }

  static Future<void> addCash(double v) async {
    await setCash(cash + v);
  }

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(settingsBox);
    await Hive.openBox(productsBox);
    await Hive.openBox(walletsBox);
    await Hive.openBox(operationsBox);
    await Hive.openBox(debtsBox);
    await Hive.openBox(cardsBox);
    await Hive.openBox(expensesBox);
    await Hive.openBox(machinesBox);
  }
}
