import 'package:flutter/material.dart';
import '../../../services/app_state.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _uniController;
  late TextEditingController _degreeController;
  late TextEditingController _deptController;
  late TextEditingController _studentIdController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _uniController = TextEditingController();
    _degreeController = TextEditingController();
    _deptController = TextEditingController();
    _studentIdController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = AppStateScope.of(context).user;
    _nameController.text = user.name;
    _emailController.text = user.email;
    _uniController.text = user.university;
    _degreeController.text = user.degree;
    _deptController.text = user.department;
    _studentIdController.text = user.studentId;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _uniController.dispose();
    _degreeController.dispose();
    _deptController.dispose();
    _studentIdController.dispose();
    super.dispose();
  }

  void _onSave(AppState state) {
    if (_formKey.currentState?.validate() ?? false) {
      final updated = state.user.copyWith(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        university: _uniController.text.trim(),
        degree: _degreeController.text.trim(),
        department: _deptController.text.trim(),
        studentId: _studentIdController.text.trim(),
      );
      state.updateUserProfile(updated);
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppScaffold(
      title: 'Edit Profile',
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: AppColors.primary.withOpacity(0.15),
                      child: Text(
                        state.user.name.substring(0, 1),
                        style: AppTextStyles.display.copyWith(color: AppColors.primary),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: AppColors.primary,
                        child: const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              AppTextField(
                label: 'Full Name',
                controller: _nameController,
                validator: (v) => v == null || v.isEmpty ? 'Please enter name' : null,
              ),
              const SizedBox(height: AppSpacing.md),

              AppTextField(
                label: 'Email Address',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppSpacing.md),

              AppTextField(
                label: 'University / College',
                controller: _uniController,
              ),
              const SizedBox(height: AppSpacing.md),

              AppTextField(
                label: 'Degree',
                controller: _degreeController,
              ),
              const SizedBox(height: AppSpacing.md),

              AppTextField(
                label: 'Department',
                controller: _deptController,
              ),
              const SizedBox(height: AppSpacing.md),

              AppTextField(
                label: 'Student ID',
                controller: _studentIdController,
              ),
              const SizedBox(height: AppSpacing.xxl),

              AppButton(
                text: 'Save Changes',
                onPressed: () => _onSave(state),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
