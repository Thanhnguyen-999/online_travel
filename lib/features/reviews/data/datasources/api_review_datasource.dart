import 'package:dio/dio.dart';

import '../../domain/models/review.dart';
import 'review_datasource.dart';

/// Lấy review từ API admin (kích hoạt bằng --dart-define=USE_MOCK=false).
class ApiReviewDataSource implements ReviewDataSource {
  ApiReviewDataSource(this._dio);

  final Dio _dio;

  @override
  Future<List<Review>> fetchSeedReviews() async {
    final response = await _dio.get<List<dynamic>>('/v1/reviews');
    return (response.data ?? [])
        .cast<Map<String, dynamic>>()
        .map(Review.fromJson)
        .toList();
  }
}
