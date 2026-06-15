// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'travel_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TravelService _$TravelServiceFromJson(Map<String, dynamic> json) =>
    _TravelService(
      id: json['id'] as String,
      destinationId: json['destinationId'] as String,
      type: $enumDecode(_$ServiceTypeEnumMap, json['type']),
      name: json['name'] as String,
      description: json['description'] as String,
      address: json['address'] as String,
      phone: json['phone'] as String?,
      priceMin: (json['priceMin'] as num).toInt(),
      priceMax: (json['priceMax'] as num).toInt(),
      priceUnit: json['priceUnit'] as String,
      rating: (json['rating'] as num).toDouble(),
      maxGuests: (json['maxGuests'] as num?)?.toInt(),
      amenities:
          (json['amenities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      media:
          (json['media'] as List<dynamic>?)
              ?.map((e) => MediaItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MediaItem>[],
    );

Map<String, dynamic> _$TravelServiceToJson(_TravelService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'destinationId': instance.destinationId,
      'type': _$ServiceTypeEnumMap[instance.type]!,
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'phone': instance.phone,
      'priceMin': instance.priceMin,
      'priceMax': instance.priceMax,
      'priceUnit': instance.priceUnit,
      'rating': instance.rating,
      'maxGuests': instance.maxGuests,
      'amenities': instance.amenities,
      'media': instance.media,
    };

const _$ServiceTypeEnumMap = {
  ServiceType.hotel: 'hotel',
  ServiceType.restaurant: 'restaurant',
  ServiceType.attraction: 'attraction',
  ServiceType.transport: 'transport',
};
