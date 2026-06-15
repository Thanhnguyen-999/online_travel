import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../media/presentation/widgets/media_grid.dart';
import '../../../reviews/presentation/widgets/destination_reviews_view.dart';
import '../../domain/models/destination.dart';
import '../providers/destination_providers.dart';
import '../widgets/overview_tab.dart';
import '../widgets/services_tab.dart';

class DestinationDetailScreen extends ConsumerWidget {
  const DestinationDetailScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final destinationAsync = ref.watch(destinationProvider(destinationId));

    return Scaffold(
      body: AppAsyncValueView(
        value: destinationAsync,
        onRetry: () => ref.invalidate(destinationProvider(destinationId)),
        builder: (destination) => _DetailBody(destination: destination),
      ),
      bottomNavigationBar: destinationAsync.value == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: FilledButton.icon(
                  onPressed: () => context.go(
                    '${RoutePaths.estimator}?dest=$destinationId',
                  ),
                  icon: const Icon(Icons.calculate_outlined),
                  label: const Text(AppStrings.estimateCostCta),
                ),
              ),
            ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const CircleAvatar(
                backgroundColor: Colors.black38,
                child: Icon(Icons.arrow_back_rounded, color: Colors.white),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(
                horizontal: 56,
                vertical: AppSpacing.md,
              ),
              centerTitle: true,
              title: Text(
                destination.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    destination.coverImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Container(color: AppColors.surfaceVariant),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            bottom: const TabBar(
              tabs: [
                Tab(text: AppStrings.tabOverview),
                Tab(text: AppStrings.tabServices),
                Tab(text: AppStrings.tabMedia),
                Tab(text: AppStrings.tabReviews),
              ],
            ),
          ),
        ],
        body: TabBarView(
          children: [
            OverviewTab(destination: destination),
            ServicesTab(destinationId: destination.id),
            MediaGrid(
              destinationId: destination.id,
              media: destination.media,
            ),
            DestinationReviewsView(destinationId: destination.id),
          ],
        ),
      ),
    );
  }
}
