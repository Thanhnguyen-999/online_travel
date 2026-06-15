import '../../domain/models/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthDataSource _dataSource;

  @override
  Future<User?> restoreSession() => _dataSource.restoreSession();

  @override
  Future<User> login(String email, String password) =>
      _dataSource.login(email, password);

  @override
  Future<User> register(String displayName, String email, String password) =>
      _dataSource.register(displayName, email, password);

  @override
  Future<void> logout() => _dataSource.logout();
}
