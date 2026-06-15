import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/models/destination.dart';
import 'route_timeline.dart';

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key, required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          children: [
            _InfoChip(
              icon: Icons.group_outlined,
              label:
                  '${AppStrings.overviewMaxGuests}: ${destination.maxGuests}',
            ),
            const SizedBox(width: AppSpacing.sm),
            _InfoChip(
              icon: Icons.payments_outlined,
              label: CurrencyFormatter.compact(
                    destination.avgPricePerPersonPerDay,
                  ) +
                  AppStrings.perPersonPerDay,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.overviewSeasons,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final season in destination.suitableSeasons)
              Chip(label: Text('${season.emoji} ${season.labelVi}')),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.overviewIntro,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          destination.description,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(height: 1.6),
        ),
        if (destination.tags.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final tag in destination.tags)
                Text(
                  '#$tag',
                  style: const TextStyle(color: AppColors.primary),
                ),
            ],
          ),
        ],
        if (destination.route.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Text(
            AppStrings.overviewRoute,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          RouteTimeline(steps: destination.route),
        ],
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: AppSpacing.xs),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
