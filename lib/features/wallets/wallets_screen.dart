import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';
import '../../models/wallet.dart';

class WalletsScreen extends StatefulWidget {
  const WalletsScreen({super.key});
  @override
  State<WalletsScreen> createState() => _WalletsScreenState();
}

class _WalletsScreenState extends State<WalletsScreen> {
  List<Wallet> _list() {
    final box = Hive.box(DbService.walletsBox);
    return box.values.map((e) => Wallet.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
  }

  Future<void> _add() async {
    final name = TextEditingController();
    final num = TextEditingController();
    final bal = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('اضافة محفظة', style: TextStyle(color: AppColors.gold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'الاسم')),
            TextField(controller: num, decoration: const InputDecoration(labelText: 'الرقم')),
            TextField(controller: bal, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الرصيد الافتتاحي')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')),
          ElevatedButton(
            onPressed: () async {
              final w = Wallet(id: DateTime.now().millisecondsSinceEpoch.toString(), name: name.text, number: num.text, balance: double.tryParse(bal.text) ?? 0);
              await Hive.box(DbService.walletsBox).put(w.id, w.toMap());
              if (context.mounted) Navigator.pop(context);
              setState(() {});
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  Future<void> _op(Wallet w, bool incoming) async {
    final amt = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: Text(incoming ? 'وارد' : 'صادر', style: const TextStyle(color: AppColors.gold)),
        content: TextField(controller: amt, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'المبلغ')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')),
          ElevatedButton(
            onPressed: () async {
              final v = double.tryParse(amt.text) ?? 0;
              const commission = 70.0;
              if (incoming) {
                if (DbService.cash < v - commission) {
                  if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الكاش غير كافي')));
                  return;
                }
                final nw = Wallet(id: w.id, name: w.name, number: w.number, balance: w.balance + v, monthlyLimit: w.monthlyLimit, monthlyUsed: w.monthlyUsed);
                await Hive.box(DbService.walletsBox).put(w.id, nw.toMap());
                await DbService.addCash(-(v - commission));
                await Hive.box(DbService.operationsBox).add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'type': 'وارد محفظة', 'section': 'wallets', 'amount': v, 'profit': commission, 'date': DateTime.now().toString(), 'note': w.name});
              } else {
                if (w.monthlyUsed + v > w.monthlyLimit) {
                  if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم الوصول لليميت الشهري')));
                  return;
                }
                if (w.balance < v) {
                  if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('رصيد المحفظة غير كافي')));
                  return;
                }
                final nw = Wallet(id: w.id, name: w.name, number: w.number, balance: w.balance - v, monthlyLimit: w.monthlyLimit, monthlyUsed: w.monthlyUsed + v);
                await Hive.box(DbService.walletsBox).put(w.id, nw.toMap());
                await DbService.addCash(v + commission);
                await Hive.box(DbService.operationsBox).add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'type': 'صادر محفظة', 'section': 'wallets', 'amount': v, 'profit': commission, 'date': DateTime.now().toString(), 'note': w.name});
              }
              if (context.mounted) Navigator.pop(context);
              setState(() {});
            },
            child: const Text('تاكيد'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _list();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('المحافظ والخزنة')),
      floatingActionButton: FloatingActionButton(backgroundColor: AppColors.gold, onPressed: _add, child: const Icon(Icons.add, color: Colors.black)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final w = list[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(w.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(w.number, style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 8),
                Text('الرصيد: ${w.balance.toStringAsFixed(0)} - المستخدم: ${w.monthlyUsed.toStringAsFixed(0)} / ${w.monthlyLimit.toStringAsFixed(0)}', style: const TextStyle(color: AppColors.goldLight)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: ElevatedButton(onPressed: () => _op(w, true), child: const Text('وارد'))),
                    const SizedBox(width: 8),
                    Expanded(child: OutlinedButton(onPressed: () => _op(w, false), child: const Text('صادر', style: TextStyle(color: Colors.white)))),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
