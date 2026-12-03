class Wallet {
  final String id;
  final String name;
  final String number;
  final double balance;
  final double monthlyLimit;
  final double monthlyUsed;
  Wallet({required this.id, required this.name, required this.number, required this.balance, this.monthlyLimit = 200000, this.monthlyUsed = 0});
  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'number': number, 'balance': balance, 'monthlyLimit': monthlyLimit, 'monthlyUsed': monthlyUsed};
  factory Wallet.fromMap(Map<dynamic, dynamic> m) => Wallet(id: m['id']?.toString() ?? '', name: m['name']?.toString() ?? '', number: m['number']?.toString() ?? '', balance: (m['balance'] as num?)?.toDouble() ?? 0, monthlyLimit: (m['monthlyLimit'] as num?)?.toDouble() ?? 200000, monthlyUsed: (m['monthlyUsed'] as num?)?.toDouble() ?? 0);
}
