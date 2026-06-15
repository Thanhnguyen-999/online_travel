import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../domain/models/travel_service.dart';
import '../providers/destination_providers.dart';
import 'service_card.dart';

class ServicesTab extends ConsumerWidget {
  const ServicesTab({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final services = ref.watch(destinationServicesProvider(destinationId));

    return AppAsyncValueView(
      value: services,
      onRetry: () =>
          ref.invalidate(destinationServicesProvider(destinationId)),
      builder: (items) {
        if (items.isEmpty) {
          return const EmptyState(
            icon: Icons.room_service_outlined,
            message: AppStrings.servicesEmpty,
          );
        }
        final groups = <ServiceType, List<TravelService>>{};
        for (final service in items) {
          groups.putIfAbsent(service.type, () => []).add(service);
        }
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            for (final type in ServiceType.values)
              if (groups.containsKey(type)) ...[
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.sm,
                    bottom: AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      Icon(type.icon, size: 20),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        type.labelVi,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                for (final service in groups[type]!)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: ServiceCard(service: service),
                  ),
              ],
            const SizedBox(height: AppSpacing.xl),
          ],
        );
      },
    );
  }
}
