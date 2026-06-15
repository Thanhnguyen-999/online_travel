import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_plan.freezed.dart';

/// Thành phố khởi hành — .name khớp key trong Destination.distancesKm.
enum DepartureCity {
  hanoi('Hà Nội'),
  danang('Đà Nẵng'),
  hcm('TP. Hồ Chí Minh');

  const DepartureCity(this.labelVi);

  final String labelVi;
}

enum TransportMode {
  bus('Xe khách'),
  train('Tàu hỏa'),
  plane('Máy bay'),
  selfDrive('Tự lái');

  const TransportMode(this.labelVi);

  final String labelVi;
}

/// Lịch trình chuyến đi do người dùng nhập để ước tính chi phí.
@freezed
abstract class TripPlan with _$TripPlan {
  const TripPlan._();

  const factory TripPlan({
    required String destinationId,
    required DepartureCity departureCity,
    required TransportMode transportMode,
    required int guests,
    required int days,
    DateTime? startDate,
  }) = _TripPlan;

  /// Đi trong ngày → 0 đêm khách sạn.
  int get nights => days > 1 ? days - 1 : 0;
}
