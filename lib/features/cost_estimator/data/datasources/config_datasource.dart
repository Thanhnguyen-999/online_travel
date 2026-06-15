import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../domain/models/transport_rates.dart';

/// Cấu hình giá (đơn giá phương tiện, xu thưởng) do admin quản trị.
abstract interface class ConfigDataSource {
  Future<PricingConfig> fetchPricing();
}

class MockConfigDataSource implements ConfigDataSource {
  PricingConfig? _cache;

  @override
  Future<PricingConfig> fetchPricing() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/mock/config.json');
    return _cache =
        PricingConfig.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}

class ApiConfigDataSource implements ConfigDataSource {
  ApiConfigDataSource(this._dio);

  final Dio _dio;

  @override
  Future<PricingConfig> fetchPricing() async {
    final response =
        await _dio.get<Map<String, dynamic>>(ApiEndpoints.pricingConfig);
    return PricingConfig.fromJson(response.data ?? {});
  }
}
