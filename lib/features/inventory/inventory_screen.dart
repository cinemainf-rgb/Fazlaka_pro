import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';
import '../../models/product.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});
  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<Product> _list() {
    final box = Hive.box(DbService.productsBox);
    return box.values.map((e) => Product.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
  }

  Future<void> _add() async {
    final name = TextEditingController();
    final barcode = TextEditingController();
    final buy = TextEditingController();
    final sell = TextEditingController();
    final qty = TextEditingController();
    await showDialog(context: context, builder: (_) => AlertDialog(backgroundColor: AppColors.card, title: const Text('اضافة منتج', style: TextStyle(color: AppColors.gold)), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: name, decoration: const InputDecoration(labelText: 'الاسم')), TextField(controller: barcode, decoration: const InputDecoration(labelText: 'الباركود')), TextField(controller: buy, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'سعر الشراء')), TextField(controller: sell, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'سعر البيع')), TextField(controller: qty, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الكمية'))]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')), ElevatedButton(onPressed: () async { final p = Product(id: DateTime.now().millisecondsSinceEpoch.toString(), name: name.text, barcode: barcode.text, buyPrice: double.tryParse(buy.text) ?? 0, sellPrice: double.tryParse(sell.text) ?? 0, qty: int.tryParse(qty.text) ?? 0); await Hive.box(DbService.productsBox).put(p.id, p.toMap()); if (context.mounted) Navigator.pop(context); setState(() {}); }, child: const Text('حفظ'))]));
  }

  @override
  Widget build(BuildContext context) {
    final list = _list();
    final low = list.where((p) => p.qty <= 3).length;
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('المخزون')), floatingActionButton: FloatingActionButton(backgroundColor: AppColors.gold, onPressed: _add, child: const Icon(Icons.add, color: Colors.black)), body: Column(children: [if (low > 0) Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.error.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Text('تنبيه نواقص: $low منتج', style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.bold))), Expanded(child: ListView.builder(itemCount: list.length, itemBuilder: (_, i) { final p = list[i]; return ListTile(title: Text(p.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), subtitle: Text('باركود: ${p.barcode} - كمية: ${p.qty}', style: const TextStyle(color: AppColors.muted)), trailing: Text('${p.sellPrice.toStringAsFixed(0)} EGP', style: const TextStyle(color: AppColors.goldLight))); }))]));
  }
}
