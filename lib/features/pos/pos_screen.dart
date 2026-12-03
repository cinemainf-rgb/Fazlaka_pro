import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';
import '../../core/printer/printer_service.dart';
import '../../models/product.dart';

class PosScreen extends StatefulWidget {
  const PosScreen({super.key});
  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  final _search = TextEditingController();
  final List<Map<String, dynamic>> _cart = [];

  List<Product> _products() {
    final box = Hive.box(DbService.productsBox);
    return box.values.map((e) => Product.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
  }

  double get _total => _cart.fold(0.0, (s, e) => s + ((e['product'] as Product).sellPrice * (e['qty'] as int)));

  void _add(Product p) {
    final idx = _cart.indexWhere((e) => (e['product'] as Product).id == p.id);
    if (idx >= 0) { setState(() => _cart[idx]['qty'] = (_cart[idx]['qty'] as int) + 1); } else { setState(() => _cart.add({'product': p, 'qty': 1})); }
  }

  Future<void> _checkout() async {
    if (_cart.isEmpty) return;
    await DbService.addCash(_total);
    for (final e in _cart) {
      final p = e['product'] as Product;
      final qty = e['qty'] as int;
      final np = Product(id: p.id, name: p.name, barcode: p.barcode, buyPrice: p.buyPrice, sellPrice: p.sellPrice, qty: p.qty - qty);
      await Hive.box(DbService.productsBox).put(p.id, np.toMap());
    }
    await PrinterService.printReceipt(items: _cart.map((e) { final p = e['product'] as Product; return {'name': p.name, 'qty': e['qty'], 'price': p.sellPrice}; }).toList(), total: _total);
    setState(() => _cart.clear());
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم البيع')));
  }

  @override
  Widget build(BuildContext context) {
    final products = _products().where((p) => _search.text.isEmpty || p.name.contains(_search.text) || p.barcode.contains(_search.text)).toList();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('الكاشير')),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: TextField(controller: _search, onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'بحث بالاسم او الباركود', prefixIcon: Icon(Icons.search)))),
        Expanded(child: ListView.builder(itemCount: products.length, itemBuilder: (_, i) { final p = products[i]; return ListTile(title: Text(p.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), subtitle: Text('${p.sellPrice.toStringAsFixed(0)} EGP - متاح: ${p.qty}', style: const TextStyle(color: AppColors.muted)), trailing: IconButton(onPressed: () => _add(p), icon: const Icon(Icons.add_circle, color: AppColors.gold))); })),
        if (_cart.isNotEmpty) Container(padding: const EdgeInsets.all(16), color: AppColors.card, child: Column(children: [..._cart.map((e) { final p = e['product'] as Product; return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('${p.name} x${e['qty']}', style: const TextStyle(color: Colors.white)), Text('${(p.sellPrice * (e['qty'] as int)).toStringAsFixed(0)}', style: const TextStyle(color: AppColors.goldLight))]); }), const SizedBox(height: 12), Row(children: [Expanded(child: Text('الاجمالي: ${_total.toStringAsFixed(0)} EGP', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))), Expanded(child: ElevatedButton(onPressed: _checkout, child: const Text('بيع وطباعة')))] )])),
      ]),
    );
  }
}
