import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/date_formatter.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  DateTime _selectedDate = DateTime.now();
  String _viewMode = 'Month'; // Day, Week, Month
  String _selectedSemester = 'Fall 2026';

  final List<String> _semesters = ['Fall 2026', 'Spring 2026', 'Fall 2025'];

  void _showAddEventModal(BuildContext context) {
    final titleController = TextEditingController();
    String type = 'Class';
    DateTime eventDate = _selectedDate;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: AppSpacing.xl,
                left: AppSpacing.xl,
                right: AppSpacing.xl,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.xl,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add Academic Event', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.lg),
                  AppTextField(
                    label: 'Event Title',
                    hint: 'e.g., Software Engineering Lecture',
                    controller: titleController,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('Event Category', style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.xs),
                  DropdownButtonFormField<String>(
                    value: type,
                    items: const [
                      DropdownMenuItem(value: 'Class', child: Text('Lecture / Class')),
                      DropdownMenuItem(value: 'Assignment', child: Text('Assignment Deadline')),
                      DropdownMenuItem(value: 'Exam', child: Text('Exam / Quiz')),
                      DropdownMenuItem(value: 'Event', child: Text('University Event')),
                    ],
                    onChanged: (val) {
                      if (val != null) setModalState(() => type = val);
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    text: 'Add to Planner',
                    onPressed: () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Event "${titleController.text}" added to Planner!')),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final assignments = state.assignments;
    final exams = state.exams;

    return AppScaffold(
      showBackButton: false,
      title: 'Semester Planner',
      actions: [
        IconButton(
          icon: const Icon(Icons.add_rounded),
          onPressed: () => _showAddEventModal(context),
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Semester Header & Progress Card
            AppCard(
              backgroundColor: AppColors.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DropdownButton<String>(
                        value: _selectedSemester,
                        dropdownColor: AppColors.primaryDark,
                        underline: const SizedBox(),
                        style: AppTextStyles.h2.copyWith(color: Colors.white),
                        icon: const Icon(Icons.arrow_drop_down_rounded, color: Colors.white),
                        items: _semesters.map((s) {
                          return DropdownMenuItem(value: s, child: Text(s));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedSemester = val);
                        },
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: AppRadius.borderSm,
                        ),
                        child: const Text('Week 5 of 16', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('Semester Completion Progress', style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.85))),
                  const SizedBox(height: AppSpacing.xs),
                  ClipRRect(
                    borderRadius: AppRadius.borderRound,
                    child: LinearProgressIndicator(
                      value: 5 / 16,
                      minHeight: 8,
                      backgroundColor: Colors.white.withOpacity(0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // View Mode Switcher
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    DateFormatter.formatDateWithYear(_selectedDate),
                    style: AppTextStyles.h2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: AppRadius.borderRound,
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: ['Day', 'Week', 'Month'].map((mode) {
                      final isSelected = _viewMode == mode;
                      return GestureDetector(
                        onTap: () => setState(() => _viewMode = mode),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : Colors.transparent,
                            borderRadius: AppRadius.borderRound,
                          ),
                          child: Text(
                            mode,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Theme.of(context).textTheme.bodySmall?.color,
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Mock Interactive Calendar Strip
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 14,
                itemBuilder: (ctx, idx) {
                  final day = DateTime.now().add(Duration(days: idx - 2));
                  final isSelected = day.day == _selectedDate.day && day.month == _selectedDate.month;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDate = day;
                      });
                    },
                    child: Container(
                      width: 60,
                      margin: const EdgeInsets.only(right: AppSpacing.sm),
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Theme.of(context).cardColor,
                        borderRadius: AppRadius.borderLg,
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.borderLight,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            DateFormatter.getWeekdayName(day),
                            style: AppTextStyles.caption.copyWith(
                              color: isSelected ? Colors.white : AppColors.textSecondaryLight,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${day.day}',
                            style: AppTextStyles.h2.copyWith(
                              color: isSelected ? Colors.white : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Schedule for selected day
            Text('Schedule & Events', style: AppTextStyles.h2),
            const SizedBox(height: AppSpacing.md),

            _buildPlannerTimelineItem(
              time: '09:00 AM - 10:30 AM',
              title: 'Database Systems Lecture',
              category: 'Class',
              color: AppColors.primary,
              icon: Icons.menu_book_rounded,
            ),
            const SizedBox(height: AppSpacing.sm),

            _buildPlannerTimelineItem(
              time: '11:00 AM - 12:30 PM',
              title: 'Operating Systems Lab',
              category: 'Class',
              color: AppColors.secondary,
              icon: Icons.computer_rounded,
            ),
            const SizedBox(height: AppSpacing.sm),

            if (assignments.isNotEmpty)
              _buildPlannerTimelineItem(
                time: DateFormatter.formatTime(assignments.first.dueDate),
                title: assignments.first.title,
                category: 'Assignment Due',
                color: AppColors.warning,
                icon: Icons.assignment_rounded,
              ),
            const SizedBox(height: AppSpacing.sm),

            if (exams.isNotEmpty)
              _buildPlannerTimelineItem(
                time: DateFormatter.formatTime(exams.first.examDate),
                title: '${exams.first.subject} (${exams.first.examType})',
                category: 'Exam',
                color: AppColors.error,
                icon: Icons.quiz_rounded,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlannerTimelineItem({
    required String time,
    required String title,
    required String category,
    required Color color,
    required IconData icon,
  }) {
    return AppCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: AppRadius.borderMd,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.h3),
                const SizedBox(height: 2),
                Text('$time • $category', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
