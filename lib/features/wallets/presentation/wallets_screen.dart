import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class WalletsScreen extends StatefulWidget {
  const WalletsScreen({super.key});
  @override
  State<WalletsScreen> createState() => _WalletsScreenState();
}

class _WalletsScreenState extends State<WalletsScreen> {
  int _selectedWallet = 0;
  bool _autoSync = true;

  final List<Map<String, dynamic>> _wallets = [
    {'name': 'انستا باي', 'number': '01016620065', 'balance': 18450.0, 'type': 'instapay', 'color': Color(0xFF6C2BD9), 'icon': Icons.flash_on, 'tx': 142},
    {'name': '【entity-فودافون¦canonical_name=فودافون】 كاش 1', 'number': '01016620065', 'balance': 7230.0, 'type': 'vodafone', 'color': Color(0xFFE60000), 'icon': Icons.phone_android, 'tx': 89},
    {'name': '【entity-فودافون¦canonical_name=فودافون】 كاش 2', 'number': '01141418040', 'balance': 3150.0, 'type': 'vodafone', 'color': Color(0xFFE60000), 'icon': Icons.phone_android, 'tx': 34},
  ];

  final List<Map<String, dynamic>> _transactions = [
    {'title': 'استلام من أحمد - 【entity-فودافون¦canonical_name=فودافون】 كاش', 'time': 'منذ 5 دقايق', 'amount': 500.0, 'isIn': true, 'wallet': '【entity-فودافون¦canonical_name=فودافون】 كاش 1', 'sms': true},
    {'title': 'تحويل انستا باي - مصطفى', 'time': 'منذ 20 دقيقة', 'amount': 1200.0, 'isIn': true, 'wallet': 'انستا باي', 'sms': true},
    {'title': 'شحن رصيد - اتصالات', 'time': 'منذ 1 ساعة', 'amount': 100.0, 'isIn': false, 'wallet': 'انستا باي', 'sms': false},
    {'title': 'استلام من محمود - 【entity-فودافون¦canonical_name=فودافون】', 'time': 'منذ 2 ساعة', 'amount': 250.0, 'isIn': true, 'wallet': '【entity-فودافون¦canonical_name=فودافون】 كاش 2', 'sms': true},
    {'title': 'دفع فاتورة نت', 'time': 'منذ 3 ساعات', 'amount': 350.0, 'isIn': false, 'wallet': '【entity-فودافون¦canonical_name=فودافون】 كاش 1', 'sms': false},
    {'title': 'استلام من سارة - انستا', 'time': 'أمس', 'amount': 800.0, 'isIn': true, 'wallet': 'انستا باي', 'sms': true},
  ];

  double get _totalBalance => _wallets.fold(0.0, (sum, w) => sum + (w['balance'] as double));
  double get _todayIn => _transactions.where((t) => t['isIn'] == true).fold(0.0, (sum, t) => sum + (t['amount'] as double));
  double get _todayOut => _transactions.where((t) => t['isIn'] == false).fold(0.0, (sum, t) => sum + (t['amount'] as double));

