class NetCard {
  final String code;
  final String profile;
  final double price;
  final String date;
  final String status;
  NetCard({required this.code, required this.profile, required this.price, required this.date, this.status = 'ACTIVE'});
  Map<String, dynamic> toMap() => {'code': code, 'profile': profile, 'price': price, 'date': date, 'status': status};
  factory NetCard.fromMap(Map<dynamic, dynamic> m) => NetCard(code: m['code']?.toString() ?? '', profile: m['profile']?.toString() ?? '', price: (m['price'] as num?)?.toDouble() ?? 0, date: m['date']?.toString() ?? '', status: m['status']?.toString() ?? 'ACTIVE');
}
