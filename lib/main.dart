import 'package:flutter/material.dart';
import 'core/utils/app_theme.dart';
import 'core/database/db_service.dart';
import 'core/services/auth_service.dart';
import 'features/auth/lock_screen.dart';
import 'features/dashboard/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DbService.init();
  runApp(const FazlakaProApp());
}

class FazlakaProApp extends StatelessWidget {
  const FazlakaProApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FAZLAKA PRO',
      theme: appTheme,
      home: FutureBuilder<bool>(
        future: AuthService.hasPin(),
        builder: (_, snap) {
          if (!snap.hasData) return const Scaffold(body: Center(child: CircularProgressIndicator()));
          return snap.data! ? const LockScreen() : const LockScreen();
        },
      ),
    );
  }
}
