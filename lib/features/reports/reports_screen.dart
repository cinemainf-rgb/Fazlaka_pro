import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ops = Hive.box(DbService.operationsBox).values.map((e) => Map<dynamic, dynamic>.from(e as Map)).toList();
    final totalProfit = ops.fold(0.0, (s, e) => s + ((e['profit'] as num?)?.toDouble() ?? 0));
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('التقارير')), body: ListView(padding: const EdgeInsets.all(16), children: [Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)), child: Text('اجمالي الارباح المحققة: ${totalProfit.toStringAsFixed(0)} EGP', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.goldLight))), const SizedBox(height: 16), ...ops.map((o) => ListTile(title: Text(o['type']?.toString() ?? '', style: const TextStyle(color: Colors.white)), subtitle: Text(o['date']?.toString() ?? '', style: const TextStyle(color: AppColors.muted)), trailing: Text('${((o['amount'] as num?)?.toDouble() ?? 0).toStringAsFixed(0)} EGP', style: const TextStyle(color: AppColors.goldLight))))]));
  }
}
