import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../core/constants/app_colors.dart';
import '../../main.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});
  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  String _pin = '';
  final String _correctPin = '1234';
  String _error = '';
  bool _isLoading = false;
  final LocalAuthentication _auth = LocalAuthentication();
  final AudioPlayer _player = AudioPlayer();

  Future<void> _playSuccess() async {
    try {
      await _player.play(AssetSource('sounds/success.mp3'));
    } catch (_) {}
  }

  Future<void> _tryFingerprint() async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      if (!canCheck) {
        setState(() => _error = 'البصمة مش متفعلة على الموبايل ده');
        return;
      }
      final ok = await _auth.authenticate(
        localizedReason: 'افتح Fazlaka بالبصمة',
        options: const AuthenticationOptions(biometricOnly: true, stickyAuth: true),
      );
      if (ok) _unlock();
    } catch (e) {
      setState(() => _error = 'البصمة فشلت، اكتب الـ PIN');
    }
  }

  void _onNumber(String n) {
    if (_pin.length >= 4) return;
    setState(() {
      _pin += n;
      _error = '';
    });
    if (_pin.length == 4) _checkPin();
  }

  void _onDelete() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _checkPin() async {
    if (_pin == _correctPin) {
      _unlock();
    } else {
      setState(() {
        _error = 'الـ PIN غلط، جرب تاني';
        _pin = '';
      });
    }
  }

  void _unlock() async {
    setState(() => _isLoading = true);
    await _playSuccess();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Image.asset('assets/images/logo_mark.png', width: 90, height: 90, errorBuilder: (_, __, ___) => const Icon(Icons.wifi, color: AppColors.gold, size: 80)),
            const SizedBox(height: 12),
            const Text('FAZLAKA', style: TextStyle(color: AppColors.gold, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 4)),
            const Text('أهلاً يا شعبان', style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
                final filled = i < _pin.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: filled ? AppColors.gold : Colors.transparent,
                    border: Border.all(color: AppColors.gold, width: 2),
                  ),
                );
              }),
            ),
            const SizedBox(height: 10),
            if (_error.isNotEmpty)
              Text(_error, style: const TextStyle(color: Colors.red, fontSize: 13)),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: CircularProgressIndicator(color: AppColors.gold),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 16, mainAxisSpacing: 16),
                itemCount: 12,
                itemBuilder: (context, i) {
                  if (i == 9) {
                    return _keyBtn(Icons.fingerprint, _tryFingerprint, isIcon: true);
                  }
                  if (i == 10) return _keyBtn('0', () => _onNumber('0'));
                  if (i == 11) return _keyBtn(Icons.backspace, _onDelete, isIcon: true);
                  return _keyBtn('${i + 1}', () => _onNumber('${i + 1}'));
                },
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: _tryFingerprint,
              child: const Text('افتح بالبصمة', style: TextStyle(color: AppColors.gold)),
            ),
            const SizedBox(height: 10),
            const Text('PIN الافتراضي: 1234', style: TextStyle(color: Colors.white38, fontSize: 11)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _keyBtn(dynamic label, VoidCallback onTap, {bool isIcon = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.emerald,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        ),
        child: Center(
          child: isIcon
              ? Icon(label as IconData, color: AppColors.gold, size: 28)
              : Text(label as String, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
