import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});
  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  List<Map> _list() {
    final box = Hive.box(DbService.expensesBox);
    return box.values.map((e) => Map<dynamic, dynamic>.from(e as Map)).toList();
  }

  Future<void> _add() async {
    final name = TextEditingController();
    final amt = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('اضافة مصروف', style: TextStyle(color: AppColors.gold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'البيان')),
            TextField(controller: amt, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'المبلغ')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')),
          ElevatedButton(
            onPressed: () async {
              final v = double.tryParse(amt.text) ?? 0;
              await Hive.box(DbService.expensesBox).add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'name': name.text, 'amount': v, 'date': DateTime.now().toString()});
              await DbService.addCash(-v);
              await Hive.box(DbService.operationsBox).add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'type': 'مصروف', 'section': 'expenses', 'amount': v, 'profit': -v, 'date': DateTime.now().toString(), 'note': name.text});
              if (context.mounted) Navigator.pop(context);
              setState(() {});
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _list();
    final total = list.fold<double>(0, (s, e) => s + (e['amount'] as num).toDouble());
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('المصروفات')),
        floatingActionButton: FloatingActionButton(backgroundColor: AppColors.gold, onPressed: _add, child: const Icon(Icons.add, color: Colors.black)),
        body: Column(
          children: [
            Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('اجمالي المصروفات', style: TextStyle(color: AppColors.muted)), Text(total.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.red))])),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final e = list[i];
                  return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(e['name'].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), Text((e['amount'] as num).toStringAsFixed(0), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
