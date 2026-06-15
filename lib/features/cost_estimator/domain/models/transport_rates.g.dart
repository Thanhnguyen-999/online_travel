// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transport_rates.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ModeRate _$ModeRateFromJson(Map<String, dynamic> json) => _ModeRate(
  perPersonPerKm: (json['perPersonPerKm'] as num?)?.toInt(),
  basePerPerson: (json['basePerPerson'] as num?)?.toInt(),
  perVehicleKm: (json['perVehicleKm'] as num?)?.toInt(),
  vehicleCapacity: (json['vehicleCapacity'] as num?)?.toInt(),
  minDistanceKm: (json['minDistanceKm'] as num?)?.toInt(),
);

Map<String, dynamic> _$ModeRateToJson(_ModeRate instance) => <String, dynamic>{
  'perPersonPerKm': instance.perPersonPerKm,
  'basePerPerson': instance.basePerPerson,
  'perVehicleKm': instance.perVehicleKm,
  'vehicleCapacity': instance.vehicleCapacity,
  'minDistanceKm': instance.minDistanceKm,
};

_TransportRates _$TransportRatesFromJson(Map<String, dynamic> json) =>
    _TransportRates(
      bus: ModeRate.fromJson(json['bus'] as Map<String, dynamic>),
      train: ModeRate.fromJson(json['train'] as Map<String, dynamic>),
      plane: ModeRate.fromJson(json['plane'] as Map<String, dynamic>),
      selfDrive: ModeRate.fromJson(json['selfDrive'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransportRatesToJson(_TransportRates instance) =>
    <String, dynamic>{
      'bus': instance.bus,
      'train': instance.train,
      'plane': instance.plane,
      'selfDrive': instance.selfDrive,
    };

_PricingConfig _$PricingConfigFromJson(Map<String, dynamic> json) =>
    _PricingConfig(
      coinsPerReview: (json['coinsPerReview'] as num).toInt(),
      signupBonus: (json['signupBonus'] as num).toInt(),
      transportRates: TransportRates.fromJson(
        json['transportRates'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PricingConfigToJson(_PricingConfig instance) =>
    <String, dynamic>{
      'coinsPerReview': instance.coinsPerReview,
      'signupBonus': instance.signupBonus,
      'transportRates': instance.transportRates,
    };
