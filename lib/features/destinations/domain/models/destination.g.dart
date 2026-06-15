// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destination.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DestinationUnitPrices _$DestinationUnitPricesFromJson(
  Map<String, dynamic> json,
) => _DestinationUnitPrices(
  hotelPerRoomPerNight: (json['hotelPerRoomPerNight'] as num).toInt(),
  foodPerPersonPerDay: (json['foodPerPersonPerDay'] as num).toInt(),
  entertainmentPerPersonPerDay: (json['entertainmentPerPersonPerDay'] as num)
      .toInt(),
);

Map<String, dynamic> _$DestinationUnitPricesToJson(
  _DestinationUnitPrices instance,
) => <String, dynamic>{
  'hotelPerRoomPerNight': instance.hotelPerRoomPerNight,
  'foodPerPersonPerDay': instance.foodPerPersonPerDay,
  'entertainmentPerPersonPerDay': instance.entertainmentPerPersonPerDay,
};

_Destination _$DestinationFromJson(Map<String, dynamic> json) => _Destination(
  id: json['id'] as String,
  name: json['name'] as String,
  province: json['province'] as String,
  description: json['description'] as String,
  coverImageUrl: json['coverImageUrl'] as String,
  suitableSeasons: (json['suitableSeasons'] as List<dynamic>)
      .map((e) => $enumDecode(_$SeasonEnumMap, e))
      .toList(),
  maxGuests: (json['maxGuests'] as num).toInt(),
  avgPricePerPersonPerDay: (json['avgPricePerPersonPerDay'] as num).toInt(),
  rating: (json['rating'] as num).toDouble(),
  reviewCount: (json['reviewCount'] as num).toInt(),
  isFeatured: json['isFeatured'] as bool? ?? false,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  distancesKm:
      (json['distancesKm'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
  unitPrices: DestinationUnitPrices.fromJson(
    json['unitPrices'] as Map<String, dynamic>,
  ),
  media:
      (json['media'] as List<dynamic>?)
          ?.map((e) => MediaItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MediaItem>[],
  route:
      (json['route'] as List<dynamic>?)
          ?.map((e) => RouteStep.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RouteStep>[],
);

Map<String, dynamic> _$DestinationToJson(_Destination instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'province': instance.province,
      'description': instance.description,
      'coverImageUrl': instance.coverImageUrl,
      'suitableSeasons': instance.suitableSeasons
          .map((e) => _$SeasonEnumMap[e]!)
          .toList(),
      'maxGuests': instance.maxGuests,
      'avgPricePerPersonPerDay': instance.avgPricePerPersonPerDay,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'isFeatured': instance.isFeatured,
      'tags': instance.tags,
      'distancesKm': instance.distancesKm,
      'unitPrices': instance.unitPrices,
      'media': instance.media,
      'route': instance.route,
    };

const _$SeasonEnumMap = {
  Season.xuan: 'xuan',
  Season.ha: 'ha',
  Season.thu: 'thu',
  Season.dong: 'dong',
};
