import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';
import '../../core/printer/printer_service.dart';
import '../../core/services/backup_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _printer() async {
    final devices = await PrinterService.getDevices();
    if (!mounted) return;
    if (devices.isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('مفيش طابعة مقترنة'))); return; }
    final ok = await PrinterService.connect(devices.first['id'].toString());
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'تم الاتصال بالطابعة' : 'فشل الاتصال')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.background, appBar: AppBar(title: const Text('الاعدادات والامان')), body: ListView(padding: const EdgeInsets.all(16), children: [
      ListTile(title: const Text('الطابعة 58mm', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), trailing: const Icon(Icons.print, color: AppColors.gold), onTap: _printer),
      ListTile(title: const Text('نسخ احتياطي - Drive', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), trailing: const Icon(Icons.cloud_upload, color: AppColors.gold), onTap: () async { final m = await BackupService.backupToDrive(context); if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m))); }),
      ListTile(title: const Text('استرجاع من Drive', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), trailing: const Icon(Icons.cloud_download, color: AppColors.gold), onTap: () async { final m = await BackupService.restoreFromDrive(context); if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m))); }),
    ]));
  }
}
