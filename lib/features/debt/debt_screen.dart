import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';
import '../../models/debt.dart';

class DebtScreen extends StatefulWidget {
  const DebtScreen({super.key});
  @override
  State<DebtScreen> createState() => _DebtScreenState();
}

class _DebtScreenState extends State<DebtScreen> {
  String _filter = 'all';
  List<Debt> _list() {
    final box = Hive.box('debts');
    final all = box.values.map((e) => Debt.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
    if (_filter == 'all') return all;
    return all.where((d) => d.type == _filter).toList();
  }

  Future<void> _add() async {
    final name = TextEditingController();
    final phone = TextEditingController();
    final total = TextEditingController();
    final paid = TextEditingController();
    String type = 'customer';
    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          backgroundColor: AppColors.card,
          title: const Text('اضافة دين', style: TextStyle(color: AppColors.gold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: name, decoration: const InputDecoration(labelText: 'الاسم')),
                TextField(controller: phone, decoration: const InputDecoration(labelText: 'التليفون')),
                TextField(controller: total, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الاجمالي')),
                TextField(controller: paid, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'المدفوع')),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: ChoiceChip(label: const Text('عميل - ليك'), selected: type == 'customer', onSelected: (_) => setD(() => type = 'customer'))),
                  const SizedBox(width: 8),
                  Expanded(child: ChoiceChip(label: const Text('مورد - عليك'), selected: type == 'supplier', onSelected: (_) => setD(() => type = 'supplier'))),
                ]),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')),
            ElevatedButton(
              onPressed: () async {
                final d = Debt(id: DateTime.now().millisecondsSinceEpoch.toString(), name: name.text, phone: phone.text, type: type, total: double.tryParse(total.text) ?? 0, paid: double.tryParse(paid.text) ?? 0, date: DateTime.now().toString());
                await Hive.box('debts').put(d.id, d.toMap());
                if (context.mounted) Navigator.pop(context);
                setState(() {});
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pay(Debt d) async {
    final amt = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: Text('سداد - ${d.name}', style: const TextStyle(color: AppColors.gold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('المتبقي: ${d.remaining.toStringAsFixed(0)}'),
            const SizedBox(height: 12),
            TextField(controller: amt, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'المبلغ')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')),
          ElevatedButton(
            onPressed: () async {
              final v = double.tryParse(amt.text) ?? 0;
              final nd = Debt(id: d.id, name: d.name, phone: d.phone, type: d.type, total: d.total, paid: d.paid + v, date: d.date, note: d.note);
              await Hive.box('debts').put(d.id, nd.toMap());
              await Hive.box(DbService.operationsBox).add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'type': 'سداد دين', 'section': 'debt', 'amount': v, 'profit': 0, 'date': DateTime.now().toString(), 'note': d.name});
              if (context.mounted) Navigator.pop(context);
              setState(() {});
            },
            child: const Text('سداد'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _list();
    final toMe = list.where((d) => d.type == 'customer').fold<double>(0, (s, d) => s + d.remaining);
    final onMe = list.where((d) => d.type == 'supplier').fold<double>(0, (s, d) => s + d.remaining);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('دفتر الاجل')),
      floatingActionButton: FloatingActionButton(backgroundColor: AppColors.gold, onPressed: _add, child: const Icon(Icons.add, color: Colors.black)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)), child: Column(children: [const Text('ليك', style: TextStyle(color: AppColors.muted)), Text(toMe.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))])),
              ),
              const SizedBox(width: 12),
              Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)), child: Column(children: [const Text('عليك', style: TextStyle(color: AppColors.muted)), Text(onMe.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red))])),
              ),
            ]),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            ChoiceChip(label: const Text('الكل'), selected: _filter == 'all', onSelected: (_) => setState(() => _filter = 'all')),
            const SizedBox(width: 8),
            ChoiceChip(label: const Text('عملاء'), selected: _filter == 'customer', onSelected: (_) => setState(() => _filter = 'customer')),
            const SizedBox(width: 8),
            ChoiceChip(label: const Text('موردين'), selected: _filter == 'supplier', onSelected: (_) => setState(() => _filter = 'supplier')),
          ]),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final d = list[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(d.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text(d.isPaid ? 'مدفوع' : 'متبقي ${d.remaining.toStringAsFixed(0)}', style: TextStyle(color: d.isPaid ? Colors.green : Colors.red, fontWeight: FontWeight.bold))]),
                      Text(d.phone, style: const TextStyle(color: AppColors.muted)),
                      Text('الاجمالي ${d.total.toStringAsFixed(0)} - المدفوع ${d.paid.toStringAsFixed(0)}', style: const TextStyle(color: AppColors.goldLight)),
                      if (!d.isPaid) ...[
                        const SizedBox(height: 12),
                        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _pay(d), child: const Text('سداد'))),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
