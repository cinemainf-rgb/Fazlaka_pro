import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});
  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  String _filter = 'الكل';

  final List<Map<String, dynamic>> _orders = [
    {'id': 'M-101', 'customer': 'أحمد سعيد', 'phone': '01011112222', 'device': '【entity-Oppo¦canonical_name=Oppo】 A78', 'problem': 'شاشة مكسورة', 'status': 'pending', 'cost': 450.0, 'paid': 0.0, 'date': '2026-12-14'},
    {'id': 'M-102', 'customer': 'منى عبد الله', 'phone': '01122223333', 'device': '【entity-Samsung¦canonical_name=Samsung】 A15', 'problem': 'سوفت وير + تهنيج', 'status': 'inProgress', 'cost': 150.0, 'paid': 50.0, 'date': '2026-12-13'},
    {'id': 'M-103', 'customer': 'كريم حسن', 'phone': '01233334444', 'device': 'iPhone 11', 'problem': 'بطارية بتفضى بسرعة', 'status': 'completed', 'cost': 600.0, 'paid': 600.0, 'date': '2026-12-12'},
    {'id': 'M-104', 'customer': 'يوسف محمد', 'phone': '01044445555', 'device': '【entity-Redmi¦canonical_name=Redmi】 Note 13', 'problem': 'سوكت شحن', 'status': 'delivered', 'cost': 200.0, 'paid': 200.0, 'date': '2026-12-11'},
    {'id': 'M-105', 'customer': 'نور الهدى', 'phone': '01566667777', 'device': '【entity-Realme¦canonical_name=Realme】 C55', 'problem': 'مايك مش شغال', 'status': 'pending', 'cost': 120.0, 'paid': 0.0, 'date': '2026-12-14'},
  ];

  String _statusLabel(String s) {
    switch (s) {
      case 'pending': return 'قيد الانتظار';
      case 'inProgress': return 'جارى العمل';
      case 'completed': return 'جاهز للتسليم';
      case 'delivered': return 'تم التسليم';
      default: return s;
    }
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'pending': return Colors.orange;
      case 'inProgress': return Colors.blue;
      case 'completed': return AppColors.success;
      case 'delivered': return AppColors.gold;
      default: return Colors.grey;
    }
  }

  IconData _statusIcon(String s) {
    switch (s) {
      case 'pending': return Icons.hourglass_empty;
      case 'inProgress': return Icons.build;
      case 'completed': return Icons.check_circle;
      case 'delivered': return Icons.done_all;
      default: return Icons.info;
    }
  }

  List<Map<String, dynamic>> get _filtered {
    if (_filter == 'الكل') return _orders;
    if (_filter == 'قيد الانتظار') return _orders.where((o) => o['status'] == 'pending').toList();
    if (_filter == 'جارى العمل') return _orders.where((o) => o['status'] == 'inProgress').toList();
    if (_filter == 'جاهز') return _orders.where((o) => o['status'] == 'completed').toList();
    if (_filter == 'تم التسليم') return _orders.where((o) => o['status'] == 'delivered').toList();
    return _orders;
  }

  @override
  Widget build(BuildContext context) {
    final pending = _orders.where((o) => o['status'] == 'pending').length;
    final inProg = _orders.where((o) => o['status'] == 'inProgress').length;
    final ready = _orders.where((o) => o['status'] == 'completed').length;
    final totalCost = _orders.fold(0.0, (s, o) => s + (o['cost'] as double));

    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: const Row(children: [Icon(Icons.build, color: AppColors.gold), SizedBox(width: 8), Text('الصيانة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
        actions: [IconButton(icon: const Icon(Icons.search, color: AppColors.gold), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _stat('قيد الانتظار', '$pending', Colors.orange),
                const SizedBox(width: 10),
                _stat('جارى العمل', '$inProg', Colors.blue),
                const SizedBox(width: 10),
                _stat('جاهز', '$ready', AppColors.success),
                const SizedBox(width: 10),
                _stat('إجمالي', '${totalCost.toStringAsFixed(0)}', AppColors.gold),
              ],
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['الكل', 'قيد الانتظار', 'جارى العمل', 'جاهز', 'تم التسليم'].map((f) => GestureDetector(
                  onTap: () => setState(() => _filter = f),
                  child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                    decoration: BoxDecoration(color: _filter == f ? AppColors.gold : AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
                    child: Text(f, style: TextStyle(color: _filter == f ? const Color(0xFF062A1F) : Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 16),
            ..._filtered.map((o) {
              final color = _statusColor(o['status']);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: Text(o['id'], style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 12))),
                        const Spacer(),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(12)), child: Row(children: [Icon(_statusIcon(o['status']), color: color, size: 14), const SizedBox(width: 4), Text(_statusLabel(o['status']), style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold))])),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: AppColors.gold.withOpacity(0.2), child: Text((o['customer'] as String).substring(0, 1), style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))),
                        const SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(o['customer'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text(o['phone'], style: const TextStyle(color: AppColors.textLight, fontSize: 12))])),
                        Text(o['date'], style: const TextStyle(color: AppColors.textLight, fontSize: 11)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.black.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [const Icon(Icons.phone_android, color: AppColors.gold, size: 16), const SizedBox(width: 6), Text(o['device'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
                          const SizedBox(height: 6),
                          Text('المشكلة: ${o['problem']}', style: const TextStyle(color: AppColors.textLight, fontSize: 13)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text('التكلفة ${(o['cost'] as double).toStringAsFixed(0)} جنيه', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Text('مدفوع ${(o['paid'] as double).toStringAsFixed(0)} - متبقي ${((o['cost'] as double) - (o['paid'] as double)).toStringAsFixed(0)}', style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (o['status'] == 'pending')
                          Expanded(child: _btn('ابدأ العمل', AppColors.gold, const Color(0xFF062A1F), () => _changeStatus(o, 'inProgress'))),
                        if (o['status'] == 'inProgress')
                          Expanded(child: _btn('تم الإصلاح - جاهز', AppColors.success, Colors.white, () => _changeStatus(o, 'completed'))),
                        if (o['status'] == 'completed')
                          Expanded(child: _btn('تسليم الجهاز', AppColors.gold, const Color(0xFF062A1F), () => _changeStatus(o, 'delivered'))),
                        if (o['status'] == 'delivered')
                          const Expanded(child: Center(child: Text('تم التسليم ✓', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold)))),
                        const SizedBox(width: 8),
                        _iconBtn(Icons.phone, () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('اتصال بـ ${o['customer']}')))),
                        const SizedBox(width: 8),
                        _iconBtn(Icons.print, () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('طباعة إيصال ${o['id']} على RazyTech-5890IV')))),
                      ],
                    ),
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
        onPressed: _addOrder,
        icon: const Icon(Icons.add, color: Color(0xFF062A1F)),
        label: const Text('استلام جهاز', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _stat(String label, String value, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
          child: Column(children: [Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)), Text(label, style: const TextStyle(color: AppColors.textLight, fontSize: 10))]),
        ),
      );

  Widget _btn(String label, Color bg, Color fg, VoidCallback onTap) => ElevatedButton(onPressed: onTap, style: ElevatedButton.styleFrom(backgroundColor: bg, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.bold, fontSize: 13)));

  Widget _iconBtn(IconData icon, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(border: Border.all(color: AppColors.gold.withOpacity(0.4)), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: AppColors.gold, size: 18)),
      );

  void _changeStatus(Map<String, dynamic> o, String newStatus) {
    setState(() => o['status'] = newStatus);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم تحديث ${o['id']} إلى ${_statusLabel(newStatus)}'), backgroundColor: AppColors.success));
  }

  void _addOrder() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.emerald,
        title: const Text('استلام جهاز جديد', style: TextStyle(color: Colors.white)),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: InputDecoration(labelText: 'اسم العميل', labelStyle: TextStyle(color: AppColors.textLight))),
              SizedBox(height: 10),
              TextField(decoration: InputDecoration(labelText: 'رقم الموبايل', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.phone),
              SizedBox(height: 10),
              TextField(decoration: InputDecoration(labelText: 'نوع الجهاز - مثال Oppo A78', labelStyle: TextStyle(color: AppColors.textLight))),
              SizedBox(height: 10),
              TextField(decoration: InputDecoration(labelText: 'المشكلة', labelStyle: TextStyle(color: AppColors.textLight)), maxLines: 2),
              SizedBox(height: 10),
              TextField(decoration: InputDecoration(labelText: 'التكلفة المتوقعة', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
              SizedBox(height: 10),
              TextField(decoration: InputDecoration(labelText: 'مقدم مدفوع', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء', style: TextStyle(color: AppColors.textLight))),
          ElevatedButton(onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم استلام الجهاز وطباعة الإيصال'), backgroundColor: AppColors.success)); }, style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold), child: const Text('استلام وطباعة إيصال', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}
