import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  String _selectedPlan = 'yearly';

  final List<String> _features = const [
    'No Ads & Distractions',
    'Unlimited Studora AI Assistant',
    'Advanced GPA & CGPA Analytics',
    'Automated AI Study Plans',
    'AI Note Summaries & Flashcards',
    'Attendance Risk Projection Insights',
    'Unlimited Notes Library',
    'Cloud Backup & Multi-device Sync',
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Studora Premium',
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Title Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: AppRadius.borderXxl,
              ),
              child: Column(
                children: [
                  const Icon(Icons.workspace_premium_rounded, size: 54, color: Colors.white),
                  const SizedBox(height: AppSpacing.md),
                  Text('Unlock Studora Premium', style: AppTextStyles.h1.copyWith(color: Colors.white, fontSize: 26)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Study smarter. Stay organized. Achieve more.',
                    style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Features Checklist
            AppCard(
              child: Column(
                children: _features.map((f) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 20),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(child: Text(f, style: AppTextStyles.bodyLarge)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Pricing Cards
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedPlan = 'monthly'),
                    child: AppCard(
                      border: Border.all(
                        color: _selectedPlan == 'monthly' ? AppColors.primary : AppColors.borderLight,
                        width: 2,
                      ),
                      child: Column(
                        children: [
                          Text('Monthly', style: AppTextStyles.h3),
                          const SizedBox(height: 4),
                          Text('\$4.99', style: AppTextStyles.h1.copyWith(color: AppColors.primary)),
                          Text('per month', style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedPlan = 'yearly'),
                    child: AppCard(
                      border: Border.all(
                        color: _selectedPlan == 'yearly' ? AppColors.primary : AppColors.borderLight,
                        width: 2,
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(color: AppColors.secondary, borderRadius: AppRadius.borderSm),
                            child: const Text('BEST VALUE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 4),
                          Text('Yearly', style: AppTextStyles.h3),
                          const SizedBox(height: 4),
                          Text('\$39.99', style: AppTextStyles.h1.copyWith(color: AppColors.primary)),
                          Text('save 33%', style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            AppButton(
              text: 'Start Premium Access',
              icon: Icons.flash_on_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('🎉 Premium trial started successfully!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
