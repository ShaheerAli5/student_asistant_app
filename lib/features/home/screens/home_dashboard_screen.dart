import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/priority_badge.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../app/routes.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final user = state.user;
    final assignments = state.assignments;
    final exams = state.exams;
    final unreadNotifications = state.notifications.where((n) => !n.isRead).length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar: Greeting & Avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good Morning, ${user.name} 👋',
                          style: AppTextStyles.h1.copyWith(fontSize: 22),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Ready to make today productive?',
                          style: AppTextStyles.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Row(
                    children: [
                      // Notifications Button
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_none_rounded, size: 26),
                            onPressed: () {
                              Navigator.of(context).pushNamed(AppRoutes.notifications);
                            },
                          ),
                          if (unreadNotifications > 0)
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '$unreadNotifications',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      // Avatar
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed(AppRoutes.profile),
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: AppColors.primary.withOpacity(0.15),
                          child: Text(
                            user.name.substring(0, 1),
                            style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              // Today's Overview Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.borderLg,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TODAY\'S ACADEMIC SUMMARY',
                          style: AppTextStyles.caption.copyWith(
                            color: Colors.white.withOpacity(0.85),
                            letterSpacing: 1.0,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: AppRadius.borderSm,
                          ),
                          child: Text(
                            DateFormatter.getWeekdayName(DateTime.now()),
                            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildOverviewStat('3', 'Classes Today', Icons.menu_book_rounded),
                        Container(height: 30, width: 1, color: Colors.white.withOpacity(0.3)),
                        _buildOverviewStat('${assignments.where((a) => !a.isCompleted).length}', 'Assignments Due', Icons.assignment_outlined),
                        Container(height: 30, width: 1, color: Colors.white.withOpacity(0.3)),
                        _buildOverviewStat('${exams.length}', 'Exams Soon', Icons.quiz_outlined),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Academic Statistics Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.35,
                children: [
                  StatCard(
                    title: 'Current GPA',
                    value: '${user.currentGpa}',
                    icon: Icons.grade_rounded,
                    color: AppColors.primary,
                    onTap: () => Navigator.of(context).pushNamed(AppRoutes.gpa),
                  ),
                  StatCard(
                    title: 'Attendance',
                    value: '${state.overallAttendancePercentage.toStringAsFixed(0)}%',
                    icon: Icons.pie_chart_outline_rounded,
                    color: state.overallAttendancePercentage >= 75 ? AppColors.success : AppColors.error,
                    onTap: () => Navigator.of(context).pushNamed(AppRoutes.attendance),
                  ),
                  StatCard(
                    title: 'Assignments',
                    value: '${assignments.where((a) => a.isCompleted).length}/${assignments.length}',
                    icon: Icons.assignment_rounded,
                    color: AppColors.info,
                    onTap: () => Navigator.of(context).pushNamed(AppRoutes.assignments),
                  ),
                  StatCard(
                    title: 'Study Today',
                    value: '${state.todayStudyMinutes ~/ 60}h ${state.todayStudyMinutes % 60}m',
                    icon: Icons.timer_rounded,
                    color: AppColors.secondary,
                    onTap: () => Navigator.of(context).pushNamed(AppRoutes.timer),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              // Today's Tasks
              SectionHeader(
                title: 'Today\'s Tasks',
                actionLabel: 'View All',
                onActionPressed: () => Navigator.of(context).pushNamed(AppRoutes.assignments),
              ),
              const SizedBox(height: AppSpacing.md),
              if (assignments.isEmpty)
                const AppCard(
                  child: Center(
                    child: Text('No pending tasks for today! 🎉'),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: assignments.length > 3 ? 3 : assignments.length,
                  separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (ctx, idx) {
                    final item = assignments[idx];
                    return AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.assignmentDetails,
                          arguments: item.id,
                        );
                      },
                      child: Row(
                        children: [
                          Checkbox(
                            value: item.isCompleted,
                            activeColor: AppColors.success,
                            shape: RoundedRectangleBorder(borderRadius: AppRadius.borderXs),
                            onChanged: (_) {
                              state.toggleAssignmentCompletion(item.id);
                            },
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                                    color: item.isCompleted
                                        ? Theme.of(context).textTheme.bodySmall?.color
                                        : null,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${item.subject} • ${DateFormatter.formatRelative(item.dueDate)}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.caption,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          PriorityBadge(priority: item.priority),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(height: AppSpacing.xl),

              // Upcoming Exams
              SectionHeader(
                title: 'Upcoming Exams',
                actionLabel: 'View All',
                onActionPressed: () => Navigator.of(context).pushNamed(AppRoutes.exams),
              ),
              const SizedBox(height: AppSpacing.md),
              if (exams.isEmpty)
                const AppCard(
                  child: Center(
                    child: Text('No upcoming exams scheduled.'),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: exams.length > 2 ? 2 : exams.length,
                  separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (ctx, idx) {
                    final exam = exams[idx];
                    return AppCard(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: AppColors.error.withOpacity(0.1),
                              borderRadius: AppRadius.borderMd,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '${exam.daysRemaining}',
                                  style: AppTextStyles.h1.copyWith(color: AppColors.error),
                                ),
                                Text(
                                  'days left',
                                  style: AppTextStyles.caption.copyWith(color: AppColors.error),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(exam.subject, style: AppTextStyles.h3),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_month_outlined, size: 14, color: AppColors.textSecondaryLight),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${DateFormatter.formatShortDate(exam.examDate)} at ${DateFormatter.formatTime(exam.examDate)}',
                                      style: AppTextStyles.bodySmall,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    const Icon(Icons.room_outlined, size: 14, color: AppColors.textSecondaryLight),
                                    const SizedBox(width: 4),
                                    Text(exam.room, style: AppTextStyles.caption),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textMutedLight),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(height: AppSpacing.xl),

              // Quick Actions Grid
              const SectionHeader(title: 'Quick Actions'),
              const SizedBox(height: AppSpacing.md),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.md,
                children: [
                  _buildQuickActionItem(context, 'GPA', Icons.calculate_outlined, AppColors.primary, AppRoutes.gpa),
                  _buildQuickActionItem(context, 'CGPA', Icons.equalizer_rounded, AppColors.secondary, AppRoutes.cgpa),
                  _buildQuickActionItem(context, 'Attendance', Icons.check_circle_outline_rounded, AppColors.success, AppRoutes.attendance),
                  _buildQuickActionItem(context, 'Assignments', Icons.assignment_outlined, AppColors.info, AppRoutes.assignments),
                  _buildQuickActionItem(context, 'Exams', Icons.quiz_outlined, AppColors.warning, AppRoutes.exams),
                  _buildQuickActionItem(context, 'Notes', Icons.note_alt_outlined, AppColors.primaryLight, AppRoutes.notes),
                  _buildQuickActionItem(context, 'Timer', Icons.timer_outlined, AppColors.secondaryLight, AppRoutes.timer),
                  _buildQuickActionItem(context, 'AI Assistant', Icons.auto_awesome_rounded, AppColors.info, AppRoutes.aiTools),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewStat(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildQuickActionItem(BuildContext context, String label, IconData icon, Color color, String route) {
    return InkWell(
      onTap: () => Navigator.of(context).pushNamed(route),
      borderRadius: AppRadius.borderLg,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
