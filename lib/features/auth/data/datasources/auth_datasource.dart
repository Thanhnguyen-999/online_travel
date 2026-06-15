import '../../domain/models/user.dart';

abstract interface class AuthDataSource {
  Future<User?> restoreSession();

  Future<User> login(String email, String password);

  Future<User> register(String displayName, String email, String password);

  Future<void> logout();
}
