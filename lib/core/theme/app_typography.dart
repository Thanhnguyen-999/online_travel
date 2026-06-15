import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Design tokens — typography. Font Be Vietnam Pro render dấu tiếng Việt tốt.
abstract final class AppTypography {
  static TextTheme textTheme(TextTheme base) {
    final theme = GoogleFonts.beVietnamProTextTheme(base);
    return theme.copyWith(
      headlineLarge: theme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      headlineMedium: theme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      titleLarge: theme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      titleMedium: theme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      titleSmall: theme.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      bodyLarge: theme.bodyLarge?.copyWith(color: AppColors.textPrimary),
      bodyMedium: theme.bodyMedium?.copyWith(color: AppColors.textPrimary),
      bodySmall: theme.bodySmall?.copyWith(color: AppColors.textSecondary),
      labelLarge: theme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}
