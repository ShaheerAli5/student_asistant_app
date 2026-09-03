import 'assignment_model.dart';

class DeadlineModel {
  final String id;
  final String title;
  final String subject;
  final DateTime dueDate;
  final AssignmentPriority priority;
  final String category; // Assignment, Project, Quiz, Registration, Fee
  final bool isCompleted;

  DeadlineModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.dueDate,
    required this.priority,
    required this.category,
    this.isCompleted = false,
  });

  DeadlineModel copyWith({
    String? title,
    String? subject,
    DateTime? dueDate,
    AssignmentPriority? priority,
    String? category,
    bool? isCompleted,
  }) {
    return DeadlineModel(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
