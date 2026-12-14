import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'لوحة التحكم - الرئيسية',
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 24,
          color: AppColors.gold,
        ),
      ),
    );
  }
}
