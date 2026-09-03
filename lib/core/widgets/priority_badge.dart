import 'package:flutter/material.dart';
import '../../models/assignment_model.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_text_styles.dart';

class PriorityBadge extends StatelessWidget {
  final AssignmentPriority priority;

  const PriorityBadge({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    String label;

    switch (priority) {
      case AssignmentPriority.high:
        bg = AppColors.priorityHigh.withOpacity(0.12);
        fg = AppColors.priorityHigh;
        label = 'High';
        break;
      case AssignmentPriority.medium:
        bg = AppColors.priorityMedium.withOpacity(0.15);
        fg = AppColors.warning;
        label = 'Medium';
        break;
      case AssignmentPriority.low:
        bg = AppColors.priorityLow.withOpacity(0.12);
        fg = AppColors.priorityLow;
        label = 'Low';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.borderSm,
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
