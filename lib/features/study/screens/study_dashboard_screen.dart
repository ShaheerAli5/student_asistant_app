import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../app/routes.dart';

class StudyDashboardScreen extends StatelessWidget {
  const StudyDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final sessions = state.studySessions;

    return AppScaffold(
      showBackButton: false,
      title: 'Study Hub & Analytics',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timer Launch Hero Card
            AppCard(
              backgroundColor: AppColors.secondary,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.timer_rounded, size: 38, color: Colors.white),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pomodoro Study Timer', style: AppTextStyles.h2.copyWith(color: Colors.white)),
                        const SizedBox(height: 2),
                        Text('Boost focus with timed sessions and breaks', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12)),
                        const SizedBox(height: AppSpacing.md),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.secondary,
                            minimumSize: const Size(120, 36),
                          ),
                          onPressed: () => Navigator.of(context).pushNamed(AppRoutes.timer),
                          child: const Text('Start Focus Session', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Statistics Row
            const SectionHeader(title: 'Study Statistics'),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: AppCard(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Today', style: AppTextStyles.caption),
                        const SizedBox(height: 4),
                        Text('${state.todayStudyMinutes ~/ 60}h ${state.todayStudyMinutes % 60}m', style: AppTextStyles.h2.copyWith(color: AppColors.primary)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppCard(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('This Week', style: AppTextStyles.caption),
                        const SizedBox(height: 4),
                        Text('12h 40m', style: AppTextStyles.h2.copyWith(color: AppColors.secondary)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppCard(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Streak', style: AppTextStyles.caption),
                        const SizedBox(height: 4),
                        Text('5 Days 🔥', style: AppTextStyles.h2.copyWith(color: AppColors.warning)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            // Recent Sessions
            const SectionHeader(title: 'Recent Sessions'),
            const SizedBox(height: AppSpacing.md),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sessions.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (ctx, idx) {
                final s = sessions[idx];
                return AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withOpacity(0.1),
                              borderRadius: AppRadius.borderSm,
                            ),
                            child: const Icon(Icons.check_circle_outline, color: AppColors.secondary, size: 20),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.subject, style: AppTextStyles.h3),
                              Text(DateFormatter.formatShortDate(s.date), style: AppTextStyles.bodySmall),
                            ],
                          ),
                        ],
                      ),
                      Text('${s.durationMinutes} mins', style: AppTextStyles.h3.copyWith(color: AppColors.primary)),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
