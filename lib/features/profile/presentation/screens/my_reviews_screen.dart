import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../reviews/presentation/providers/review_providers.dart';
import '../../../reviews/presentation/widgets/review_tile.dart';

class MyReviewsScreen extends ConsumerWidget {
  const MyReviewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviews = ref.watch(myReviewsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.myReviews)),
      body: AppAsyncValueView(
        value: reviews,
        onRetry: () => ref.invalidate(myReviewsProvider),
        builder: (items) {
          if (items.isEmpty) {
            return EmptyState(
              icon: Icons.rate_review_outlined,
              message: AppStrings.myReviewsEmpty,
              action: FilledButton(
                onPressed: () => context.go(RoutePaths.home),
                child: const Text(AppStrings.homeAllDestinations),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (_, index) => InkWell(
              onTap: () => context
                  .push(RoutePaths.destination(items[index].destinationId)),
              child: ReviewTile(review: items[index]),
            ),
          );
        },
      ),
    );
  }
}
