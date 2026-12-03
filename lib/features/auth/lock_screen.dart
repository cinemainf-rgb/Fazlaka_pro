import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/services/auth_service.dart';
import '../dashboard/dashboard_screen.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});
  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  String _pin = '';
  bool _hasPin = false;

  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async { _hasPin = await AuthService.hasPin(); setState(() {}); }
  void _open() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardScreen()));

  void _tap(String d) {
    if (_pin.length >= 6) return;
    setState(() => _pin += d);
  }

  Future<void> _confirm() async {
    if (_pin.length < 4) return;
    if (!_hasPin) { await AuthService.setPin(_pin); _open(); return; }
    if (await AuthService.checkPin(_pin)) { _open(); } else { setState(() => _pin = ''); if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('PIN غير صحيح'))); }
  }

  Future<void> _bio() async {
    if (!_hasPin) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('انشئ PIN اولا'))); return; }
    if (!await AuthService.canBiometric()) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('لا توجد بصمة مسجلة'))); return; }
    if (await AuthService.authBiometric()) _open();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(children: [
        const SizedBox(height: 32),
        Container(width: 72, height: 72, decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(18)), child: const Center(child: Text('F', style: TextStyle(color: Colors.black, fontSize: 36, fontWeight: FontWeight.bold)))),
        const SizedBox(height: 16),
        const Text('FAZLAKA PRO', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const Text('نظام إدارة المحل', style: TextStyle(color: AppColors.muted)),
        const Spacer(),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(6, (i) => Container(margin: const EdgeInsets.all(6), width: 14, height: 14, decoration: BoxDecoration(shape: BoxShape.circle, color: i < _pin.length ? AppColors.gold : Colors.white24)))),
        const SizedBox(height: 24),
        GridView.builder(shrinkWrap: true, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1.4), itemCount: 12, itemBuilder: (_, i) {
          if (i == 9) return const SizedBox();
          if (i == 10) return _key('0');
          if (i == 11) return IconButton(onPressed: () => setState(() { if (_pin.isNotEmpty) _pin = _pin.substring(0, _pin.length - 1); }), icon: const Icon(Icons.backspace));
          return _key('${i + 1}');
        }),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _confirm, child: Text(_hasPin ? 'دخول' : 'انشاء PIN ودخول'))),
        const SizedBox(height: 8),
        OutlinedButton.icon(onPressed: _bio, icon: const Icon(Icons.fingerprint, color: AppColors.gold), label: const Text('دخول بالبصمة', style: TextStyle(color: Colors.white)), style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.gold), minimumSize: const Size(double.infinity, 50))),
      ]))),
    );
  }

  Widget _key(String d) => InkWell(onTap: () => _tap(d), borderRadius: BorderRadius.circular(12), child: Container(margin: const EdgeInsets.all(4), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)), child: Center(child: Text(d, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)))));
}
