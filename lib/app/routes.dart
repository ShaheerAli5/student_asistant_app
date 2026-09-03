import 'package:flutter/material.dart';
import '../features/onboarding/screens/onboarding_screen.dart';
import '../features/auth/screens/welcome_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/home/screens/main_navigation_screen.dart';
import '../features/gpa/screens/gpa_calculator_screen.dart';
import '../features/gpa/screens/cgpa_calculator_screen.dart';
import '../features/attendance/screens/attendance_screen.dart';
import '../features/assignments/screens/assignments_screen.dart';
import '../features/assignments/screens/add_assignment_screen.dart';
import '../features/assignments/screens/assignment_details_screen.dart';
import '../features/exams/screens/exams_screen.dart';
import '../features/exams/screens/add_exam_screen.dart';
import '../features/notes/screens/notes_screen.dart';
import '../features/notes/screens/add_note_screen.dart';
import '../features/notes/screens/note_details_screen.dart';
import '../features/study/screens/study_timer_screen.dart';
import '../features/deadlines/screens/deadlines_screen.dart';
import '../features/deadlines/screens/add_deadline_screen.dart';
import '../features/ai/screens/ai_tools_screen.dart';
import '../features/ai/screens/ai_summary_screen.dart';
import '../features/ai/screens/ai_mcq_screen.dart';
import '../features/ai/screens/ai_flashcards_screen.dart';
import '../features/notifications/screens/notifications_screen.dart';
import '../features/profile/screens/edit_profile_screen.dart';
import '../features/profile/screens/academic_profile_screen.dart';
import '../features/settings/screens/settings_screen.dart';
import '../features/premium/screens/premium_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String onboarding = '/onboarding';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String planner = '/planner';
  static const String study = '/study';
  static const String ai = '/ai';
  static const String aiAssistant = '/ai';
  static const String profile = '/profile';
  static const String gpa = '/gpa';
  static const String cgpa = '/cgpa';
  static const String attendance = '/attendance';
  static const String assignments = '/assignments';
  static const String addAssignment = '/add-assignment';
  static const String assignmentDetails = '/assignment-details';
  static const String exams = '/exams';
  static const String addExam = '/add-exam';
  static const String notes = '/notes';
  static const String addNote = '/add-note';
  static const String noteDetails = '/note-details';
  static const String timer = '/timer';
  static const String deadlines = '/deadlines';
  static const String addDeadline = '/add-deadline';
  static const String aiTools = '/ai-tools';
  static const String aiSummary = '/ai-summary';
  static const String aiMcq = '/ai-mcq';
  static const String aiFlashcards = '/ai-flashcards';
  static const String notifications = '/notifications';
  static const String editProfile = '/profile/edit';
  static const String academicProfile = '/profile/academic';
  static const String settings = '/settings';
  static const String premium = '/premium';

  static Map<String, WidgetBuilder> get routes {
    return {
      onboarding: (context) => const OnboardingScreen(),
      welcome: (context) => const WelcomeScreen(),
      login: (context) => const LoginScreen(),
      signup: (context) => const RegisterScreen(),
      forgotPassword: (context) => const ForgotPasswordScreen(),
      home: (context) => const MainNavigationScreen(initialTab: 0),
      planner: (context) => const MainNavigationScreen(initialTab: 1),
      study: (context) => const MainNavigationScreen(initialTab: 2),
      ai: (context) => const MainNavigationScreen(initialTab: 3),
      profile: (context) => const MainNavigationScreen(initialTab: 4),
      gpa: (context) => const GpaCalculatorScreen(),
      cgpa: (context) => const CgpaCalculatorScreen(),
      attendance: (context) => const AttendanceScreen(),
      assignments: (context) => const AssignmentsScreen(),
      addAssignment: (context) => const AddAssignmentScreen(),
      assignmentDetails: (context) => const AssignmentDetailsScreen(),
      exams: (context) => const ExamsScreen(),
      addExam: (context) => const AddExamScreen(),
      notes: (context) => const NotesScreen(),
      addNote: (context) => const AddNoteScreen(),
      noteDetails: (context) => const NoteDetailsScreen(),
      timer: (context) => const StudyTimerScreen(),
      deadlines: (context) => const DeadlinesScreen(),
      addDeadline: (context) => const AddDeadlineScreen(),
      aiTools: (context) => const AiToolsScreen(),
      aiSummary: (context) => const AiSummaryScreen(),
      aiMcq: (context) => const AiMcqScreen(),
      aiFlashcards: (context) => const AiFlashcardsScreen(),
      notifications: (context) => const NotificationsScreen(),
      editProfile: (context) => const EditProfileScreen(),
      academicProfile: (context) => const AcademicProfileScreen(),
      settings: (context) => const SettingsScreen(),
      premium: (context) => const PremiumScreen(),
    };
  }
}
