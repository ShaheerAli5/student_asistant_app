import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/assignment_model.dart';
import '../models/exam_model.dart';
import '../models/note_model.dart';
import '../models/deadline_model.dart';
import '../models/notification_model.dart';
import '../models/attendance_model.dart';
import '../models/gpa_subject_model.dart';
import '../models/cgpa_semester_model.dart';
import '../models/ai_chat_message.dart';
import '../models/study_session_model.dart';
import '../mock_data/mock_data.dart';
import '../core/constants/app_constants.dart';

class AppState extends ChangeNotifier {
  // Theme state
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  // Auth / Navigation State
  bool _isLoggedIn = true;
  bool get isLoggedIn => _isLoggedIn;

  void setLoggedIn(bool value) {
    _isLoggedIn = value;
    notifyListeners();
  }

  // User profile
  UserModel _user = MockData.initialUser;
  UserModel get user => _user;

  void updateUserProfile(UserModel updatedUser) {
    _user = updatedUser;
    notifyListeners();
  }

  // Assignments
  List<AssignmentModel> _assignments = List.from(MockData.initialAssignments);
  List<AssignmentModel> get assignments => List.unmodifiable(_assignments);

  void addAssignment(AssignmentModel assignment) {
    _assignments.insert(0, assignment);
    // Also create a matching deadline
    _deadlines.insert(
      0,
      DeadlineModel(
        id: 'dl_${DateTime.now().millisecondsSinceEpoch}',
        title: assignment.title,
        subject: assignment.subject,
        dueDate: assignment.dueDate,
        priority: assignment.priority,
        category: 'Assignment',
      ),
    );
    notifyListeners();
  }

  void toggleAssignmentCompletion(String id) {
    final index = _assignments.indexWhere((a) => a.id == id);
    if (index != -1) {
      final current = _assignments[index];
      _assignments[index] = current.copyWith(isCompleted: !current.isCompleted);
      notifyListeners();
    }
  }

