// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(coinRepository)
const coinRepositoryProvider = CoinRepositoryProvider._();

final class CoinRepositoryProvider
    extends $FunctionalProvider<CoinRepository, CoinRepository, CoinRepository>
    with $Provider<CoinRepository> {
  const CoinRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coinRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coinRepositoryHash();

  @$internal
  @override
  $ProviderElement<CoinRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CoinRepository create(Ref ref) {
    return coinRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CoinRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CoinRepository>(value),
    );
  }
}

String _$coinRepositoryHash() => r'fe000bd0f24ee2fe74c6a2b877a3d47f6f304960';

/// Số dư xu của user đang đăng nhập (0 nếu chưa đăng nhập).

@ProviderFor(coinBalance)
const coinBalanceProvider = CoinBalanceProvider._();

/// Số dư xu của user đang đăng nhập (0 nếu chưa đăng nhập).

final class CoinBalanceProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Số dư xu của user đang đăng nhập (0 nếu chưa đăng nhập).
  const CoinBalanceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coinBalanceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coinBalanceHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return coinBalance(ref);
  }
}

String _$coinBalanceHash() => r'bc8c3bc12bbb62d9db3e6da1190ac338642d9229';

@ProviderFor(coinHistory)
const coinHistoryProvider = CoinHistoryProvider._();

final class CoinHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CoinTransaction>>,
          List<CoinTransaction>,
          FutureOr<List<CoinTransaction>>
        >
    with
        $FutureModifier<List<CoinTransaction>>,
        $FutureProvider<List<CoinTransaction>> {
  const CoinHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coinHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coinHistoryHash();

  @$internal
  @override
  $FutureProviderElement<List<CoinTransaction>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CoinTransaction>> create(Ref ref) {
    return coinHistory(ref);
  }
}

String _$coinHistoryHash() => r'ad0724157100d632759fc8bf37e9d88b27485424';
