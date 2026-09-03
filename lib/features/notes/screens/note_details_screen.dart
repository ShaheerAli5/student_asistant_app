import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/note_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/utils/date_formatter.dart';

class NoteDetailsScreen extends StatelessWidget {
  const NoteDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final id = ModalRoute.of(context)?.settings.arguments as String?;
    final note = state.notes.firstWhere(
      (n) => n.id == id,
      orElse: () => NoteModel(
        id: '',
        title: 'Note Not Found',
        subject: '',
        content: '',
        lastEdited: DateTime.now(),
        tags: [],
      ),
    );

    if (note.id.isEmpty) {
      return AppScaffold(
        title: 'Note Details',
        body: const Center(child: Text('Note not found')),
      );
    }

    return AppScaffold(
      title: 'Study Note',
      actions: [
        IconButton(
          icon: Icon(
            note.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
            color: note.isFavorite ? AppColors.warning : AppColors.textMutedLight,
          ),
          onPressed: () => state.toggleNoteFavorite(note.id),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
          onPressed: () async {
            final confirm = await ConfirmDialog.show(
              context,
              title: 'Delete Note',
              message: 'Are you sure you want to delete "${note.title}"?',
              isDanger: true,
            );
            if (confirm == true) {
              state.deleteNote(note.id);
              Navigator.of(context).pop();
            }
          },
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: AppRadius.borderSm,
                  ),
                  child: Text(
                    note.subject,
                    style: AppTextStyles.label.copyWith(color: AppColors.primary),
                  ),
                ),
                Text(
                  'Last edited: ${DateFormatter.formatShortDate(note.lastEdited)}',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            Text(note.title, style: AppTextStyles.h1.copyWith(fontSize: 26)),
            const SizedBox(height: AppSpacing.md),

            Wrap(
              spacing: 6,
              children: note.tags.map((t) {
                return Chip(
                  label: Text('#$t', style: const TextStyle(fontSize: 11)),
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.lg),

            AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                note.content,
                style: AppTextStyles.body.copyWith(height: 1.6, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
