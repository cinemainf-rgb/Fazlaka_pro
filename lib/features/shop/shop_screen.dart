import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('المحل', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))), body: const Center(child: Text('المحل - قريباً', style: TextStyle(color: Colors.white))));
  }
}
