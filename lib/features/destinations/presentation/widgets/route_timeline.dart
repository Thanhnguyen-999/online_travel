import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/models/route_step.dart';

/// Lộ trình di chuyển dạng timeline dọc.
class RouteTimeline extends StatelessWidget {
  const RouteTimeline({super.key, required this.steps});

  final List<RouteStep> steps;

  IconData _iconFor(String mode) => switch (mode) {
        'máy bay' => Icons.flight_takeoff_rounded,
        'tàu hỏa' => Icons.train_rounded,
        'tàu cao tốc' => Icons.directions_boat_rounded,
        'taxi' => Icons.local_taxi_rounded,
        'xe máy' => Icons.two_wheeler_rounded,
        'cáp treo' => Icons.airline_seat_recline_extra_rounded,
        _ => Icons.directions_bus_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final sorted = [...steps]..sort((a, b) => a.order.compareTo(b.order));
    return Column(
      children: [
        for (var i = 0; i < sorted.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _iconFor(sorted[i].mode),
                        size: 18,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    if (i < sorted.length - 1)
                      Expanded(
                        child: Container(
                          width: 2,
                          color: AppColors.divider,
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sorted[i].instruction,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          [
                            sorted[i].mode,
                            if (sorted[i].distanceKm != null)
                              '${sorted[i].distanceKm}km',
                            if (sorted[i].durationMin != null)
                              DateFormatter.duration(sorted[i].durationMin!),
                          ].join(' · '),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
