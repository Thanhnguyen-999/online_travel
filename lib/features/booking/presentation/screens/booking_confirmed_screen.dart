import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../auth/presentation/providers/auth_controller.dart';

/// Đặt phòng thành công.
class BookingConfirmedScreen extends ConsumerWidget {
  const BookingConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = ref.watch(currentUserProvider)?.email ?? 'email của bạn';
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 96),
              Text(
                'Congratulations !',
                style: AppTypography.josefin(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Your Room has been successfully booked.',
                textAlign: TextAlign.center,
                style: AppTypography.lato(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 6),
                ),
                child: const Icon(Icons.check_rounded,
                    size: 80, color: AppColors.primary),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'A confirmation email has been sent to\n$email',
                textAlign: TextAlign.center,
                style: AppTypography.lato(
                  fontSize: 14,
                  height: 1.4,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              OutlinedButton(
                onPressed: () => context.go(RoutePaths.home),
                child: const Text('Back To Homepage'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
