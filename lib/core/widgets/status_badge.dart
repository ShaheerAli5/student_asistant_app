import 'package:flutter/material.dart';
import '../../models/assignment_model.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_text_styles.dart';

class StatusBadge extends StatelessWidget {
  final AssignmentStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    String label;

    switch (status) {
      case AssignmentStatus.completed:
        bg = AppColors.success.withOpacity(0.12);
        fg = AppColors.success;
        label = 'Completed';
        break;
      case AssignmentStatus.overdue:
        bg = AppColors.error.withOpacity(0.12);
        fg = AppColors.error;
        label = 'Overdue';
        break;
      case AssignmentStatus.pending:
        bg = AppColors.info.withOpacity(0.12);
        fg = AppColors.info;
        label = 'Pending';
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
