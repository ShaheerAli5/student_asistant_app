import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';

class AcademicProfileScreen extends StatelessWidget {
  const AcademicProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final user = state.user;

    return AppScaffold(
      title: 'Academic Information',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              backgroundColor: AppColors.primary,
              child: Column(
                children: [
                  Text('ACADEMIC STANDING', style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.85), letterSpacing: 1.2)),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Current CGPA: ${user.currentCgpa}', style: AppTextStyles.display.copyWith(color: Colors.white, fontSize: 32)),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Current Semester GPA: ${user.currentGpa}', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14)),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            Text('University Information', style: AppTextStyles.h2),
            const SizedBox(height: AppSpacing.md),

            AppCard(
              child: Column(
                children: [
                  _buildDetailRow('University', user.university),
                  const Divider(height: 24),
                  _buildDetailRow('Degree', user.degree),
                  const Divider(height: 24),
                  _buildDetailRow('Department', user.department),
                  const Divider(height: 24),
                  _buildDetailRow('Current Semester', user.semester),
                  const Divider(height: 24),
                  _buildDetailRow('Student ID', user.studentId),
                  const Divider(height: 24),
                  _buildDetailRow('Expected Graduation', user.graduationYear),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall),
        Text(value, style: AppTextStyles.h3),
      ],
    );
  }
}
