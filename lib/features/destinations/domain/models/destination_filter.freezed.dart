// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'destination_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DestinationFilter {

 String get query; Season? get season; int? get guests; double? get minPrice; double? get maxPrice;
/// Create a copy of DestinationFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DestinationFilterCopyWith<DestinationFilter> get copyWith => _$DestinationFilterCopyWithImpl<DestinationFilter>(this as DestinationFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DestinationFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.season, season) || other.season == season)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice));
}


@override
int get hashCode => Object.hash(runtimeType,query,season,guests,minPrice,maxPrice);

@override
String toString() {
  return 'DestinationFilter(query: $query, season: $season, guests: $guests, minPrice: $minPrice, maxPrice: $maxPrice)';
}


}

/// @nodoc
abstract mixin class $DestinationFilterCopyWith<$Res>  {
  factory $DestinationFilterCopyWith(DestinationFilter value, $Res Function(DestinationFilter) _then) = _$DestinationFilterCopyWithImpl;
@useResult
$Res call({
 String query, Season? season, int? guests, double? minPrice, double? maxPrice
});




}
/// @nodoc
class _$DestinationFilterCopyWithImpl<$Res>
    implements $DestinationFilterCopyWith<$Res> {
  _$DestinationFilterCopyWithImpl(this._self, this._then);

  final DestinationFilter _self;
  final $Res Function(DestinationFilter) _then;

/// Create a copy of DestinationFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? season = freezed,Object? guests = freezed,Object? minPrice = freezed,Object? maxPrice = freezed,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as Season?,guests: freezed == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int?,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [DestinationFilter].
extension DestinationFilterPatterns on DestinationFilter {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DestinationFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DestinationFilter() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DestinationFilter value)  $default,){
final _that = this;
switch (_that) {
case _DestinationFilter():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DestinationFilter value)?  $default,){
final _that = this;
switch (_that) {
case _DestinationFilter() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  Season? season,  int? guests,  double? minPrice,  double? maxPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DestinationFilter() when $default != null:
return $default(_that.query,_that.season,_that.guests,_that.minPrice,_that.maxPrice);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  Season? season,  int? guests,  double? minPrice,  double? maxPrice)  $default,) {final _that = this;
switch (_that) {
case _DestinationFilter():
return $default(_that.query,_that.season,_that.guests,_that.minPrice,_that.maxPrice);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  Season? season,  int? guests,  double? minPrice,  double? maxPrice)?  $default,) {final _that = this;
switch (_that) {
case _DestinationFilter() when $default != null:
return $default(_that.query,_that.season,_that.guests,_that.minPrice,_that.maxPrice);case _:
  return null;

}
}

}

/// @nodoc


class _DestinationFilter extends DestinationFilter {
  const _DestinationFilter({this.query = '', this.season, this.guests, this.minPrice, this.maxPrice}): super._();
  

@override@JsonKey() final  String query;
@override final  Season? season;
@override final  int? guests;
@override final  double? minPrice;
@override final  double? maxPrice;

/// Create a copy of DestinationFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DestinationFilterCopyWith<_DestinationFilter> get copyWith => __$DestinationFilterCopyWithImpl<_DestinationFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DestinationFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.season, season) || other.season == season)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice));
}


@override
int get hashCode => Object.hash(runtimeType,query,season,guests,minPrice,maxPrice);

@override
String toString() {
  return 'DestinationFilter(query: $query, season: $season, guests: $guests, minPrice: $minPrice, maxPrice: $maxPrice)';
}


}

/// @nodoc
abstract mixin class _$DestinationFilterCopyWith<$Res> implements $DestinationFilterCopyWith<$Res> {
  factory _$DestinationFilterCopyWith(_DestinationFilter value, $Res Function(_DestinationFilter) _then) = __$DestinationFilterCopyWithImpl;
@override @useResult
$Res call({
 String query, Season? season, int? guests, double? minPrice, double? maxPrice
});




}
/// @nodoc
class __$DestinationFilterCopyWithImpl<$Res>
    implements _$DestinationFilterCopyWith<$Res> {
  __$DestinationFilterCopyWithImpl(this._self, this._then);

  final _DestinationFilter _self;
  final $Res Function(_DestinationFilter) _then;

/// Create a copy of DestinationFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? season = freezed,Object? guests = freezed,Object? minPrice = freezed,Object? maxPrice = freezed,}) {
  return _then(_DestinationFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as Season?,guests: freezed == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int?,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
