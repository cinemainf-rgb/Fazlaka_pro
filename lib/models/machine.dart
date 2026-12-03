class Machine {
  final String id;
  final String name;
  final String type;
  final String status;
  Machine({required this.id, required this.name, required this.type, this.status = 'ACTIVE'});
  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'type': type, 'status': status};
  factory Machine.fromMap(Map<dynamic, dynamic> m) => Machine(id: m['id']?.toString() ?? '', name: m['name']?.toString() ?? '', type: m['type']?.toString() ?? '', status: m['status']?.toString() ?? 'ACTIVE');
}
