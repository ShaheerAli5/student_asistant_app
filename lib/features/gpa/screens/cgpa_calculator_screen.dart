import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/cgpa_semester_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/empty_state.dart';

class CgpaCalculatorScreen extends StatefulWidget {
  const CgpaCalculatorScreen({super.key});

  @override
  State<CgpaCalculatorScreen> createState() => _CgpaCalculatorScreenState();
}

class _CgpaCalculatorScreenState extends State<CgpaCalculatorScreen> {
  void _showAddSemesterModal(BuildContext context, AppState state) {
    final nameController = TextEditingController(text: 'Semester ${state.cgpaSemesters.length + 1}');
    final gpaController = TextEditingController(text: '3.50');
    final creditsController = TextEditingController(text: '16');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (ctx) {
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
              Text('Add Semester', style: AppTextStyles.h2),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: 'Semester Name',
                controller: nameController,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      label: 'Semester GPA',
                      hint: '3.65',
                      controller: gpaController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppTextField(
                      label: 'Credit Hours',
                      hint: '16',
                      controller: creditsController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                text: 'Add Semester',
                onPressed: () {
                  final gpaVal = double.tryParse(gpaController.text) ?? 3.5;
                  final creditVal = int.tryParse(creditsController.text) ?? 16;
                  state.addCgpaSemester(
                    CgpaSemesterModel(
                      id: 'sem_${DateTime.now().millisecondsSinceEpoch}',
                      semesterName: nameController.text.trim(),
                      gpa: gpaVal,
                      creditHours: creditVal,
                    ),
                  );
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  String _getStanding(double cgpa) {
    if (cgpa >= 3.7) return 'Summa Cum Laude / Outstanding';
    if (cgpa >= 3.5) return 'Excellent Academic Standing 🏆';
    if (cgpa >= 3.0) return 'Good Academic Standing 👍';
    if (cgpa >= 2.0) return 'Satisfactory';
    return 'Academic Warning / Probation';
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final semesters = state.cgpaSemesters;
    final calculatedCgpa = state.calculatedCgpa;

    return AppScaffold(
      title: 'CGPA Calculator',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CGPA Display Card
            AppCard(
              backgroundColor: AppColors.secondary,
              child: Column(
                children: [
                  Text(
                    'CUMULATIVE GPA (CGPA)',
                    style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.85), letterSpacing: 1.2),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${calculatedCgpa.toStringAsFixed(2)} / 4.00',
                    style: AppTextStyles.display.copyWith(color: Colors.white, fontSize: 42),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: AppRadius.borderRound,
                    ),
                    child: Text(
                      _getStanding(calculatedCgpa),
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Semesters History', style: AppTextStyles.h2),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  onPressed: () => _showAddSemesterModal(context, state),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Semester'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            if (semesters.isEmpty)
              EmptyState(
                icon: Icons.equalizer_rounded,
                title: 'No Semesters Added',
                subtitle: 'Add your semester GPAs to compute your cumulative CGPA.',
                buttonText: '+ Add Semester',
                onButtonPressed: () => _showAddSemesterModal(context, state),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: semesters.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final sem = semesters[index];
                  return AppCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(sem.semesterName, style: AppTextStyles.h3),
                            const SizedBox(height: 2),
                            Text('${sem.creditHours} Total Credits Completed', style: AppTextStyles.bodySmall),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withOpacity(0.12),
                                borderRadius: AppRadius.borderMd,
                              ),
                              child: Text(
                                'GPA: ${sem.gpa}',
                                style: AppTextStyles.h3.copyWith(color: AppColors.secondary),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 20),
                              onPressed: () => state.removeCgpaSemester(sem.id),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
