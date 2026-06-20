import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../widgets/auth_widgets.dart';

/// Thiết lập hồ sơ — bước cuối luồng đăng ký. Continue → trang chủ.
class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _username = TextEditingController();
  final _bio = TextEditingController();
  final _location = TextEditingController();
  final _jobTitle = TextEditingController();
  DateTime? _birthday;
  String? _gender;

  @override
  void dispose() {
    _username.dispose();
    _bio.dispose();
    _location.dispose();
    _jobTitle.dispose();
    super.dispose();
  }

  Future<void> _pickBirthday() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthday ?? DateTime(2000),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _birthday = picked);
  }

  Future<void> _pickGender() async {
    final result = await context.push<String>(RoutePaths.genderSelection);
    if (result != null) setState(() => _gender = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: AppTypography.josefin(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Setup your profile in the best way you would like to be addressed.',
                style: AppTypography.lato(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AuthField(
                label: 'Username',
                controller: _username,
                hint: 'ShellyDesign',
              ),
              const SizedBox(height: AppSpacing.lg),
              AuthField(
                label: 'Bio',
                controller: _bio,
                hint: 'I am passionate about empathetic UX...',
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.lg),
              AuthField(
                label: 'Location',
                controller: _location,
                hint: 'Lagos, Nigeria',
              ),
              const SizedBox(height: AppSpacing.lg),
              _PickerField(
                label: 'Birthday',
                value: _birthday == null
                    ? null
                    : DateFormat('MM/dd/yyyy').format(_birthday!),
                hint: 'mm/dd/yyyy',
                onTap: _pickBirthday,
              ),
              const SizedBox(height: AppSpacing.lg),
              _PickerField(
                label: 'Gender',
                value: _gender,
                hint: 'Select gender',
                onTap: _pickGender,
              ),
              const SizedBox(height: AppSpacing.lg),
              AuthField(
                label: 'Job Title',
                controller: _jobTitle,
                hint: 'Product Designer',
              ),
              const SizedBox(height: AppSpacing.xl),
              Center(
                child: SizedBox(
                  width: 180,
                  child: FilledButton(
                    onPressed: () => context.go(RoutePaths.home),
                    child: const Text('Continue'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ô bấm-để-chọn (Birthday/Gender) trông như AuthField nhưng read-only.
class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.hint,
    required this.onTap,
    this.value,
  });

  final String label;
  final String hint;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value ?? hint,
                    style: AppTypography.lato(
                      fontSize: 15,
                      color: value == null
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded,
                    size: 20, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
