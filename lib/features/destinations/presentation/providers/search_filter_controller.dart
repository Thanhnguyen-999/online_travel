import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/destination_filter.dart';
import '../../domain/models/season.dart';

part 'search_filter_controller.g.dart';

/// Giữ tiêu chí tìm kiếm hiện tại của màn hình Search.
@riverpod
class SearchFilter extends _$SearchFilter {
  @override
  DestinationFilter build() => const DestinationFilter();

  void setQuery(String query) => state = state.copyWith(query: query);

  void applyFilters({
    Season? season,
    int? guests,
    double? minPrice,
    double? maxPrice,
  }) {
    state = state.copyWith(
      season: season,
      guests: guests,
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
  }

  void resetFilters() => state = DestinationFilter(query: state.query);
}
