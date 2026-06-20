import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Chọn ngôn ngữ — trả về ngôn ngữ đã chọn qua pop.
class SelectLanguageScreen extends StatefulWidget {
  const SelectLanguageScreen({super.key, this.initial});

  final String? initial;

  @override
  State<SelectLanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<SelectLanguageScreen> {
  static const _languages = [
    ('🇺🇸', 'English / United States'),
    ('🇬🇧', 'English / United Kingdom'),
    ('🇫🇷', 'Français / France'),
    ('🇩🇪', 'Deutsch / Deutschland'),
    ('🇨🇳', 'Chinese / China'),
    ('🇪🇸', 'Spanish / Spain'),
  ];

  late String _selected =
      widget.initial ?? 'English / United States';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Select Language',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(_selected),
            child: Text(
              'Done',
              style: AppTypography.lato(
                  fontSize: 15, color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: AppSpacing.lg),
          for (final (flag, label) in _languages)
            InkWell(
              onTap: () => setState(() => _selected = label),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 14),
                child: Row(
                  children: [
                    Text(flag, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        label,
                        style: AppTypography.lato(
                          fontSize: 15,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    _Radio(on: _selected == label),
                  ],
                ),
              ),
            ),
          const Spacer(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: 200,
                child: FilledButton(
                  onPressed: () => context.pop(_selected),
                  child: const Text('Continue'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.on});
  final bool on;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: on ? AppColors.primary : Colors.transparent,
        border: Border.all(
          color: on ? AppColors.primary : AppColors.divider,
          width: 1.5,
        ),
      ),
      child: on
          ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
          : null,
    );
  }
}