  @override
  Widget build(BuildContext context) {
    final wallet = _wallets[_selectedWallet];
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.wallet, color: AppColors.gold),
            SizedBox(width: 8),
            Text('المحافظ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.sync, color: AppColors.gold), onPressed: _syncSMS),
          IconButton(icon: const Icon(Icons.add, color: AppColors.gold), onPressed: _addWallet),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // إجمالي المحافظ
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
                  const Row(
                    children: [
                      Text('إجمالي المحافظ', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
                      Spacer(),
                      Text('FAZLAKA', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold, letterSpacing: 2)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(_totalBalance.toStringAsFixed(0), style: const TextStyle(color: Color(0xFF062A1F), fontSize: 42, fontWeight: FontWeight.bold)),
                  const Text('جنيه مصري', style: TextStyle(color: Color(0xFF062A1F), fontSize: 12)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _goldStat('داخل اليوم', '+${_todayIn.toStringAsFixed(0)}', Icons.arrow_downward),
                      const SizedBox(width: 10),
                      _goldStat('خارج اليوم', '-${_todayOut.toStringAsFixed(0)}', Icons.arrow_upward),
                      const SizedBox(width: 10),
                      _goldStat('محافظ', '${_wallets.length}', Icons.wallet),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // مفتاح المزامنة التلقائية
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
              child: Row(
                children: [
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.sms, color: AppColors.gold, size: 20)),
                  const SizedBox(width: 10),
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('تسجيل تلقائي من الرسائل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)), Text('أي رسالة تحويل هتتسجل لوحدها', style: TextStyle(color: AppColors.textLight, fontSize: 11))])),
                  Switch(value: _autoSync, activeColor: AppColors.gold, onChanged: (v) => setState(() => _autoSync = v)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('محافظي', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _wallets.length,
                itemBuilder: (context, i) {
                  final w = _wallets[i];
                  final selected = _selectedWallet == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedWallet = i),
                    child: Container(
                      width: 260,
                      margin: const EdgeInsets.only(left: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.gold : AppColors.emerald,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: selected ? AppColors.gold : AppColors.gold.withOpacity(0.25), width: 2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: selected ? Colors.black.withOpacity(0.15) : (w['color'] as Color).withOpacity(0.2), borderRadius: BorderRadius.circular(10)), child: Icon(w['icon'] as IconData, color: selected ? const Color(0xFF062A1F) : w['color'] as Color, size: 22)),
                              const Spacer(),
                              if (selected) const Icon(Icons.check_circle, color: Color(0xFF062A1F)),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(w['name'], style: TextStyle(color: selected ? const Color(0xFF062A1F) : Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(w['number'], style: TextStyle(color: selected ? const Color(0xFF062A1F).withOpacity(0.7) : AppColors.textLight, fontSize: 13)),
                          const Spacer(),
                          Text('${(w['balance'] as double).toStringAsFixed(0)} جنيه', style: TextStyle(color: selected ? const Color(0xFF062A1F) : AppColors.gold, fontSize: 20, fontWeight: FontWeight.bold)),
                          Text('${w['tx']} عملية', style: TextStyle(color: selected ? const Color(0xFF062A1F).withOpacity(0.7) : AppColors.textLight, fontSize: 11)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _actionBtn(Icons.arrow_downward, 'استلام', AppColors.success, () {})),
                const SizedBox(width: 10),
                Expanded(child: _actionBtn(Icons.arrow_upward, 'تحويل', Colors.orange, () {})),
                const SizedBox(width: 10),
                Expanded(child: _actionBtn(Icons.receipt, 'كشف حساب', AppColors.gold, () {})),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text('عمليات ${wallet['name']}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const Spacer(),
                TextButton(onPressed: () {}, child: const Text('عرض الكل', style: TextStyle(color: AppColors.gold))),
              ],
            ),
            const SizedBox(height: 8),
            ..._transactions.where((t) => t['wallet'] == wallet['name'] || _selectedWallet == 0).map((t) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.gold.withOpacity(0.2))),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: (t['isIn'] as bool ? AppColors.success : Colors.red).withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                        child: Icon(t['isIn'] as bool ? Icons.arrow_downward : Icons.arrow_upward, color: t['isIn'] as bool ? AppColors.success : Colors.red, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t['title'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)), Row(children: [Text(t['time'], style: const TextStyle(color: AppColors.textLight, fontSize: 11)), if (t['sms'] == true) ...[const SizedBox(width: 6), Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.2), borderRadius: BorderRadius.circular(8)), child: const Text('SMS', style: TextStyle(color: AppColors.gold, fontSize: 9, fontWeight: FontWeight.bold)))]])])),
                      Text('${t['isIn'] as bool ? '+' : '-'}${(t['amount'] as double).toStringAsFixed(0)}', style: TextStyle(color: t['isIn'] as bool ? AppColors.success : Colors.red, fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                )),
            const SizedBox(height: 30),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: _addTransaction,
        child: const Icon(Icons.add, color: Color(0xFF062A1F), size: 28),
      ),
    );
  }

  Widget _goldStat(String label, String value, IconData icon) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(color: Colors.black.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Column(children: [Icon(icon, color: const Color(0xFF062A1F), size: 16), const SizedBox(height: 4), Text(value, style: const TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(color: Color(0xFF062A1F), fontSize: 10))]),
        ),
      );

  Widget _actionBtn(IconData icon, String label, Color color, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
          child: Column(children: [Icon(icon, color: color, size: 22), const SizedBox(height: 6), Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))]),
        ),
      );

  void _syncSMS() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جارى قراءة رسائل فودافون كاش وانستا باي...'), backgroundColor: AppColors.success));
  }

  void _addWallet() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.emerald,
        title: const Text('محفظة جديدة', style: TextStyle(color: Colors.white)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'اسم المحفظة', labelStyle: TextStyle(color: AppColors.textLight))),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'رقم الموبايل', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.phone),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء', style: TextStyle(color: AppColors.textLight))),
          ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold), child: const Text('إضافة', style: TextStyle(color: Color(0xFF062A1F)))),
        ],
      ),
    );
  }

  void _addTransaction() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('إضافة عملية جديدة - هتتربط بالرسائل تلقائي')));
  }
}
