import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../domain/models/destination.dart';
import '../../domain/models/travel_service.dart';
import 'destination_datasource.dart';

/// Gọi API admin quản trị (kích hoạt bằng --dart-define=USE_MOCK=false).
class ApiDestinationDataSource implements DestinationDataSource {
  ApiDestinationDataSource(this._dio);

  final Dio _dio;

  @override
  Future<List<Destination>> fetchDestinations() async {
    final response = await _dio.get<List<dynamic>>(ApiEndpoints.destinations);
    return (response.data ?? [])
        .cast<Map<String, dynamic>>()
        .map(Destination.fromJson)
        .toList();
  }

  @override
  Future<List<TravelService>> fetchServices() async {
    final response = await _dio.get<List<dynamic>>('/v1/services');
    return (response.data ?? [])
        .cast<Map<String, dynamic>>()
        .map(TravelService.fromJson)
        .toList();
  }
}
