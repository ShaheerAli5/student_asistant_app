import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _assignmentReminders = true;
  bool _examReminders = true;
  bool _attendanceAlerts = true;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppScaffold(
      title: 'Settings',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Appearance Theme Mode Selector
            Text('APPEARANCE', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Column(
                children: [
                  RadioListTile<ThemeMode>(
                    title: const Text('Light Mode'),
                    value: ThemeMode.light,
                    groupValue: state.themeMode,
                    activeColor: AppColors.primary,
                    onChanged: (mode) => state.setThemeMode(mode!),
                  ),
                  const Divider(height: 1),
                  RadioListTile<ThemeMode>(
                    title: const Text('Dark Mode'),
                    value: ThemeMode.dark,
                    groupValue: state.themeMode,
                    activeColor: AppColors.primary,
                    onChanged: (mode) => state.setThemeMode(mode!),
                  ),
                  const Divider(height: 1),
                  RadioListTile<ThemeMode>(
                    title: const Text('System Default'),
                    value: ThemeMode.system,
                    groupValue: state.themeMode,
                    activeColor: AppColors.primary,
                    onChanged: (mode) => state.setThemeMode(mode!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Notifications Settings
            Text('NOTIFICATIONS', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Assignment Reminders'),
                    subtitle: const Text('Notify 24h & 2h before due time'),
                    value: _assignmentReminders,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _assignmentReminders = v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Exam Timetable Alerts'),
                    subtitle: const Text('Notify 3 days before exam date'),
                    value: _examReminders,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _examReminders = v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Attendance Warnings'),
                    subtitle: const Text('Alert when attendance drops below 75%'),
                    value: _attendanceAlerts,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _attendanceAlerts = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // General & Privacy
            Text('GENERAL & PRIVACY', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Language'),
                    trailing: const Text('English (US)'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
