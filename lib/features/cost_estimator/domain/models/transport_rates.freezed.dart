// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transport_rates.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModeRate {

 int? get perPersonPerKm;// bus, train
 int? get basePerPerson;// plane (giá vé khứ hồi /2)
 int? get perVehicleKm;// selfDrive
 int? get vehicleCapacity;// selfDrive
 int? get minDistanceKm;
/// Create a copy of ModeRate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModeRateCopyWith<ModeRate> get copyWith => _$ModeRateCopyWithImpl<ModeRate>(this as ModeRate, _$identity);

  /// Serializes this ModeRate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModeRate&&(identical(other.perPersonPerKm, perPersonPerKm) || other.perPersonPerKm == perPersonPerKm)&&(identical(other.basePerPerson, basePerPerson) || other.basePerPerson == basePerPerson)&&(identical(other.perVehicleKm, perVehicleKm) || other.perVehicleKm == perVehicleKm)&&(identical(other.vehicleCapacity, vehicleCapacity) || other.vehicleCapacity == vehicleCapacity)&&(identical(other.minDistanceKm, minDistanceKm) || other.minDistanceKm == minDistanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,perPersonPerKm,basePerPerson,perVehicleKm,vehicleCapacity,minDistanceKm);

@override
String toString() {
  return 'ModeRate(perPersonPerKm: $perPersonPerKm, basePerPerson: $basePerPerson, perVehicleKm: $perVehicleKm, vehicleCapacity: $vehicleCapacity, minDistanceKm: $minDistanceKm)';
}


}

