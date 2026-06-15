// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Giữ tiêu chí tìm kiếm hiện tại của màn hình Search.

@ProviderFor(SearchFilter)
const searchFilterProvider = SearchFilterProvider._();

/// Giữ tiêu chí tìm kiếm hiện tại của màn hình Search.
final class SearchFilterProvider
    extends $NotifierProvider<SearchFilter, DestinationFilter> {
  /// Giữ tiêu chí tìm kiếm hiện tại của màn hình Search.
  const SearchFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchFilterHash();

  @$internal
  @override
  SearchFilter create() => SearchFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DestinationFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DestinationFilter>(value),
    );
  }
}

String _$searchFilterHash() => r'3c19dc4fbfb3c7791cec72282f40d46efa6c4302';

/// Giữ tiêu chí tìm kiếm hiện tại của màn hình Search.

abstract class _$SearchFilter extends $Notifier<DestinationFilter> {
  DestinationFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<DestinationFilter, DestinationFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DestinationFilter, DestinationFilter>,
              DestinationFilter,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
