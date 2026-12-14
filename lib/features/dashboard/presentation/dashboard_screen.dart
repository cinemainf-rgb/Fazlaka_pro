import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(backgroundColor: AppColors.emeraldDark, title: const Text('FAZLAKA', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)), centerTitle: true, automaticallyImplyLeading: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))), child: const Column(children: [Text('اجمالي اليوم', style: TextStyle(color: Colors.white70)), SizedBox(height: 8), Text('3,450 EGP', style: TextStyle(color: AppColors.gold, fontSize: 32, fontWeight: FontWeight.bold))])),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: _card('مبيعات', '2,100 EGP')),
              const SizedBox(width: 12),
              Expanded(child: _card('كروت', '1,350 EGP')),
            ]),
          ],
        ),
      ),
    );
  }
  Widget _card(String t, String v) {
    return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20)), child: Column(children: [Text(t, style: const TextStyle(color: Colors.white70)), const SizedBox(height: 6), Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]));
  }
}
