import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../models/assignment_model.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/priority_badge.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../app/routes.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<AssignmentModel> _filterAssignments(List<AssignmentModel> list, int tabIndex) {
    var filtered = list;

    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      filtered = filtered.where((a) {
        return a.title.toLowerCase().contains(q) || a.subject.toLowerCase().contains(q);
      }).toList();
    }

    switch (tabIndex) {
      case 1: // Pending
        return filtered.where((a) => a.status == AssignmentStatus.pending).toList();
      case 2: // Completed
        return filtered.where((a) => a.status == AssignmentStatus.completed).toList();
      case 3: // Overdue
        return filtered.where((a) => a.status == AssignmentStatus.overdue).toList();
      default: // All
        return filtered;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final allAssignments = state.assignments;

    return AppScaffold(
      title: 'Assignments Tracker',
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addAssignment),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('New Assignment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          // Search Field
          SearchField(
            hint: 'Search by assignment or subject...',
            controller: _searchController,
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // Tab Filters
          TabBar(
            controller: _tabController,
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: Theme.of(context).textTheme.bodySmall?.color,
            labelStyle: AppTextStyles.label,
            onTap: (_) => setState(() {}),
            tabs: const [
              Tab(text: 'All'),
              Tab(text: 'Pending'),
              Tab(text: 'Completed'),
              Tab(text: 'Overdue'),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // List View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: List.generate(4, (tabIdx) {
                final list = _filterAssignments(allAssignments, tabIdx);

                if (list.isEmpty) {
                  return EmptyState(
                    icon: Icons.assignment_turned_in_outlined,
                    title: 'You\'re all caught up! 🎉',
                    subtitle: 'No assignments found in this category.',
                    buttonText: '+ Create Assignment',
                    onButtonPressed: () => Navigator.of(context).pushNamed(AppRoutes.addAssignment),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                  itemBuilder: (ctx, idx) {
                    final item = list[idx];
                    return AppCard(
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.assignmentDetails,
                          arguments: item.id,
                        );
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: item.isCompleted,
                            activeColor: AppColors.success,
                            shape: RoundedRectangleBorder(borderRadius: AppRadius.borderXs),
                            onChanged: (_) {
                              state.toggleAssignmentCompletion(item.id);
                            },
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: AppTextStyles.h3.copyWith(
                                    decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(item.subject, style: AppTextStyles.bodySmall),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(Icons.access_time_rounded, size: 14, color: AppColors.textMutedLight),
                                    const SizedBox(width: 4),
                                    Text(
                                      DateFormatter.formatRelative(item.dueDate),
                                      style: AppTextStyles.caption,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              StatusBadge(status: item.status),
                              const SizedBox(height: 6),
                              PriorityBadge(priority: item.priority),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
