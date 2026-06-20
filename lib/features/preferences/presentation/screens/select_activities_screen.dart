import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Chọn hoạt động yêu thích — trả về danh sách đã chọn qua pop.
class SelectActivitiesScreen extends StatefulWidget {
  const SelectActivitiesScreen({super.key});

  @override
  State<SelectActivitiesScreen> createState() => _SelectActivitiesScreenState();
}

class _SelectActivitiesScreenState extends State<SelectActivitiesScreen> {
  static const _activities = [
    ('🎾', 'Tennis'),
    ('🎸', 'Music'),
    ('🍔', 'Fast food'),
    ('⛺', 'Outdoor avtivities'),
    ('🚲', 'Bicycle'),
    ('🏀', 'Basketball'),
    ('🎮', 'Video game'),
    ('🎿', 'Skis'),
    ('🍣', 'Sushi'),
    ('🍺', 'Beer'),
    ('🍷', 'Wine'),
    ('🎳', 'Bowling'),
    ('🌃', 'Nightlife'),
    ('⚽', 'Soccer'),
  ];

  final _selected = <String>{
    'Music',
    'Fast food',
    'Outdoor avtivities',
    'Bicycle',
    'Basketball',
    'Video game',
    'Skis',
    'Nightlife',
    'Soccer',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Select Activities',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(_selected.toList()),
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
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _activities.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final (emoji, label) = _activities[i];
                final on = _selected.contains(label);
                return InkWell(
                  onTap: () => setState(() =>
                      on ? _selected.remove(label) : _selected.add(label)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      children: [
                        Text(emoji, style: const TextStyle(fontSize: 22)),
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
                        _Check(on: on),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, AppSpacing.md),
              child: SizedBox(
                width: 200,
                child: FilledButton(
                  onPressed: () => context.pop(_selected.toList()),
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

class _Check extends StatelessWidget {
  const _Check({required this.on});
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
