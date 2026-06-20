import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Design tokens — typography theo Figma TravelSafe.
/// Tiêu đề lớn: Josefin Sans (Bold). Body/UI: Lato.
abstract final class AppTypography {
  /// Font tiêu đề lớn — dùng trực tiếp cho headline onboarding, logo splash.
  static TextStyle josefin({
    double? fontSize,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.textPrimary,
    double? height,
  }) =>
      GoogleFonts.josefinSans(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );

  /// Font body/UI.
  static TextStyle lato({
    double? fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double? height,
  }) =>
      GoogleFonts.lato(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );

  static TextTheme textTheme(TextTheme base) {
    final body = GoogleFonts.latoTextTheme(base);

    TextStyle head(TextStyle? s, double size) => GoogleFonts.josefinSans(
          textStyle: s,
          fontSize: size,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          height: 1.05,
        );

    return body.copyWith(
      displayLarge: head(body.displayLarge, 38),
      displayMedium: head(body.displayMedium, 32),
      displaySmall: head(body.displaySmall, 28),
      headlineLarge: head(body.headlineLarge, 28),
      headlineMedium: head(body.headlineMedium, 24),
      headlineSmall: head(body.headlineSmall, 20),
      titleLarge: body.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      titleMedium: body.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      titleSmall: body.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      bodyLarge: body.bodyLarge?.copyWith(color: AppColors.textPrimary),
      bodyMedium: body.bodyMedium?.copyWith(color: AppColors.textPrimary),
      bodySmall: body.bodySmall?.copyWith(color: AppColors.textSecondary),
      labelLarge: body.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}
