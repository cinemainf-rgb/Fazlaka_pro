import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../main_nav/main_nav_screen.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>
    with SingleTickerProviderStateMixin {
  String _enteredPin = '';
  static const String _correctPin = '1234';
  bool _isError = false;
  bool _pulseFingerprint = false;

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
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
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
            Positioned.fill(
              child: Image.asset(
                'assets/images/splash.png',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primaryDark.withOpacity(0.60),
                      AppColors.primaryDark.withOpacity(0.40),
                      AppColors.primaryDark.withOpacity(0.85),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              Image.asset(
                                'assets/images/logo.png',
                                height: 90,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: 160,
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
                              const SizedBox(height: 18),
                              ShaderMask(
                                shaderCallback: (bounds) =>
                                    AppColors.goldGradient.createShader(bounds),
                                child: const Text(
                                  'أَهْلاً وَسَهْلاً',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 46,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'مرحباً بك مجدداً',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 18,
                                  color: AppColors.goldLight.withOpacity(0.95),
                                ),
                              ),
                              const SizedBox(height: 22),
                              GestureDetector(
                                onTap: () {
                                  setState(() => _pulseFingerprint = true);
                                  Future.delayed(const Duration(milliseconds: 300), () {
                                    if (mounted) {
                                      setState(() => _pulseFingerprint = false);
                                    }
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'يرجى إدخال رمز PIN',
                                        style: TextStyle(fontFamily: 'Cairo'),
                                      ),
                                      backgroundColor: AppColors.cardDark,
                                      duration: Duration(seconds: 1),
                                    ),
                                  );
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.primaryGreen.withOpacity(0.4),
                                    border: Border.all(
                                      color: AppColors.gold,
                                      width: _pulseFingerprint ? 3.5 : 2.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.gold
                                            .withOpacity(_pulseFingerprint ? 0.5 : 0.25),
                                        blurRadius: _pulseFingerprint ? 26 : 18,
                                        spreadRadius: _pulseFingerprint ? 3 : 1,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.fingerprint,
                                    size: 52,
                                    color: AppColors.gold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              const Text(
                                'لمس بصمة الإصبع أو أدخل',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 15,
                                  color: AppColors.textWhite,
                                ),
                              ),
                              const Text(
                                'رمز PIN',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 15,
                                  color: AppColors.textWhite,
                                ),
                              ),
                              const SizedBox(height: 14),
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
                                      margin: const EdgeInsets.symmetric(horizontal: 7),
                                      width: 12,
                                      height: 12,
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
                              const SizedBox(height: 14),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _buildNumberRow(['1', '2', '3']),
                                    _buildNumberRow(['4', '5', '6']),
                                    _buildNumberRow(['7', '8', '9']),
                                    _buildBottomRow(),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(
                                  'FAZLAKA • آمن ومحمي',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 12,
                                    color: AppColors.textMuted.withOpacity(0.85),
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
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.shield, color: AppColors.gold, size: 28),
              SizedBox(height: 2),
              Text(
                'طوارئ',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  color: AppColors.goldLight,
                ),
              ),
            ],
          ),
          _buildNumberButton('0'),
          GestureDetector(
            onTap: _onBackspace,
            child: const Icon(
              Icons.copy_outlined,
              color: AppColors.gold,
              size: 26,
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
            padding: const EdgeInsets.all(8.0),
            child: Text(
              number,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 40,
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
