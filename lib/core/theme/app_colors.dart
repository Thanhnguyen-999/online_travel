import 'package:flutter/material.dart';

/// Design tokens — màu sắc. Bộ màu lấy từ Figma "TravelSafe".
abstract final class AppColors {
  // Brand — xanh dương TravelSafe
  static const primary = Color(0xFF005BBF); // blue chủ đạo (nút, nhấn)
  static const primaryDark = Color(0xFF1161AA);
  static const primaryLight = Color(0xFFE4EEF9); // nền nhạt cho chip/indicator

  // Accent — dải ruy băng cam→vàng (highlight tiêu đề, sao)
  static const accent = Color(0xFFE29132); // cam
  static const bannerStart = Color(0xFFE29132); // gradient banner: cam
  static const bannerEnd = Color(0xFFFCD240); // gradient banner: vàng

  // Nền & bề mặt
  static const background = Color(0xFFFFFFFF);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceVariant = Color(0xFFF3F3F3); // nền ô tìm kiếm / pill

  // Chữ
  static const textPrimary = Color(0xFF151111);
  static const textSecondary = Color(0xFF898888);
  static const textOnPrimary = Color(0xFFFFFFFF);

  // Trạng thái
  static const success = Color(0xFF16A34A);
  static const error = Color(0xFFDB4446);
  static const live = Color(0xFFDB4446);
  static const star = Color(0xFFFCD240);
  static const coin = Color(0xFFE29132);

  static const divider = Color(0xFFDADADA);
  static const shimmer = Color(0xFFE5E5E5);
  static const scrim = Color(0x99000000);
}
