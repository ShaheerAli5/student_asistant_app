import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/exam_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/date_formatter.dart';

class AddExamScreen extends StatefulWidget {
  const AddExamScreen({super.key});

  @override
  State<AddExamScreen> createState() => _AddExamScreenState();
}

class _AddExamScreenState extends State<AddExamScreen> {
  final _formKey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _roomController = TextEditingController(text: 'Room 204 - Science Block');
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 14));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 10, minute: 0);
  String _examType = 'Midterm Exam';

  final List<String> _examTypes = ['Midterm Exam', 'Final Exam', 'Quiz', 'Lab Practical'];

  @override
  void dispose() {
    _subjectController.dispose();
    _roomController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _onSave(AppState state) {
    if (_formKey.currentState?.validate() ?? false) {
      final examDate = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      final newExam = ExamModel(
        id: 'ex_${DateTime.now().millisecondsSinceEpoch}',
        subject: _subjectController.text.trim(),
        examDate: examDate,
        room: _roomController.text.trim(),
        examType: _examType,
        notes: _notesController.text.trim(),
      );

      state.addExam(newExam);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppScaffold(
      title: 'Schedule Exam',
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                label: 'Course / Subject',
                hint: 'e.g., Computer Networks',
                controller: _subjectController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter subject name' : null,
              ),
              const SizedBox(height: AppSpacing.lg),

              Text('Exam Type', style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                value: _examType,
                items: _examTypes.map((t) {
                  return DropdownMenuItem<String>(
                    value: t,
                    child: Text(t),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _examType = val);
                },
              ),
              const SizedBox(height: AppSpacing.lg),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Exam Date', style: AppTextStyles.label),
                        const SizedBox(height: AppSpacing.xs),
                        OutlinedButton.icon(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _selectedDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (picked != null) setState(() => _selectedDate = picked);
                          },
                          icon: const Icon(Icons.calendar_month_rounded, size: 18),
                          label: Text(DateFormatter.formatShortDate(_selectedDate)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Exam Time', style: AppTextStyles.label),
                        const SizedBox(height: AppSpacing.xs),
                        OutlinedButton.icon(
                          onPressed: () async {
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: _selectedTime,
                            );
                            if (picked != null) setState(() => _selectedTime = picked);
                          },
                          icon: const Icon(Icons.access_time_rounded, size: 18),
                          label: Text(_selectedTime.format(context)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              AppTextField(
                label: 'Exam Room / Location',
                hint: 'Auditorium B, Room 102',
                controller: _roomController,
              ),
              const SizedBox(height: AppSpacing.lg),

              AppTextField(
                label: 'Syllabus / Exam Notes',
                hint: 'Key topics to revise, chapters included...',
                controller: _notesController,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.xxl),

              AppButton(
                text: 'Save Exam Schedule',
                icon: Icons.check_rounded,
                onPressed: () => _onSave(state),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
