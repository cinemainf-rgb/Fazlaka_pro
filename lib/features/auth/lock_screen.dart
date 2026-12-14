import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../core/constants/app_colors.dart';
import '../home/main_nav.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> with SingleTickerProviderStateMixin {
  final LocalAuthentication _auth = LocalAuthentication();
  final AudioPlayer _player = AudioPlayer();
  String _pin = '';
  bool _isError = false;
  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    Future.delayed(const Duration(milliseconds: 500), _tryFingerprint);
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _tryFingerprint() async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      if (!canCheck) return;
      final didAuth = await _auth.authenticate(
        localizedReason: 'افتح FAZLAKA ببصمتك',
        options: const AuthenticationOptions(biometricOnly: true, stickyAuth: true),
      );
      if (didAuth) _unlock();
    } catch (_) {}
  }

  void _unlock() async {
    try { await _player.play(AssetSource('sounds/success.mp3')); } catch (_) {}
    HapticFeedback.lightImpact();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainNav()),
    );
  }

  void _onKey(String v) {
    HapticFeedback.selectionClick();
    if (_pin.length >= 4) return;
    setState(() { _pin += v; _isError = false; });
    if (_pin.length == 4) {
      if (_pin == '1234') {
        _unlock();
      } else {
        setState(() { _isError = true; });
        _shakeController.forward(from: 0);
        HapticFeedback.heavyImpact();
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) setState(() { _pin = ''; _isError = false; });
        });
      }
    }
  }

  void _onDelete() {
    if (_pin.isEmpty) return;
    setState(() { _pin = _pin.substring(0, _pin.length - 1); });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A4A3E), AppColors.background, Color(0xFF02211B)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              // اللوجو الذهبي
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.gold, width: 2),
                  boxShadow: [
                    BoxShadow(color: AppColors.gold.withOpacity(0.3), blurRadius: 30, spreadRadius: 5),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset('assets/images/logo_gold.png', fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'FAZLAKA',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: AppColors.gold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 6),
              const Text('أدخل رمز الدخول', style: TextStyle(color: AppColors.textMuted, fontSize: 16)),
              const SizedBox(height: 24),
              // النقط
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (i) {
                  final filled = i < _pin.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: filled ? AppColors.gold : Colors.transparent,
                      border: Border.all(color: _isError ? AppColors.error : AppColors.gold, width: 2),
                    ),
                  );
                }),
              ),
              const Spacer(),
              // الكيباد
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.2,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ...['1','2','3','4','5','6','7','8','9'].map((n) => _buildKey(n, onTap: () => _onKey(n))),
                    _buildKey('', icon: Icons.fingerprint, onTap: _tryFingerprint, isGold: true),
                    _buildKey('0', onTap: () => _onKey('0')),
                    _buildKey('', icon: Icons.backspace_outlined, onTap: _onDelete),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('نسيت الرمز؟', style: TextStyle(color: AppColors.textMuted)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKey(String label, {IconData? icon, required VoidCallback onTap, bool isGold = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5D67B), Color(0xFFD4AF37), Color(0xFFB8962E)],
          ),
          boxShadow: [
            BoxShadow(color: AppColors.gold.withOpacity(0.35), blurRadius: 12, offset: const Offset(0, 4)),
          ],
        ),
        child: Center(
          child: icon != null
              ? Icon(icon, color: Colors.black, size: 28)
              : Text(label, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)),
        ),
      ),
    );
  }
}
