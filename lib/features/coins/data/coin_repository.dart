import '../../../core/storage/local_storage.dart';
import '../domain/models/coin_transaction.dart';

/// Sổ giao dịch xu — lưu toàn bộ trong LocalStorage, số dư = tổng giao dịch.
class CoinRepository {
  CoinRepository(this._storage);

  final LocalStorage _storage;

  Future<List<CoinTransaction>> getByUser(String userId) async {
    final all = _storage
        .getJsonList(StorageKeys.coinTransactions)
        .map(CoinTransaction.fromJson)
        .where((t) => t.userId == userId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return all;
  }

  Future<CoinTransaction> add({
    required String userId,
    required int amount,
    required CoinReason reason,
    String? relatedReviewId,
  }) async {
    final tx = CoinTransaction(
      id: 'tx-${DateTime.now().microsecondsSinceEpoch}',
      userId: userId,
      amount: amount,
      reason: reason,
      relatedReviewId: relatedReviewId,
      createdAt: DateTime.now(),
    );
    final list = _storage.getJsonList(StorageKeys.coinTransactions)
      ..add(tx.toJson());
    await _storage.setJsonList(StorageKeys.coinTransactions, list);
    return tx;
  }

  Future<int> balance(String userId) async {
    final txs = await getByUser(userId);
    return txs.fold<int>(0, (sum, t) => sum + t.amount);
  }
}