/// @nodoc
abstract mixin class $ModeRateCopyWith<$Res>  {
  factory $ModeRateCopyWith(ModeRate value, $Res Function(ModeRate) _then) = _$ModeRateCopyWithImpl;
@useResult
$Res call({
 int? perPersonPerKm, int? basePerPerson, int? perVehicleKm, int? vehicleCapacity, int? minDistanceKm
});




}
/// @nodoc
class _$ModeRateCopyWithImpl<$Res>
    implements $ModeRateCopyWith<$Res> {
  _$ModeRateCopyWithImpl(this._self, this._then);

  final ModeRate _self;
  final $Res Function(ModeRate) _then;

/// Create a copy of ModeRate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perPersonPerKm = freezed,Object? basePerPerson = freezed,Object? perVehicleKm = freezed,Object? vehicleCapacity = freezed,Object? minDistanceKm = freezed,}) {
  return _then(_self.copyWith(
perPersonPerKm: freezed == perPersonPerKm ? _self.perPersonPerKm : perPersonPerKm // ignore: cast_nullable_to_non_nullable
as int?,basePerPerson: freezed == basePerPerson ? _self.basePerPerson : basePerPerson // ignore: cast_nullable_to_non_nullable
as int?,perVehicleKm: freezed == perVehicleKm ? _self.perVehicleKm : perVehicleKm // ignore: cast_nullable_to_non_nullable
as int?,vehicleCapacity: freezed == vehicleCapacity ? _self.vehicleCapacity : vehicleCapacity // ignore: cast_nullable_to_non_nullable
as int?,minDistanceKm: freezed == minDistanceKm ? _self.minDistanceKm : minDistanceKm // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ModeRate].
extension ModeRatePatterns on ModeRate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModeRate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModeRate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModeRate value)  $default,){
final _that = this;
switch (_that) {
case _ModeRate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModeRate value)?  $default,){
final _that = this;
switch (_that) {
case _ModeRate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? perPersonPerKm,  int? basePerPerson,  int? perVehicleKm,  int? vehicleCapacity,  int? minDistanceKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModeRate() when $default != null:
return $default(_that.perPersonPerKm,_that.basePerPerson,_that.perVehicleKm,_that.vehicleCapacity,_that.minDistanceKm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? perPersonPerKm,  int? basePerPerson,  int? perVehicleKm,  int? vehicleCapacity,  int? minDistanceKm)  $default,) {final _that = this;
switch (_that) {
case _ModeRate():
return $default(_that.perPersonPerKm,_that.basePerPerson,_that.perVehicleKm,_that.vehicleCapacity,_that.minDistanceKm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? perPersonPerKm,  int? basePerPerson,  int? perVehicleKm,  int? vehicleCapacity,  int? minDistanceKm)?  $default,) {final _that = this;
switch (_that) {
case _ModeRate() when $default != null:
return $default(_that.perPersonPerKm,_that.basePerPerson,_that.perVehicleKm,_that.vehicleCapacity,_that.minDistanceKm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ModeRate implements ModeRate {
  const _ModeRate({this.perPersonPerKm, this.basePerPerson, this.perVehicleKm, this.vehicleCapacity, this.minDistanceKm});
  factory _ModeRate.fromJson(Map<String, dynamic> json) => _$ModeRateFromJson(json);

@override final  int? perPersonPerKm;
// bus, train
@override final  int? basePerPerson;
// plane (giá vé khứ hồi /2)
@override final  int? perVehicleKm;
// selfDrive
@override final  int? vehicleCapacity;
// selfDrive
@override final  int? minDistanceKm;

/// Create a copy of ModeRate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModeRateCopyWith<_ModeRate> get copyWith => __$ModeRateCopyWithImpl<_ModeRate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ModeRateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModeRate&&(identical(other.perPersonPerKm, perPersonPerKm) || other.perPersonPerKm == perPersonPerKm)&&(identical(other.basePerPerson, basePerPerson) || other.basePerPerson == basePerPerson)&&(identical(other.perVehicleKm, perVehicleKm) || other.perVehicleKm == perVehicleKm)&&(identical(other.vehicleCapacity, vehicleCapacity) || other.vehicleCapacity == vehicleCapacity)&&(identical(other.minDistanceKm, minDistanceKm) || other.minDistanceKm == minDistanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,perPersonPerKm,basePerPerson,perVehicleKm,vehicleCapacity,minDistanceKm);

@override
String toString() {
  return 'ModeRate(perPersonPerKm: $perPersonPerKm, basePerPerson: $basePerPerson, perVehicleKm: $perVehicleKm, vehicleCapacity: $vehicleCapacity, minDistanceKm: $minDistanceKm)';
}


}

/// @nodoc
abstract mixin class _$ModeRateCopyWith<$Res> implements $ModeRateCopyWith<$Res> {
  factory _$ModeRateCopyWith(_ModeRate value, $Res Function(_ModeRate) _then) = __$ModeRateCopyWithImpl;
@override @useResult
$Res call({
 int? perPersonPerKm, int? basePerPerson, int? perVehicleKm, int? vehicleCapacity, int? minDistanceKm
});




}
/// @nodoc
class __$ModeRateCopyWithImpl<$Res>
    implements _$ModeRateCopyWith<$Res> {
  __$ModeRateCopyWithImpl(this._self, this._then);

  final _ModeRate _self;
  final $Res Function(_ModeRate) _then;

/// Create a copy of ModeRate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perPersonPerKm = freezed,Object? basePerPerson = freezed,Object? perVehicleKm = freezed,Object? vehicleCapacity = freezed,Object? minDistanceKm = freezed,}) {
  return _then(_ModeRate(
perPersonPerKm: freezed == perPersonPerKm ? _self.perPersonPerKm : perPersonPerKm // ignore: cast_nullable_to_non_nullable
as int?,basePerPerson: freezed == basePerPerson ? _self.basePerPerson : basePerPerson // ignore: cast_nullable_to_non_nullable
as int?,perVehicleKm: freezed == perVehicleKm ? _self.perVehicleKm : perVehicleKm // ignore: cast_nullable_to_non_nullable
as int?,vehicleCapacity: freezed == vehicleCapacity ? _self.vehicleCapacity : vehicleCapacity // ignore: cast_nullable_to_non_nullable
as int?,minDistanceKm: freezed == minDistanceKm ? _self.minDistanceKm : minDistanceKm // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TransportRates {

 ModeRate get bus; ModeRate get train; ModeRate get plane; ModeRate get selfDrive;
/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransportRatesCopyWith<TransportRates> get copyWith => _$TransportRatesCopyWithImpl<TransportRates>(this as TransportRates, _$identity);

  /// Serializes this TransportRates to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransportRates&&(identical(other.bus, bus) || other.bus == bus)&&(identical(other.train, train) || other.train == train)&&(identical(other.plane, plane) || other.plane == plane)&&(identical(other.selfDrive, selfDrive) || other.selfDrive == selfDrive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bus,train,plane,selfDrive);

@override
String toString() {
  return 'TransportRates(bus: $bus, train: $train, plane: $plane, selfDrive: $selfDrive)';
}


}

/// @nodoc
abstract mixin class $TransportRatesCopyWith<$Res>  {
  factory $TransportRatesCopyWith(TransportRates value, $Res Function(TransportRates) _then) = _$TransportRatesCopyWithImpl;
@useResult
$Res call({
 ModeRate bus, ModeRate train, ModeRate plane, ModeRate selfDrive
});


$ModeRateCopyWith<$Res> get bus;$ModeRateCopyWith<$Res> get train;$ModeRateCopyWith<$Res> get plane;$ModeRateCopyWith<$Res> get selfDrive;

}
/// @nodoc
class _$TransportRatesCopyWithImpl<$Res>
    implements $TransportRatesCopyWith<$Res> {
  _$TransportRatesCopyWithImpl(this._self, this._then);

  final TransportRates _self;
  final $Res Function(TransportRates) _then;

/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bus = null,Object? train = null,Object? plane = null,Object? selfDrive = null,}) {
  return _then(_self.copyWith(
bus: null == bus ? _self.bus : bus // ignore: cast_nullable_to_non_nullable
as ModeRate,train: null == train ? _self.train : train // ignore: cast_nullable_to_non_nullable
as ModeRate,plane: null == plane ? _self.plane : plane // ignore: cast_nullable_to_non_nullable
as ModeRate,selfDrive: null == selfDrive ? _self.selfDrive : selfDrive // ignore: cast_nullable_to_non_nullable
as ModeRate,
  ));
}
/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get bus {
  
  return $ModeRateCopyWith<$Res>(_self.bus, (value) {
    return _then(_self.copyWith(bus: value));
  });
}/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get train {
  
  return $ModeRateCopyWith<$Res>(_self.train, (value) {
    return _then(_self.copyWith(train: value));
  });
}/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get plane {
  
  return $ModeRateCopyWith<$Res>(_self.plane, (value) {
    return _then(_self.copyWith(plane: value));
  });
}/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get selfDrive {
  
  return $ModeRateCopyWith<$Res>(_self.selfDrive, (value) {
    return _then(_self.copyWith(selfDrive: value));
  });
}
}


/// Adds pattern-matching-related methods to [TransportRates].
extension TransportRatesPatterns on TransportRates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransportRates value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransportRates() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransportRates value)  $default,){
final _that = this;
switch (_that) {
case _TransportRates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransportRates value)?  $default,){
final _that = this;
switch (_that) {
case _TransportRates() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ModeRate bus,  ModeRate train,  ModeRate plane,  ModeRate selfDrive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransportRates() when $default != null:
return $default(_that.bus,_that.train,_that.plane,_that.selfDrive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ModeRate bus,  ModeRate train,  ModeRate plane,  ModeRate selfDrive)  $default,) {final _that = this;
switch (_that) {
case _TransportRates():
return $default(_that.bus,_that.train,_that.plane,_that.selfDrive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ModeRate bus,  ModeRate train,  ModeRate plane,  ModeRate selfDrive)?  $default,) {final _that = this;
switch (_that) {
case _TransportRates() when $default != null:
return $default(_that.bus,_that.train,_that.plane,_that.selfDrive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransportRates implements TransportRates {
  const _TransportRates({required this.bus, required this.train, required this.plane, required this.selfDrive});
  factory _TransportRates.fromJson(Map<String, dynamic> json) => _$TransportRatesFromJson(json);

@override final  ModeRate bus;
@override final  ModeRate train;
@override final  ModeRate plane;
@override final  ModeRate selfDrive;

/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransportRatesCopyWith<_TransportRates> get copyWith => __$TransportRatesCopyWithImpl<_TransportRates>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransportRatesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransportRates&&(identical(other.bus, bus) || other.bus == bus)&&(identical(other.train, train) || other.train == train)&&(identical(other.plane, plane) || other.plane == plane)&&(identical(other.selfDrive, selfDrive) || other.selfDrive == selfDrive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bus,train,plane,selfDrive);

@override
String toString() {
  return 'TransportRates(bus: $bus, train: $train, plane: $plane, selfDrive: $selfDrive)';
}


}

/// @nodoc
abstract mixin class _$TransportRatesCopyWith<$Res> implements $TransportRatesCopyWith<$Res> {
  factory _$TransportRatesCopyWith(_TransportRates value, $Res Function(_TransportRates) _then) = __$TransportRatesCopyWithImpl;
@override @useResult
$Res call({
 ModeRate bus, ModeRate train, ModeRate plane, ModeRate selfDrive
});


@override $ModeRateCopyWith<$Res> get bus;@override $ModeRateCopyWith<$Res> get train;@override $ModeRateCopyWith<$Res> get plane;@override $ModeRateCopyWith<$Res> get selfDrive;

}
/// @nodoc
class __$TransportRatesCopyWithImpl<$Res>
    implements _$TransportRatesCopyWith<$Res> {
  __$TransportRatesCopyWithImpl(this._self, this._then);

  final _TransportRates _self;
  final $Res Function(_TransportRates) _then;

/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bus = null,Object? train = null,Object? plane = null,Object? selfDrive = null,}) {
  return _then(_TransportRates(
bus: null == bus ? _self.bus : bus // ignore: cast_nullable_to_non_nullable
as ModeRate,train: null == train ? _self.train : train // ignore: cast_nullable_to_non_nullable
as ModeRate,plane: null == plane ? _self.plane : plane // ignore: cast_nullable_to_non_nullable
as ModeRate,selfDrive: null == selfDrive ? _self.selfDrive : selfDrive // ignore: cast_nullable_to_non_nullable
as ModeRate,
  ));
}

/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get bus {
  
  return $ModeRateCopyWith<$Res>(_self.bus, (value) {
    return _then(_self.copyWith(bus: value));
  });
}/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get train {
  
  return $ModeRateCopyWith<$Res>(_self.train, (value) {
    return _then(_self.copyWith(train: value));
  });
}/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get plane {
  
  return $ModeRateCopyWith<$Res>(_self.plane, (value) {
    return _then(_self.copyWith(plane: value));
  });
}/// Create a copy of TransportRates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModeRateCopyWith<$Res> get selfDrive {
  
  return $ModeRateCopyWith<$Res>(_self.selfDrive, (value) {
    return _then(_self.copyWith(selfDrive: value));
  });
}
}


/// @nodoc
mixin _$PricingConfig {

 int get coinsPerReview; int get signupBonus; TransportRates get transportRates;
/// Create a copy of PricingConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PricingConfigCopyWith<PricingConfig> get copyWith => _$PricingConfigCopyWithImpl<PricingConfig>(this as PricingConfig, _$identity);

  /// Serializes this PricingConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PricingConfig&&(identical(other.coinsPerReview, coinsPerReview) || other.coinsPerReview == coinsPerReview)&&(identical(other.signupBonus, signupBonus) || other.signupBonus == signupBonus)&&(identical(other.transportRates, transportRates) || other.transportRates == transportRates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coinsPerReview,signupBonus,transportRates);

@override
String toString() {
  return 'PricingConfig(coinsPerReview: $coinsPerReview, signupBonus: $signupBonus, transportRates: $transportRates)';
}


}

/// @nodoc
abstract mixin class $PricingConfigCopyWith<$Res>  {
  factory $PricingConfigCopyWith(PricingConfig value, $Res Function(PricingConfig) _then) = _$PricingConfigCopyWithImpl;
@useResult
$Res call({
 int coinsPerReview, int signupBonus, TransportRates transportRates
});


$TransportRatesCopyWith<$Res> get transportRates;

}
/// @nodoc
class _$PricingConfigCopyWithImpl<$Res>
    implements $PricingConfigCopyWith<$Res> {
  _$PricingConfigCopyWithImpl(this._self, this._then);

  final PricingConfig _self;
  final $Res Function(PricingConfig) _then;

/// Create a copy of PricingConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coinsPerReview = null,Object? signupBonus = null,Object? transportRates = null,}) {
  return _then(_self.copyWith(
coinsPerReview: null == coinsPerReview ? _self.coinsPerReview : coinsPerReview // ignore: cast_nullable_to_non_nullable
as int,signupBonus: null == signupBonus ? _self.signupBonus : signupBonus // ignore: cast_nullable_to_non_nullable
as int,transportRates: null == transportRates ? _self.transportRates : transportRates // ignore: cast_nullable_to_non_nullable
as TransportRates,
  ));
}
/// Create a copy of PricingConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransportRatesCopyWith<$Res> get transportRates {
  
  return $TransportRatesCopyWith<$Res>(_self.transportRates, (value) {
    return _then(_self.copyWith(transportRates: value));
  });
}
}


/// Adds pattern-matching-related methods to [PricingConfig].
extension PricingConfigPatterns on PricingConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PricingConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PricingConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PricingConfig value)  $default,){
final _that = this;
switch (_that) {
case _PricingConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PricingConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PricingConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int coinsPerReview,  int signupBonus,  TransportRates transportRates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PricingConfig() when $default != null:
return $default(_that.coinsPerReview,_that.signupBonus,_that.transportRates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int coinsPerReview,  int signupBonus,  TransportRates transportRates)  $default,) {final _that = this;
switch (_that) {
case _PricingConfig():
return $default(_that.coinsPerReview,_that.signupBonus,_that.transportRates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int coinsPerReview,  int signupBonus,  TransportRates transportRates)?  $default,) {final _that = this;
switch (_that) {
case _PricingConfig() when $default != null:
return $default(_that.coinsPerReview,_that.signupBonus,_that.transportRates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PricingConfig implements PricingConfig {
  const _PricingConfig({required this.coinsPerReview, required this.signupBonus, required this.transportRates});
  factory _PricingConfig.fromJson(Map<String, dynamic> json) => _$PricingConfigFromJson(json);

@override final  int coinsPerReview;
@override final  int signupBonus;
@override final  TransportRates transportRates;

/// Create a copy of PricingConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PricingConfigCopyWith<_PricingConfig> get copyWith => __$PricingConfigCopyWithImpl<_PricingConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PricingConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PricingConfig&&(identical(other.coinsPerReview, coinsPerReview) || other.coinsPerReview == coinsPerReview)&&(identical(other.signupBonus, signupBonus) || other.signupBonus == signupBonus)&&(identical(other.transportRates, transportRates) || other.transportRates == transportRates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coinsPerReview,signupBonus,transportRates);

@override
String toString() {
  return 'PricingConfig(coinsPerReview: $coinsPerReview, signupBonus: $signupBonus, transportRates: $transportRates)';
}


}

/// @nodoc
abstract mixin class _$PricingConfigCopyWith<$Res> implements $PricingConfigCopyWith<$Res> {
  factory _$PricingConfigCopyWith(_PricingConfig value, $Res Function(_PricingConfig) _then) = __$PricingConfigCopyWithImpl;
@override @useResult
$Res call({
 int coinsPerReview, int signupBonus, TransportRates transportRates
});


@override $TransportRatesCopyWith<$Res> get transportRates;

}
/// @nodoc
class __$PricingConfigCopyWithImpl<$Res>
    implements _$PricingConfigCopyWith<$Res> {
  __$PricingConfigCopyWithImpl(this._self, this._then);

  final _PricingConfig _self;
  final $Res Function(_PricingConfig) _then;

/// Create a copy of PricingConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coinsPerReview = null,Object? signupBonus = null,Object? transportRates = null,}) {
  return _then(_PricingConfig(
coinsPerReview: null == coinsPerReview ? _self.coinsPerReview : coinsPerReview // ignore: cast_nullable_to_non_nullable
as int,signupBonus: null == signupBonus ? _self.signupBonus : signupBonus // ignore: cast_nullable_to_non_nullable
as int,transportRates: null == transportRates ? _self.transportRates : transportRates // ignore: cast_nullable_to_non_nullable
as TransportRates,
  ));
}

/// Create a copy of PricingConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransportRatesCopyWith<$Res> get transportRates {
  
  return $TransportRatesCopyWith<$Res>(_self.transportRates, (value) {
    return _then(_self.copyWith(transportRates: value));
  });
}
}

// dart format on
