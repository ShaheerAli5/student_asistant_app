import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';

class AiFlashcardsScreen extends StatefulWidget {
  const AiFlashcardsScreen({super.key});

  @override
  State<AiFlashcardsScreen> createState() => _AiFlashcardsScreenState();
}

class _AiFlashcardsScreenState extends State<AiFlashcardsScreen> {
  bool _showAnswer = false;
  int _currentIndex = 0;

  final List<FlashcardItem> _cards = const [
    FlashcardItem(
      term: 'Context Switching',
      definition: 'The process of storing the state of a process/thread so that execution can be resumed later from the same point.',
      subject: 'Operating Systems',
    ),
    FlashcardItem(
      term: 'Transitive Dependency',
      definition: 'A functional dependency where X -> Y and Y -> Z, which implies X -> Z indirectly.',
      subject: 'Database Systems',
    ),
    FlashcardItem(
      term: 'Agile Methodology',
      definition: 'An iterative approach to software development emphasizing continuous delivery, collaboration, and adaptability.',
      subject: 'Software Engineering',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final card = _cards[_currentIndex];

    return AppScaffold(
      title: 'AI Flashcards Deck',
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Card ${_currentIndex + 1} of ${_cards.length}', style: AppTextStyles.bodySmall),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.12),
                  borderRadius: AppRadius.borderSm,
                ),
                child: Text(card.subject, style: AppTextStyles.caption.copyWith(color: AppColors.primary)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Flip Flashcard Widget
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _showAnswer = !_showAnswer),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.xxl),
                decoration: BoxDecoration(
                  color: _showAnswer ? AppColors.secondary.withOpacity(0.08) : Theme.of(context).cardColor,
                  borderRadius: AppRadius.borderXxl,
                  border: Border.all(color: _showAnswer ? AppColors.secondary : AppColors.borderLight, width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _showAnswer ? 'DEFINITION' : 'TERM',
                      style: AppTextStyles.caption.copyWith(
                        letterSpacing: 1.5,
                        color: _showAnswer ? AppColors.secondary : AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      _showAnswer ? card.definition : card.term,
                      style: AppTextStyles.h1.copyWith(fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    Text(
                      'Tap card to flip',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Next / Previous Buttons
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'Previous',
                  type: AppButtonType.outlined,
                  onPressed: _currentIndex > 0
                      ? () => setState(() {
                            _currentIndex--;
                            _showAnswer = false;
                          })
                      : null,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppButton(
                  text: 'Next Card',
                  onPressed: _currentIndex < _cards.length - 1
                      ? () => setState(() {
                            _currentIndex++;
                            _showAnswer = false;
                          })
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FlashcardItem {
  final String term;
  final String definition;
  final String subject;

  const FlashcardItem({
    required this.term,
    required this.definition,
    required this.subject,
  });
}
