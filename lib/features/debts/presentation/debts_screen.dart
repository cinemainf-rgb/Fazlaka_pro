import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DebtsScreen extends StatefulWidget {
  const DebtsScreen({super.key});
  @override
  State<DebtsScreen> createState() => _DebtsScreenState();
}

class _DebtsScreenState extends State<DebtsScreen> {
  String _filter = 'الكل';

  final List<Map<String, dynamic>> _debts = [
    {'name': 'أحمد محمد', 'phone': '01012345678', 'amount': 500.0, 'paid': 200.0, 'date': '2026-12-10', 'note': 'شاحن + جراب', 'late': false},
    {'name': 'محمود علي', 'phone': '01198765432', 'amount': 1200.0, 'paid': 0.0, 'date': '2026-12-05', 'note': 'صيانة موبايل', 'late': true},
    {'name': 'سارة حسن', 'phone': '01234567890', 'amount': 350.0, 'paid': 350.0, 'date': '2026-12-12', 'note': 'سماعة', 'late': false},
    {'name': 'كريم سامي', 'phone': '01055554444', 'amount': 800.0, 'paid': 300.0, 'date': '2026-12-08', 'note': 'كارت شبكة 200 + شاحن', 'late': false},
    {'name': 'مصطفى رضا', 'phone': '01511112222', 'amount': 250.0, 'paid': 0.0, 'date': '2026-12-01', 'note': 'سكرينة', 'late': true},
  ];

  double get _totalDebts => _debts.fold(0.0, (s, d) => s + ((d['amount'] as double) - (d['paid'] as double)));
  double get _totalPaid => _debts.fold(0.0, (s, d) => s + (d['paid'] as double));
  double get _totalAll => _debts.fold(0.0, (s, d) => s + (d['amount'] as double));

