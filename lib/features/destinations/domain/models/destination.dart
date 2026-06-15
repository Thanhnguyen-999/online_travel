import 'package:freezed_annotation/freezed_annotation.dart';

import 'media_item.dart';
import 'route_step.dart';
import 'season.dart';

part 'destination.freezed.dart';
part 'destination.g.dart';

/// Đơn giá trung bình tại điểm đến — nguồn dữ liệu cho ước tính chi phí.
@freezed
abstract class DestinationUnitPrices with _$DestinationUnitPrices {
  const factory DestinationUnitPrices({
    required int hotelPerRoomPerNight,
    required int foodPerPersonPerDay,
    required int entertainmentPerPersonPerDay,
  }) = _DestinationUnitPrices;

  factory DestinationUnitPrices.fromJson(Map<String, dynamic> json) =>
      _$DestinationUnitPricesFromJson(json);
}

@freezed
abstract class Destination with _$Destination {
  const Destination._();

  const factory Destination({
    required String id,
    required String name,
    required String province,
    required String description,
    required String coverImageUrl,
    required List<Season> suitableSeasons,
    required int maxGuests,
    required int avgPricePerPersonPerDay,
    required double rating,
    required int reviewCount,
    @Default(false) bool isFeatured,
    @Default(<String>[]) List<String> tags,
    /// Khoảng cách (km) từ các thành phố khởi hành: hanoi / danang / hcm.
    @Default(<String, int>{}) Map<String, int> distancesKm,
    required DestinationUnitPrices unitPrices,
    @Default(<MediaItem>[]) List<MediaItem> media,
    @Default(<RouteStep>[]) List<RouteStep> route,
  }) = _Destination;

  factory Destination.fromJson(Map<String, dynamic> json) =>
      _$DestinationFromJson(json);

  List<MediaItem> get photos =>
      media.where((m) => m.type == MediaType.photo).toList();

  List<MediaItem> get videos =>
      media.where((m) => m.type != MediaType.photo).toList();
}
