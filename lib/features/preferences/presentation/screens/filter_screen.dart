import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';

/// Bộ lọc — khoảng giá + chọn ngôn ngữ/hoạt động (state cục bộ).
class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  RangeValues _price = const RangeValues(500000, 1000000);
  String? _languages;
  String? _activities;
  String? _language;

  void _clear() => setState(() {
        _price = const RangeValues(500000, 1000000);
        _languages = null;
        _activities = null;
        _language = null;
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'Filters',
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: const Icon(Icons.close_rounded,
                    color: AppColors.textPrimary),
              ),
              GestureDetector(
                onTap: _clear,
                child: Text(
                  'Clear All Filter',
                  style: AppTypography.lato(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Price range',
                style: AppTypography.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '${CurrencyFormatter.compact(_price.start)} - ${CurrencyFormatter.compact(_price.end)}',
                style: AppTypography.lato(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          RangeSlider(
            values: _price,
            min: 0,
            max: 2000000,
            divisions: 40,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.divider,
            onChanged: (v) => setState(() => _price = v),
          ),
          const SizedBox(height: AppSpacing.lg),
          _DropField(
            label: 'Languages',
            value: _languages,
            hint: 'Select languages',
            onTap: () async {
              final r = await context.push<String>(RoutePaths.language);
              if (r != null) setState(() => _languages = r);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          _DropField(
            label: 'Activities',
            value: _activities,
            hint: 'Select activities',
            onTap: () async {
              final r = await context.push<List<String>>(RoutePaths.activities);
              if (r != null) {
                setState(() => _activities = '${r.length} đã chọn');
              }
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          _DropField(
            label: 'Language',
            value: _language,
            hint: 'Select language',
            onTap: () async {
              final r = await context.push<String>(RoutePaths.language);
              if (r != null) setState(() => _language = r);
            },
          ),
          const SizedBox(height: AppSpacing.xxl),
          Center(
            child: SizedBox(
              width: 200,
              child: FilledButton(
                onPressed: () => context.pop(),
                child: const Text('Save'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DropField extends StatelessWidget {
  const _DropField({
    required this.label,
    required this.hint,
    required this.onTap,
    this.value,
  });

  final String label;
  final String hint;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.lato(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value ?? hint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.lato(
                      fontSize: 15,
                      color: value == null
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