  List<Map<String, dynamic>> get _filtered {
    if (_filter == 'متبقي') return _debts.where((d) => (d['amount'] as double) > (d['paid'] as double)).toList();
    if (_filter == 'مسدد') return _debts.where((d) => (d['amount'] as double) == (d['paid'] as double)).toList();
    if (_filter == 'متأخر') return _debts.where((d) => d['late'] == true).toList();
    return _debts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: const Row(children: [Icon(Icons.people, color: AppColors.gold), SizedBox(width: 8), Text('الديون والأجل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
        actions: [IconButton(icon: const Icon(Icons.search, color: AppColors.gold), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8941F)]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: AppColors.gold.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('إجمالي المتبقي علي الناس', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(_totalDebts.toStringAsFixed(0), style: const TextStyle(color: Color(0xFF062A1F), fontSize: 42, fontWeight: FontWeight.bold)),
                  const Text('جنيه مصري', style: TextStyle(color: Color(0xFF062A1F), fontSize: 12)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _goldStat('إجمالي الديون', _totalAll.toStringAsFixed(0)),
                      const SizedBox(width: 10),
                      _goldStat('تم سداده', _totalPaid.toStringAsFixed(0)),
                      const SizedBox(width: 10),
                      _goldStat('عملاء', '${_debts.length}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['الكل', 'متبقي', 'مسدد', 'متأخر'].map((f) => GestureDetector(
                  onTap: () => setState(() => _filter = f),
                  child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                    decoration: BoxDecoration(color: _filter == f ? AppColors.gold : AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
                    child: Text(f, style: TextStyle(color: _filter == f ? const Color(0xFF062A1F) : Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 16),
            ..._filtered.map((d) {
              final remaining = (d['amount'] as double) - (d['paid'] as double);
              final progress = (d['paid'] as double) / (d['amount'] as double);
              final isDone = remaining == 0;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: isDone ? AppColors.success.withOpacity(0.4) : d['late'] == true ? Colors.red.withOpacity(0.4) : AppColors.gold.withOpacity(0.25))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.gold.withOpacity(0.2),
                          radius: 24,
                          child: Text((d['name'] as String).substring(0, 1), style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 20)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(d['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)), Text(d['phone'], style: const TextStyle(color: AppColors.textLight, fontSize: 12))])),
                        if (d['late'] == true && !isDone) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.red.withOpacity(0.2), borderRadius: BorderRadius.circular(10)), child: const Text('متأخر', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold))),
                        if (isDone) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.success.withOpacity(0.2), borderRadius: BorderRadius.circular(10)), child: const Text('مسدد', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(d['note'], style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('المتبقي ${remaining.toStringAsFixed(0)}', style: TextStyle(color: isDone ? AppColors.success : AppColors.gold, fontWeight: FontWeight.bold, fontSize: 16)),
                        const Spacer(),
                        Text('من ${ (d['amount'] as double).toStringAsFixed(0)} جنيه', style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(value: progress, backgroundColor: Colors.black.withOpacity(0.3), valueColor: AlwaysStoppedAnimation(isDone ? AppColors.success : AppColors.gold), minHeight: 8),
                    ),
                    const SizedBox(height: 6),
                    Text('تم سداد ${(d['paid'] as double).toStringAsFixed(0)} من ${(d['amount'] as double).toStringAsFixed(0)} - ${d['date']}', style: const TextStyle(color: AppColors.textLight, fontSize: 11)),
                    if (!isDone) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: ElevatedButton.icon(onPressed: () => _pay(d), icon: const Icon(Icons.payments, size: 16, color: Color(0xFF062A1F)), label: const Text('سداد', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)), style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
                          const SizedBox(width: 8),
                          Expanded(child: OutlinedButton.icon(onPressed: () => _call(d), icon: const Icon(Icons.phone, size: 16, color: AppColors.gold), label: const Text('اتصال', style: TextStyle(color: AppColors.gold)), style: OutlinedButton.styleFrom(side: BorderSide(color: AppColors.gold.withOpacity(0.4)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
                          const SizedBox(width: 8),
                          Expanded(child: OutlinedButton.icon(onPressed: () => _remind(d), icon: const Icon(Icons.message, size: 16, color: Colors.white), label: const Text('تذكير', style: TextStyle(color: Colors.white)), style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.white.withOpacity(0.3)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            }).toList(),
            const SizedBox(height: 70),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.gold,
        onPressed: _addDebt,
        icon: const Icon(Icons.add, color: Color(0xFF062A1F)),
        label: const Text('دين جديد', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _goldStat(String label, String value) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(color: Colors.black.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Column(children: [Text(value, style: const TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold, fontSize: 15)), Text(label, style: const TextStyle(color: Color(0xFF062A1F), fontSize: 10))]),
        ),
      );

  void _pay(Map<String, dynamic> d) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.emerald,
        title: Text('سداد - ${d['name']}', style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('المتبقي: ${((d['amount'] as double) - (d['paid'] as double)).toStringAsFixed(0)} جنيه', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 14),
            const TextField(decoration: InputDecoration(labelText: 'المبلغ المدفوع', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
            const SizedBox(height: 10),
            Row(children: [Expanded(child: _payQuick('100')), Expanded(child: _payQuick('200')), Expanded(child: _payQuick('500'))]),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء', style: TextStyle(color: AppColors.textLight))),
          ElevatedButton(onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تسجيل السداد بنجاح'), backgroundColor: AppColors.success)); }, style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold), child: const Text('تأكيد السداد', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _payQuick(String v) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(border: Border.all(color: AppColors.gold.withOpacity(0.4)), borderRadius: BorderRadius.circular(10)),
        child: Center(child: Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      );

  void _call(Map<String, dynamic> d) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('جارى الاتصال بـ ${d['name']} - ${d['phone']}')));

  void _remind(Map<String, dynamic> d) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم إرسال رسالة تذكير لـ ${d['name']}')));

  void _addDebt() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.emerald,
        title: const Text('دين جديد', style: TextStyle(color: Colors.white)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'اسم العميل', labelStyle: TextStyle(color: AppColors.textLight))),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'رقم الموبايل', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.phone),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'المبلغ', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'ملاحظة - ايه اللي اخده؟', labelStyle: TextStyle(color: AppColors.textLight))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء', style: TextStyle(color: AppColors.textLight))),
          ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold), child: const Text('حفظ الدين', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}
