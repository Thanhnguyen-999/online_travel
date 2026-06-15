import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'media_item.dart';

part 'travel_service.freezed.dart';
part 'travel_service.g.dart';

enum ServiceType {
  hotel('Khách sạn & Nhà nghỉ', Icons.hotel_rounded),
  restaurant('Ăn uống', Icons.restaurant_rounded),
  attraction('Điểm tham quan', Icons.photo_camera_rounded),
  transport('Di chuyển', Icons.directions_bus_rounded);

  const ServiceType(this.labelVi, this.icon);

  final String labelVi;
  final IconData icon;
}

/// Một dịch vụ du lịch tại điểm đến (khách sạn, nhà hàng, tham quan, xe...).
@freezed
abstract class TravelService with _$TravelService {
  const factory TravelService({
    required String id,
    required String destinationId,
    required ServiceType type,
    required String name,
    required String description,
    required String address,
    String? phone,
    required int priceMin,
    required int priceMax,
    required String priceUnit, // "đêm" / "suất" / "vé" / "chuyến"
    required double rating,
    int? maxGuests,
    @Default(<String>[]) List<String> amenities,
    @Default(<MediaItem>[]) List<MediaItem> media,
  }) = _TravelService;

  factory TravelService.fromJson(Map<String, dynamic> json) =>
      _$TravelServiceFromJson(json);
}
