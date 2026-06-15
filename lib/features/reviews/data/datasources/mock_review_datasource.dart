import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/models/review.dart';
import 'review_datasource.dart';

class MockReviewDataSource implements ReviewDataSource {
  List<Review>? _cache;

  @override
  Future<List<Review>> fetchSeedReviews() async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/mock/reviews.json');
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return _cache = list.map(Review.fromJson).toList();
  }
}
