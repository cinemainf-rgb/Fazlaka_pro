import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';

class TreasuryScreen extends StatelessWidget {
  const TreasuryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('الخزنة')), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)), child: Column(children: [const Text('رصيد الخزنة', style: TextStyle(color: AppColors.muted)), Text('${DbService.cash.toStringAsFixed(0)} EGP', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.goldLight))]))])));
  }
}
