import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import 'lock_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // إخفاء شريط الحالة عشان الصورة تبدأ من فوق خالص
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const LockScreen(),
            transitionDuration: Duration.zero,
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // نفس اللون الأخضر الغامق جداً بتاع خلفية الصورة عشان يندمج معاها
      backgroundColor: AppColors.primaryDark,
      body: Center(
        child: SizedBox(
          width: double.infinity,
          child: Image.asset(
            'assets/images/splash.png',
            fit: BoxFit.fitWidth, // العرض كامل من غير أي قص في الجوانب
          ),
        ),
      ),
    );
  }
}
