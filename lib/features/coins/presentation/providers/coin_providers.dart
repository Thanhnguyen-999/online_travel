import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../auth/presentation/providers/auth_controller.dart';
import '../../data/coin_repository.dart';
import '../../domain/models/coin_transaction.dart';

part 'coin_providers.g.dart';

@Riverpod(keepAlive: true)
CoinRepository coinRepository(Ref ref) =>
    CoinRepository(ref.watch(localStorageProvider));

/// Số dư xu của user đang đăng nhập (0 nếu chưa đăng nhập).
@riverpod
Future<int> coinBalance(Ref ref) async {
  final user = await ref.watch(authControllerProvider.future);
  if (user == null) return 0;
  return ref.watch(coinRepositoryProvider).balance(user.id);
}

@riverpod
Future<List<CoinTransaction>> coinHistory(Ref ref) async {
  final user = await ref.watch(authControllerProvider.future);
  if (user == null) return [];
  return ref.watch(coinRepositoryProvider).getByUser(user.id);
}
