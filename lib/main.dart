import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/constants/app_colors.dart';
import 'features/auth/lock_screen.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'features/network/presentation/network_screen.dart';
import 'features/shop/presentation/shop_screen.dart';
import 'features/wallets/presentation/wallets_screen.dart';
import 'features/debts/presentation/debts_screen.dart';
import 'features/maintenance/presentation/maintenance_screen.dart';
import 'features/reports/presentation/reports_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const FazlakaApp());
}

class FazlakaApp extends StatelessWidget {
  const FazlakaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAZLAKA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Cairo',
        scaffoldBackgroundColor: AppColors.emeraldDark,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.emerald, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const LockScreen(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final List<Widget> _pages = const [
    DashboardScreen(),
    NetworkScreen(),
    ShopScreen(),
    WalletsScreen(),
    DebtsScreen(),
    MaintenanceScreen(),
    ReportsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: AppColors.emeraldDark, border: Border(top: BorderSide(color: AppColors.gold.withOpacity(0.3)))),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: AppColors.textLight,
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.wifi), label: 'الشبكة'),
            BottomNavigationBarItem(icon: Icon(Icons.store), label: 'المتجر'),
            BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'المحافظ'),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: 'الديون'),
            BottomNavigationBarItem(icon: Icon(Icons.build), label: 'الصيانة'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'التقارير'),
          ],
        ),
      ),
    );
  }
}
