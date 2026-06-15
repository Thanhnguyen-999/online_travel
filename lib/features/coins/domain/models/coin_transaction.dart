import 'package:freezed_annotation/freezed_annotation.dart';

part 'coin_transaction.freezed.dart';
part 'coin_transaction.g.dart';

enum CoinReason {
  reviewPosted('Đăng đánh giá'),
  signupBonus('Thưởng đăng ký');

  const CoinReason(this.labelVi);

  final String labelVi;
}

@freezed
abstract class CoinTransaction with _$CoinTransaction {
  const factory CoinTransaction({
    required String id,
    required String userId,
    required int amount, // dương = cộng xu, âm = trừ xu
    required CoinReason reason,
    String? relatedReviewId,
    required DateTime createdAt,
  }) = _CoinTransaction;

  factory CoinTransaction.fromJson(Map<String, dynamic> json) =>
      _$CoinTransactionFromJson(json);
}