  void deleteAssignment(String id) {
    _assignments.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  void updateAssignment(AssignmentModel assignment) {
    final index = _assignments.indexWhere((a) => a.id == assignment.id);
    if (index != -1) {
      _assignments[index] = assignment;
      notifyListeners();
    }
  }

  // Exams
  List<ExamModel> _exams = List.from(MockData.initialExams);
  List<ExamModel> get exams => List.unmodifiable(_exams);

  void addExam(ExamModel exam) {
    _exams.add(exam);
    _exams.sort((a, b) => a.examDate.compareTo(b.examDate));
    notifyListeners();
  }

  void deleteExam(String id) {
    _exams.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  // Notes
  List<NoteModel> _notes = List.from(MockData.initialNotes);
  List<NoteModel> get notes => List.unmodifiable(_notes);

  void addNote(NoteModel note) {
    _notes.insert(0, note);
    notifyListeners();
  }

  void toggleNoteFavorite(String id) {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      final current = _notes[index];
      _notes[index] = current.copyWith(isFavorite: !current.isFavorite);
      notifyListeners();
    }
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  void updateNote(NoteModel note) {
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
      notifyListeners();
    }
  }

  // Deadlines
  List<DeadlineModel> _deadlines = List.from(MockData.initialDeadlines);
  List<DeadlineModel> get deadlines => List.unmodifiable(_deadlines);

  void addDeadline(DeadlineModel deadline) {
    _deadlines.insert(0, deadline);
    _deadlines.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    notifyListeners();
  }

  void toggleDeadlineCompletion(String id) {
    final index = _deadlines.indexWhere((d) => d.id == id);
    if (index != -1) {
      final current = _deadlines[index];
      _deadlines[index] = current.copyWith(isCompleted: !current.isCompleted);
      notifyListeners();
    }
  }

  // Notifications
  List<NotificationModel> _notifications = List.from(MockData.initialNotifications);
  List<NotificationModel> get notifications => List.unmodifiable(_notifications);

  void markNotificationAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void markAllNotificationsAsRead() {
    _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
    notifyListeners();
  }

  // Attendance
  List<AttendanceModel> _attendanceList = List.from(MockData.initialAttendance);
  List<AttendanceModel> get attendanceList => List.unmodifiable(_attendanceList);

  void updateAttendanceRecord(String id, int present, int absent) {
    final index = _attendanceList.indexWhere((a) => a.id == id);
    if (index != -1) {
      _attendanceList[index].present = present;
      _attendanceList[index].absent = absent;
      _user = _user.copyWith(attendancePercentage: overallAttendancePercentage);
      notifyListeners();
    }
  }

  double get overallAttendancePercentage {
    int totalPresent = 0;
    int totalClasses = 0;
    for (var att in _attendanceList) {
      totalPresent += att.present;
      totalClasses += att.totalClasses;
    }
    if (totalClasses == 0) return 100.0;
    return (totalPresent / totalClasses) * 100;
  }

  // GPA Calculator Subjects
  List<GpaSubjectModel> _gpaSubjects = List.from(MockData.initialGpaSubjects);
  List<GpaSubjectModel> get gpaSubjects => List.unmodifiable(_gpaSubjects);

  void addGpaSubject(GpaSubjectModel subject) {
    _gpaSubjects.add(subject);
    notifyListeners();
  }

  void removeGpaSubject(String id) {
    _gpaSubjects.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  void resetGpaSubjects() {
    _gpaSubjects.clear();
    notifyListeners();
  }

  double get calculatedGpa {
    int totalCredits = 0;
    double totalPoints = 0.0;
    for (var sub in _gpaSubjects) {
      final gradePoint = AppConstants.gradePointsMap[sub.grade] ?? 0.0;
      totalPoints += gradePoint * sub.creditHours;
      totalCredits += sub.creditHours;
    }
    if (totalCredits == 0) return 0.0;
    return double.parse((totalPoints / totalCredits).toStringAsFixed(2));
  }

  int get totalGpaCredits {
    return _gpaSubjects.fold(0, (sum, sub) => sum + sub.creditHours);
  }

  // CGPA Calculator Semesters
  List<CgpaSemesterModel> _cgpaSemesters = List.from(MockData.initialCgpaSemesters);
  List<CgpaSemesterModel> get cgpaSemesters => List.unmodifiable(_cgpaSemesters);

  void addCgpaSemester(CgpaSemesterModel semester) {
    _cgpaSemesters.add(semester);
    notifyListeners();
  }

  void removeCgpaSemester(String id) {
    _cgpaSemesters.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  double get calculatedCgpa {
    int totalCredits = 0;
    double totalQualityPoints = 0.0;
    for (var sem in _cgpaSemesters) {
      totalQualityPoints += sem.gpa * sem.creditHours;
      totalCredits += sem.creditHours;
    }
    if (totalCredits == 0) return 0.0;
    return double.parse((totalQualityPoints / totalCredits).toStringAsFixed(2));
  }

  // AI Chat Messages
  List<AiChatMessage> _aiMessages = List.from(MockData.initialAiMessages);
  List<AiChatMessage> get aiMessages => List.unmodifiable(_aiMessages);

  void sendAiMessage(String text) {
    if (text.trim().isEmpty) return;
    final userMsg = AiChatMessage(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    _aiMessages.add(userMsg);
    notifyListeners();

    // Simulate smart AI response after delay
    Future.delayed(const Duration(milliseconds: 600), () {
      final responseText = _generateMockAiResponse(text);
      _aiMessages.add(
        AiChatMessage(
          id: 'msg_${DateTime.now().millisecondsSinceEpoch + 1}',
          text: responseText,
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
      notifyListeners();
    });
  }

  String _generateMockAiResponse(String query) {
    final q = query.toLowerCase();
    if (q.contains('explain') || q.contains('topic')) {
      return "Here is a breakdown of the concept:\n\n1. Key Definition: It is a foundational framework designed for optimized performance.\n2. Key Properties: Modularity, scalable architecture, and efficiency.\n3. Example: Think of it like a library index system that allows instant access to specific chapters.";
    } else if (q.contains('summarize') || q.contains('note')) {
      return "Summary:\n• Primary objective is efficiency and structured learning.\n• Key terms: Normalization, ER Diagrams, Query Optimization.\n• Takeaway: Focus on 3NF rule set for upcoming exams.";
    } else if (q.contains('mcq') || q.contains('quiz')) {
      return "Q1: What is the primary purpose of 3rd Normal Form (3NF)?\n\nA) Eliminate transitive dependencies\nB) Remove atomic values\nC) Increase duplicate records\nD) Disable foreign keys\n\nCorrect Answer: A) Eliminate transitive dependencies";
    } else if (q.contains('plan') || q.contains('schedule')) {
      return "Here is your recommended 3-Day Study Plan:\n\n• Day 1: Review Database ER Diagrams (45 mins)\n• Day 2: Practice OS CPU Scheduling algorithms (60 mins)\n• Day 3: Solve Software Engineering quiz questions (30 mins)";
    }
    return "I've analyzed your prompt regarding \"$query\". Here are key suggestions:\n\n1. Review lecture notes in the Notes section.\n2. Schedule a 25-minute Pomodoro timer session.\n3. Complete pending assignments before the due date.";
  }

  // Study Timer & Stats
  List<StudySessionModel> _studySessions = List.from(MockData.initialStudySessions);
  List<StudySessionModel> get studySessions => List.unmodifiable(_studySessions);

  void recordStudySession(String subject, int minutes) {
    _studySessions.add(
      StudySessionModel(
        id: 'st_${DateTime.now().millisecondsSinceEpoch}',
        subject: subject,
        durationMinutes: minutes,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  int get todayStudyMinutes {
    final now = DateTime.now();
    return _studySessions.where((s) {
      return s.date.year == now.year && s.date.month == now.month && s.date.day == now.day;
    }).fold(0, (sum, s) => sum + s.durationMinutes);
  }
}

// InheritedWidget wrapper for easy access across the widget tree
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in context');
    return scope!.notifier!;
  }
}
