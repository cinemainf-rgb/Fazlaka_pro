import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('الصيانة', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))), body: const Center(child: Text('الصيانة - قريباً', style: TextStyle(color: Colors.white))));
  }
}
