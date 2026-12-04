import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';
import '../wallets/wallets_screen.dart';
import '../pos/pos_screen.dart';
import '../inventory/inventory_screen.dart';
import '../mikrotik/mikrotik_screen.dart';
import '../treasury/treasury_screen.dart';
import '../debt/debt_screen.dart';
import '../expenses/expenses_screen.dart';
import '../machines/machines_screen.dart';
import '../reports/reports_screen.dart';
import '../settings/settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('FAZLAKA PRO')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('اجمالي الاصول', style: TextStyle(color: AppColors.muted)),
          Text('${DbService.cash.toStringAsFixed(0)} EGP', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.goldLight)),
          const SizedBox(height: 12),
          Row(children: [Expanded(child: _stat('الخزنة', DbService.cash)), const SizedBox(width: 12), Expanded(child: _stat('المحافظ', 0))]),
        ])),
        const SizedBox(height: 20),
        GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12, children: [
          _item(context, 'المحافظ', Icons.account_balance_wallet, const WalletsScreen()),
          _item(context, 'الكاشير', Icons.point_of_sale, const PosScreen()),
          _item(context, 'المخزون', Icons.inventory_2, const InventoryScreen()),
          _item(context, 'كروت الشبكة', Icons.wifi, const MikrotikScreen()),
          _item(context, 'الخزنة', Icons.savings, const TreasuryScreen()),
          _item(context, 'التقارير', Icons.bar_chart, const ReportsScreen()),
          _item(context, 'دفتر الاجل', Icons.book, const DebtScreen()),
          _item(context, 'المصروفات', Icons.money_off, const ExpensesScreen()),
          _item(context, 'المكن', Icons.build, const MachinesScreen()),
          _item(context, 'الاعدادات', Icons.settings, const SettingsScreen()),
        ]),
      ]),
    );
  }

  Widget _stat(String t, double v) => Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(color: AppColors.muted, fontSize: 12)), Text(v.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))]));
  Widget _item(BuildContext c, String t, IconData i, Widget p) => InkWell(onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => p)), child: Container(decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(i, color: AppColors.gold, size: 28), const SizedBox(height: 8), Text(t, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))])));
}
