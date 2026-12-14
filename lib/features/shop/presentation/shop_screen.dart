import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(backgroundColor: AppColors.emeraldDark, title: const Text('المحل', style: TextStyle(color: Colors.white)), centerTitle: true, automaticallyImplyLeading: false),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))), child: const Row(children: [Expanded(child: Text('جراب موبايل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), Text('75 EGP', style: TextStyle(color: AppColors.gold))])),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))), child: const Row(children: [Expanded(child: Text('شاحن', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), Text('150 EGP', style: TextStyle(color: AppColors.gold))])),
        ],
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: AppColors.gold, onPressed: () {}, child: const Icon(Icons.add, color: Color(0xFF062A1F))),
    );
  }
}
