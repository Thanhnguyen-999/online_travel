import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Ô nhập gọn, viền bo tròn — dùng cho form thẻ thanh toán.
class AuthFieldLite extends StatelessWidget {
  const AuthFieldLite({
    super.key,
    required this.hint,
    this.obscure = false,
    this.keyboardType,
    this.controller,
  });

  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide(color: c, width: w),
        );
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: AppTypography.lato(fontSize: 15, color: AppColors.textPrimary),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: AppColors.surface,
        hintText: hint,
        hintStyle: AppTypography.lato(fontSize: 15, color: AppColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 14,
        ),
        border: border(AppColors.primary),
        enabledBorder: border(AppColors.primary),
        focusedBorder: border(AppColors.primary, 1.5),
      ),
    );
  }
}
