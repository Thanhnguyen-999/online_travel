import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Header logo TravelSafe + nút back — dùng chung cho các màn auth.
class AuthLogoHeader extends StatelessWidget {
  const AuthLogoHeader({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 40,
          child: Row(
            children: [
              if (onBack != null)
                IconButton(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'TravelSafe',
              style: AppTypography.josefin(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 4),
            Image.asset('assets/images/splash/logo.png', width: 30, height: 30),
          ],
        ),
      ],
    );
  }
}

/// Ô nhập có nhãn ở trên, viền bo tròn theo style Figma TravelSafe.
class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.icon,
    this.obscure = false,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
    this.onToggleObscure,
    this.textCapitalization = TextCapitalization.none,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final IconData? icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final int maxLines;
  final String? Function(String?)? validator;
  final VoidCallback? onToggleObscure;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: c, width: w),
        );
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
        TextFormField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          maxLines: obscure ? 1 : maxLines,
          textCapitalization: textCapitalization,
          validator: validator,
          style: AppTypography.lato(fontSize: 15, color: AppColors.textPrimary),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surface,
            hintText: hint,
            hintStyle:
                AppTypography.lato(fontSize: 15, color: AppColors.textSecondary),
            prefixIcon: icon == null
                ? null
                : Icon(icon, size: 20, color: AppColors.textSecondary),
            suffixIcon: onToggleObscure == null
                ? null
                : IconButton(
                    onPressed: onToggleObscure,
                    icon: Icon(
                      obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                  ),
            border: border(AppColors.divider),
            enabledBorder: border(AppColors.divider),
            focusedBorder: border(AppColors.primary, 1.4),
            errorBorder: border(AppColors.error),
            focusedErrorBorder: border(AppColors.error, 1.4),
          ),
        ),
      ],
    );
  }
}

/// Hàng "or continue with" + nút Google / Facebook (chỉ giao diện).
class SocialRow extends StatelessWidget {
  const SocialRow({super.key, required this.caption});

  final String caption;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          caption,
          style: AppTypography.lato(fontSize: 14, color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _circle(
              child: Text(
                'G',
                style: AppTypography.lato(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF4285F4),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            _circle(
              child: const Icon(Icons.facebook, size: 26, color: Color(0xFF1877F2)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _circle({required Widget child}) => Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: child,
      );
}
