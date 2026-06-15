// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RouteStep _$RouteStepFromJson(Map<String, dynamic> json) => _RouteStep(
  order: (json['order'] as num).toInt(),
  mode: json['mode'] as String,
  instruction: json['instruction'] as String,
  distanceKm: (json['distanceKm'] as num?)?.toInt(),
  durationMin: (json['durationMin'] as num?)?.toInt(),
);

Map<String, dynamic> _$RouteStepToJson(_RouteStep instance) =>
    <String, dynamic>{
      'order': instance.order,
      'mode': instance.mode,
      'instruction': instance.instruction,
      'distanceKm': instance.distanceKm,
      'durationMin': instance.durationMin,
    };
