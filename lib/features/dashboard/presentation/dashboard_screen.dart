import 'package:flutter/material.dart';
import 'dart:math';
import '../../core/constants/app_colors.dart';
import '../../auth/lock_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin {
  int _tab = 0;
  late AnimationController _anim;

  // أرقام تجريبية - هتتربط بقاعدة البيانات بعدين
  double _salesToday = 12480;
  double _profitToday = 4320;
  double _wallets = 25600;
  double _debts = 1250;
  int _cardsToday = 42;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.gold.withOpacity(0.4))),
              child: const Icon(Icons.wifi, color: AppColors.gold, size: 20),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FAZLAKA', style: TextStyle(color: AppColors.gold, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 2)),
                Text('أهلاً يا شعبان', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications, color: AppColors.gold), onPressed: () {}),
          IconButton(icon: const Icon(Icons.lock, color: Colors.white70), onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LockScreen()))),
        ],
      ),
      body: Stack(
        children: [
          // خلفية زمردي متحركة هادية
          AnimatedBuilder(
            animation: _anim,
            builder: (_, __) => Stack(
              children: [
                Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF062A1F), Color(0xFF0B3D2E), Color(0xFF114E3E)]))),
                Positioned(top: 40 + _anim.value * 14, right: -20, child: _goldCircle(110)),
                Positioned(top: 260 - _anim.value * 12, left: -15, child: _goldCircle(70)),
                Positioned(bottom: 120 + _anim.value * 10, right: 60, child: _goldCircle(44)),
              ],
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // كارت المبيعات الرئيسي
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8941F)]),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: AppColors.gold.withOpacity(0.35), blurRadius: 20, offset: const Offset(0, 10))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.account_balance_wallet, color: Color(0xFF062A1F)),
                          SizedBox(width: 6),
                          Text('مبيعات اليوم', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
                          Spacer(),
                          Text('FAZLAKA', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold, letterSpacing: 2)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(_salesToday.toStringAsFixed(0), style: const TextStyle(color: Color(0xFF062A1F), fontSize: 42, fontWeight: FontWeight.bold)),
                      const Text('جنيه مصري', style: TextStyle(color: Color(0xFF062A1F), fontSize: 12)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _goldStat('الربح', '${_profitToday.toStringAsFixed(0)}'),
                          const SizedBox(width: 12),
                          _goldStat('كروت', '$_cardsToday'),
                          const SizedBox(width: 12),
                          _goldStat('ديون', '${_debts.toStringAsFixed(0)}'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _card('المحافظ', '${_wallets.toStringAsFixed(0)} جنيه', Icons.wallet, AppColors.gold)),
                    const SizedBox(width: 12),
                    Expanded(child: _card('المتصلين', '128', Icons.wifi, AppColors.success)),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('إجراءات سريعة', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children: [
                    _quick(Icons.wifi, 'شبكة', () => _go(1)),
                    _quick(Icons.store, 'متجر', () => _go(2)),
                    _quick(Icons.wallet, 'محافظ', () => _go(3)),
                    _quick(Icons.people, 'ديون', () => _go(4)),
                    _quick(Icons.build, 'صيانة', () => _go(5)),
                    _quick(Icons.bar_chart, 'تقارير', () => _go(6)),
                    _quick(Icons.print, 'طباعة', () {}),
                    _quick(Icons.backup, 'نسخة', () {}),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.history, color: AppColors.gold, size: 18),
                          SizedBox(width: 6),
                          Text('آخر النشاط', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Spacer(),
                          Text('عرض الكل', style: TextStyle(color: AppColors.gold, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _activity('تم بيع كارت 100 جنيه', 'منذ 2 دقيقة', '+100'),
                      _activity('تم بيع جراب موبايل', 'منذ 15 دقيقة', '+85'),
                      _activity('تم استلام دين من أحمد', 'منذ 1 ساعة', '+500'),
                      _activity('تم إنشاء 10 كروت شبكة', 'منذ 2 ساعة', '10 كروت'),
                    ],
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: AppColors.emeraldDark, border: Border(top: BorderSide(color: AppColors.gold.withOpacity(0.3)))),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: AppColors.textLight,
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.wifi), label: 'الشبكة'),
            BottomNavigationBarItem(icon: Icon(Icons.store), label: 'المتجر'),
            BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'المحافظ'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
          ],
        ),
      ),
    );
  }

  void _go(int i) {
    setState(() => _tab = i);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الشاشة دي لسه بتتبني، هبعتها ورا الداشبورد')));
  }

  Widget _goldCircle(double s) => Container(width: s, height: s, decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.gold.withOpacity(0.07), border: Border.all(color: AppColors.gold.withOpacity(0.15))));

  Widget _goldStat(String label, String value) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Text(value, style: const TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Color(0xFF062A1F), fontSize: 11)),
      ]),
    ),
  );

  Widget _card(String title, String value, IconData icon, Color color) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 26),
        const SizedBox(height: 10),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
      ],
    ),
  );

  Widget _quick(IconData icon, String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.gold, size: 24),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  );

  Widget _activity(String title, String time, String amount) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.receipt, color: AppColors.gold, size: 20)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)), Text(time, style: const TextStyle(color: AppColors.textLight, fontSize: 11))])),
        Text(amount, style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}
