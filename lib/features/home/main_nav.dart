import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'dashboard_screen.dart';
import '../network/network_screen.dart';
import '../shop/shop_screen.dart';
import '../wallets/wallets_screen.dart';
import '../debts/debts_screen.dart';
import '../maintenance/maintenance_screen.dart';

class MainNav extends StatefulWidget {
  const MainNav({super.key});
  @override
  State<MainNav> createState() => _MainNavState();
}

class _MainNavState extends State<MainNav> {
  int _index = 0;
  final List<Widget> _pages = const [
    DashboardScreen(),
    NetworkScreen(),
    ShopScreen(),
    WalletsScreen(),
    DebtsScreen(),
    MaintenanceScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _pages[_index],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF02211B),
          border: Border(top: BorderSide(color: AppColors.borderLight)),
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: AppColors.textMuted,
          selectedFontSize: 12,
          unselectedFontSize: 11,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.wifi_rounded), label: 'الشبكة'),
            BottomNavigationBarItem(icon: Icon(Icons.store_rounded), label: 'المحل'),
            BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_rounded), label: 'المحافظ'),
            BottomNavigationBarItem(icon: Icon(Icons.people_rounded), label: 'الديون'),
            BottomNavigationBarItem(icon: Icon(Icons.build_rounded), label: 'الصيانة'),
          ],
        ),
      ),
    );
  }
}
