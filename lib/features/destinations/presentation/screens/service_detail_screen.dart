import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../providers/destination_providers.dart';

class ServiceDetailScreen extends ConsumerWidget {
  const ServiceDetailScreen({
    super.key,
    required this.destinationId,
    required this.serviceId,
  });

  final String destinationId;
  final String serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final serviceAsync =
        ref.watch(travelServiceDetailProvider(destinationId, serviceId));

    return Scaffold(
      appBar: AppBar(
        title: Text(serviceAsync.value?.name ?? ''),
      ),
      body: AppAsyncValueView(
        value: serviceAsync,
        onRetry: () => ref
            .invalidate(travelServiceDetailProvider(destinationId, serviceId)),
        builder: (service) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            if (service.media.isNotEmpty)
              SizedBox(
                height: 180,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: service.media.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.md),
                  itemBuilder: (_, index) => AppNetworkImage(
                    url: service.media[index].url,
                    width: 260,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Chip(
                  avatar: Icon(service.type.icon,
                      size: 16, color: AppColors.primaryDark),
                  label: Text(service.type.labelVi),
                ),
                const Spacer(),
                RatingStars(rating: service.rating),
                const SizedBox(width: AppSpacing.xs),
                Text('${service.rating}'),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(service.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Text.rich(
              TextSpan(
                text: '${AppStrings.servicePrice}: ',
                style: Theme.of(context).textTheme.bodyMedium,
                children: [
                  TextSpan(
                    text: '${CurrencyFormatter.format(service.priceMin)} - '
                        '${CurrencyFormatter.format(service.priceMax)}'
                        '/${service.priceUnit}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _InfoRow(
              icon: Icons.place_outlined,
              label: AppStrings.serviceAddress,
              value: service.address,
            ),
            if (service.phone != null)
              _InfoRow(
                icon: Icons.phone_outlined,
                label: AppStrings.serviceContact,
                value: service.phone!,
              ),
            if (service.maxGuests != null)
              _InfoRow(
                icon: Icons.group_outlined,
                label: AppStrings.filterGuests,
                value: '≤${service.maxGuests} ${AppStrings.guestsUnit}',
              ),
            if (service.amenities.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.serviceAmenities,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final amenity in service.amenities)
                    Chip(
                      label: Text(amenity),
                      labelStyle: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            Text(
              service.description,
              style:
                  Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Text('$label: ', style: Theme.of(context).textTheme.titleSmall),
          Expanded(
            child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
