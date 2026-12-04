import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/mikrotik/mikrotik_service.dart';

class MikrotikScreen extends StatefulWidget {
  const MikrotikScreen({super.key});
  @override
  State<MikrotikScreen> createState() => _MikrotikScreenState();
}

class _MikrotikScreenState extends State<MikrotikScreen> {
  final _ip = TextEditingController(text: '10.10.10.1');
  final _user = TextEditingController(text: 'admin');
  final _pass = TextEditingController();
  final _renew = TextEditingController();
  final _svc = MikrotikService();

  final _profiles = [
    {'price': '20', 'quota': '2 GB', 'days': '3 ايام'},
    {'price': '50', 'quota': '8 GB', 'days': '15 يوم'},
    {'price': '100', 'quota': '20 GB', 'days': '30 يوم'},
    {'price': '200', 'quota': '45 GB', 'days': '30 يوم'},
  ];

  Widget _field(TextEditingController c, String label, {bool pass = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(14)),
      child: TextField(
        controller: c,
        obscureText: pass,
        decoration: InputDecoration(labelText: label, border: InputBorder.none, labelStyle: const TextStyle(color: AppColors.muted)),
        style: const TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }

  Future<void> _test() async {
    final ok = await _svc.testConnection(_ip.text, _user.text, _pass.text);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'متصل' : 'فشل الاتصال')));
  }

  Future<void> _create(String price) async {
    final code = DateTime.now().millisecondsSinceEpoch.toString().substring(6);
    final ok = await _svc.createUser(ip: _ip.text, user: _user.text, pass: _pass.text, code: code, profile: price);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'تم انشاء كارت $code' : 'فشل الانشاء')));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('كروت الشبكة')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _field(_ip, 'IP'),
            _field(_user, 'Username'),
            _field(_pass, 'Password', pass: true),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: _test, child: const Text('اختبار الاتصال')),
            ),
            const SizedBox(height: 16),
            _field(_renew, 'رقم المشترك للتجديد - اتركه فاضي لكارت جديد'),
            const SizedBox(height: 8),
            const Text('البروفايلات', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            ..._profiles.map((p) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('باقة ${p['price']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                          const SizedBox(height: 4),
                          Text(p['days']!, style: const TextStyle(color: AppColors.muted, fontSize: 15)),
                        ],
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(p['quota']!, style: const TextStyle(color: AppColors.goldLight, fontWeight: FontWeight.bold, fontSize: 20)),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(onPressed: () => _create(p['price']!), child: const Text('انشاء')),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
