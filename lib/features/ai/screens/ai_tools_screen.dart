import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../app/routes.dart';

class AiToolsScreen extends StatelessWidget {
  const AiToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'AI Study Tools Suite',
      body: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.1,
        children: [
          _buildToolCard(
            context,
            title: 'Summarize Notes',
            subtitle: 'Condense long lectures into key points',
            icon: Icons.summarize_rounded,
            color: AppColors.primary,
            route: AppRoutes.aiSummary,
          ),
          _buildToolCard(
            context,
            title: 'Generate MCQs',
            subtitle: 'Create instant practice quizzes',
            icon: Icons.quiz_rounded,
            color: AppColors.secondary,
            route: AppRoutes.aiMcq,
          ),
          _buildToolCard(
            context,
            title: 'Interactive Flashcards',
            subtitle: 'Master complex terms faster',
            icon: Icons.style_rounded,
            color: AppColors.info,
            route: AppRoutes.aiFlashcards,
          ),
          _buildToolCard(
            context,
            title: 'Explain Topic',
            subtitle: 'Break down tough concepts',
            icon: Icons.psychology_rounded,
            color: AppColors.warning,
            route: AppRoutes.aiAssistant,
          ),
          _buildToolCard(
            context,
            title: 'Create Study Plan',
            subtitle: 'Personalized exam schedules',
            icon: Icons.calendar_today_rounded,
            color: AppColors.success,
            route: AppRoutes.aiAssistant,
          ),
          _buildToolCard(
            context,
            title: 'Writing Assistant',
            subtitle: 'Improve essays & reports',
            icon: Icons.edit_note_rounded,
            color: AppColors.primaryLight,
            route: AppRoutes.aiAssistant,
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return AppCard(
      onTap: () => Navigator.of(context).pushNamed(route),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: AppRadius.borderMd,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.h3),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTextStyles.caption, maxLines: 2, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }
}
