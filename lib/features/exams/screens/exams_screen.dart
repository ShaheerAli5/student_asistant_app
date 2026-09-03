import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/exam_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../app/routes.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final exams = state.exams;

    return AppScaffold(
      title: 'Exam Timetable',
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addExam),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('Add Exam', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: exams.isEmpty
          ? EmptyState(
              icon: Icons.quiz_outlined,
              title: 'No Upcoming Exams 🎉',
              subtitle: 'Enjoy your study time! You currently have no scheduled exams.',
              buttonText: '+ Schedule Exam',
              onButtonPressed: () => Navigator.of(context).pushNamed(AppRoutes.addExam),
            )
          : ListView.separated(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: exams.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (ctx, idx) {
                final exam = exams[idx];
                return AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.error.withOpacity(0.12),
                              borderRadius: AppRadius.borderSm,
                            ),
                            child: Text(
                              exam.examType,
                              style: AppTextStyles.label.copyWith(color: AppColors.error),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 20),
                            onPressed: () async {
                              final confirm = await ConfirmDialog.show(
                                context,
                                title: 'Delete Exam',
                                message: 'Are you sure you want to remove "${exam.subject}" exam?',
                                isDanger: true,
                              );
                              if (confirm == true) {
                                state.deleteExam(exam.id);
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(exam.subject, style: AppTextStyles.h2),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month_rounded, size: 16, color: AppColors.primary),
                          const SizedBox(width: 6),
                          Text(
                            DateFormatter.formatDateWithYear(exam.examDate),
                            style: AppTextStyles.bodyLarge,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          const Icon(Icons.access_time_rounded, size: 16, color: AppColors.secondary),
                          const SizedBox(width: 6),
                          Text(
                            DateFormatter.formatTime(exam.examDate),
                            style: AppTextStyles.bodyLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          const Icon(Icons.room_rounded, size: 16, color: AppColors.info),
                          const SizedBox(width: 6),
                          Text(exam.room, style: AppTextStyles.bodySmall),
                        ],
                      ),
                      if (exam.notes.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.md),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: Theme.of(context).brightness == Brightness.dark
                                ? AppColors.surfaceDark
                                : AppColors.backgroundLight,
                            borderRadius: AppRadius.borderSm,
                          ),
                          child: Text(
                            '💡 ${exam.notes}',
                            style: AppTextStyles.caption,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
    );
  }
}
