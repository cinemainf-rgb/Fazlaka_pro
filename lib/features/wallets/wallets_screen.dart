import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class WalletsScreen extends StatelessWidget {
  const WalletsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('المحافظ', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _wallet('فودافون كاش', '01016620065', '12,450 EGP', Icons.phone_android_rounded),
          const SizedBox(height: 12),
          _wallet('انستا باي', '01141418040', '8,200 EGP', Icons.account_balance_rounded),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('إضافة محفظة'))),
        ],
      ),
    );
  }

  Widget _wallet(String name, String number, String balance, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
      child: Row(
        children: [
          Container(width: 52, height: 52, decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: AppColors.gold)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Text(number, style: const TextStyle(color: AppColors.textMuted)),
          ])),
          Text(balance, style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w900, fontSize: 16)),
        ],
      ),
    );
  }
}
