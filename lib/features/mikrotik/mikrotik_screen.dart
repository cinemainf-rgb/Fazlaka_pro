import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../../core/utils/app_colors.dart';
import '../../core/database/db_service.dart';
import '../../core/mikrotik/mikrotik_service.dart';
import '../../core/printer/printer_service.dart';
import '../../models/net_card.dart';

class MikrotikScreen extends StatefulWidget {
  const MikrotikScreen({super.key});
  @override
  State<MikrotikScreen> createState() => _MikrotikScreenState();
}

class _MikrotikScreenState extends State<MikrotikScreen> {
  final _ip = TextEditingController(text: '10.10.10.1');
  final _user = TextEditingController(text: 'admin');
  final _pass = TextEditingController();
  final _searchCode = TextEditingController();
  String? _previewProfile;
  String _previewCode = '';

  String _genCode() => (1000000 + Random().nextInt(9000000)).toString();

  Future<void> _create(String profile) async {
    final code = _searchCode.text.trim().isNotEmpty ? _searchCode.text.trim() : _genCode();
    final price = double.parse(profile);
    final quota = MikrotikService.profiles[profile]!['quota'].toString();
    final date = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
    final ok = await MikrotikService().createUser(ip: _ip.text.trim(), user: _user.text.trim(), pass: _pass.text, code: code, profile: profile);
    if (!ok) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('فشل الاتصال بالراوتر'))); return; }
    await Hive.box(DbService.cardsBox).put(code, NetCard(code: code, profile: profile, price: price, date: date).toMap());
    await DbService.addCash(price);
    await PrinterService.printVoucher(code: code, price: price, quota: quota, date: date);
    setState(() {});
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم انشاء كارت $code')));
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box(DbService.cardsBox);
    final cards = box.values.map((e) => NetCard.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('كروت الشبكة - MikroTik 5.18')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(controller: _ip, decoration: const InputDecoration(labelText: 'IP')),
        TextField(controller: _user, decoration: const InputDecoration(labelText: 'Username')),
        TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: () async { final ok = await MikrotikService().testConnection(_ip.text.trim(), _user.text.trim(), _pass.text); if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'متصل' : 'فشل الاتصال'))); }, child: const Text('اختبار الاتصال')),
        const SizedBox(height: 16),
        TextField(controller: _searchCode, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'رقم المشترك للتجديد - اتركه فاضي لكارت جديد')),
        const SizedBox(height: 16),
        const Text('البروفايلات', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...['20', '50', '100', '200'].map((p) => Container(margin: const EdgeInsets.only(bottom: 8), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)), child: ListTile(title: Text('باقة $p - ${MikrotikService.profiles[p]!['quota']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), trailing: ElevatedButton(onPressed: () => _create(p), child: const Text('انشاء'))))),
        const SizedBox(height: 16),
        const Text('الكروت المباعة', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
        ...cards.map((c) => ListTile(title: Text(c.code, style: const TextStyle(color: Colors.white)), subtitle: Text('باقة ${c.profile} - ${c.price.toStringAsFixed(0)} EGP', style: const TextStyle(color: AppColors.muted)))),
      ]),
    );
  }
}
