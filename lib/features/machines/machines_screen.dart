import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/utils/app_colors.dart';

class MachinesScreen extends StatefulWidget {
  const MachinesScreen({super.key});
  @override
  State<MachinesScreen> createState() => _MachinesScreenState();
}

class _MachinesScreenState extends State<MachinesScreen> {
  List<Map> _list() {
    final box = Hive.box('machines');
    return box.values.map((e) => Map<dynamic, dynamic>.from(e as Map)).toList();
  }

  Future<void> _add() async {
    final name = TextEditingController();
    final type = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('اضافة مكنة', style: TextStyle(color: AppColors.gold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'الاسم')),
            TextField(controller: type, decoration: const InputDecoration(labelText: 'النوع')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('الغاء')),
          ElevatedButton(
            onPressed: () async {
              await Hive.box('machines').add({'id': DateTime.now().millisecondsSinceEpoch.toString(), 'name': name.text, 'type': type.text});
              if (context.mounted) Navigator.pop(context);
              setState(() {});
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _list();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('المكن')),
        floatingActionButton: FloatingActionButton(backgroundColor: AppColors.gold, onPressed: _add, child: const Icon(Icons.add, color: Colors.black)),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final m = list[i];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [const Icon(Icons.build, color: AppColors.gold), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m['name'].toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text(m['type'].toString(), style: const TextStyle(color: AppColors.muted))]))]),
            );
          },
        ),
      ),
    );
  }
}
