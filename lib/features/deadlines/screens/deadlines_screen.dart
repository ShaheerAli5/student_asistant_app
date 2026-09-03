import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/deadline_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/priority_badge.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../app/routes.dart';

class DeadlinesScreen extends StatelessWidget {
  const DeadlinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final deadlines = state.deadlines;

    return AppScaffold(
      title: 'Academic Deadlines',
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addDeadline),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Deadline', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: deadlines.isEmpty
          ? EmptyState(
              icon: Icons.event_available_rounded,
              title: 'No Deadlines Yet 🎉',
              subtitle: 'Stay ahead of fees, registrations, projects, and assignments.',
              buttonText: '+ Create Deadline',
              onButtonPressed: () => Navigator.of(context).pushNamed(AppRoutes.addDeadline),
            )
          : ListView.separated(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: deadlines.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (ctx, idx) {
                final dl = deadlines[idx];
                return AppCard(
                  child: Row(
                    children: [
                      Checkbox(
                        value: dl.isCompleted,
                        activeColor: AppColors.success,
                        onChanged: (_) => state.toggleDeadlineCompletion(dl.id),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dl.title,
                              style: AppTextStyles.h3.copyWith(
                                decoration: dl.isCompleted ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text('${dl.subject} • ${dl.category}', style: AppTextStyles.bodySmall),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.access_time_rounded, size: 14, color: AppColors.textMutedLight),
                                const SizedBox(width: 4),
                                Text(
                                  DateFormatter.formatRelative(dl.dueDate),
                                  style: AppTextStyles.caption,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      PriorityBadge(priority: dl.priority),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
