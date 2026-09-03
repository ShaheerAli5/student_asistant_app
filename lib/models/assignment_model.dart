enum AssignmentPriority { high, medium, low }
enum AssignmentStatus { pending, completed, overdue }

class AssignmentModel {
  final String id;
  final String title;
  final String subject;
  final String description;
  final DateTime dueDate;
  final AssignmentPriority priority;
  final bool isCompleted;
  final bool hasReminder;

  AssignmentModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isCompleted = false,
    this.hasReminder = true,
  });

  AssignmentStatus get status {
    if (isCompleted) return AssignmentStatus.completed;
    if (DateTime.now().isAfter(dueDate)) return AssignmentStatus.overdue;
    return AssignmentStatus.pending;
  }

  AssignmentModel copyWith({
    String? title,
    String? subject,
    String? description,
    DateTime? dueDate,
    AssignmentPriority? priority,
    bool? isCompleted,
    bool? hasReminder,
  }) {
    return AssignmentModel(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      hasReminder: hasReminder ?? this.hasReminder,
    );
  }
}
