import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class AiSummaryScreen extends StatefulWidget {
  const AiSummaryScreen({super.key});

  @override
  State<AiSummaryScreen> createState() => _AiSummaryScreenState();
}

class _AiSummaryScreenState extends State<AiSummaryScreen> {
  final _textController = TextEditingController();
  bool _isLoading = false;
  bool _hasSummary = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _generateSummary() {
    if (_textController.text.trim().isEmpty) return;
    setState(() => _isLoading = true);
    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasSummary = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'AI Note Summarizer',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              label: 'Paste Lecture Text or Notes',
              hint: 'Paste any chapter text, lecture transcript or article here...',
              controller: _textController,
              maxLines: 6,
            ),
            const SizedBox(height: AppSpacing.lg),

            AppButton(
              text: 'Generate AI Summary',
              icon: Icons.auto_awesome_rounded,
              isLoading: _isLoading,
              onPressed: _generateSummary,
            ),
            const SizedBox(height: AppSpacing.xl),

            if (_hasSummary) ...[
              Text('Summary Results', style: AppTextStyles.h2),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('📌 Key Executive Summary', style: AppTextStyles.h3.copyWith(color: AppColors.primary)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '• The material focuses on structuring data efficiently using normal forms (1NF to 3NF).\n• Redundancy is reduced by ensuring functional dependencies are properly mapped.\n• Transitive dependencies must be eliminated to achieve 3rd Normal Form.',
                      style: AppTextStyles.body,
                    ),
                    const Divider(height: 24),
                    Text('💡 Key Terms & Definitions', style: AppTextStyles.h3.copyWith(color: AppColors.secondary)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '1. Functional Dependency: Relationship where one attribute uniquely determines another.\n2. Atomic Value: Single indivisible value in a relational table field.',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
