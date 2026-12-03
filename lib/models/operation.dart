class Operation {
  final String id;
  final String type;
  final String section;
  final double amount;
  final double profit;
  final String date;
  final String note;
  Operation({required this.id, required this.type, required this.section, required this.amount, this.profit = 0, required this.date, this.note = ''});
  Map<String, dynamic> toMap() => {'id': id, 'type': type, 'section': section, 'amount': amount, 'profit': profit, 'date': date, 'note': note};
  factory Operation.fromMap(Map<dynamic, dynamic> m) => Operation(id: m['id']?.toString() ?? '', type: m['type']?.toString() ?? '', section: m['section']?.toString() ?? '', amount: (m['amount'] as num?)?.toDouble() ?? 0, profit: (m['profit'] as num?)?.toDouble() ?? 0, date: m['date']?.toString() ?? '', note: m['note']?.toString() ?? '');
}
