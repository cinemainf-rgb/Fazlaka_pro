import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryGreen, AppColors.primaryDark],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildGreeting(),
              const SizedBox(height: 16),
              _buildActiveUsersCard(),
              const SizedBox(height: 12),
              _buildSpeedRow(),
              const SizedBox(height: 16),
              _buildPlansGrid(),
              const SizedBox(height: 16),
              _buildBottomActions(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  // 1. الهيدر الذهبي
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gold.withOpacity(0.6), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.15),
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // زر الإعدادات
          const Icon(Icons.settings_outlined, color: AppColors.gold, size: 26),
          // اللوجو والنص
          Row(
            children: [
              const Icon(Icons.workspace_premium, color: AppColors.gold, size: 28),
              const SizedBox(width: 8),
              ShaderMask(
                shaderCallback: (bounds) => AppColors.goldGradient.createShader(bounds),
                child: const Text(
                  'فزلكة',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 26), // موازنة
        ],
      ),
    );
  }

  // 2. التحية
  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Text(
          'مرحباً، أحمد',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'لوحة تحكم ميكروتيك • متصل الآن',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 14,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.success,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              'RouterOS v7.14 • متصل • 192.168.88.1',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                color: AppColors.textMuted.withOpacity(0.9),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 3. كارت المستخدمين النشطين
  Widget _buildActiveUsersCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.15),
            blurRadius: 16,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            'المستخدمون النشطون',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.person_outline, color: AppColors.gold, size: 36),
              const SizedBox(width: 10),
              ShaderMask(
                shaderCallback: (bounds) => AppColors.goldGradient.createShader(bounds),
                child: const Text(
                  '128',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 52,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'نشط الآن • +12 اليوم',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 13,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  // 4. صف السرعات + كارت البطاقات
  Widget _buildSpeedRow() {
    return Row(
      children: [
        Expanded(child: _buildSpeedCard('التحميل', '1.24 Gbps', Icons.arrow_downward)),
        const SizedBox(width: 8),
        Expanded(child: _buildSpeedCard('الرفع', '340 Mbps', Icons.arrow_upward)),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.cardDark.withOpacity(0.75),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.gold.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text(
                  'بطاقات بيانات ميكروتيك',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.goldLight,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'اختر الباقة المناسبة — إنشاء كرت فوري',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpeedCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withOpacity(0.75),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gold.withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.gold, size: 20),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'الوقت الفعلي',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 9,
              color: AppColors.textMuted.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  // 5. شبكة الباقات 2×2
  Widget _buildPlansGrid() {
    final plans = [
      {'tag': 'باقة 50', 'gb': '50GB', 'days': 'صالح لمدة 15 يوم', 'price': '8.99\$'},
      {'tag': 'باقة 20', 'gb': '20GB', 'days': 'صالح لمدة 15 يوم', 'price': '3.99\$'},
      {'tag': 'باقة 200', 'gb': '200GB', 'days': 'صالح لمدة 30 يوم', 'price': '27.99\$'},
      {'tag': 'باقة 100', 'gb': '100GB', 'days': 'صالح لمدة 30 يوم', 'price': '15.99\$'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: plans.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (context, index) {
        final plan = plans[index];
        return _buildPlanCard(
          tag: plan['tag']!,
          gb: plan['gb']!,
          days: plan['days']!,
          price: plan['price']!,
        );
      },
    );
  }

  Widget _buildPlanCard({
    required String tag,
    required String gb,
    required String days,
    required String price,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.55), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.12),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // الشارة
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.gold.withOpacity(0.6)),
              ),
              child: Text(
                tag,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 11,
                  color: AppColors.goldLight,
                ),
              ),
            ),
          ),
          // السعة
          ShaderMask(
            shaderCallback: (bounds) => AppColors.goldGradient.createShader(bounds),
            child: Text(
              gb,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Text(
            days,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: AppColors.textMuted,
            ),
          ),
          Text(
            price,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.goldLight,
            ),
          ),
          // زر إنشاء كرت
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                'إنشاء كرت',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 6. الأزرار السفلية
  Widget _buildBottomActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(Icons.settings_suggest, 'الإعدادات المتقدمة'),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildActionButton(Icons.receipt_long, 'سجل الكروت'),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildActionButton(Icons.restart_alt, 'إعادة تشغيل الراوتر'),
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.cardDark.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gold.withOpacity(0.35)),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.gold, size: 22),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 10,
              color: AppColors.goldLight,
            ),
          ),
        ],
      ),
    );
  }
}
