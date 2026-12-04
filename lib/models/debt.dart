class Debt {
  final String id;
  final String name;
  final String phone;
  final String type; // customer | supplier
  final double total;
  final double paid;
  final String date;
  final String note;
  Debt({required this.id, required this.name, required this.phone, required this.type, required this.total, required this.paid, required this.date, this.note = ''});
  double get remaining => total - paid;
  bool get isPaid => remaining <= 0;
  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'phone': phone, 'type': type, 'total': total, 'paid': paid, 'date': date, 'note': note};
  factory Debt.fromMap(Map m) => Debt(id: m['id'].toString(), name: m['name'].toString(), phone: m['phone'].toString(), type: m['type'].toString(), total: (m['total'] as num).toDouble(), paid: (m['paid'] as num).toDouble(), date: m['date'].toString(), note: (m['note'] ?? '').toString());
}
