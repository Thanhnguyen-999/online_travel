import 'package:freezed_annotation/freezed_annotation.dart';

part 'transport_rates.freezed.dart';
part 'transport_rates.g.dart';

/// Đơn giá một phương tiện (từ config.json — admin API cấp sau này).
@freezed
abstract class ModeRate with _$ModeRate {
  const factory ModeRate({
    int? perPersonPerKm, // bus, train
    int? basePerPerson, // plane (giá vé khứ hồi /2)
    int? perVehicleKm, // selfDrive
    int? vehicleCapacity, // selfDrive
    int? minDistanceKm, // plane
  }) = _ModeRate;

  factory ModeRate.fromJson(Map<String, dynamic> json) =>
      _$ModeRateFromJson(json);
}

@freezed
abstract class TransportRates with _$TransportRates {
  const factory TransportRates({
    required ModeRate bus,
    required ModeRate train,
    required ModeRate plane,
    required ModeRate selfDrive,
  }) = _TransportRates;

  factory TransportRates.fromJson(Map<String, dynamic> json) =>
      _$TransportRatesFromJson(json);
}

/// Cấu hình giá + xu do admin quản trị.
@freezed
abstract class PricingConfig with _$PricingConfig {
  const factory PricingConfig({
    required int coinsPerReview,
    required int signupBonus,
    required TransportRates transportRates,
  }) = _PricingConfig;

  factory PricingConfig.fromJson(Map<String, dynamic> json) =>
      _$PricingConfigFromJson(json);
}
