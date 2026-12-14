import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _period = 'اليوم';

  final List<Map<String, dynamic>> _daily = [
    {'day': 'السبت', 'sales': 12480.0, 'profit': 4320.0, 'cards': 42},
    {'day': 'الجمعة', 'sales': 9870.0, 'profit': 3210.0, 'cards': 31},
    {'day': 'الخميس', 'sales': 11200.0, 'profit': 3980.0, 'cards': 38},
    {'day': 'الأربعاء', 'sales': 8450.0, 'profit': 2760.0, 'cards': 27},
    {'day': 'الثلاثاء', 'sales': 15300.0, 'profit': 5400.0, 'cards': 51},
    {'day': 'الاثنين', 'sales': 7650.0, 'profit': 2400.0, 'cards': 22},
    {'day': 'الأحد', 'sales': 10900.0, 'profit': 3650.0, 'cards': 35},
  ];

  double get _totalSales => _daily.fold(0.0, (s, d) => s + (d['sales'] as double));
  double get _totalProfit => _daily.fold(0.0, (s, d) => s + (d['profit'] as double));
  int get _totalCards => _daily.fold(0, (s, d) => s + (d['cards'] as int));
  double get _maxSales => _daily.map((d) => d['sales'] as double).reduce((a, b) => a > b ? a : b);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: const Row(children: [Icon(Icons.bar_chart, color: AppColors.gold), SizedBox(width: 8), Text('التقارير', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
        actions: [
          IconButton(icon: const Icon(Icons.share, color: AppColors.gold), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جارى مشاركة التقرير')))),
          IconButton(icon: const Icon(Icons.print, color: AppColors.gold), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جارى طباعة التقرير على RazyTech-5890IV')))),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['اليوم', 'هذا الأسبوع', 'هذا الشهر', 'كل الوقت'].map((p) => GestureDetector(
                  onTap: () => setState(() => _period = p),
                  child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                    decoration: BoxDecoration(color: _period == p ? AppColors.gold : AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
                    child: Text(p, style: TextStyle(color: _period == p ? const Color(0xFF062A1F) : Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8941F)]), borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('مبيعات $_period', style: const TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(_totalSales.toStringAsFixed(0), style: const TextStyle(color: Color(0xFF062A1F), fontSize: 38, fontWeight: FontWeight.bold)),
                  const Text('جنيه مصري', style: TextStyle(color: Color(0xFF062A1F), fontSize: 12)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _goldStat('الربح', _totalProfit.toStringAsFixed(0)),
                      const SizedBox(width: 10),
                      _goldStat('كروت', '$_totalCards'),
                      const SizedBox(width: 10),
                      _goldStat('متوسط يومي', (_totalSales / 7).toStringAsFixed(0)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('مبيعات الأسبوع', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
              child: Column(
                children: _daily.map((d) {
                  final pct = (d['sales'] as double) / _maxSales;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        SizedBox(width: 55, child: Text(d['day'], style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(value: pct, backgroundColor: Colors.black.withOpacity(0.3), valueColor: const AlwaysStoppedAnimation(AppColors.gold), minHeight: 18),
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(width: 70, child: Text('${(d['sales'] as double).toStringAsFixed(0)}', textAlign: TextAlign.left, style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 13))),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _breakdown('كروت شبكة', '58%', '12480', Icons.wifi, AppColors.gold)),
                const SizedBox(width: 12),
                Expanded(child: _breakdown('متجر', '27%', '5800', Icons.store, Colors.green)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _breakdown('صيانة', '10%', '2150', Icons.build, Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _breakdown('تحويلات', '5%', '1075', Icons.swap_horiz, Colors.orange)),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [Icon(Icons.account_balance_wallet, color: AppColors.gold), SizedBox(width: 8), Text('ملخص المحافظ والديون', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
                  const SizedBox(height: 12),
                  _row('إجمالي المحافظ', '28830 جنيه', AppColors.gold),
                  _row('إجمالي الديون المتبقية', '2150 جنيه', Colors.red),
                  _row('مصاريف اليوم - شحن + أعطال', '850 جنيه', Colors.orange),
                  _row('صافي اليوم', '3470 جنيه', AppColors.success),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جارى عمل نسخة احتياطية - محلي يومي + Drive أسبوعي'), backgroundColor: AppColors.success)),
                icon: const Icon(Icons.backup, color: Color(0xFF062A1F)),
                label: const Text('عمل نسخة احتياطية الآن', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _goldStat(String label, String value) => Expanded(
        child: Container(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8), decoration: BoxDecoration(color: Colors.black.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Column(children: [Text(value, style: const TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(color: Color(0xFF062A1F), fontSize: 10))])),
      );

  Widget _breakdown(String title, String pct, String amount, IconData icon, Color color) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Icon(icon, color: color, size: 20), const Spacer(), Text(pct, style: TextStyle(color: color, fontWeight: FontWeight.bold))]),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text('$amount جنيه', style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
          ],
        ),
      );

  Widget _row(String label, String value, Color color) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(children: [Text(label, style: const TextStyle(color: Colors.white)), const Spacer(), Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold))]),
      );
}
