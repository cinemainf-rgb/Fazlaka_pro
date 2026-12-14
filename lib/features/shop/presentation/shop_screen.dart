import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});
  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String _search = '';
  String _filter = 'الكل';
  List<Map<String, dynamic>> _cart = [];

  final List<Map<String, dynamic>> _products = [
    {'name': 'جراب 【entity-Oppo¦canonical_name=Oppo】 A78', 'cat': 'جرابات', 'price': 85.0, 'cost': 45.0, 'stock': 12, 'icon': Icons.phone_android, 'barcode': '1001'},
    {'name': 'سكرينة زجاج', 'cat': 'سكرينات', 'price': 60.0, 'cost': 25.0, 'stock': 24, 'icon': Icons.smartphone, 'barcode': '1002'},
    {'name': 'شاحن سريع 25W', 'cat': 'شواحن', 'price': 180.0, 'cost': 110.0, 'stock': 8, 'icon': Icons.charging_station, 'barcode': '1003'},
    {'name': 'سماعة بلوتوث', 'cat': 'سماعات', 'price': 350.0, 'cost': 220.0, 'stock': 5, 'icon': Icons.headphones, 'barcode': '1004'},
    {'name': 'كابل Type-C', 'cat': 'كابلات', 'price': 70.0, 'cost': 30.0, 'stock': 32, 'icon': Icons.cable, 'barcode': '1005'},
    {'name': 'هولدر عربية', 'cat': 'اكسسوارات', 'price': 120.0, 'cost': 65.0, 'stock': 3, 'icon': Icons.car_repair, 'barcode': '1006'},
    {'name': 'ميموري 64GB', 'cat': 'ذاكرة', 'price': 280.0, 'cost': 190.0, 'stock': 7, 'icon': Icons.sd_storage, 'barcode': '1007'},
    {'name': 'باور بانك 10000', 'cat': 'شواحن', 'price': 450.0, 'cost': 300.0, 'stock': 4, 'icon': Icons.battery_charging_full, 'barcode': '1008'},
  ];

  List<Map<String, dynamic>> get _filtered {
    var list = _products.where((p) {
      if (_filter != 'الكل' && p['cat'] != _filter) return false;
      if (_search.isNotEmpty && !(p['name'] as String).contains(_search)) return false;
      return true;
    }).toList();
    return list;
  }

  double get _cartTotal => _cart.fold(0.0, (s, i) => s + (i['price'] as double) * (i['qty'] as int));
  double get _cartProfit => _cart.fold(0.0, (s, i) => s + ((i['price'] as double) - (i['cost'] as double)) * (i['qty'] as int));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      appBar: AppBar(
        backgroundColor: AppColors.emeraldDark,
        elevation: 0,
        title: const Row(children: [Icon(Icons.store, color: AppColors.gold), SizedBox(width: 8), Text('المتجر', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
        actions: [
          Stack(
            children: [
              IconButton(icon: const Icon(Icons.shopping_cart, color: AppColors.gold), onPressed: _showCart),
              if (_cart.isNotEmpty)
                Positioned(
                  right: 6, top: 6,
                  child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle), child: Text('${_cart.length}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                ),
            ],
          ),
          IconButton(icon: const Icon(Icons.qr_code_scanner, color: AppColors.gold), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('افتح الكاميرا لمسح الباركود')))),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  onChanged: (v) => setState(() => _search = v),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'دور على منتج...',
                    hintStyle: const TextStyle(color: AppColors.textLight),
                    prefixIcon: const Icon(Icons.search, color: AppColors.gold),
                    filled: true,
                    fillColor: AppColors.emerald,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppColors.gold.withOpacity(0.3))),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppColors.gold.withOpacity(0.3))),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['الكل', 'جرابات', 'سكرينات', 'شواحن', 'سماعات', 'كابلات', 'اكسسوارات', 'ذاكرة'].map((c) => GestureDetector(
                      onTap: () => setState(() => _filter = c),
                      child: Container(
                        margin: const EdgeInsets.only(left: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: _filter == c ? AppColors.gold : AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.3))),
                        child: Text(c, style: TextStyle(color: _filter == c ? const Color(0xFF062A1F) : Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _stat('مبيعات اليوم', '1240'),
                const SizedBox(width: 10),
                _stat('منتجات', '${_products.length}'),
                const SizedBox(width: 10),
                _stat('ناقص', '2'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.85),
              itemCount: _filtered.length,
              itemBuilder: (context, i) {
                final p = _filtered[i];
                final low = (p['stock'] as int) <= 5;
                return GestureDetector(
                  onTap: () => _addToCart(p),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(12)), child: Icon(p['icon'] as IconData, color: AppColors.gold, size: 24)),
                            const Spacer(),
                            if (low) Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: Colors.red.withOpacity(0.2), borderRadius: BorderRadius.circular(8)), child: const Text('ناقص', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold))),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(p['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(p['cat'], style: const TextStyle(color: AppColors.textLight, fontSize: 11)),
                        const Spacer(),
                        Row(
                          children: [
                            Text('${(p['price'] as double).toStringAsFixed(0)}', style: const TextStyle(color: AppColors.gold, fontSize: 20, fontWeight: FontWeight.bold)),
                            const Text(' جنيه', style: TextStyle(color: AppColors.textLight, fontSize: 11)),
                            const Spacer(),
                            Text('مخزون: ${p['stock']}', style: TextStyle(color: low ? Colors.red : AppColors.textLight, fontSize: 11, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(10)),
                          child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_shopping_cart, color: Color(0xFF062A1F), size: 16), SizedBox(width: 4), Text('أضف للبيع', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold, fontSize: 12))]),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (_cart.isNotEmpty)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.gold.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 8))]),
              child: Row(
                children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('${_cart.length} منتج - الإجمالي ${_cartTotal.toStringAsFixed(0)} جنيه', style: const TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)), Text('الربح ${_cartProfit.toStringAsFixed(0)} جنيه', style: TextStyle(color: const Color(0xFF062A1F).withOpacity(0.7), fontSize: 12))])),
                  ElevatedButton(onPressed: _checkout, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF062A1F), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('إتمام البيع', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: _addProduct,
        child: const Icon(Icons.add, color: Color(0xFF062A1F)),
      ),
    );
  }

  Widget _stat(String label, String value) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.emerald, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.gold.withOpacity(0.25))),
          child: Column(children: [Text(value, style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 16)), Text(label, style: const TextStyle(color: AppColors.textLight, fontSize: 11))]),
        ),
      );

  void _addToCart(Map<String, dynamic> p) {
    setState(() {
      final idx = _cart.indexWhere((e) => e['barcode'] == p['barcode']);
      if (idx >= 0) {
        _cart[idx]['qty'] = (_cart[idx]['qty'] as int) + 1;
      } else {
        _cart.add({...p, 'qty': 1});
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم إضافة ${p['name']} للبيع'), duration: const Duration(milliseconds: 800)));
  }

  void _showCart() {
    if (_cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('السلة فاضية')));
      return;
    }
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.emeraldDark,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('سلة البيع', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            ..._cart.map((item) => ListTile(
                  title: Text(item['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Text('${item['price']} × ${item['qty']}', style: const TextStyle(color: AppColors.textLight)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.remove, color: AppColors.gold), onPressed: () {}),
                      Text('${item['qty']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      IconButton(icon: const Icon(Icons.add, color: AppColors.gold), onPressed: () {}),
                    ],
                  ),
                )),
            const SizedBox(height: 12),
            Row(children: [const Text('الإجمالي', style: TextStyle(color: Colors.white)), const Spacer(), Text('${_cartTotal.toStringAsFixed(0)} جنيه', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold, fontSize: 18))]),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, height: 50, child: ElevatedButton(onPressed: _checkout, style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: const Text('إتمام البيع والطباعة', style: TextStyle(color: Color(0xFF062A1F), fontWeight: FontWeight.bold)))),
          ],
        ),
      ),
    );
  }

  void _checkout() {
    setState(() => _cart.clear());
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم البيع بنجاح - جارى طباعة الفاتورة على RazyTech-5890IV'), backgroundColor: AppColors.success));
  }

  void _addProduct() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.emerald,
        title: const Text('منتج جديد', style: TextStyle(color: Colors.white)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'اسم المنتج', labelStyle: TextStyle(color: AppColors.textLight))),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'سعر البيع', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'سعر الشراء', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'المخزون', labelStyle: TextStyle(color: AppColors.textLight)), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء', style: TextStyle(color: AppColors.textLight))),
          ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold), child: const Text('إضافة', style: TextStyle(color: Color(0xFF062A1F)))),
        ],
      ),
    );
  }
}
