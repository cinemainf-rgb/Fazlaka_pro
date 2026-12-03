import 'package:flutter/material.dart';

class BackupService {
  static Future<String> backupToDrive(BuildContext context) async {
    return 'النسخ الاحتياطي محتاج تسجيل دخول جوجل مرة واحدة من الإعدادات';
  }

  static Future<String> restoreFromDrive(BuildContext context) async {
    return 'الاسترجاع محتاج تسجيل دخول جوجل مرة واحدة من الإعدادات';
  }
}
