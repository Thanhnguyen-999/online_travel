import 'package:freezed_annotation/freezed_annotation.dart';

part 'route_step.freezed.dart';
part 'route_step.g.dart';

/// Một chặng trong lộ trình di chuyển tới điểm đến.
@freezed
abstract class RouteStep with _$RouteStep {
  const factory RouteStep({
    required int order,
    required String mode, // "xe khách", "máy bay", "tàu hỏa"...
    required String instruction,
    int? distanceKm,
    int? durationMin,
  }) = _RouteStep;

  factory RouteStep.fromJson(Map<String, dynamic> json) =>
      _$RouteStepFromJson(json);
}
