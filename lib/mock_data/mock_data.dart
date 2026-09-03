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

class MockData {
  MockData._();

  static UserModel initialUser = UserModel(
    id: 'usr_1',
    name: 'Shaheer',
    email: 'shaheer@university.edu',
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
    university: 'Stanford University',
    degree: 'Bachelor of Science',
    department: 'Computer Science',
    semester: 'Fall 2026 (Semester 5)',
    studentId: 'CS-2024-8841',
    graduationYear: '2028',
    currentGpa: 3.62,
    currentCgpa: 3.54,
    attendancePercentage: 87.0,
  );

  static List<AssignmentModel> initialAssignments = [
    AssignmentModel(
      id: 'asg_1',
      title: 'Database ER Diagram',
      subject: 'Database Systems',
      description: 'Design a comprehensive ER diagram for an e-commerce healthcare platform including entities, attributes, and relationships.',
      dueDate: DateTime.now().add(const Duration(hours: 8)),
      priority: AssignmentPriority.high,
      isCompleted: false,
    ),
    AssignmentModel(
      id: 'asg_2',
      title: 'OS Scheduling Algorithms Report',
      subject: 'Operating Systems',
      description: 'Implement FCFS, SJF, and Round Robin scheduling algorithms in C/C++ and benchmark process turnaround times.',
      dueDate: DateTime.now().add(const Duration(days: 1, hours: 4)),
      priority: AssignmentPriority.high,
      isCompleted: false,
    ),
    AssignmentModel(
      id: 'asg_3',
      title: 'Software Engineering SRS Document',
      subject: 'Software Engineering',
      description: 'Draft IEEE format Software Requirements Specification for the Studora mobile app project.',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      priority: AssignmentPriority.medium,
      isCompleted: false,
    ),
    AssignmentModel(
      id: 'asg_4',
      title: 'TCP/IP Socket Programming',
      subject: 'Computer Networks',
      description: 'Create a multi-threaded chat server and client application using socket APIs.',
      dueDate: DateTime.now().add(const Duration(days: 5)),
      priority: AssignmentPriority.low,
      isCompleted: true,
    ),
    AssignmentModel(
      id: 'asg_5',
      title: 'Linear Algebra Problem Set 4',
      subject: 'Mathematics',
      description: 'Complete Matrix Transformation and Eigenvalue exercises from Chapter 5.',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      priority: AssignmentPriority.medium,
      isCompleted: false,
    ),
  ];

  static List<ExamModel> initialExams = [
    ExamModel(
      id: 'ex_1',
      subject: 'Database Systems',
      examDate: DateTime.now().add(const Duration(days: 12)),
      room: 'Hall B - Room 204',
      examType: 'Midterm Exam',
      notes: 'Covers Relational Algebra, SQL, and Normalization.',
    ),
    ExamModel(
      id: 'ex_2',
      subject: 'Operating Systems',
      examDate: DateTime.now().add(const Duration(days: 18)),
      room: 'Science Block - Room 101',
      examType: 'Midterm Exam',
      notes: 'Focus on Process Synchronization and Memory Management.',
    ),
    ExamModel(
      id: 'ex_3',
      subject: 'Software Engineering',
      examDate: DateTime.now().add(const Duration(days: 25)),
      room: 'Auditorium 3',
      examType: 'Quiz 2',
      notes: 'Agile methodologies and UML diagrams.',
    ),
  ];

  static List<NoteModel> initialNotes = [
    NoteModel(
      id: 'nt_1',
      title: 'Database Normalization (1NF to 5NF)',
      subject: 'Database Systems',
      content: '''
Database normalization is the process of structuring a relational database in accordance with a series of normal forms in order to reduce data redundancy and improve data integrity.

1. First Normal Form (1NF):
- Each column must contain atomic values.
- Each record must be unique.

2. Second Normal Form (2NF):
- Must be in 1NF.
- All non-key attributes must be fully functionally dependent on the primary key.

3. Third Normal Form (3NF):
- Must be in 2NF.
- No transitive dependencies (A -> B, B -> C).
      ''',
      lastEdited: DateTime.now().subtract(const Duration(hours: 3)),
      tags: ['SQL', 'Database', 'Exam Prep'],
      isFavorite: true,
    ),
    NoteModel(
      id: 'nt_2',
      title: 'Process vs Thread & Context Switching',
      subject: 'Operating Systems',
      content: '''
Process:
- An instance of a computer program being executed.
- Has its own isolated virtual address space.
- Context switching between processes is relatively slow.

Thread:
- Lightweight unit of execution within a process.
- Threads share memory and code space.
- Context switching between threads is much faster.
      ''',
      lastEdited: DateTime.now().subtract(const Duration(days: 1)),
      tags: ['OS', 'Concurrency', 'Threads'],
      isFavorite: false,
    ),
    NoteModel(
      id: 'nt_3',
      title: 'Agile vs Waterfall Methodology',
      subject: 'Software Engineering',
      content: '''
Waterfall:
- Sequential, linear lifecycle model.
- Requirements must be clear beforehand.
- Hard to incorporate changes late in development.

Agile:
- Iterative and incremental approach.
- Emphasizes customer collaboration and response to change.
- Sprints typically last 2 to 4 weeks.
      ''',
      lastEdited: DateTime.now().subtract(const Duration(days: 2)),
      tags: ['SDLC', 'Agile', 'Scrum'],
      isFavorite: true,
    ),
  ];

