import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class DbService {
  static const walletsBox = 'wallets';
  static const productsBox = 'products';
  static const operationsBox = 'operations';
  static const cardsBox = 'net_cards';
  static const settingsBox = 'settings';
  static const customersBox = 'debt_customers';
  static const expensesBox = 'expenses';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(walletsBox);
    await Hive.openBox(productsBox);
    await Hive.openBox(operationsBox);
    await Hive.openBox(cardsBox);
    await Hive.openBox(settingsBox);
    await Hive.openBox(customersBox);
    await Hive.openBox(expensesBox);
    final box = Hive.box(settingsBox);
    final last = box.get('last_month', defaultValue: '') as String;
    final now = DateFormat('yyyy-MM').format(DateTime.now());
    if (last.isEmpty) await box.put('last_month', now);
    if (last != now && last.isNotEmpty) await box.put('last_month', now);
  }

  static double get cash => (Hive.box(settingsBox).get('cash', defaultValue: 0.0) as num).toDouble();
  static Future<void> setCash(double v) async => await Hive.box(settingsBox).put('cash', v);
  static Future<void> addCash(double v) async => await setCash(cash + v);
  static String get monthKey => DateFormat('yyyy-MM').format(DateTime.now());
}
