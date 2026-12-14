import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
class DebtsScreen extends StatelessWidget {
  const DebtsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('الديون', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))), body: const Center(child: Text('الديون - قريباً', style: TextStyle(color: Colors.white))));
  }
}