  static List<DeadlineModel> initialDeadlines = [
    DeadlineModel(
      id: 'dl_1',
      title: 'Database ER Diagram Submission',
      subject: 'Database Systems',
      dueDate: DateTime.now().add(const Duration(hours: 8)),
      priority: AssignmentPriority.high,
      category: 'Assignment',
    ),
    DeadlineModel(
      id: 'dl_2',
      title: 'Tuition Fee Payment Deadline',
      subject: 'Administration',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      priority: AssignmentPriority.high,
      category: 'Fee',
    ),
    DeadlineModel(
      id: 'dl_3',
      title: 'Course Drop/Add Registration',
      subject: 'Academic Office',
      dueDate: DateTime.now().add(const Duration(days: 5)),
      priority: AssignmentPriority.medium,
      category: 'Registration',
    ),
    DeadlineModel(
      id: 'dl_4',
      title: 'Software Engineering SRS Draft',
      subject: 'Software Engineering',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      priority: AssignmentPriority.low,
      category: 'Project',
    ),
  ];

  static List<NotificationModel> initialNotifications = [
    NotificationModel(
      id: 'not_1',
      title: 'Assignment Due Soon',
      message: 'Database ER Diagram assignment is due in 8 hours.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      category: NotificationCategory.assignments,
      isRead: false,
    ),
    NotificationModel(
      id: 'not_2',
      title: 'Attendance Warning',
      message: 'Your Computer Networks attendance is 81%. Keep it above 75%!',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      category: NotificationCategory.attendance,
      isRead: false,
    ),
    NotificationModel(
      id: 'not_3',
      title: 'Upcoming Midterm Exam',
      message: 'Database Systems Midterm Exam is scheduled in 12 days.',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      category: NotificationCategory.exams,
      isRead: true,
    ),
    NotificationModel(
      id: 'not_4',
      title: 'AI Assistant Tip',
      message: 'Studora AI generated a new practice quiz for Database Normalization.',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      category: NotificationCategory.ai,
      isRead: true,
    ),
  ];

  static List<AttendanceModel> initialAttendance = [
    AttendanceModel(id: 'att_1', subject: 'Database Systems', present: 22, absent: 2),
    AttendanceModel(id: 'att_2', subject: 'Operating Systems', present: 21, absent: 4),
    AttendanceModel(id: 'att_3', subject: 'Software Engineering', present: 22, absent: 3),
    AttendanceModel(id: 'att_4', subject: 'Computer Networks', present: 17, absent: 4),
  ];

  static List<GpaSubjectModel> initialGpaSubjects = [
    GpaSubjectModel(id: 'sub_1', name: 'Database Systems', creditHours: 3, grade: 'A'),
    GpaSubjectModel(id: 'sub_2', name: 'Operating Systems', creditHours: 4, grade: 'A-'),
    GpaSubjectModel(id: 'sub_3', name: 'Software Engineering', creditHours: 3, grade: 'B+'),
    GpaSubjectModel(id: 'sub_4', name: 'Computer Networks', creditHours: 3, grade: 'A'),
    GpaSubjectModel(id: 'sub_5', name: 'Linear Algebra', creditHours: 3, grade: 'B'),
  ];

  static List<CgpaSemesterModel> initialCgpaSemesters = [
    CgpaSemesterModel(id: 'sem_1', semesterName: 'Semester 1 (Fall 2024)', gpa: 3.50, creditHours: 16),
    CgpaSemesterModel(id: 'sem_2', semesterName: 'Semester 2 (Spring 2025)', gpa: 3.65, creditHours: 17),
    CgpaSemesterModel(id: 'sem_3', semesterName: 'Semester 3 (Fall 2025)', gpa: 3.42, creditHours: 15),
    CgpaSemesterModel(id: 'sem_4', semesterName: 'Semester 4 (Spring 2026)', gpa: 3.62, creditHours: 16),
  ];

  static List<AiChatMessage> initialAiMessages = [
    AiChatMessage(
      id: 'msg_1',
      text: "Hi Shaheer! I'm Studora AI 👋\nWhat would you like to study or revise today?",
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
  ];

  static List<StudySessionModel> initialStudySessions = [
    StudySessionModel(id: 'st_1', subject: 'Database Systems', durationMinutes: 50, date: DateTime.now()),
    StudySessionModel(id: 'st_2', subject: 'Operating Systems', durationMinutes: 45, date: DateTime.now()),
    StudySessionModel(id: 'st_3', subject: 'Software Engineering', durationMinutes: 60, date: DateTime.now().subtract(const Duration(days: 1))),
    StudySessionModel(id: 'st_4', subject: 'Computer Networks', durationMinutes: 30, date: DateTime.now().subtract(const Duration(days: 2))),
  ];
}
