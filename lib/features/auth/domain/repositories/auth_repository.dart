import '../models/user.dart';

abstract interface class AuthRepository {
  Future<User?> restoreSession();

  Future<User> login(String email, String password);

  Future<User> register(String displayName, String email, String password);

  Future<void> logout();
}
