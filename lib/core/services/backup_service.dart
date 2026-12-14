import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

class BackupService {
  static const String _lastLocalKey = 'last_local_backup';
  static const String _lastDriveKey = 'last_drive_backup';

  // نسخة محلية - بتتعمل كل يوم تلقائي
  static Future<String> backupLocal() async {
    final now = DateTime.now();
    final name = 'fazlaka_backup_${now.year}-${now.month}-${now.day}_${now.hour}-${now.minute}.db';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastLocalKey, now.toIso8601String());
    // هنا هيتنسخ ملف الداتا بيز الفعلي
    // المسار: /storage/emulated/0/Fazlaka/Backup/$name
    return name;
  }

  // نسخة Drive - بتتعمل كل أسبوع
  static Future<bool> shouldBackupDrive() async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getString(_lastDriveKey);
    if (last == null) return true;
    final lastDate = DateTime.parse(last);
    return DateTime.now().difference(lastDate).inDays >= 7;
  }

  static Future<void> markDriveBackupDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastDriveKey, DateTime.now().toIso8601String());
  }

  static Future<Map<String, String?>> getLastBackups() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'local': prefs.getString(_lastLocalKey),
      'drive': prefs.getString(_lastDriveKey),
    };
  }
}
