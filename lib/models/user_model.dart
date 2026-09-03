class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final String university;
  final String degree;
  final String department;
  final String semester;
  final String studentId;
  final String graduationYear;
  final double currentGpa;
  final double currentCgpa;
  final double attendancePercentage;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.university,
    required this.degree,
    required this.department,
    required this.semester,
    required this.studentId,
    required this.graduationYear,
    required this.currentGpa,
    required this.currentCgpa,
    required this.attendancePercentage,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? avatarUrl,
    String? university,
    String? degree,
    String? department,
    String? semester,
    String? studentId,
    String? graduationYear,
    double? currentGpa,
    double? currentCgpa,
    double? attendancePercentage,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      university: university ?? this.university,
      degree: degree ?? this.degree,
      department: department ?? this.department,
      semester: semester ?? this.semester,
      studentId: studentId ?? this.studentId,
      graduationYear: graduationYear ?? this.graduationYear,
      currentGpa: currentGpa ?? this.currentGpa,
      currentCgpa: currentCgpa ?? this.currentCgpa,
      attendancePercentage: attendancePercentage ?? this.attendancePercentage,
    );
  }
}
