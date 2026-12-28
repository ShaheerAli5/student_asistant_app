# Studora — Student Assistant Prototype

A Flutter student-productivity prototype bringing academic planning and study tools into a single feature-based application.

## Features

- Assignments, exams, deadlines and attendance tracking interfaces
- Notes, academic profile and study planner
- GPA and CGPA calculator screens
- Study timer and progress dashboard
- AI chat, summary, flashcard and MCQ interfaces

## Technology stack

Flutter · Dart · Custom AppState and inherited application state

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `^3.12.2`).
- A supported device/emulator and the required platform development tools.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/student_asistant_app.git
cd student_asistant_app
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/features/`](lib/features/)
- [`lib/models/`](lib/models/)
- [`lib/services/app_state.dart`](lib/services/app_state.dart)
- [`lib/mock_data/mock_data.dart`](lib/mock_data/mock_data.dart)

## Project status

The app contains mock data and local application state. AI and authentication interfaces should be treated as prototype flows, not verified live AI or account services.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
