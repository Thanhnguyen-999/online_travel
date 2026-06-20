import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Thiết lập ảnh đại diện — sau xác minh email. Save/Skip → thiết lập hồ sơ.
class ProfilePictureScreen extends StatefulWidget {
  const ProfilePictureScreen({super.key});

  @override
  State<ProfilePictureScreen> createState() => _ProfilePictureScreenState();
}

class _ProfilePictureScreenState extends State<ProfilePictureScreen> {
  bool _picked = false;

  void _next() => context.push(RoutePaths.profileSetup);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Add Profile Picture',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _next,
            child: Text(
              'Skip',
              style: AppTypography.lato(
                fontSize: 15,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.lg),
              Center(
                child: CircleAvatar(
                  radius: 75,
                  backgroundColor: AppColors.surfaceVariant,
                  child: Icon(
                    _picked ? Icons.check_rounded : Icons.person_rounded,
                    size: 80,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              OutlinedButton(
                onPressed: () {
                  setState(() => _picked = true);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Đã chọn ảnh đại diện (demo).')),
                  );
                },
                child: const Text('Select Profile Picture'),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Your Photo Should :',
                style: AppTypography.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              for (final t in const [
                'Show your face clearly',
                'Be a close-up face',
                'Be clear and sharp',
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    children: [
                      const Icon(Icons.circle, size: 6, color: AppColors.textPrimary),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        t,
                        style: AppTypography.lato(
                          fontSize: 14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              const Spacer(),
              Center(
                child: SizedBox(
                  width: 160,
                  child: FilledButton(
                    onPressed: _next,
                    child: const Text('Save'),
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
