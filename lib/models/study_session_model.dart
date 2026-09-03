class StudySessionModel {
  final String id;
  final String subject;
  final int durationMinutes;
  final DateTime date;

  StudySessionModel({
    required this.id,
    required this.subject,
    required this.durationMinutes,
    required this.date,
  });
}
