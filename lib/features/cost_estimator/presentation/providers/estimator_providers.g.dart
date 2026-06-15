// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estimator_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(configDataSource)
const configDataSourceProvider = ConfigDataSourceProvider._();

final class ConfigDataSourceProvider
    extends
        $FunctionalProvider<
          ConfigDataSource,
          ConfigDataSource,
          ConfigDataSource
        >
    with $Provider<ConfigDataSource> {
  const ConfigDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$configDataSourceHash();

  @$internal
  @override
  $ProviderElement<ConfigDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConfigDataSource create(Ref ref) {
    return configDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConfigDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConfigDataSource>(value),
    );
  }
}

String _$configDataSourceHash() => r'960a3939e9bb98477b67847c5d3b13c54a627a2b';

/// Cấu hình giá dùng chung: estimator, thưởng xu review, thưởng đăng ký.

@ProviderFor(pricingConfig)
const pricingConfigProvider = PricingConfigProvider._();

/// Cấu hình giá dùng chung: estimator, thưởng xu review, thưởng đăng ký.

final class PricingConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<PricingConfig>,
          PricingConfig,
          FutureOr<PricingConfig>
        >
    with $FutureModifier<PricingConfig>, $FutureProvider<PricingConfig> {
  /// Cấu hình giá dùng chung: estimator, thưởng xu review, thưởng đăng ký.
  const PricingConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pricingConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pricingConfigHash();

  @$internal
  @override
  $FutureProviderElement<PricingConfig> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PricingConfig> create(Ref ref) {
    return pricingConfig(ref);
  }
}

String _$pricingConfigHash() => r'd534efba128519f8fc6845e1833f87a2aab7e722';
