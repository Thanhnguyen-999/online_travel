import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/app_exception.dart';
import '../../../../core/storage/local_storage.dart';
import '../../domain/models/user.dart';
import 'auth_datasource.dart';

/// Auth giả lập lưu trong SharedPreferences — KHÔNG dùng cho production.
/// Mật khẩu lưu plain-text vì đây là mock; API thật sẽ thay thế toàn bộ lớp này.
/// Tài khoản demo có sẵn: demo@travel.vn / 123456.
class FakeAuthDataSource implements AuthDataSource {
  FakeAuthDataSource(this._storage);

  final LocalStorage _storage;

  Future<List<Map<String, dynamic>>> _users() async {
    var users = _storage.getJsonList(StorageKeys.users);
    if (users.isEmpty) {
      users = [
        {
          'id': 'demo-user',
          'email': 'demo@travel.vn',
          'displayName': 'Người dùng Demo',
          'password': '123456',
          'createdAt': DateTime(2026, 1, 1).toIso8601String(),
        },
      ];
      await _storage.setJsonList(StorageKeys.users, users);
    }
    return users;
  }

  @override
  Future<User?> restoreSession() async {
    final userId = _storage.getString(StorageKeys.sessionUserId);
    if (userId == null) return null;
    final users = await _users();
    final found = users.where((u) => u['id'] == userId).firstOrNull;
    return found == null ? null : User.fromJson(found);
  }

  @override
  Future<User> login(String email, String password) async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);
    final users = await _users();
    final found = users
        .where(
          (u) =>
              (u['email'] as String).toLowerCase() ==
                  email.trim().toLowerCase() &&
              u['password'] == password,
        )
        .firstOrNull;
    if (found == null) {
      throw const AuthException(AppStrings.loginFailed);
    }
    await _storage.setString(StorageKeys.sessionUserId, found['id'] as String);
    return User.fromJson(found);
  }

  @override
  Future<User> register(
    String displayName,
    String email,
    String password,
  ) async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);
    final users = await _users();
    final normalizedEmail = email.trim().toLowerCase();
    final exists =
        users.any((u) => (u['email'] as String).toLowerCase() == normalizedEmail);
    if (exists) {
      throw const AuthException(AppStrings.emailTaken);
    }
    final record = {
      'id': 'user-${DateTime.now().millisecondsSinceEpoch}',
      'email': normalizedEmail,
      'displayName': displayName.trim(),
      'password': password,
      'createdAt': DateTime.now().toIso8601String(),
    };
    await _storage.setJsonList(StorageKeys.users, [...users, record]);
    await _storage.setString(StorageKeys.sessionUserId, record['id']!);
    return User.fromJson(record);
  }

  @override
  Future<void> logout() => _storage.remove(StorageKeys.sessionUserId);
}
