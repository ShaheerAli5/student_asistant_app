import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_radius.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../app/routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final user = state.user;

    return AppScaffold(
      showBackButton: false,
      title: 'Profile & Account',
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Avatar & Name Header Card
            AppCard(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.primary.withOpacity(0.15),
                    child: Text(
                      user.name.substring(0, 1),
                      style: AppTextStyles.display.copyWith(color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(user.name, style: AppTextStyles.h1),
                  const SizedBox(height: 2),
                  Text('${user.department} • ${user.university}', style: AppTextStyles.bodySmall),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.12),
                      borderRadius: AppRadius.borderRound,
                    ),
                    child: Text(user.semester, style: AppTextStyles.caption.copyWith(color: AppColors.secondary)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Premium Upgrade Banner
            AppCard(
              backgroundColor: AppColors.primary,
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.premium),
              child: Row(
                children: [
                  const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 36),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Studora Premium', style: AppTextStyles.h2.copyWith(color: Colors.white)),
                        Text('Unlock Unlimited AI, Ad-free & Cloud Backup', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 11)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: Colors.white),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Profile Menu Groups
            _buildMenuGroup(
              context,
              title: 'Personal & Academic',
              items: [
                _MenuItem('Edit Profile', Icons.person_outline_rounded, () {
                  Navigator.of(context).pushNamed(AppRoutes.editProfile);
                }),
                _MenuItem('Academic Details', Icons.school_outlined, () {
                  Navigator.of(context).pushNamed(AppRoutes.academicProfile);
                }),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            _buildMenuGroup(
              context,
              title: 'App Settings & Preferences',
              items: [
                _MenuItem('Settings', Icons.settings_outlined, () {
                  Navigator.of(context).pushNamed(AppRoutes.settings);
                }),
                _MenuItem('Notifications', Icons.notifications_none_rounded, () {
                  Navigator.of(context).pushNamed(AppRoutes.notifications);
                }),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            _buildMenuGroup(
              context,
              title: 'Support & About',
              items: [
                _MenuItem('Help & Support', Icons.help_outline_rounded, () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Support email: support@studora.app')),
                  );
                }),
                _MenuItem('About Studora v1.0.0', Icons.info_outline_rounded, () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Studora',
                    applicationVersion: '1.0.0',
                    applicationLegalese: '© 2026 Studora Inc. All rights reserved.',
                  );
                }),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            // Logout Button
            ListTile(
              shape: RoundedRectangleBorder(borderRadius: AppRadius.borderLg),
              tileColor: AppColors.error.withOpacity(0.1),
              leading: const Icon(Icons.logout_rounded, color: AppColors.error),
              title: Text('Log Out', style: AppTextStyles.button.copyWith(color: AppColors.error)),
              onTap: () async {
                final confirm = await ConfirmDialog.show(
                  context,
                  title: 'Log Out',
                  message: 'Are you sure you want to log out of Studora?',
                  confirmLabel: 'Log Out',
                  isDanger: true,
                );
                if (confirm == true) {
                  Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.welcome, (route) => false);
                }
              },
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuGroup(BuildContext context, {required String title, required List<_MenuItem> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: AppSpacing.xs),
          child: Text(title, style: AppTextStyles.label),
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: List.generate(items.length, (idx) {
              final item = items[idx];
              return Column(
                children: [
                  ListTile(
                    leading: Icon(item.icon, size: 22, color: Theme.of(context).textTheme.bodyLarge?.color),
                    title: Text(item.title, style: AppTextStyles.bodyLarge),
                    trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                    onTap: item.onTap,
                  ),
                  if (idx < items.length - 1) const Divider(height: 1),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  _MenuItem(this.title, this.icon, this.onTap);
}
