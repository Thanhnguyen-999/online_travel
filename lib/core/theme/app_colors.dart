import 'package:flutter/material.dart';

/// Design tokens — màu sắc. Khi có design từ Stitch chỉ cần thay giá trị ở đây.
abstract final class AppColors {
  // Brand
  static const primary = Color(0xFF0F766E); // teal — biển & rừng
  static const primaryDark = Color(0xFF115E59);
  static const primaryLight = Color(0xFFCCFBF1);
  static const accent = Color(0xFFF59E0B); // amber — nắng vàng

  // Nền & bề mặt
  static const background = Color(0xFFF8FAFC);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFF1F5F9);

  // Chữ
  static const textPrimary = Color(0xFF0F172A);
  static const textSecondary = Color(0xFF64748B);
  static const textOnPrimary = Color(0xFFFFFFFF);

  // Trạng thái
  static const success = Color(0xFF16A34A);
  static const error = Color(0xFFDC2626);
  static const live = Color(0xFFEF4444);
  static const star = Color(0xFFFACC15);
  static const coin = Color(0xFFF59E0B);

  static const divider = Color(0xFFE2E8F0);
  static const shimmer = Color(0xFFE2E8F0);
  static const scrim = Color(0x99000000);
}
