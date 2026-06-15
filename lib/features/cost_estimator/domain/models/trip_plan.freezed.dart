// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TripPlan {

 String get destinationId; DepartureCity get departureCity; TransportMode get transportMode; int get guests; int get days; DateTime? get startDate;
/// Create a copy of TripPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripPlanCopyWith<TripPlan> get copyWith => _$TripPlanCopyWithImpl<TripPlan>(this as TripPlan, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripPlan&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.departureCity, departureCity) || other.departureCity == departureCity)&&(identical(other.transportMode, transportMode) || other.transportMode == transportMode)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.days, days) || other.days == days)&&(identical(other.startDate, startDate) || other.startDate == startDate));
}


@override
int get hashCode => Object.hash(runtimeType,destinationId,departureCity,transportMode,guests,days,startDate);

@override
String toString() {
  return 'TripPlan(destinationId: $destinationId, departureCity: $departureCity, transportMode: $transportMode, guests: $guests, days: $days, startDate: $startDate)';
}


}

/// @nodoc
abstract mixin class $TripPlanCopyWith<$Res>  {
  factory $TripPlanCopyWith(TripPlan value, $Res Function(TripPlan) _then) = _$TripPlanCopyWithImpl;
@useResult
$Res call({
 String destinationId, DepartureCity departureCity, TransportMode transportMode, int guests, int days, DateTime? startDate
});




}
/// @nodoc
class _$TripPlanCopyWithImpl<$Res>
    implements $TripPlanCopyWith<$Res> {
  _$TripPlanCopyWithImpl(this._self, this._then);

  final TripPlan _self;
  final $Res Function(TripPlan) _then;

/// Create a copy of TripPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? destinationId = null,Object? departureCity = null,Object? transportMode = null,Object? guests = null,Object? days = null,Object? startDate = freezed,}) {
  return _then(_self.copyWith(
destinationId: null == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String,departureCity: null == departureCity ? _self.departureCity : departureCity // ignore: cast_nullable_to_non_nullable
as DepartureCity,transportMode: null == transportMode ? _self.transportMode : transportMode // ignore: cast_nullable_to_non_nullable
as TransportMode,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripPlan].
extension TripPlanPatterns on TripPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripPlan value)  $default,){
final _that = this;
switch (_that) {
case _TripPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripPlan value)?  $default,){
final _that = this;
switch (_that) {
case _TripPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String destinationId,  DepartureCity departureCity,  TransportMode transportMode,  int guests,  int days,  DateTime? startDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripPlan() when $default != null:
return $default(_that.destinationId,_that.departureCity,_that.transportMode,_that.guests,_that.days,_that.startDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String destinationId,  DepartureCity departureCity,  TransportMode transportMode,  int guests,  int days,  DateTime? startDate)  $default,) {final _that = this;
switch (_that) {
case _TripPlan():
return $default(_that.destinationId,_that.departureCity,_that.transportMode,_that.guests,_that.days,_that.startDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String destinationId,  DepartureCity departureCity,  TransportMode transportMode,  int guests,  int days,  DateTime? startDate)?  $default,) {final _that = this;
switch (_that) {
case _TripPlan() when $default != null:
return $default(_that.destinationId,_that.departureCity,_that.transportMode,_that.guests,_that.days,_that.startDate);case _:
  return null;

}
}

}

/// @nodoc


class _TripPlan extends TripPlan {
  const _TripPlan({required this.destinationId, required this.departureCity, required this.transportMode, required this.guests, required this.days, this.startDate}): super._();
  

@override final  String destinationId;
@override final  DepartureCity departureCity;
@override final  TransportMode transportMode;
@override final  int guests;
@override final  int days;
@override final  DateTime? startDate;

/// Create a copy of TripPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripPlanCopyWith<_TripPlan> get copyWith => __$TripPlanCopyWithImpl<_TripPlan>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripPlan&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.departureCity, departureCity) || other.departureCity == departureCity)&&(identical(other.transportMode, transportMode) || other.transportMode == transportMode)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.days, days) || other.days == days)&&(identical(other.startDate, startDate) || other.startDate == startDate));
}


@override
int get hashCode => Object.hash(runtimeType,destinationId,departureCity,transportMode,guests,days,startDate);

@override
String toString() {
  return 'TripPlan(destinationId: $destinationId, departureCity: $departureCity, transportMode: $transportMode, guests: $guests, days: $days, startDate: $startDate)';
}


}

/// @nodoc
abstract mixin class _$TripPlanCopyWith<$Res> implements $TripPlanCopyWith<$Res> {
  factory _$TripPlanCopyWith(_TripPlan value, $Res Function(_TripPlan) _then) = __$TripPlanCopyWithImpl;
@override @useResult
$Res call({
 String destinationId, DepartureCity departureCity, TransportMode transportMode, int guests, int days, DateTime? startDate
});




}
/// @nodoc
class __$TripPlanCopyWithImpl<$Res>
    implements _$TripPlanCopyWith<$Res> {
  __$TripPlanCopyWithImpl(this._self, this._then);

  final _TripPlan _self;
  final $Res Function(_TripPlan) _then;

/// Create a copy of TripPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? destinationId = null,Object? departureCity = null,Object? transportMode = null,Object? guests = null,Object? days = null,Object? startDate = freezed,}) {
  return _then(_TripPlan(
destinationId: null == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String,departureCity: null == departureCity ? _self.departureCity : departureCity // ignore: cast_nullable_to_non_nullable
as DepartureCity,transportMode: null == transportMode ? _self.transportMode : transportMode // ignore: cast_nullable_to_non_nullable
as TransportMode,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
