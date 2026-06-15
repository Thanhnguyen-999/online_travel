// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cost_estimate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CostLineItem {

 String get label; int get amount; String get note;
/// Create a copy of CostLineItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostLineItemCopyWith<CostLineItem> get copyWith => _$CostLineItemCopyWithImpl<CostLineItem>(this as CostLineItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostLineItem&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,label,amount,note);

@override
String toString() {
  return 'CostLineItem(label: $label, amount: $amount, note: $note)';
}


}

/// @nodoc
abstract mixin class $CostLineItemCopyWith<$Res>  {
  factory $CostLineItemCopyWith(CostLineItem value, $Res Function(CostLineItem) _then) = _$CostLineItemCopyWithImpl;
@useResult
$Res call({
 String label, int amount, String note
});




}
/// @nodoc
class _$CostLineItemCopyWithImpl<$Res>
    implements $CostLineItemCopyWith<$Res> {
  _$CostLineItemCopyWithImpl(this._self, this._then);

  final CostLineItem _self;
  final $Res Function(CostLineItem) _then;

/// Create a copy of CostLineItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? amount = null,Object? note = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CostLineItem].
extension CostLineItemPatterns on CostLineItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostLineItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostLineItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostLineItem value)  $default,){
final _that = this;
switch (_that) {
case _CostLineItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostLineItem value)?  $default,){
final _that = this;
switch (_that) {
case _CostLineItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  int amount,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostLineItem() when $default != null:
return $default(_that.label,_that.amount,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  int amount,  String note)  $default,) {final _that = this;
switch (_that) {
case _CostLineItem():
return $default(_that.label,_that.amount,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  int amount,  String note)?  $default,) {final _that = this;
switch (_that) {
case _CostLineItem() when $default != null:
return $default(_that.label,_that.amount,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _CostLineItem implements CostLineItem {
  const _CostLineItem({required this.label, required this.amount, required this.note});
  

@override final  String label;
@override final  int amount;
@override final  String note;

/// Create a copy of CostLineItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostLineItemCopyWith<_CostLineItem> get copyWith => __$CostLineItemCopyWithImpl<_CostLineItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostLineItem&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,label,amount,note);

@override
String toString() {
  return 'CostLineItem(label: $label, amount: $amount, note: $note)';
}


}

/// @nodoc
abstract mixin class _$CostLineItemCopyWith<$Res> implements $CostLineItemCopyWith<$Res> {
  factory _$CostLineItemCopyWith(_CostLineItem value, $Res Function(_CostLineItem) _then) = __$CostLineItemCopyWithImpl;
@override @useResult
$Res call({
 String label, int amount, String note
});




}
/// @nodoc
class __$CostLineItemCopyWithImpl<$Res>
    implements _$CostLineItemCopyWith<$Res> {
  __$CostLineItemCopyWithImpl(this._self, this._then);

  final _CostLineItem _self;
  final $Res Function(_CostLineItem) _then;

/// Create a copy of CostLineItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? amount = null,Object? note = null,}) {
  return _then(_CostLineItem(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CostEstimate {

 TripPlan get plan; int get transportCost; int get hotelCost; int get foodCost; int get entertainmentCost; int get total; int get perPerson; List<CostLineItem> get lines;
/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostEstimateCopyWith<CostEstimate> get copyWith => _$CostEstimateCopyWithImpl<CostEstimate>(this as CostEstimate, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostEstimate&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.transportCost, transportCost) || other.transportCost == transportCost)&&(identical(other.hotelCost, hotelCost) || other.hotelCost == hotelCost)&&(identical(other.foodCost, foodCost) || other.foodCost == foodCost)&&(identical(other.entertainmentCost, entertainmentCost) || other.entertainmentCost == entertainmentCost)&&(identical(other.total, total) || other.total == total)&&(identical(other.perPerson, perPerson) || other.perPerson == perPerson)&&const DeepCollectionEquality().equals(other.lines, lines));
}


@override
int get hashCode => Object.hash(runtimeType,plan,transportCost,hotelCost,foodCost,entertainmentCost,total,perPerson,const DeepCollectionEquality().hash(lines));

@override
String toString() {
  return 'CostEstimate(plan: $plan, transportCost: $transportCost, hotelCost: $hotelCost, foodCost: $foodCost, entertainmentCost: $entertainmentCost, total: $total, perPerson: $perPerson, lines: $lines)';
}


}

/// @nodoc
abstract mixin class $CostEstimateCopyWith<$Res>  {
  factory $CostEstimateCopyWith(CostEstimate value, $Res Function(CostEstimate) _then) = _$CostEstimateCopyWithImpl;
@useResult
$Res call({
 TripPlan plan, int transportCost, int hotelCost, int foodCost, int entertainmentCost, int total, int perPerson, List<CostLineItem> lines
});


$TripPlanCopyWith<$Res> get plan;

}
/// @nodoc
class _$CostEstimateCopyWithImpl<$Res>
    implements $CostEstimateCopyWith<$Res> {
  _$CostEstimateCopyWithImpl(this._self, this._then);

  final CostEstimate _self;
  final $Res Function(CostEstimate) _then;

/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plan = null,Object? transportCost = null,Object? hotelCost = null,Object? foodCost = null,Object? entertainmentCost = null,Object? total = null,Object? perPerson = null,Object? lines = null,}) {
  return _then(_self.copyWith(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as TripPlan,transportCost: null == transportCost ? _self.transportCost : transportCost // ignore: cast_nullable_to_non_nullable
as int,hotelCost: null == hotelCost ? _self.hotelCost : hotelCost // ignore: cast_nullable_to_non_nullable
as int,foodCost: null == foodCost ? _self.foodCost : foodCost // ignore: cast_nullable_to_non_nullable
as int,entertainmentCost: null == entertainmentCost ? _self.entertainmentCost : entertainmentCost // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,perPerson: null == perPerson ? _self.perPerson : perPerson // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<CostLineItem>,
  ));
}
/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripPlanCopyWith<$Res> get plan {
  
  return $TripPlanCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [CostEstimate].
extension CostEstimatePatterns on CostEstimate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostEstimate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostEstimate value)  $default,){
final _that = this;
switch (_that) {
case _CostEstimate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostEstimate value)?  $default,){
final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TripPlan plan,  int transportCost,  int hotelCost,  int foodCost,  int entertainmentCost,  int total,  int perPerson,  List<CostLineItem> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
return $default(_that.plan,_that.transportCost,_that.hotelCost,_that.foodCost,_that.entertainmentCost,_that.total,_that.perPerson,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TripPlan plan,  int transportCost,  int hotelCost,  int foodCost,  int entertainmentCost,  int total,  int perPerson,  List<CostLineItem> lines)  $default,) {final _that = this;
switch (_that) {
case _CostEstimate():
return $default(_that.plan,_that.transportCost,_that.hotelCost,_that.foodCost,_that.entertainmentCost,_that.total,_that.perPerson,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TripPlan plan,  int transportCost,  int hotelCost,  int foodCost,  int entertainmentCost,  int total,  int perPerson,  List<CostLineItem> lines)?  $default,) {final _that = this;
switch (_that) {
case _CostEstimate() when $default != null:
return $default(_that.plan,_that.transportCost,_that.hotelCost,_that.foodCost,_that.entertainmentCost,_that.total,_that.perPerson,_that.lines);case _:
  return null;

}
}

}

/// @nodoc


class _CostEstimate implements CostEstimate {
  const _CostEstimate({required this.plan, required this.transportCost, required this.hotelCost, required this.foodCost, required this.entertainmentCost, required this.total, required this.perPerson, required final  List<CostLineItem> lines}): _lines = lines;
  

@override final  TripPlan plan;
@override final  int transportCost;
@override final  int hotelCost;
@override final  int foodCost;
@override final  int entertainmentCost;
@override final  int total;
@override final  int perPerson;
 final  List<CostLineItem> _lines;
@override List<CostLineItem> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostEstimateCopyWith<_CostEstimate> get copyWith => __$CostEstimateCopyWithImpl<_CostEstimate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostEstimate&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.transportCost, transportCost) || other.transportCost == transportCost)&&(identical(other.hotelCost, hotelCost) || other.hotelCost == hotelCost)&&(identical(other.foodCost, foodCost) || other.foodCost == foodCost)&&(identical(other.entertainmentCost, entertainmentCost) || other.entertainmentCost == entertainmentCost)&&(identical(other.total, total) || other.total == total)&&(identical(other.perPerson, perPerson) || other.perPerson == perPerson)&&const DeepCollectionEquality().equals(other._lines, _lines));
}


