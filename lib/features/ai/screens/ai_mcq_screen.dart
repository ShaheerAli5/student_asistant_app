import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';

class AiMcqScreen extends StatefulWidget {
  const AiMcqScreen({super.key});

  @override
  State<AiMcqScreen> createState() => _AiMcqScreenState();
}

class _AiMcqScreenState extends State<AiMcqScreen> {
  int _selectedOption = -1;
  bool _submitted = false;

  final String _question = 'What is the main requirement for a database table to be in First Normal Form (1NF)?';
  final List<String> _options = [
    'No transitive dependencies exist.',
    'All column values must be atomic (indivisible).',
    'Table must have at least 5 columns.',
    'Foreign keys must be indexed.',
  ];
  final int _correctIndex = 1;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'AI Practice Quiz',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.12),
              borderRadius: AppRadius.borderSm,
            ),
            child: Text('Question 1 of 5 • Database Systems', style: AppTextStyles.caption.copyWith(color: AppColors.secondary)),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(_question, style: AppTextStyles.h2),
          const SizedBox(height: AppSpacing.xl),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _options.length,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (ctx, idx) {
              final isOptionSelected = _selectedOption == idx;
              final isCorrect = idx == _correctIndex;

              Color borderCol = AppColors.borderLight;
              Color bgCol = Theme.of(context).cardColor;

              if (_submitted) {
                if (isCorrect) {
                  borderCol = AppColors.success;
                  bgCol = AppColors.success.withOpacity(0.12);
                } else if (isOptionSelected) {
                  borderCol = AppColors.error;
                  bgCol = AppColors.error.withOpacity(0.12);
                }
              } else if (isOptionSelected) {
                borderCol = AppColors.primary;
                bgCol = AppColors.primary.withOpacity(0.1);
              }

              return AppCard(
                backgroundColor: bgCol,
                border: Border.all(color: borderCol, width: 1.5),
                onTap: _submitted ? null : () => setState(() => _selectedOption = idx),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: borderCol.withOpacity(0.2),
                      child: Text(
                        String.fromCharCode(65 + idx),
                        style: TextStyle(color: borderCol, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: Text(_options[idx], style: AppTextStyles.body)),
                  ],
                ),
              );
            },
          ),
          const Spacer(),

          if (_submitted) ...[
            AppCard(
              backgroundColor: _selectedOption == _correctIndex ? AppColors.success.withOpacity(0.12) : AppColors.error.withOpacity(0.12),
              child: Text(
                _selectedOption == _correctIndex
                    ? '🎉 Correct! 1NF requires atomic values in all columns.'
                    : '❌ Incorrect. The correct answer is (B). 1NF strictly requires atomic values.',
                style: AppTextStyles.bodyLarge,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],

          AppButton(
            text: _submitted ? 'Next Question' : 'Submit Answer',
            onPressed: _selectedOption == -1
                ? null
                : () {
                    if (!_submitted) {
                      setState(() => _submitted = true);
                    } else {
                      setState(() {
                        _submitted = false;
                        _selectedOption = -1;
                      });
                    }
                  },
          ),
        ],
      ),
    );
  }
}
