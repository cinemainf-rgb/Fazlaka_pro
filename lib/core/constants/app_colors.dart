import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryDark = Color(0xFF06281E);
  static const Color primaryGreen = Color(0xFF0A3D2E);
  static const Color cardDark = Color(0xFF082B20);
  
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF3E5AB);
  static const Color goldDark = Color(0xFFAA7C11);
  
  static const Color textWhite = Color(0xFFF5F5F5);
  static const Color textMuted = Color(0xFFB0C4B1);
  
  static const Color success = Color(0xFF2E7D32);
  static const Color danger = Color(0xFFC62828);
  static const Color warning = Color(0xFFFFA000);

  static const LinearGradient goldGradient = LinearGradient(
    colors: [goldLight, gold, goldDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
