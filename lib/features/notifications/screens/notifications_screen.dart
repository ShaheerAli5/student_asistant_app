import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/notification_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/utils/date_formatter.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final notifications = state.notifications;

    return AppScaffold(
      title: 'Notifications',
      actions: [
        if (notifications.any((n) => !n.isRead))
          TextButton(
            onPressed: () => state.markAllNotificationsAsRead(),
            child: Text('Mark all read', style: AppTextStyles.label.copyWith(color: AppColors.primary)),
          ),
      ],
      body: notifications.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_off_outlined,
              title: 'No Notifications',
              subtitle: 'You are all caught up! No recent alerts or reminders.',
            )
          : ListView.separated(
              itemCount: notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (ctx, idx) {
                final not = notifications[idx];

                return AppCard(
                  backgroundColor: not.isRead ? null : AppColors.primary.withOpacity(0.06),
                  onTap: () => state.markNotificationAsRead(not.id),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(not.category).withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(_getCategoryIcon(not.category), color: _getCategoryColor(not.category), size: 20),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(child: Text(not.title, style: AppTextStyles.h3)),
                                Text(DateFormatter.formatTime(not.timestamp), style: AppTextStyles.caption),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(not.message, style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                      if (!not.isRead)
                        Container(
                          margin: const EdgeInsets.only(left: 8, top: 4),
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Color _getCategoryColor(NotificationCategory cat) {
    switch (cat) {
      case NotificationCategory.assignments:
        return AppColors.info;
      case NotificationCategory.exams:
        return AppColors.error;
      case NotificationCategory.attendance:
        return AppColors.warning;
      case NotificationCategory.ai:
        return AppColors.secondary;
      case NotificationCategory.reminders:
        return AppColors.primary;
    }
  }

  IconData _getCategoryIcon(NotificationCategory cat) {
    switch (cat) {
      case NotificationCategory.assignments:
        return Icons.assignment_outlined;
      case NotificationCategory.exams:
        return Icons.quiz_outlined;
      case NotificationCategory.attendance:
        return Icons.pie_chart_outline_rounded;
      case NotificationCategory.ai:
        return Icons.auto_awesome_rounded;
      case NotificationCategory.reminders:
        return Icons.alarm_rounded;
    }
  }
}
