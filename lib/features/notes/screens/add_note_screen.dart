import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/note_model.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController(text: 'Database Systems');
  final _contentController = TextEditingController();
  final _tagsController = TextEditingController(text: 'Revision, SQL');

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _contentController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  void _onSave(AppState state) {
    if (_formKey.currentState?.validate() ?? false) {
      final tagsList = _tagsController.text
          .split(',')
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .toList();

      final newNote = NoteModel(
        id: 'nt_${DateTime.now().millisecondsSinceEpoch}',
        title: _titleController.text.trim(),
        subject: _subjectController.text.trim(),
        content: _contentController.text.trim(),
        lastEdited: DateTime.now(),
        tags: tagsList.isEmpty ? ['Study'] : tagsList,
      );

      state.addNote(newNote);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppScaffold(
      title: 'Create Note',
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    AppTextField(
                      label: 'Note Title',
                      hint: 'e.g., Database Indexing & B-Trees',
                      controller: _titleController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Please enter note title' : null,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    AppTextField(
                      label: 'Course / Subject',
                      hint: 'e.g., Database Systems',
                      controller: _subjectController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Please enter subject' : null,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    AppTextField(
                      label: 'Tags (comma separated)',
                      hint: 'Midterm, SQL, Diagrams',
                      controller: _tagsController,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    AppTextField(
                      label: 'Note Content',
                      hint: 'Write your detailed study notes here...',
                      controller: _contentController,
                      maxLines: 12,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Note content cannot be empty' : null,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppButton(
              text: 'Save Note',
              icon: Icons.check_rounded,
              onPressed: () => _onSave(state),
            ),
          ],
        ),
      ),
    );
  }
}
