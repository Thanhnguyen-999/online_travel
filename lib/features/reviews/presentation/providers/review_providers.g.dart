// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reviewDataSource)
const reviewDataSourceProvider = ReviewDataSourceProvider._();

final class ReviewDataSourceProvider
    extends
        $FunctionalProvider<
          ReviewDataSource,
          ReviewDataSource,
          ReviewDataSource
        >
    with $Provider<ReviewDataSource> {
  const ReviewDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewDataSourceHash();

  @$internal
  @override
  $ProviderElement<ReviewDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReviewDataSource create(Ref ref) {
    return reviewDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewDataSource>(value),
    );
  }
}

String _$reviewDataSourceHash() => r'77bc47e994ced62e9545b394bff680a2078d99a6';

@ProviderFor(reviewRepository)
const reviewRepositoryProvider = ReviewRepositoryProvider._();

final class ReviewRepositoryProvider
    extends
        $FunctionalProvider<
          ReviewRepository,
          ReviewRepository,
          ReviewRepository
        >
    with $Provider<ReviewRepository> {
  const ReviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReviewRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReviewRepository create(Ref ref) {
    return reviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewRepository>(value),
    );
  }
}

String _$reviewRepositoryHash() => r'b9b4ddd9c03e1293f7925875af9f516f237e10eb';

@ProviderFor(destinationReviews)
const destinationReviewsProvider = DestinationReviewsFamily._();

final class DestinationReviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Review>>,
          List<Review>,
          FutureOr<List<Review>>
        >
    with $FutureModifier<List<Review>>, $FutureProvider<List<Review>> {
  const DestinationReviewsProvider._({
    required DestinationReviewsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'destinationReviewsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$destinationReviewsHash();

  @override
  String toString() {
    return r'destinationReviewsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Review>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Review>> create(Ref ref) {
    final argument = this.argument as String;
    return destinationReviews(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DestinationReviewsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$destinationReviewsHash() =>
    r'95cb3b5de7e4ea8b366ee74f0635d04380683d24';

final class DestinationReviewsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Review>>, String> {
  const DestinationReviewsFamily._()
    : super(
        retry: null,
        name: r'destinationReviewsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DestinationReviewsProvider call(String destinationId) =>
      DestinationReviewsProvider._(argument: destinationId, from: this);

  @override
  String toString() => r'destinationReviewsProvider';
}

@ProviderFor(myReviews)
const myReviewsProvider = MyReviewsProvider._();

final class MyReviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Review>>,
          List<Review>,
          FutureOr<List<Review>>
        >
    with $FutureModifier<List<Review>>, $FutureProvider<List<Review>> {
  const MyReviewsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myReviewsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myReviewsHash();

  @$internal
  @override
  $FutureProviderElement<List<Review>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Review>> create(Ref ref) {
    return myReviews(ref);
  }
}

String _$myReviewsHash() => r'7592b3c05cd40dc3fc35ba614bd12ed58fd019d0';

/// Review của user hiện tại cho một điểm đến (null = chưa đánh giá).

@ProviderFor(myReviewForDestination)
const myReviewForDestinationProvider = MyReviewForDestinationFamily._();

/// Review của user hiện tại cho một điểm đến (null = chưa đánh giá).

final class MyReviewForDestinationProvider
    extends $FunctionalProvider<AsyncValue<Review?>, Review?, FutureOr<Review?>>
    with $FutureModifier<Review?>, $FutureProvider<Review?> {
  /// Review của user hiện tại cho một điểm đến (null = chưa đánh giá).
  const MyReviewForDestinationProvider._({
    required MyReviewForDestinationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'myReviewForDestinationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$myReviewForDestinationHash();

  @override
  String toString() {
    return r'myReviewForDestinationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Review?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Review?> create(Ref ref) {
    final argument = this.argument as String;
    return myReviewForDestination(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MyReviewForDestinationProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$myReviewForDestinationHash() =>
    r'402a4d758a3b5f81b1e6bf6dd28911cf157c8ead';

/// Review của user hiện tại cho một điểm đến (null = chưa đánh giá).

final class MyReviewForDestinationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Review?>, String> {
  const MyReviewForDestinationFamily._()
    : super(
        retry: null,
        name: r'myReviewForDestinationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Review của user hiện tại cho một điểm đến (null = chưa đánh giá).

  MyReviewForDestinationProvider call(String destinationId) =>
      MyReviewForDestinationProvider._(argument: destinationId, from: this);

  @override
  String toString() => r'myReviewForDestinationProvider';
}

/// Gửi review: dedupe (1 review/user/điểm đến), chỉ review MỚI được cộng xu.

@ProviderFor(SubmitReviewController)
const submitReviewControllerProvider = SubmitReviewControllerProvider._();

/// Gửi review: dedupe (1 review/user/điểm đến), chỉ review MỚI được cộng xu.
final class SubmitReviewControllerProvider
    extends $NotifierProvider<SubmitReviewController, AsyncValue<void>> {
  /// Gửi review: dedupe (1 review/user/điểm đến), chỉ review MỚI được cộng xu.
  const SubmitReviewControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitReviewControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitReviewControllerHash();

  @$internal
  @override
  SubmitReviewController create() => SubmitReviewController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<void> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<void>>(value),
    );
  }
}

String _$submitReviewControllerHash() =>
    r'ac5ad4b3ce9c4472dc784e3046e753251999307a';

/// Gửi review: dedupe (1 review/user/điểm đến), chỉ review MỚI được cộng xu.

abstract class _$SubmitReviewController extends $Notifier<AsyncValue<void>> {
  AsyncValue<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<void>, AsyncValue<void>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, AsyncValue<void>>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
