import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../coins/domain/models/coin_transaction.dart';
import '../../../coins/presentation/providers/coin_providers.dart';
import '../../../cost_estimator/presentation/providers/estimator_providers.dart';
import '../../data/datasources/auth_datasource.dart';
import '../../data/datasources/fake_auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/models/user.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_controller.g.dart';

/// Mock auth dùng cho cả 2 chế độ — API auth thật sẽ thay datasource này
/// (thêm ApiAuthDataSource) khi backend sẵn sàng.
@Riverpod(keepAlive: true)
AuthDataSource authDataSource(Ref ref) =>
    FakeAuthDataSource(ref.watch(localStorageProvider));

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    AuthRepositoryImpl(ref.watch(authDataSourceProvider));

/// Trạng thái đăng nhập toàn app. null = chưa đăng nhập.
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  Future<User?> build() =>
      ref.watch(authRepositoryProvider).restoreSession();

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).login(email, password),
    );
    if (state.hasError) {
      final error = state.error!;
      state = const AsyncData(null);
      throw error;
    }
  }

  /// Đăng ký + cộng xu thưởng. Trả về số xu được tặng để UI hiển thị.
  Future<int> register(
    String displayName,
    String email,
    String password,
  ) async {
    state = const AsyncLoading();
    var bonus = 0;
    state = await AsyncValue.guard(() async {
      final user = await ref
          .read(authRepositoryProvider)
          .register(displayName, email, password);
      final config = await ref.read(pricingConfigProvider.future);
      bonus = config.signupBonus;
      await ref.read(coinRepositoryProvider).add(
            userId: user.id,
            amount: bonus,
            reason: CoinReason.signupBonus,
          );
      return user;
    });
    if (state.hasError) {
      final error = state.error!;
      state = const AsyncData(null);
      throw error;
    }
    ref.invalidate(coinBalanceProvider);
    ref.invalidate(coinHistoryProvider);
    return bonus;
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }
}

/// Tiện ích đọc nhanh user hiện tại (null khi chưa đăng nhập/đang tải).
@riverpod
User? currentUser(Ref ref) =>
    ref.watch(authControllerProvider).value;
