import 'package:freezed_annotation/freezed_annotation.dart';

import 'trip_plan.dart';

part 'cost_estimate.freezed.dart';

/// Một dòng chi phí kèm diễn giải công thức hiển thị cho người dùng.
@freezed
abstract class CostLineItem with _$CostLineItem {
  const factory CostLineItem({
    required String label,
    required int amount,
    required String note, // vd: "2 phòng × 600.000₫ × 2 đêm"
  }) = _CostLineItem;
}

@freezed
abstract class CostEstimate with _$CostEstimate {
  const factory CostEstimate({
    required TripPlan plan,
    required int transportCost,
    required int hotelCost,
    required int foodCost,
    required int entertainmentCost,
    required int total,
    required int perPerson,
    required List<CostLineItem> lines,
  }) = _CostEstimate;
}
