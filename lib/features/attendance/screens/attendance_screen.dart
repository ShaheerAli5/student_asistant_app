import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/attendance_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final _heldController = TextEditingController(text: '30');
  final _attendedController = TextEditingController(text: '25');

  @override
  void dispose() {
    _heldController.dispose();
    _attendedController.dispose();
    super.dispose();
  }

  void _showAttendanceCalculatorModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final held = int.tryParse(_heldController.text) ?? 0;
            final attended = int.tryParse(_attendedController.text) ?? 0;
            final pct = held == 0 ? 100.0 : (attended / held) * 100;

            // Calculator formulas
            int classesCanMiss = 0;
            int classesNeeded = 0;
            if (pct >= 75) {
              classesCanMiss = ((attended - 0.75 * held) / 0.75).floor();
            } else {
              classesNeeded = ((0.75 * held - attended) / 0.25).ceil();
            }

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
                  Text('Attendance Projection Calculator', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          label: 'Total Classes Held',
                          controller: _heldController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setModalState(() {}),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppTextField(
                          label: 'Classes Attended',
                          controller: _attendedController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setModalState(() {}),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppCard(
                    backgroundColor: pct >= 75 ? AppColors.success.withOpacity(0.12) : AppColors.error.withOpacity(0.12),
                    child: Column(
                      children: [
                        Text('Calculated Attendance: ${pct.toStringAsFixed(1)}%', style: AppTextStyles.h2.copyWith(color: pct >= 75 ? AppColors.success : AppColors.error)),
                        const SizedBox(height: AppSpacing.xs),
                        if (pct >= 75)
                          Text(
                            '🎉 You can miss up to $classesCanMiss more classes and still maintain 75% attendance.',
                            style: AppTextStyles.bodySmall.copyWith(color: AppColors.success),
                            textAlign: TextAlign.center,
                          )
                        else
                          Text(
                            '⚠️ You need to attend the next $classesNeeded consecutive classes to reach 75% attendance.',
                            style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
                            textAlign: TextAlign.center,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    text: 'Close Calculator',
                    onPressed: () => Navigator.of(context).pop(),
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
    final list = state.attendanceList;
    final overallPct = state.overallAttendancePercentage;

    return AppScaffold(
      title: 'Attendance Tracker',
      actions: [
        IconButton(
          icon: const Icon(Icons.calculate_outlined),
          tooltip: 'Attendance Calculator',
          onPressed: () => _showAttendanceCalculatorModal(context),
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Attendance Card
            AppCard(
              backgroundColor: overallPct >= 75 ? AppColors.success : AppColors.warning,
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 72,
                        height: 72,
                        child: CircularProgressIndicator(
                          value: overallPct / 100,
                          strokeWidth: 8,
                          backgroundColor: Colors.white.withOpacity(0.25),
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      Text(
                        '${overallPct.toStringAsFixed(0)}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Overall Attendance', style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.85))),
                        const SizedBox(height: 2),
                        Text(
                          overallPct >= 75 ? 'Safe Standing 👍' : 'Attention Required ⚠️',
                          style: AppTextStyles.h2.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          overallPct >= 75 ? 'Keep it up! Your attendance is safely above the 75% threshold.' : 'Your attendance is approaching the 75% threshold.',
                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Subjects Breakdown', style: AppTextStyles.h2),
                TextButton.icon(
                  onPressed: () => _showAttendanceCalculatorModal(context),
                  icon: const Icon(Icons.calculate_outlined, size: 18),
                  label: const Text('Calculate'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (context, index) {
                final att = list[index];
                final isSafe = att.percentage >= 75;

                return AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(att.subject, style: AppTextStyles.h3),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: (isSafe ? AppColors.success : AppColors.error).withOpacity(0.12),
                              borderRadius: AppRadius.borderSm,
                            ),
                            child: Text(
                              '${att.percentage.toStringAsFixed(0)}%',
                              style: AppTextStyles.label.copyWith(
                                color: isSafe ? AppColors.success : AppColors.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ClipRRect(
                        borderRadius: AppRadius.borderRound,
                        child: LinearProgressIndicator(
                          value: att.percentage / 100,
                          minHeight: 8,
                          backgroundColor: AppColors.borderLight,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isSafe ? AppColors.success : AppColors.error,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Present: ${att.present} | Absent: ${att.absent} | Total: ${att.totalClasses}', style: AppTextStyles.bodySmall),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, color: AppColors.error, size: 22),
                                tooltip: 'Mark Absent',
                                onPressed: () {
                                  state.updateAttendanceRecord(att.id, att.present, att.absent + 1);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline, color: AppColors.success, size: 22),
                                tooltip: 'Mark Present',
                                onPressed: () {
                                  state.updateAttendanceRecord(att.id, att.present + 1, att.absent);
                                },
                              ),
                            ],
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
