import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NetworkScreen extends StatelessWidget {
  const NetworkScreen({super.key});
  final List<Map<String, dynamic>> packages = const [
    {'price': '20', 'gb': '2GB', 'days': '3 أيام'},
    {'price': '50', 'gb': '8GB', 'days': '15 يوم'},
    {'price': '100', 'gb': '20GB', 'days': '30 يوم'},
    {'price': '200', 'gb': '45GB', 'days': '30 يوم'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('الشبكة', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.borderLight)),
            child: const Row(
              children: [
                Icon(Icons.router_rounded, color: AppColors.gold, size: 32),
                SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('MikroTik 5.18', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text('10.10.10.1 - متصل', style: TextStyle(color: AppColors.textMuted)),
                ]),
                Spacer(),
                Icon(Icons.circle, color: AppColors.success, size: 12),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('باقات الشبكة', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...packages.map((p) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.borderLight)),
            child: Row(
              children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
                  child: Center(child: Text('${p['price']}', style: const TextStyle(color: AppColors.gold, fontSize: 20, fontWeight: FontWeight.w900))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${p['gb']} - ${p['days']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const Text('رقم فقط بدون باسورد', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                ])),
                ElevatedButton(onPressed: () {}, child: const Text('بيع')),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
