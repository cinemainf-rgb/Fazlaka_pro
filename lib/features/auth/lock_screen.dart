import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import '../../core/constants/app_colors.dart';
import '../main_nav/main_nav_screen.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>
    with SingleTickerProviderStateMixin {
  final LocalAuthentication _auth = LocalAuthentication();
  String _enteredPin = '';
  static const String _correctPin = '1234';
  bool _isError = false;
  bool _isAuthenticating = false;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authenticateWithBiometrics();
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _authenticateWithBiometrics() async {
    if (_isAuthenticating) return;
    setState(() => _isAuthenticating = true);
    try {
      final bool canCheck = await _auth.canCheckBiometrics;
      final bool isSupported = await _auth.isDeviceSupported();
      if (!canCheck || !isSupported) {
        _showMessage('البصمة غير متاحة، أدخل رمز PIN');
        return;
      }

      final bool authenticated = await _auth.authenticate(
        localizedReason: 'المس البصمة للدخول إلى تطبيق فزلكة',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (authenticated && mounted) {
        _navigateToMain();
      }
    } catch (_) {
      if (mounted) {
        _showMessage('تعذر التحقق بالبصمة، استخدم رمز PIN');
      }
    } finally {
      if (mounted) setState(() => _isAuthenticating = false);
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          textAlign: TextAlign.center,
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
        backgroundColor: AppColors.cardDark,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onNumberTap(String number) {
    if (_enteredPin.length >= 4) return;
    setState(() {
      _enteredPin += number;
      _isError = false;
    });
    HapticFeedback.lightImpact();

    if (_enteredPin.length == 4) {
      if (_enteredPin == _correctPin) {
        _navigateToMain();
      } else {
        _shakeController.forward(from: 0);
        setState(() {
          _isError = true;
          _enteredPin = '';
        });
      }
    }
  }

  void _onBackspace() {
    if (_enteredPin.isNotEmpty) {
      setState(() {
        _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
      });
    }
  }

  void _navigateToMain() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainNavScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.primaryDark,
        body: Stack(
          children: [
            // خلفية متدرجة هادئة ونظيفة بدون أي نصوص ضخمة أو شريط تحميل
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.3,
                    colors: [
                      AppColors.primaryGreen.withOpacity(0.55),
                      AppColors.primaryDark,
                    ],
                  ),
                ),
              ),
            ),
            // لمسات زخرفية خفيفة جداً
            Positioned(
              top: -40,
              left: -40,
              child: Opacity(
                opacity: 0.12,
                child: Icon(
                  Icons.workspace_premium,
                  size: 180,
                  color: AppColors.gold,
                ),
              ),
            ),
            Positioned(
              bottom: -40,
              right: -40,
              child: Opacity(
                opacity: 0.12,
                child: Icon(
                  Icons.workspace_premium,
                  size: 180,
                  color: AppColors.gold,
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              // اللوجو المارك بدون خلفية مستطيلة
                              Image.asset(
                                'assets/images/logo_mark.png',
                                height: 75,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 6),
                              ShaderMask(
                                shaderCallback: (bounds) =>
                                    AppColors.goldGradient.createShader(bounds),
                                child: const Text(
                                  'FAZLAKA',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: 150,
                                height: 1,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      AppColors.gold,
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              ShaderMask(
                                shaderCallback: (bounds) =>
                                    AppColors.goldGradient.createShader(bounds),
                                child: const Text(
                                  'أَهْلاً وَسَهْلاً',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 38,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'مرحباً بك مجدداً',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 15,
                                  color: AppColors.goldLight.withOpacity(0.95),
                                ),
                              ),
                              const SizedBox(height: 14),
                              GestureDetector(
                                onTap: _authenticateWithBiometrics,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: 86,
                                  height: 86,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.primaryGreen.withOpacity(
                                        _isAuthenticating ? 0.7 : 0.5),
                                    border: Border.all(
                                      color: AppColors.gold,
                                      width: _isAuthenticating ? 3.5 : 2.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.gold.withOpacity(
                                            _isAuthenticating ? 0.6 : 0.3),
                                        blurRadius:
                                            _isAuthenticating ? 28 : 16,
                                        spreadRadius:
                                            _isAuthenticating ? 3 : 1,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.fingerprint,
                                    size: 46,
                                    color: AppColors.gold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'لمس بصمة الإصبع أو أدخل',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: AppColors.textWhite,
                                ),
                              ),
                              const Text(
                                'رمز PIN',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 13,
                                  color: AppColors.textWhite,
                                ),
                              ),
                              const SizedBox(height: 12),
                              AnimatedBuilder(
                                animation: _shakeAnimation,
                                builder: (context, child) {
                                  final offset = _isError
                                      ? (1 - _shakeAnimation.value) *
                                          8 *
                                          (1 - _shakeAnimation.value)
                                      : 0.0;
                                  return Transform.translate(
                                    offset: Offset(offset, 0),
                                    child: child,
                                  );
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(4, (index) {
                                    final filled = index < _enteredPin.length;
                                    return Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      width: 11,
                                      height: 11,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: filled
                                            ? (_isError
                                                ? AppColors.danger
                                                : AppColors.gold)
                                            : Colors.transparent,
                                        border: Border.all(
                                          color: _isError
                                              ? AppColors.danger
                                              : AppColors.gold,
                                          width: 1.5,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // الترتيب في الـ RTL: 1 يمين، 2 وسط، 3 شمال
                                    _buildNumberRow(['1', '2', '3']),
                                    _buildNumberRow(['4', '5', '6']),
                                    _buildNumberRow(['7', '8', '9']),
                                    _buildBottomRow(),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Text(
                                  'FAZLAKA • آمن ومحمي',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 12,
                                    color:
                                        AppColors.textMuted.withOpacity(0.85),
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberRow(List<String> numbers) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: numbers.map((n) => _buildNumberButton(n)).toList(),
      ),
    );
  }

  Widget _buildBottomRow() {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.shield, color: AppColors.gold, size: 26),
                SizedBox(height: 2),
                Text(
                  'طوارئ',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: AppColors.goldLight,
                  ),
                ),
              ],
            ),
          ),
          _buildNumberButton('0'),
          Expanded(
            child: Center(
              child: GestureDetector(
                onTap: _onBackspace,
                child: const Icon(
                  Icons.copy_outlined,
                  color: AppColors.gold,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberButton(String number) {
    return Expanded(
      child: Center(
        child: InkWell(
          borderRadius: BorderRadius.circular(40),
          onTap: () => _onNumberTap(number),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Text(
              number,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: AppColors.goldLight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
