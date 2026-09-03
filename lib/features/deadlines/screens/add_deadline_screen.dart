import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/assignment_model.dart';
import '../../../models/deadline_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/date_formatter.dart';

class AddDeadlineScreen extends StatefulWidget {
  const AddDeadlineScreen({super.key});

  @override
  State<AddDeadlineScreen> createState() => _AddDeadlineScreenState();
}

class _AddDeadlineScreenState extends State<AddDeadlineScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController(text: 'Academic Office');

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 5));
  String _category = 'Registration';
  AssignmentPriority _priority = AssignmentPriority.medium;

  final List<String> _categories = ['Assignment', 'Project', 'Quiz', 'Registration', 'Tuition Fee'];

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  void _onSave(AppState state) {
    if (_formKey.currentState?.validate() ?? false) {
      final newDeadline = DeadlineModel(
        id: 'dl_${DateTime.now().millisecondsSinceEpoch}',
        title: _titleController.text.trim(),
        subject: _subjectController.text.trim(),
        dueDate: _selectedDate,
        priority: _priority,
        category: _category,
      );

      state.addDeadline(newDeadline);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppScaffold(
      title: 'Create Deadline',
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                label: 'Deadline Title',
                hint: 'e.g., Course Drop/Add Form Submission',
                controller: _titleController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter title' : null,
              ),
              const SizedBox(height: AppSpacing.lg),

              AppTextField(
                label: 'Department / Subject',
                hint: 'e.g., Finance Office / Software Eng',
                controller: _subjectController,
              ),
              const SizedBox(height: AppSpacing.lg),

              Text('Deadline Category', style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                value: _category,
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _category = val);
                },
              ),
              const SizedBox(height: AppSpacing.lg),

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
                icon: const Icon(Icons.calendar_month_rounded, size: 18),
                label: Text(DateFormatter.formatDateWithYear(_selectedDate)),
              ),
              const SizedBox(height: AppSpacing.lg),

              Text('Priority', style: AppTextStyles.label),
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
              const SizedBox(height: AppSpacing.xxl),

              AppButton(
                text: 'Save Deadline',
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
