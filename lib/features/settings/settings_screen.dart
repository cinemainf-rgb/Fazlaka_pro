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
    if (devices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('مفيش طابعة مقترنة')));
      return;
    }
    final ok = await PrinterService.connect(devices.first['id'].toString());
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'تم الاتصال بالطابعة' : 'فشل الاتصال')));
  }

  Widget _row(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 26),
            const SizedBox(width: 16),
            Expanded(child: Text(title, textDirection: TextDirection.rtl, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17))),
            const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('الاعدادات والامان')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _row('طابعة 58 مم', Icons.print, _printer),
            _row('نسخ احتياطي - Drive', Icons.cloud_upload, () async {
              final m = await BackupService.backupToDrive(context);
              if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
            }),
            _row('استرجاع من Drive', Icons.cloud_download, () async {
              final m = await BackupService.restoreFromDrive(context);
              if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
            }),
          ],
        ),
      ),
    );
  }
}
