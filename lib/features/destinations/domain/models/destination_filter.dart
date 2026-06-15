import 'package:freezed_annotation/freezed_annotation.dart';

import 'season.dart';

part 'destination_filter.freezed.dart';

/// Tiêu chí tìm kiếm điểm đến (mùa / số khách / khoảng giá / từ khóa).
@freezed
abstract class DestinationFilter with _$DestinationFilter {
  const DestinationFilter._();

  const factory DestinationFilter({
    @Default('') String query,
    Season? season,
    int? guests,
    double? minPrice,
    double? maxPrice,
  }) = _DestinationFilter;

  bool get hasQuery => query.trim().isNotEmpty;

  /// Số bộ lọc đang bật (hiện badge trên nút lọc).
  int get activeCount =>
      (season != null ? 1 : 0) +
      (guests != null ? 1 : 0) +
      (minPrice != null || maxPrice != null ? 1 : 0);

  bool get isEmpty => !hasQuery && activeCount == 0;
}
