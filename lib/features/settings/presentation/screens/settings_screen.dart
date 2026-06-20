import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../auth/presentation/providers/auth_controller.dart';

/// Cài đặt — các nhóm + công tắc (state cục bộ) + đăng xuất.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _location = true;
  bool _dark = false;
  bool _push = true;
  bool _email = true;
  String _language = '🇺🇸';

  Future<void> _logout() async {
    await ref.read(authControllerProvider.notifier).logout();
    if (mounted) context.go(RoutePaths.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Settings',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          _section('General'),
          _nav('Account', onTap: () {}),
          _nav('Edit Profile', onTap: () => context.push(RoutePaths.profileSetup)),
          _toggle('Location', _location, (v) => setState(() => _location = v)),
          _toggle('Dark Mode', _dark, (v) => setState(() => _dark = v)),
          const SizedBox(height: AppSpacing.lg),
          _section('Notifications'),
          _toggle('Push Notifications', _push, (v) => setState(() => _push = v)),
          _toggle('Email Notifications', _email, (v) => setState(() => _email = v)),
          const SizedBox(height: AppSpacing.lg),
          _section('Supports'),
          _nav('Contact supports', onTap: () {}),
          _nav('Rate Us', onTap: () {}),
          _nav('Terms of Services', onTap: () {}),
          const SizedBox(height: AppSpacing.lg),
          _section('Other'),
          _row(
            'Language',
            trailing: Text(_language, style: const TextStyle(fontSize: 22)),
            onTap: () async {
              final r = await context.push<String>(RoutePaths.language);
              if (r != null) setState(() => _language = '🌐');
            },
          ),
          _row(
            'Currency',
            trailing: Text(
              'USD',
              style: AppTypography.lato(
                  fontSize: 15, color: AppColors.textSecondary),
            ),
            onTap: () {},
          ),
          const SizedBox(height: AppSpacing.md),
          InkWell(
            onTap: _logout,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Text(
                'Log Out',
                style: AppTypography.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Text(
          t,
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      );

  Widget _nav(String label, {required VoidCallback onTap}) => _row(
        label,
        trailing: const Icon(Icons.chevron_right_rounded,
            color: AppColors.textSecondary),
        onTap: onTap,
      );

  Widget _toggle(String label, bool value, ValueChanged<bool> onChanged) => _row(
        label,
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: AppColors.primary,
        ),
      );

  Widget _row(String label, {required Widget trailing, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTypography.lato(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
