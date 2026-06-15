import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

/// Người dùng. Mật khẩu chỉ nằm trong fake_auth_datasource, không vào model.
/// Số dư xu KHÔNG lưu ở đây — luôn tính từ tổng CoinTransaction (coinBalanceProvider).
@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String displayName,
    String? avatarUrl,
    required DateTime createdAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
