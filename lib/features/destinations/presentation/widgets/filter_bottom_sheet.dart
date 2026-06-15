import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/models/destination_filter.dart';
import '../../domain/models/season.dart';
import '../providers/search_filter_controller.dart';

/// Bottom sheet bộ lọc: mùa / số khách / khoảng giá.
class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => const FilterBottomSheet(),
      );

  @override
  ConsumerState<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  late Season? _season;
  late int _guests; // 0 = bất kỳ
  late RangeValues _price;

  @override
  void initState() {
    super.initState();
    final DestinationFilter filter = ref.read(searchFilterProvider);
    _season = filter.season;
    _guests = filter.guests ?? 0;
    _price = RangeValues(
      filter.minPrice ?? AppConstants.priceFilterMin,
      filter.maxPrice ?? AppConstants.priceFilterMax,
    );
  }

  void _apply() {
    ref.read(searchFilterProvider.notifier).applyFilters(
          season: _season,
          guests: _guests == 0 ? null : _guests,
          minPrice: _price.start <= AppConstants.priceFilterMin
              ? null
              : _price.start,
          maxPrice:
              _price.end >= AppConstants.priceFilterMax ? null : _price.end,
        );
    Navigator.of(context).pop();
  }

  void _reset() {
    ref.read(searchFilterProvider.notifier).resetFilters();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              AppStrings.filterTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            AppStrings.filterSeason,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            children: Season.values.map((season) {
              final selected = _season == season;
              return ChoiceChip(
                label: Text('${season.emoji} ${season.labelVi}'),
                selected: selected,
                onSelected: (_) =>
                    setState(() => _season = selected ? null : season),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            AppStrings.filterGuests,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              IconButton.outlined(
                onPressed: _guests > 0
                    ? () => setState(() => _guests -= 1)
                    : null,
                icon: const Icon(Icons.remove_rounded),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    _guests == 0
                        ? 'Bất kỳ'
                        : '$_guests ${AppStrings.guestsUnit}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              IconButton.outlined(
                onPressed: _guests < 30
                    ? () => setState(() => _guests += 1)
                    : null,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            AppStrings.filterPrice,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          RangeSlider(
            values: _price,
            min: AppConstants.priceFilterMin,
            max: AppConstants.priceFilterMax,
            divisions: 30,
            labels: RangeLabels(
              CurrencyFormatter.compact(_price.start),
              CurrencyFormatter.compact(_price.end),
            ),
            onChanged: (values) => setState(() => _price = values),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(CurrencyFormatter.compact(_price.start)),
              Text(CurrencyFormatter.compact(_price.end)),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _reset,
                  child: const Text(AppStrings.filterReset),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: FilledButton(
                  onPressed: _apply,
                  child: const Text(AppStrings.filterApply),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
