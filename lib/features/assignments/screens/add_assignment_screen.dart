import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/assignment_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/date_formatter.dart';

class AddAssignmentScreen extends StatefulWidget {
  const AddAssignmentScreen({super.key});

  @override
  State<AddAssignmentScreen> createState() => _AddAssignmentScreenState();
}

class _AddAssignmentScreenState extends State<AddAssignmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController(text: 'Database Systems');
  final _descriptionController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 2));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 23, minute: 59);
  AssignmentPriority _priority = AssignmentPriority.high;
  bool _hasReminder = true;

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onSave(AppState state) {
    if (_formKey.currentState?.validate() ?? false) {
      final due = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      final newAssignment = AssignmentModel(
        id: 'asg_${DateTime.now().millisecondsSinceEpoch}',
        title: _titleController.text.trim(),
        subject: _subjectController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: due,
        priority: _priority,
        hasReminder: _hasReminder,
      );

      state.addAssignment(newAssignment);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppScaffold(
      title: 'Create Assignment',
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                label: 'Assignment Title',
                hint: 'e.g., Software Architecture Diagram',
                controller: _titleController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter assignment title' : null,
              ),
              const SizedBox(height: AppSpacing.lg),

              AppTextField(
                label: 'Course / Subject',
                hint: 'e.g., Operating Systems',
                controller: _subjectController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter course name' : null,
              ),
              const SizedBox(height: AppSpacing.lg),

              AppTextField(
                label: 'Description',
                hint: 'Detailed requirements or guidelines...',
                controller: _descriptionController,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.lg),

              // Date & Time Picker Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Due Date', style: AppTextStyles.label),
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
                          icon: const Icon(Icons.calendar_today_rounded, size: 18),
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
                        Text('Due Time', style: AppTextStyles.label),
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

              // Priority Selector
              Text('Priority Level', style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  _buildPriorityChip('High', AssignmentPriority.high, AppColors.priorityHigh),
                  const SizedBox(width: AppSpacing.sm),
                  _buildPriorityChip('Medium', AssignmentPriority.medium, AppColors.warning),
                  const SizedBox(width: AppSpacing.sm),
                  _buildPriorityChip('Low', AssignmentPriority.low, AppColors.priorityLow),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              // Reminder Switch
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Set Deadline Reminder', style: AppTextStyles.bodyLarge),
                      Text('Get notified 24h & 2h before due time', style: AppTextStyles.bodySmall),
                    ],
                  ),
                  Switch(
                    value: _hasReminder,
                    activeColor: AppColors.primary,
                    onChanged: (val) => setState(() => _hasReminder = val),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),

              AppButton(
                text: 'Save Assignment',
                icon: Icons.check_rounded,
                onPressed: () => _onSave(state),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityChip(String label, AssignmentPriority priority, Color color) {
    final selected = _priority == priority;
    return ChoiceChip(
      label: Text(label, style: TextStyle(color: selected ? Colors.white : color, fontWeight: FontWeight.bold)),
      selected: selected,
      selectedColor: color,
      backgroundColor: color.withOpacity(0.12),
      onSelected: (_) => setState(() => _priority = priority),
    );
  }
}
