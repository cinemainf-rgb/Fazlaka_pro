import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _period = 'اليوم';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        title: const Text('التقارير', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: ['اليوم', 'الاسبوع', 'الشهر'].map((p) {
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _period = p),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _period == p ? AppColors.gold : AppColors.emerald,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                      ),
                      child: Center(
                        child: Text(
                          p,
                          style: TextStyle(
                            color: _period == p ? AppColors.emeraldDark : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.emerald,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.gold.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  const Text('اجمالي الدخل', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  const Text('21,480 EGP', style: TextStyle(color: AppColors.gold, fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('الفترة: $_period', style: const TextStyle(color: Colors.white60, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _breakdown('12480', '%58', 'كروت شبكة', AppColors.gold),
            _breakdown('6540', '%30', 'مبيعات المحل', Colors.white),
            _breakdown('2460', '%12', 'صيانة', Colors.white70),
          ],
        ),
      ),
    );
  }

  Widget _breakdown(String amount, String percent, String title, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.emerald,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('$amount EGP - $percent', style: const TextStyle(color: Colors.white60, fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.pie_chart, color: color),
        ],
      ),
    );
  }
}
