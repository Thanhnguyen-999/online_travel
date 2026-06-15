// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destination_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(destinationDataSource)
const destinationDataSourceProvider = DestinationDataSourceProvider._();

final class DestinationDataSourceProvider
    extends
        $FunctionalProvider<
          DestinationDataSource,
          DestinationDataSource,
          DestinationDataSource
        >
    with $Provider<DestinationDataSource> {
  const DestinationDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'destinationDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$destinationDataSourceHash();

  @$internal
  @override
  $ProviderElement<DestinationDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DestinationDataSource create(Ref ref) {
    return destinationDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DestinationDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DestinationDataSource>(value),
    );
  }
}

String _$destinationDataSourceHash() =>
    r'90ee807276c14f2a7003b4cd21f9c7a8b1b0fc35';

@ProviderFor(destinationRepository)
const destinationRepositoryProvider = DestinationRepositoryProvider._();

final class DestinationRepositoryProvider
    extends
        $FunctionalProvider<
          DestinationRepository,
          DestinationRepository,
          DestinationRepository
        >
    with $Provider<DestinationRepository> {
  const DestinationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'destinationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$destinationRepositoryHash();

  @$internal
  @override
  $ProviderElement<DestinationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DestinationRepository create(Ref ref) {
    return destinationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DestinationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DestinationRepository>(value),
    );
  }
}

String _$destinationRepositoryHash() =>
    r'ad73f44e9856b422d05ef52388a175c22835d658';

@ProviderFor(destinations)
const destinationsProvider = DestinationsProvider._();

final class DestinationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Destination>>,
          List<Destination>,
          FutureOr<List<Destination>>
        >
    with
        $FutureModifier<List<Destination>>,
        $FutureProvider<List<Destination>> {
  const DestinationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'destinationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$destinationsHash();

  @$internal
  @override
  $FutureProviderElement<List<Destination>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Destination>> create(Ref ref) {
    return destinations(ref);
  }
}

String _$destinationsHash() => r'cf732257ad3174bee76afb57035b958733c74bbd';

@ProviderFor(featuredDestinations)
const featuredDestinationsProvider = FeaturedDestinationsProvider._();

final class FeaturedDestinationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Destination>>,
          List<Destination>,
          FutureOr<List<Destination>>
        >
    with
        $FutureModifier<List<Destination>>,
        $FutureProvider<List<Destination>> {
  const FeaturedDestinationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featuredDestinationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featuredDestinationsHash();

  @$internal
  @override
  $FutureProviderElement<List<Destination>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Destination>> create(Ref ref) {
    return featuredDestinations(ref);
  }
}

String _$featuredDestinationsHash() =>
    r'5dfbc57eb38aa439dc41809472f1aa70b12e142e';

@ProviderFor(destination)
const destinationProvider = DestinationFamily._();

final class DestinationProvider
    extends
        $FunctionalProvider<
          AsyncValue<Destination>,
          Destination,
          FutureOr<Destination>
        >
    with $FutureModifier<Destination>, $FutureProvider<Destination> {
  const DestinationProvider._({
    required DestinationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'destinationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$destinationHash();

  @override
  String toString() {
    return r'destinationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Destination> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Destination> create(Ref ref) {
    final argument = this.argument as String;
    return destination(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DestinationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$destinationHash() => r'2584ffd1cb11be503e1931f63cee47fe2bba0294';

final class DestinationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Destination>, String> {
  const DestinationFamily._()
    : super(
        retry: null,
        name: r'destinationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DestinationProvider call(String id) =>
      DestinationProvider._(argument: id, from: this);

  @override
  String toString() => r'destinationProvider';
}

@ProviderFor(destinationServices)
const destinationServicesProvider = DestinationServicesFamily._();

final class DestinationServicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TravelService>>,
          List<TravelService>,
          FutureOr<List<TravelService>>
        >
    with
        $FutureModifier<List<TravelService>>,
        $FutureProvider<List<TravelService>> {
  const DestinationServicesProvider._({
    required DestinationServicesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'destinationServicesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$destinationServicesHash();

  @override
  String toString() {
    return r'destinationServicesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<TravelService>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TravelService>> create(Ref ref) {
    final argument = this.argument as String;
    return destinationServices(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DestinationServicesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$destinationServicesHash() =>
    r'9f71b632aadf26dcdf46bdd70fba62d423d34014';

final class DestinationServicesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<TravelService>>, String> {
  const DestinationServicesFamily._()
    : super(
        retry: null,
        name: r'destinationServicesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DestinationServicesProvider call(String destinationId) =>
      DestinationServicesProvider._(argument: destinationId, from: this);

  @override
  String toString() => r'destinationServicesProvider';
}

@ProviderFor(travelServiceDetail)
const travelServiceDetailProvider = TravelServiceDetailFamily._();

final class TravelServiceDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<TravelService>,
          TravelService,
          FutureOr<TravelService>
        >
    with $FutureModifier<TravelService>, $FutureProvider<TravelService> {
  const TravelServiceDetailProvider._({
    required TravelServiceDetailFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'travelServiceDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$travelServiceDetailHash();

  @override
  String toString() {
    return r'travelServiceDetailProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<TravelService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TravelService> create(Ref ref) {
    final argument = this.argument as (String, String);
    return travelServiceDetail(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is TravelServiceDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$travelServiceDetailHash() =>
    r'e3e87e7b383426ef88ad814ee8d407d7424015e8';

final class TravelServiceDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<TravelService>, (String, String)> {
  const TravelServiceDetailFamily._()
    : super(
        retry: null,
        name: r'travelServiceDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TravelServiceDetailProvider call(String destinationId, String serviceId) =>
      TravelServiceDetailProvider._(
        argument: (destinationId, serviceId),
        from: this,
      );

  @override
  String toString() => r'travelServiceDetailProvider';
}

/// Kết quả tìm kiếm — tự tính lại khi bộ lọc thay đổi.

@ProviderFor(searchResults)
const searchResultsProvider = SearchResultsProvider._();

/// Kết quả tìm kiếm — tự tính lại khi bộ lọc thay đổi.

final class SearchResultsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Destination>>,
          List<Destination>,
          FutureOr<List<Destination>>
        >
    with
        $FutureModifier<List<Destination>>,
        $FutureProvider<List<Destination>> {
  /// Kết quả tìm kiếm — tự tính lại khi bộ lọc thay đổi.
  const SearchResultsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchResultsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchResultsHash();

  @$internal
  @override
  $FutureProviderElement<List<Destination>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Destination>> create(Ref ref) {
    return searchResults(ref);
  }
}

String _$searchResultsHash() => r'9a649edcefc03460d2d3534fdb8e559b68a39ba1';
