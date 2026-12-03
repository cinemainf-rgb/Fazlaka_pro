import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class MachinesScreen extends StatelessWidget {
  const MachinesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('المكن')), body: const Center(child: Text('المكن - قريبا', style: TextStyle(color: AppColors.muted))));
  }
}
