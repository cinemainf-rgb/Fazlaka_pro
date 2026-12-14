import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset('assets/images/logo.png', height: 44, fit: BoxFit.contain),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
                    child: const Row(
                      children: [
                        Icon(Icons.circle, color: AppColors.success, size: 10),
                        SizedBox(width: 6),
                        Text('متصل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text('أهلاً بيك يا بطل', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
              const Text('إجمالي اليوم', style: TextStyle(color: AppColors.textMuted)),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF0E7C66), Color(0xFF04372E)]),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('صافي ربح اليوم', style: TextStyle(color: AppColors.textMuted)),
                    const SizedBox(height: 8),
                    const Text('2,450 EGP', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.gold)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _miniStat('مبيعات', '3,200'),
                        const SizedBox(width: 12),
                        _miniStat('مصاريف', '750'),
                        const SizedBox(width: 12),
                        _miniStat('كروت', '24'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _card('الشبكة', '120 عميل نشط', Icons.wifi_rounded, 'بيع كارت')),
                  const SizedBox(width: 12),
                  Expanded(child: _card('المحافظ', '2 محفظة', Icons.account_balance_wallet_rounded, '01016620065')),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _card('الديون', '5,400 EGP', Icons.people_rounded, '3 عملاء')),
                  const SizedBox(width: 12),
                  Expanded(child: _card('الصيانة', '4 أجهزة', Icons.build_rounded, '2 جاهز')),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('بيع كارت شبكة جديد', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniStat(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.black.withOpacity(0.25), borderRadius: BorderRadius.circular(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String value, IconData icon, String sub) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.borderLight)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.gold, size: 28),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(sub, style: const TextStyle(color: AppColors.gold, fontSize: 12)),
        ],
      ),
    );
  }
}
