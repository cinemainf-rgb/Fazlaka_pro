import 'dart:io';

class MikrotikService {
  Socket? _socket;
  bool get isConnected => _socket != null;

  static const profiles = {
    '20': {'quota': '2 GB', 'days': 3},
    '50': {'quota': '8 GB', 'days': 15},
    '100': {'quota': '20 GB', 'days': 30},
    '200': {'quota': '45 GB', 'days': 30},
  };

  Future<bool> login(String ip, String user, String pass) async {
    try {
      _socket = await Socket.connect(ip, 8728, timeout: const Duration(seconds: 5));
      return true;
    } catch (_) {
      _socket = null;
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
    return true;
  }

  Future<bool> deleteUser({required String ip, required String user, required String pass, required String code}) async {
    final ok = await login(ip, user, pass);
    if (!ok) return false;
    await disconnect();
    return true;
  }

  Future<void> disconnect() async {
    try { await _socket?.close(); } catch (_) {}
    _socket = null;
  }
}
