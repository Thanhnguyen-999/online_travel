import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../destinations/domain/models/destination.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';
import '../../domain/cost_calculator.dart';
import '../../domain/models/trip_plan.dart';
import '../providers/estimator_providers.dart';

/// Form lập lịch trình: điểm đến, nơi khởi hành, phương tiện, số khách, số ngày.
class EstimatorScreen extends ConsumerStatefulWidget {
  const EstimatorScreen({super.key, this.initialDestinationId});

  final String? initialDestinationId;

  @override
  ConsumerState<EstimatorScreen> createState() => _EstimatorScreenState();
}

class _EstimatorScreenState extends ConsumerState<EstimatorScreen> {
  String? _destinationId;
  DepartureCity _city = DepartureCity.hanoi;
  TransportMode _mode = TransportMode.bus;
  int _guests = 2;
  int _days = 3;

  @override
  void initState() {
    super.initState();
    _destinationId = widget.initialDestinationId;
  }

  @override
  void didUpdateWidget(covariant EstimatorScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Người dùng bấm "Ước tính chi phí" từ một điểm đến khác.
    if (widget.initialDestinationId != null &&
        widget.initialDestinationId != oldWidget.initialDestinationId) {
      setState(() => _destinationId = widget.initialDestinationId);
    }
  }

  void _calculate(List<Destination> destinations) {
    final destinationId = _destinationId;
    if (destinationId == null) return;
    context.push(
      RoutePaths.estimatorResult,
      extra: TripPlan(
        destinationId: destinationId,
        departureCity: _city,
        transportMode: _mode,
        guests: _guests,
        days: _days,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final destinationsAsync = ref.watch(destinationsProvider);
    final rates = ref.watch(pricingConfigProvider).value?.transportRates;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.estimatorTitle)),
      body: AppAsyncValueView(
        value: destinationsAsync,
        onRetry: () => ref.invalidate(destinationsProvider),
        builder: (destinations) {
          final selected = destinations
              .where((d) => d.id == _destinationId)
              .firstOrNull;
          final planeOk = selected == null || rates == null
              ? true
              : CostCalculator.planeAvailable(
                  destination: selected,
                  from: _city,
                  rates: rates,
                );
          if (!planeOk && _mode == TransportMode.plane) {
            _mode = TransportMode.bus;
          }

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Text(
                AppStrings.estimatorDestination,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue: selected?.id,
                hint: const Text(AppStrings.estimatorDestination),
                items: [
                  for (final destination in destinations)
                    DropdownMenuItem(
                      value: destination.id,
                      child: Text(
                        '${destination.name} (${destination.province})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (value) => setState(() => _destinationId = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.estimatorDeparture,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              SegmentedButton<DepartureCity>(
                segments: [
                  for (final city in DepartureCity.values)
                    ButtonSegment(value: city, label: Text(city.labelVi)),
                ],
                selected: {_city},
                onSelectionChanged: (selection) =>
                    setState(() => _city = selection.first),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.estimatorTransport,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final mode in TransportMode.values)
                    ChoiceChip(
                      label: Text(mode.labelVi),
                      selected: _mode == mode,
                      onSelected: mode == TransportMode.plane && !planeOk
                          ? null
                          : (_) => setState(() => _mode = mode),
                    ),
                ],
              ),
              if (!planeOk)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Text(
                    AppStrings.estimatorPlaneUnavailable,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.error),
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
              _Stepper(
                label: AppStrings.estimatorGuests,
                value: _guests,
                min: 1,
                max: 30,
                unit: AppStrings.guestsUnit,
                onChanged: (value) => setState(() => _guests = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              _Stepper(
                label: AppStrings.estimatorDays,
                value: _days,
                min: 1,
                max: 30,
                unit: 'ngày',
                onChanged: (value) => setState(() => _days = value),
              ),
              const SizedBox(height: AppSpacing.xl),
              FilledButton.icon(
                onPressed: _destinationId == null
                    ? null
                    : () => _calculate(destinations),
                icon: const Icon(Icons.calculate_outlined),
                label: const Text(AppStrings.estimatorCalculate),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppStrings.estimatorNote,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final String unit;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.titleSmall),
        ),
        IconButton.outlined(
          onPressed: value > min ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove_rounded),
        ),
        SizedBox(
          width: 90,
          child: Center(
            child: Text(
              '$value $unit',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ),
        IconButton.outlined(
          onPressed: value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}
