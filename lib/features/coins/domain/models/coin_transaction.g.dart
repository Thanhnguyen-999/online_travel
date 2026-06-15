// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoinTransaction _$CoinTransactionFromJson(Map<String, dynamic> json) =>
    _CoinTransaction(
      id: json['id'] as String,
      userId: json['userId'] as String,
      amount: (json['amount'] as num).toInt(),
      reason: $enumDecode(_$CoinReasonEnumMap, json['reason']),
      relatedReviewId: json['relatedReviewId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$CoinTransactionToJson(_CoinTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'amount': instance.amount,
      'reason': _$CoinReasonEnumMap[instance.reason]!,
      'relatedReviewId': instance.relatedReviewId,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$CoinReasonEnumMap = {
  CoinReason.reviewPosted: 'reviewPosted',
  CoinReason.signupBonus: 'signupBonus',
};
