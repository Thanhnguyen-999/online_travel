import 'package:freezed_annotation/freezed_annotation.dart';

part 'review.freezed.dart';
part 'review.g.dart';

@freezed
abstract class Review with _$Review {
  const factory Review({
    required String id,
    required String destinationId,
    required String userId,
    required String userName,
    String? userAvatarUrl,
    required int rating, // 1-5
    required String comment,
    required DateTime createdAt,
    @Default(0) int coinsAwarded,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}
