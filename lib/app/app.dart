import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'theme/app_theme.dart';
import 'routes.dart';

class StudoraApp extends StatelessWidget {
  final AppState appState;

  const StudoraApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: appState,
      child: AnimatedBuilder(
        animation: appState,
        builder: (context, child) {
          return MaterialApp(
            title: 'Studora',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: appState.themeMode,
            initialRoute: AppRoutes.onboarding,
            routes: AppRoutes.routes,
          );
        },
      ),
    );
  }
}
