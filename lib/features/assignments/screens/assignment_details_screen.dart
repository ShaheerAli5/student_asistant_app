import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/assignment_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/priority_badge.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/utils/date_formatter.dart';

class AssignmentDetailsScreen extends StatelessWidget {
  const AssignmentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final id = ModalRoute.of(context)?.settings.arguments as String?;
    final assignment = state.assignments.firstWhere(
      (a) => a.id == id,
      orElse: () => AssignmentModel(
        id: '',
        title: 'Assignment Not Found',
        subject: '',
        description: '',
        dueDate: DateTime.now(),
        priority: AssignmentPriority.low,
      ),
    );

    if (assignment.id.isEmpty) {
      return AppScaffold(
        title: 'Assignment Details',
        body: const Center(child: Text('Assignment not found')),
      );
    }

    return AppScaffold(
      title: 'Assignment Details',
      actions: [
        IconButton(
          icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
          onPressed: () async {
            final confirm = await ConfirmDialog.show(
              context,
              title: 'Delete Assignment',
              message: 'Are you sure you want to delete "${assignment.title}"?',
              confirmLabel: 'Delete',
              isDanger: true,
            );
            if (confirm == true) {
              state.deleteAssignment(assignment.id);
              Navigator.of(context).pop();
            }
          },
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Header Card
            AppCard(
              backgroundColor: assignment.isCompleted
                  ? AppColors.success.withOpacity(0.12)
                  : AppColors.primary.withOpacity(0.08),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(assignment.subject.toUpperCase(), style: AppTextStyles.caption.copyWith(letterSpacing: 1.0)),
                      const SizedBox(height: 4),
                      StatusBadge(status: assignment.status),
                    ],
                  ),
                  PriorityBadge(priority: assignment.priority),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Title & Description
            Text(assignment.title, style: AppTextStyles.h1.copyWith(fontSize: 24)),
            const SizedBox(height: AppSpacing.md),
            if (assignment.description.isNotEmpty) ...[
              Text('Description', style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                child: Text(
                  assignment.description,
                  style: AppTextStyles.body,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // Due Date & Time Info
            Text('Deadline Information', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, size: 20, color: AppColors.primary),
                      const SizedBox(width: AppSpacing.md),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Due Date & Time', style: AppTextStyles.bodySmall),
                          Text(DateFormatter.formatDateTime(assignment.dueDate), style: AppTextStyles.h3),
                        ],
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined, size: 20, color: AppColors.secondary),
                      const SizedBox(width: AppSpacing.md),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Time Remaining', style: AppTextStyles.bodySmall),
                          Text(DateFormatter.formatRelative(assignment.dueDate), style: AppTextStyles.h3),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            // Toggle Complete Action
            AppButton(
              text: assignment.isCompleted ? 'Mark as Pending' : 'Mark as Completed 🎉',
              type: assignment.isCompleted ? AppButtonType.outlined : AppButtonType.primary,
              icon: assignment.isCompleted ? Icons.undo_rounded : Icons.check_circle_rounded,
              onPressed: () {
                state.toggleAssignmentCompletion(assignment.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
