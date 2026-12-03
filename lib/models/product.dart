class Product {
  final String id;
  final String name;
  final String barcode;
  final double buyPrice;
  final double sellPrice;
  final int qty;
  Product({required this.id, required this.name, required this.barcode, required this.buyPrice, required this.sellPrice, required this.qty});
  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'barcode': barcode, 'buyPrice': buyPrice, 'sellPrice': sellPrice, 'qty': qty};
  factory Product.fromMap(Map<dynamic, dynamic> m) => Product(id: m['id']?.toString() ?? '', name: m['name']?.toString() ?? '', barcode: m['barcode']?.toString() ?? '', buyPrice: (m['buyPrice'] as num?)?.toDouble() ?? 0, sellPrice: (m['sellPrice'] as num?)?.toDouble() ?? 0, qty: (m['qty'] as num?)?.toInt() ?? 0);
}
