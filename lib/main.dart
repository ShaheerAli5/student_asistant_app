import 'package:flutter/material.dart';
import 'app/app.dart';
import 'services/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  runApp(StudoraApp(appState: appState));
}
