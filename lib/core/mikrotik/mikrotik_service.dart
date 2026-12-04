import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';

class MikrotikService {
  Socket? _socket;

  static const profiles = {
    '20': {'quota': '2 GB', 'days': 3},
    '50': {'quota': '8 GB', 'days': 15},
    '100': {'quota': '20 GB', 'days': 30},
    '200': {'quota': '45 GB', 'days': 30},
  };

  List<int> _encodeLen(int len) {
    if (len < 0x80) return [len];
    if (len < 0x4000) return [0x80 | (len >> 8), len & 0xFF];
    return [0xC0 | (len >> 16), (len >> 8) & 0xFF, len & 0xFF];
  }

  Future<List<String>> _talk(List<String> words) async {
    if (_socket == null) return [];
    final buf = <int>[];
    final sub = _socket!.listen((d) => buf.addAll(d));
    for (final w in words) {
      final b = utf8.encode(w);
      _socket!.add(_encodeLen(b.length));
      _socket!.add(b);
    }
    _socket!.add([0]);
    await _socket!.flush();
    await Future.delayed(const Duration(milliseconds: 800));
    await sub.cancel();
    final out = <String>[];
    int pos = 0;
    while (pos < buf.length) {
      final first = buf[pos++];
      if (first == 0) break;
      int len = first;
      if ((first & 0x80) != 0) {
        if ((first & 0xC0) == 0x80) {
          if (pos >= buf.length) break;
          len = ((first & 0x3F) << 8) + buf[pos++];
        } else {
          if (pos + 1 >= buf.length) break;
          len = ((first & 0x1F) << 16) + (buf[pos++] << 8) + buf[pos++];
        }
      }
      if (pos + len > buf.length) break;
      out.add(utf8.decode(buf.sublist(pos, pos + len)));
      pos += len;
    }
    return out;
  }

  Future<bool> login(String ip, String user, String pass) async {
    try {
      _socket = await Socket.connect(ip, 8728, timeout: const Duration(seconds: 5));
      final res = await _talk(['/login', '=name=$user', '=password=$pass']);
      String? chal;
      for (final w in res) {
        if (w.startsWith('=ret=')) chal = w.substring(5);
      }
      if (chal != null) {
        final chalBytes = <int>[];
        for (var i = 0; i < chal.length; i += 2) {
          chalBytes.add(int.parse(chal.substring(i, i + 2), radix: 16));
        }
        final data = <int>[0, ...utf8.encode(pass), ...chalBytes];
        final hash = md5.convert(data).toString();
        final res2 = await _talk(['/login', '=name=$user', '=response=00$hash']);
        if (res2.contains('!done')) return true;
        await disconnect();
        return false;
      }
      if (res.contains('!done')) return true;
      await disconnect();
      return false;
    } catch (_) {
      await disconnect();
      return false;
    }
  }

  Future<bool> testConnection(String ip, String user, String pass) async {
    final ok = await login(ip, user, pass);
    if (ok) await disconnect();
    return ok;
  }

  Future<bool> createUser({required String ip, required String user, required String pass, required String code, required String profile}) async {
    final ok = await login(ip, user, pass);
    if (!ok) return false;
    final res = await _talk(['/ip/hotspot/user/add', '=name=$code', '=password=$code', '=profile=$profile']);
    final done = res.contains('!done');
    await disconnect();
    return done;
  }

  Future<bool> deleteUser({required String ip, required String user, required String pass, required String code}) async {
    final ok = await login(ip, user, pass);
    if (!ok) return false;
    await _talk(['/ip/hotspot/user/print', '?name=$code']);
    await disconnect();
    return true;
  }

  Future<void> disconnect() async {
    try { await _socket?.close(); } catch (_) {}
    _socket = null;
  }
}
