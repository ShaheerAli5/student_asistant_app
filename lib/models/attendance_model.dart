class AttendanceModel {
  final String id;
  final String subject;
  int present;
  int absent;

  AttendanceModel({
    required this.id,
    required this.subject,
    required this.present,
    required this.absent,
  });

  int get totalClasses => present + absent;

  double get percentage {
    if (totalClasses == 0) return 100.0;
    return (present / totalClasses) * 100;
  }
}
