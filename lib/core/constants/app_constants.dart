class AppConstants {
  AppConstants._();

  static const String appName = 'Studora';
  static const String appTagline = 'Your Complete Student Companion';
  static const String appVersion = '1.0.0';

  // Grade Points Scale
  static const Map<String, double> gradePointsMap = {
    'A+': 4.00,
    'A': 4.00,
    'A-': 3.70,
    'B+': 3.30,
    'B': 3.00,
    'B-': 2.70,
    'C+': 2.30,
    'C': 2.00,
    'C-': 1.70,
    'D': 1.00,
    'F': 0.00,
  };

  static const List<String> gradeOptions = [
    'A+', 'A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D', 'F'
  ];

  static const List<int> creditHourOptions = [1, 2, 3, 4, 5, 6];
}
