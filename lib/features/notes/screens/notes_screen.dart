import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/note_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../app/routes.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  String _searchQuery = '';
  String _selectedFolder = 'All';
  final _searchController = TextEditingController();

  final List<String> _folders = ['All', 'Favorites', 'Database Systems', 'Operating Systems', 'Software Engineering'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<NoteModel> _filterNotes(List<NoteModel> notes) {
    var filtered = notes;

    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      filtered = filtered.where((n) {
        return n.title.toLowerCase().contains(q) ||
            n.subject.toLowerCase().contains(q) ||
            n.content.toLowerCase().contains(q);
      }).toList();
    }

    if (_selectedFolder == 'Favorites') {
      return filtered.where((n) => n.isFavorite).toList();
    } else if (_selectedFolder != 'All') {
      return filtered.where((n) => n.subject == _selectedFolder).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final allNotes = state.notes;
    final notes = _filterNotes(allNotes);

    return AppScaffold(
      title: 'Study Notes Library',
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addNote),
        icon: const Icon(Icons.note_add_rounded, color: Colors.white),
        label: const Text('New Note', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Field
          SearchField(
            hint: 'Search notes by title or content...',
            controller: _searchController,
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // Folders / Category Selector
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _folders.length,
              itemBuilder: (ctx, idx) {
                final folder = _folders[idx];
                final isSelected = _selectedFolder == folder;

                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: ChoiceChip(
                    label: Text(folder),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedFolder = folder;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Notes List Grid
          Expanded(
            child: notes.isEmpty
                ? EmptyState(
                    icon: Icons.note_alt_outlined,
                    title: 'Start building your study library',
                    subtitle: 'Create structured notes for your courses and subjects.',
                    buttonText: '+ Create Note',
                    onButtonPressed: () => Navigator.of(context).pushNamed(AppRoutes.addNote),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: notes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                    itemBuilder: (ctx, idx) {
                      final note = notes[idx];
                      return AppCard(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            AppRoutes.noteDetails,
                            arguments: note.id,
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.1),
                                    borderRadius: AppRadius.borderSm,
                                  ),
                                  child: Text(
                                    note.subject,
                                    style: AppTextStyles.caption.copyWith(color: AppColors.primary),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    note.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
                                    color: note.isFavorite ? AppColors.warning : AppColors.textMutedLight,
                                    size: 22,
                                  ),
                                  onPressed: () {
                                    state.toggleNoteFavorite(note.id);
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(note.title, style: AppTextStyles.h2),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              note.content,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Wrap(
                                  spacing: 4,
                                  children: note.tags.map((t) {
                                    return Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.borderLight.withOpacity(0.5),
                                        borderRadius: AppRadius.borderXs,
                                      ),
                                      child: Text('#$t', style: const TextStyle(fontSize: 10, color: AppColors.textSecondaryLight)),
                                    );
                                  }).toList(),
                                ),
                                Text(
                                  DateFormatter.formatShortDate(note.lastEdited),
                                  style: AppTextStyles.caption,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
