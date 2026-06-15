import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/models/destination.dart';
import '../../domain/models/travel_service.dart';
import 'destination_datasource.dart';

/// Đọc JSON asset, cache trong bộ nhớ, giả lập độ trễ mạng.
class MockDestinationDataSource implements DestinationDataSource {
  List<Destination>? _destinations;
  List<TravelService>? _services;

  @override
  Future<List<Destination>> fetchDestinations() async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);
    if (_destinations != null) return _destinations!;
    final raw = await rootBundle.loadString('assets/mock/destinations.json');
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return _destinations = list.map(Destination.fromJson).toList();
  }

  @override
  Future<List<TravelService>> fetchServices() async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);
    if (_services != null) return _services!;
    final raw = await rootBundle.loadString('assets/mock/services.json');
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return _services = list.map(TravelService.fromJson).toList();
  }
}
