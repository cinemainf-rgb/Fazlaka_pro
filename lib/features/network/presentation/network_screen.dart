import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class NetworkScreen extends StatelessWidget {
  const NetworkScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final packages = [
      {'name': '20 EGP - 2GB - 3 ايام', 'price': '20'},
      {'name': '50 EGP - 8GB - 15 يوم', 'price': '50'},
      {'name': '100 EGP - 20GB - 30 يوم', 'price': '100'},
      {'name': '200 EGP - 45GB - 30 يوم', 'price': '200'},
    ];
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(backgroundColor: AppColors.emeraldDark, title: const Text('كروت الشبكة', style: TextStyle(color: Colors.white)), centerTitle: true, automaticallyImplyLeading: false),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: packages.length,
        itemBuilder: (context, i) {
          final p = packages[i];
          return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))), child: Row(children: [Expanded(child: Text(p['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold), onPressed: () {}, child: const Text('طباعة', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)))]));
        },
      ),
    );
  }
}
