import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class WalletsScreen extends StatelessWidget {
  const WalletsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final wallets = [
      {'name': 'فودافون كاش', 'num': '01016620065'},
      {'name': 'انستا باي', 'num': '01141418040'},
    ];
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(backgroundColor: AppColors.emeraldDark, title: const Text('المحافظ', style: TextStyle(color: Colors.white)), centerTitle: true, automaticallyImplyLeading: false),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: wallets.length,
        itemBuilder: (context, i) {
          final w = wallets[i];
          return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(w['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(w['num']!, style: const TextStyle(color: AppColors.gold, fontSize: 18))]));
        },
      ),
    );
  }
}
