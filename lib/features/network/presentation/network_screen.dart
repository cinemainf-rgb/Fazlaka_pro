import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NetworkScreen extends StatefulWidget {
  const NetworkScreen({super.key});
  @override
  State<NetworkScreen> createState() => _NetworkScreenState();
}

class _NetworkScreenState extends State<NetworkScreen> {
  bool _connected = true;
  int _selectedPackage = 100;
  int _count = 1;
  bool _isGenerating = false;
  List<String> _generatedCards = [];

  final List<Map<String, dynamic>> _packages = [
    {'price': 20, 'data': '2GB', 'days': '3 أيام', 'color': Color(0xFF1DB954)},
    {'price': 50, 'data': '8GB', 'days': '15 يوم', 'color': Color(0xFF00BCD4)},
    {'price': 100, 'data': '20GB', 'days': '30 يوم', 'color': Color(0xFFD4AF37)},
    {'price': 200, 'data': '45GB', 'days': '30 يوم', 'color': Color(0xFFFF6B35)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.wifi, color: AppColors.gold),
            SizedBox(width: 8),
            Text('إدارة الشبكة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _connected ? AppColors.success.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _connected ? AppColors.success : Colors.red),
            ),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: _connected ? AppColors.success : Colors.red)),
                const SizedBox(width: 5),
                Text(_connected ? 'متصل' : 'غير متصل', style: TextStyle(color: _connected ? AppColors.success : Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // كارت الراوتر
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF0B3D2E), Color(0xFF114E3E)]),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.gold.withOpacity(0.4)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
                        child: const Icon(Icons.router, color: AppColors.gold, size: 28),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('MikroTik Router', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            Text('10.10.10.1 - admin', style: TextStyle(color: AppColors.textLight, fontSize: 12)),
                          ],
                        ),
                      ),
                      Switch(value: _connected, activeColor: AppColors.gold, onChanged: (v) => setState(() => _connected = v)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(child: _routerStat('المتصلين', '128', Icons.people)),
                      const SizedBox(width: 10),
                      Expanded(child: _routerStat('الكروت النشطة', '342', Icons.confirmation_number)),
                      const SizedBox(width: 10),
                      Expanded(child: _routerStat('السرعة', '100 Mbps', Icons.speed)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('اختر الباقة', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.1),
              itemCount: _packages.length,
              itemBuilder: (context, i) {
                final p = _packages[i];
                final selected = _selectedPackage == p['price'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedPackage = p['price']),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.gold : AppColors.emerald,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: selected ? AppColors.gold : AppColors.gold.withOpacity(0.25), width: 2),
                      boxShadow: selected ? [BoxShadow(color: AppColors.gold.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 8))] : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('${p['price']}', style: TextStyle(color: selected ? const Color(0xFF062A1F) : Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                            Text(' جنيه', style: TextStyle(color: selected ? const Color(0xFF062A1F) : AppColors.textLight, fontSize: 12)),
                            const Spacer(),
                            if (selected) const Icon(Icons.check_circle, color: Color(0xFF062A1F)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(p['data'], style: TextStyle(color: selected ? const Color(0xFF062A1F) : AppColors.gold, fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(p['days'], style: TextStyle(color: selected ? const Color(0xFF062A1F).withOpacity(0.7) : AppColors.textLight, fontSize: 12)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('عدد الكروت', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _countBtn(Icons.remove, () { if (_count > 1) setState(() => _count--); }),
                      Expanded(
                        child: Center(
                          child: Text('$_count', style: const TextStyle(color: AppColors.gold, fontSize: 32, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      _countBtn(Icons.add, () => setState(() => _count++)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _quickCount(1),
                      _quickCount(5),
                      _quickCount(10),
                      _quickCount(20),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text('الإجمالي:', style: TextStyle(color: AppColors.textLight)),
                      const Spacer(),
                      Text('${_selectedPackage * _count}', style: const TextStyle(color: AppColors.gold, fontSize: 22, fontWeight: FontWeight.bold)),
                      const Text(' جنيه', style: TextStyle(color: AppColors.textLight, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isGenerating ? null : _generateCards,
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: _isGenerating
                    ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Color(0xFF062A1F), strokeWidth: 2))
                    : Text('إنشاء $_count كارت - ${_selectedPackage * _count} جنيه', style: const TextStyle(color: Color(0xFF062A1F), fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            if (_generatedCards.isNotEmpty) ...[
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text('الكروت الجديدة', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: _printAll,
                    icon: const Icon(Icons.print, color: AppColors.gold, size: 18),
                    label: const Text('طباعة الكل', style: TextStyle(color: AppColors.gold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ..._generatedCards.map((c) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.gold.withOpacity(0.2))),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.confirmation_number, color: AppColors.gold, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(c, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)), Text('باقة $_selectedPackage جنيه - ${DateTime.now().day}/${DateTime.now().month}', style: const TextStyle(color: AppColors.textLight, fontSize: 11))])),
                        IconButton(icon: const Icon(Icons.print, color: AppColors.gold), onPressed: () => _printOne(c)),
                        IconButton(icon: const Icon(Icons.copy, color: Colors.white70), onPressed: () {}),
                      ],
                    ),
                  )),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _routerStat(String label, String value, IconData icon) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(color: Colors.black.withOpacity(0.25), borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Icon(icon, color: AppColors.gold, size: 18),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: AppColors.textLight, fontSize: 10)),
          ],
        ),
      );

  Widget _countBtn(IconData icon, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: const Color(0xFF062A1F)),
        ),
      );

  Widget _quickCount(int n) => Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _count = n),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: _count == n ? AppColors.gold : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.gold.withOpacity(0.4)),
            ),
            child: Center(child: Text('$n', style: TextStyle(color: _count == n ? const Color(0xFF062A1F) : Colors.white, fontWeight: FontWeight.bold))),
          ),
        ),
      );

  Future<void> _generateCards() async {
    setState(() => _isGenerating = true);
    await Future.delayed(const Duration(seconds: 1));
    final List<String> newCards = List.generate(_count, (i) => '${_selectedPackage}${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}${i + 1}');
    setState(() {
      _generatedCards = [...newCards, ..._generatedCards];
      _isGenerating = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم إنشاء $_count كارت باقة $_selectedPackage بنجاح'), backgroundColor: AppColors.success));
    }
  }

  void _printOne(String code) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('جارى طباعة الكارت $code على RazyTech-5890IV')));
    // هنا هتتربط بالبلوتوث برينتر بعدين
  }

  void _printAll() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('جارى طباعة ${_generatedCards.length} كارت')));
  }
}
