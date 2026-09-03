class ExamModel {
  final String id;
  final String subject;
  final DateTime examDate;
  final String room;
  final String examType; // Midterm, Final, Quiz
  final String notes;

  ExamModel({
    required this.id,
    required this.subject,
    required this.examDate,
    required this.room,
    required this.examType,
    this.notes = '',
  });

  int get daysRemaining {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final examDay = DateTime(examDate.year, examDate.month, examDate.day);
    return examDay.difference(today).inDays;
  }

  ExamModel copyWith({
    String? subject,
    DateTime? examDate,
    String? room,
    String? examType,
    String? notes,
  }) {
    return ExamModel(
      id: id,
      subject: subject ?? this.subject,
      examDate: examDate ?? this.examDate,
      room: room ?? this.room,
      examType: examType ?? this.examType,
      notes: notes ?? this.notes,
    );
  }
}
