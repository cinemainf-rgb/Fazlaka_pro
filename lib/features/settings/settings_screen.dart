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
  bool _isBusy = false;

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _runTask(Future<void> Function() action) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _printer() => _runTask(() async {
        final devices = await PrinterService.getDevices();
        if (devices.isEmpty) {
          _showSnack('مفيش طابعة مقترنة');
          return;
        }
        final ok = await PrinterService.connect(devices.first['id'].toString());
        _showSnack(ok ? 'تم الاتصال بالطابعة' : 'فشل الاتصال بالطابعة');
      });

  Future<void> _backup() => _runTask(() async {
        final message = await BackupService.backupToDrive(context);
        _showSnack(message);
      });

  Future<void> _restore() => _runTask(() async {
        final message = await BackupService.restoreFromDrive(context);
        _showSnack(message);
      });

  Widget _row({
    required String title,
    String? subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        enabled: !_isBusy,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        leading: Icon(icon, color: AppColors.gold, size: 26),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 13),
              ),
        trailing: const Icon(Icons.arrow_back_ios, color: Colors.white24, size: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('الإعدادات'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _row(
              title: 'طابعة',
              subtitle: 'الاتصال بالطابعة المقترنة',
              icon: Icons.print,
              onTap: _printer,
            ),
            _row(
              title: 'نسخ احتياطي',
              subtitle: 'رفع نسخة من البيانات إلى Google Drive',
              icon: Icons.cloud_upload,
              onTap: _backup,
            ),
            _row(
              title: 'استرجاع',
              subtitle: 'استعادة البيانات من نسخة سابقة',
              icon: Icons.cloud_download,
              onTap: _restore,
            ),
          ],
        ),
      ),
    );
  }
}
