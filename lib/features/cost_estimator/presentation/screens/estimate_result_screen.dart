import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';
import '../../domain/cost_calculator.dart';
import '../../domain/models/trip_plan.dart';
import '../providers/estimator_providers.dart';
import '../widgets/cost_breakdown_card.dart';

class EstimateResultScreen extends ConsumerWidget {
  const EstimateResultScreen({super.key, required this.plan});

  final TripPlan? plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripPlan = plan;
    if (tripPlan == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.estimatorResultTitle)),
        body: const Center(child: Text(AppStrings.errorGeneric)),
      );
    }

    final destinationAsync =
        ref.watch(destinationProvider(tripPlan.destinationId));
    final configAsync = ref.watch(pricingConfigProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.estimatorResultTitle)),
      body: AppAsyncValueView(
        value: destinationAsync,
        onRetry: () =>
            ref.invalidate(destinationProvider(tripPlan.destinationId)),
        builder: (destination) => AppAsyncValueView(
          value: configAsync,
          onRetry: () => ref.invalidate(pricingConfigProvider),
          builder: (config) {
            final estimate = CostCalculator.estimate(
              plan: tripPlan,
              destination: destination,
              rates: config.transportRates,
            );
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Card(
                  color: AppColors.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      children: [
                        Text(
                          destination.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${tripPlan.departureCity.labelVi} → '
                          '${destination.province} · '
                          '${tripPlan.transportMode.labelVi} · '
                          '${tripPlan.guests} ${AppStrings.guestsUnit} · '
                          '${tripPlan.days} ngày',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                CostBreakdownCard(estimate: estimate),
                const SizedBox(height: AppSpacing.md),
                Text(
                  AppStrings.estimatorNote,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.lg),
                OutlinedButton.icon(
                  onPressed: () => context
                      .push(RoutePaths.destination(tripPlan.destinationId)),
                  icon: const Icon(Icons.place_outlined),
                  label: const Text(AppStrings.estimatorViewDestination),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
