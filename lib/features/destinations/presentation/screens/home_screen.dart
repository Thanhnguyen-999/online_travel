import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/models/season.dart';
import '../providers/destination_providers.dart';
import '../providers/search_filter_controller.dart';
import '../widgets/destination_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(destinationsProvider);
            ref.invalidate(featuredDestinationsProvider);
            await ref.read(destinationsProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.homeGreeting,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      AppStrings.homeSubtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _SearchBarButton(
                      onTap: () => context.go(RoutePaths.search),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              SectionHeader(title: AppStrings.homeFeatured),
              const SizedBox(height: AppSpacing.sm),
              const _FeaturedCarousel(),
              const SizedBox(height: AppSpacing.xl),
              SectionHeader(title: AppStrings.homeBySeason),
              const SizedBox(height: AppSpacing.sm),
              const _SeasonChips(),
              const SizedBox(height: AppSpacing.xl),
              SectionHeader(
                title: AppStrings.homeAllDestinations,
                onSeeAll: () => context.go(RoutePaths.search),
              ),
              const SizedBox(height: AppSpacing.sm),
              const _AllDestinations(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchBarButton extends StatelessWidget {
  const _SearchBarButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: const Row(
          children: [
            Icon(Icons.search_rounded, color: AppColors.textSecondary),
            SizedBox(width: AppSpacing.sm),
            Text(
              AppStrings.searchHint,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedCarousel extends ConsumerWidget {
  const _FeaturedCarousel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featured = ref.watch(featuredDestinationsProvider);
    return SizedBox(
      height: 268,
      child: AppAsyncValueView(
        value: featured,
        onRetry: () => ref.invalidate(featuredDestinationsProvider),
        builder: (destinations) => ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          scrollDirection: Axis.horizontal,
          itemCount: destinations.length,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
          itemBuilder: (_, index) =>
              DestinationCard(destination: destinations[index], large: true),
        ),
      ),
    );
  }
}

class _SeasonChips extends ConsumerWidget {
  const _SeasonChips();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        scrollDirection: Axis.horizontal,
        itemCount: Season.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (_, index) {
          final season = Season.values[index];
          return ActionChip(
            label: Text('${season.emoji} ${season.labelVi}'),
            onPressed: () {
              ref
                  .read(searchFilterProvider.notifier)
                  .applyFilters(season: season);
              context.go(RoutePaths.search);
            },
          );
        },
      ),
    );
  }
}

class _AllDestinations extends ConsumerWidget {
  const _AllDestinations();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final destinations = ref.watch(destinationsProvider);
    return AppAsyncValueView(
      value: destinations,
      onRetry: () => ref.invalidate(destinationsProvider),
      builder: (items) => Column(
        children: [
          for (final destination in items)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: DestinationCard(destination: destination),
            ),
        ],
      ),
    );
  }
}
