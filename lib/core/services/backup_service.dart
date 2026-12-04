import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../database/db_service.dart';

class _AuthClient extends http.BaseClient {
  final Map<String, String> _headers;
  final http.Client _inner = http.Client();
  _AuthClient(this._headers);
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers.addAll(_headers);
    return _inner.send(request);
  }
}

class BackupService {
  static final _google = GoogleSignIn(scopes: [drive.DriveApi.driveFileScope]);

  static Future<String> backupToDrive(BuildContext context) async {
    try {
      final acc = await _google.signIn();
      if (acc == null) return 'تم الالغاء';
      final auth = await acc.authentication;
      final client = _AuthClient({'Authorization': 'Bearer ${auth.accessToken}'});
      final api = drive.DriveApi(client);

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/fazlaka_backup.json');
      final data = <String, dynamic>{};
      for (final name in [DbService.settingsBox, DbService.productsBox, DbService.walletsBox, DbService.operationsBox, DbService.debtsBox, DbService.expensesBox, DbService.machinesBox]) {
        final box = Hive.box(name);
        data[name] = box.toMap().map((k, v) => MapEntry(k.toString(), v));
      }
      await file.writeAsString(jsonEncode(data));

      final media = drive.Media(file.openRead(), await file.length());
      final meta = drive.File()..name = 'fazlaka_backup.json'..mimeType = 'application/json';
      final list = await api.files.list(q: "name='fazlaka_backup.json' and trashed=false");
      if (list.files != null && list.files!.isNotEmpty) {
        await api.files.update(meta, list.files!.first.id!, uploadMedia: media);
      } else {
        await api.files.create(meta, uploadMedia: media);
      }
      return 'تم النسخ على Drive';
    } catch (e) {
      return 'فشل النسخ: $e';
    }
  }

  static Future<String> restoreFromDrive(BuildContext context) async {
    try {
      final acc = await _google.signIn();
      if (acc == null) return 'تم الالغاء';
      final auth = await acc.authentication;
      final client = _AuthClient({'Authorization': 'Bearer ${auth.accessToken}'});
      final api = drive.DriveApi(client);
      final list = await api.files.list(q: "name='fazlaka_backup.json' and trashed=false");
      if (list.files == null || list.files!.isEmpty) return 'مفيش نسخة على Drive';
      final media = await api.files.get(list.files!.first.id!, downloadOptions: drive.DownloadOptions.fullMedia) as drive.Media;
      final bytes = <int>[];
      await for (final c in media.stream) bytes.addAll(c);
      final data = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      for (final e in data.entries) {
        final box = Hive.box(e.key);
        await box.clear();
        for (final kv in (e.value as Map).entries) {
          await box.put(kv.key, kv.value);
        }
      }
      return 'تم الاسترجاع من Drive - اقفل البرنامج وافتحه';
    } catch (e) {
      return 'فشل الاسترجاع: $e';
    }
  }
}