@override
int get hashCode => Object.hash(runtimeType,plan,transportCost,hotelCost,foodCost,entertainmentCost,total,perPerson,const DeepCollectionEquality().hash(_lines));

@override
String toString() {
  return 'CostEstimate(plan: $plan, transportCost: $transportCost, hotelCost: $hotelCost, foodCost: $foodCost, entertainmentCost: $entertainmentCost, total: $total, perPerson: $perPerson, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$CostEstimateCopyWith<$Res> implements $CostEstimateCopyWith<$Res> {
  factory _$CostEstimateCopyWith(_CostEstimate value, $Res Function(_CostEstimate) _then) = __$CostEstimateCopyWithImpl;
@override @useResult
$Res call({
 TripPlan plan, int transportCost, int hotelCost, int foodCost, int entertainmentCost, int total, int perPerson, List<CostLineItem> lines
});


@override $TripPlanCopyWith<$Res> get plan;

}
/// @nodoc
class __$CostEstimateCopyWithImpl<$Res>
    implements _$CostEstimateCopyWith<$Res> {
  __$CostEstimateCopyWithImpl(this._self, this._then);

  final _CostEstimate _self;
  final $Res Function(_CostEstimate) _then;

/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plan = null,Object? transportCost = null,Object? hotelCost = null,Object? foodCost = null,Object? entertainmentCost = null,Object? total = null,Object? perPerson = null,Object? lines = null,}) {
  return _then(_CostEstimate(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as TripPlan,transportCost: null == transportCost ? _self.transportCost : transportCost // ignore: cast_nullable_to_non_nullable
as int,hotelCost: null == hotelCost ? _self.hotelCost : hotelCost // ignore: cast_nullable_to_non_nullable
as int,foodCost: null == foodCost ? _self.foodCost : foodCost // ignore: cast_nullable_to_non_nullable
as int,entertainmentCost: null == entertainmentCost ? _self.entertainmentCost : entertainmentCost // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,perPerson: null == perPerson ? _self.perPerson : perPerson // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<CostLineItem>,
  ));
}

/// Create a copy of CostEstimate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripPlanCopyWith<$Res> get plan {
  
  return $TripPlanCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}

// dart format on
