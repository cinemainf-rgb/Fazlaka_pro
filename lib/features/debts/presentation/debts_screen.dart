import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class DebtsScreen extends StatefulWidget {
  const DebtsScreen({super.key});
  @override
  State<DebtsScreen> createState() => _DebtsScreenState();
}

class _DebtsScreenState extends State<DebtsScreen> {
  final List<Map<String, String>> _debts = [
    {'name': 'احمد محمد', 'amount': '500 EGP', 'date': 'اليوم'},
    {'name': 'محمود علي', 'amount': '1200 EGP', 'date': 'امبارح'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        title: const Text('الديون / الأجل', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _debts.length,
        itemBuilder: (context, i) {
          final d = _debts[i];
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
                      Text(d['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('المبلغ: ${d['amount']}', style: const TextStyle(color: AppColors.gold)),
                      Text('التاريخ: ${d['date']}', style: const TextStyle(color: Colors.white60, fontSize: 12)),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold),
                  onPressed: () {},
                  child: const Text('سدد', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: () {},
        child: const Icon(Icons.add, color: Color(0xFF062A1F)),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold, padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: () {},
          child: const Text('حفظ الدين', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
