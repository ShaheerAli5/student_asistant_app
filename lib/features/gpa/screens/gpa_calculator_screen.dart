import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/gpa_subject_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/constants/app_constants.dart';

class GpaCalculatorScreen extends StatefulWidget {
  const GpaCalculatorScreen({super.key});

  @override
  State<GpaCalculatorScreen> createState() => _GpaCalculatorScreenState();
}

class _GpaCalculatorScreenState extends State<GpaCalculatorScreen> {
  void _showAddSubjectModal(BuildContext context, AppState state) {
    final nameController = TextEditingController();
    int selectedCredits = 3;
    String selectedGrade = 'A';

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
                bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add Subject', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.lg),
                  AppTextField(
                    label: 'Subject Name',
                    hint: 'e.g., Computer Architecture',
                    controller: nameController,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Credit Hours', style: AppTextStyles.label),
                            const SizedBox(height: AppSpacing.xs),
                            DropdownButtonFormField<int>(
                              value: selectedCredits,
                              decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
                              items: AppConstants.creditHourOptions.map((c) {
                                return DropdownMenuItem<int>(
                                  value: c,
                                  child: Text('$c Credits'),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) setModalState(() => selectedCredits = val);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Grade', style: AppTextStyles.label),
                            const SizedBox(height: AppSpacing.xs),
                            DropdownButtonFormField<String>(
                              value: selectedGrade,
                              decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
                              items: AppConstants.gradeOptions.map((g) {
                                return DropdownMenuItem<String>(
                                  value: g,
                                  child: Text('$g (${AppConstants.gradePointsMap[g]})'),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) setModalState(() => selectedGrade = val);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    text: 'Save Subject',
                    onPressed: () {
                      final name = nameController.text.trim().isEmpty ? 'Subject ${state.gpaSubjects.length + 1}' : nameController.text.trim();
                      state.addGpaSubject(
                        GpaSubjectModel(
                          id: 'sub_${DateTime.now().millisecondsSinceEpoch}',
                          name: name,
                          creditHours: selectedCredits,
                          grade: selectedGrade,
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final subjects = state.gpaSubjects;
    final calculatedGpa = state.calculatedGpa;
    final totalCredits = state.totalGpaCredits;

    return AppScaffold(
      title: 'GPA Calculator',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Result Banner Card
            AppCard(
              backgroundColor: AppColors.primary,
              child: Column(
                children: [
                  Text(
                    'SEMESTER GPA',
                    style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.8), letterSpacing: 1.2),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    calculatedGpa.toStringAsFixed(2),
                    style: AppTextStyles.display.copyWith(color: Colors.white, fontSize: 48),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: AppRadius.borderRound,
                    ),
                    child: Text(
                      '$totalCredits Total Credit Hours',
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
                Text('Course Subjects', style: AppTextStyles.h2),
                Row(
                  children: [
                    if (subjects.isNotEmpty)
                      TextButton(
                        onPressed: () => state.resetGpaSubjects(),
                        child: Text('Reset', style: AppTextStyles.label.copyWith(color: AppColors.error)),
                      ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(110, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      onPressed: () => _showAddSubjectModal(context, state),
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            if (subjects.isEmpty)
              EmptyState(
                icon: Icons.calculate_outlined,
                title: 'No Subjects Added',
                subtitle: 'Add subjects with credit hours and grades to calculate your semester GPA.',
                buttonText: '+ Add First Subject',
                onButtonPressed: () => _showAddSubjectModal(context, state),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: subjects.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final sub = subjects[index];
                  return AppCard(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: AppRadius.borderMd,
                          ),
                          child: Text(
                            sub.grade,
                            style: AppTextStyles.h2.copyWith(color: AppColors.primary),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(sub.name, style: AppTextStyles.h3),
                              const SizedBox(height: 2),
                              Text('${sub.creditHours} Credit Hours • Grade Point: ${AppConstants.gradePointsMap[sub.grade]}', style: AppTextStyles.bodySmall),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 20),
                          onPressed: () => state.removeGpaSubject(sub.id),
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
