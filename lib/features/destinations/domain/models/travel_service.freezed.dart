// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'travel_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TravelService {

 String get id; String get destinationId; ServiceType get type; String get name; String get description; String get address; String? get phone; int get priceMin; int get priceMax; String get priceUnit;// "đêm" / "suất" / "vé" / "chuyến"
 double get rating; int? get maxGuests; List<String> get amenities; List<MediaItem> get media;
/// Create a copy of TravelService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TravelServiceCopyWith<TravelService> get copyWith => _$TravelServiceCopyWithImpl<TravelService>(this as TravelService, _$identity);

  /// Serializes this TravelService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TravelService&&(identical(other.id, id) || other.id == id)&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.priceMin, priceMin) || other.priceMin == priceMin)&&(identical(other.priceMax, priceMax) || other.priceMax == priceMax)&&(identical(other.priceUnit, priceUnit) || other.priceUnit == priceUnit)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&const DeepCollectionEquality().equals(other.amenities, amenities)&&const DeepCollectionEquality().equals(other.media, media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,destinationId,type,name,description,address,phone,priceMin,priceMax,priceUnit,rating,maxGuests,const DeepCollectionEquality().hash(amenities),const DeepCollectionEquality().hash(media));

@override
String toString() {
  return 'TravelService(id: $id, destinationId: $destinationId, type: $type, name: $name, description: $description, address: $address, phone: $phone, priceMin: $priceMin, priceMax: $priceMax, priceUnit: $priceUnit, rating: $rating, maxGuests: $maxGuests, amenities: $amenities, media: $media)';
}


}

/// @nodoc
abstract mixin class $TravelServiceCopyWith<$Res>  {
  factory $TravelServiceCopyWith(TravelService value, $Res Function(TravelService) _then) = _$TravelServiceCopyWithImpl;
@useResult
$Res call({
 String id, String destinationId, ServiceType type, String name, String description, String address, String? phone, int priceMin, int priceMax, String priceUnit, double rating, int? maxGuests, List<String> amenities, List<MediaItem> media
});




}
/// @nodoc
class _$TravelServiceCopyWithImpl<$Res>
    implements $TravelServiceCopyWith<$Res> {
  _$TravelServiceCopyWithImpl(this._self, this._then);

  final TravelService _self;
  final $Res Function(TravelService) _then;

/// Create a copy of TravelService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? destinationId = null,Object? type = null,Object? name = null,Object? description = null,Object? address = null,Object? phone = freezed,Object? priceMin = null,Object? priceMax = null,Object? priceUnit = null,Object? rating = null,Object? maxGuests = freezed,Object? amenities = null,Object? media = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,destinationId: null == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ServiceType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,priceMin: null == priceMin ? _self.priceMin : priceMin // ignore: cast_nullable_to_non_nullable
as int,priceMax: null == priceMax ? _self.priceMax : priceMax // ignore: cast_nullable_to_non_nullable
as int,priceUnit: null == priceUnit ? _self.priceUnit : priceUnit // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,maxGuests: freezed == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [TravelService].
extension TravelServicePatterns on TravelService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TravelService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TravelService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TravelService value)  $default,){
final _that = this;
switch (_that) {
case _TravelService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TravelService value)?  $default,){
final _that = this;
switch (_that) {
case _TravelService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String destinationId,  ServiceType type,  String name,  String description,  String address,  String? phone,  int priceMin,  int priceMax,  String priceUnit,  double rating,  int? maxGuests,  List<String> amenities,  List<MediaItem> media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TravelService() when $default != null:
return $default(_that.id,_that.destinationId,_that.type,_that.name,_that.description,_that.address,_that.phone,_that.priceMin,_that.priceMax,_that.priceUnit,_that.rating,_that.maxGuests,_that.amenities,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String destinationId,  ServiceType type,  String name,  String description,  String address,  String? phone,  int priceMin,  int priceMax,  String priceUnit,  double rating,  int? maxGuests,  List<String> amenities,  List<MediaItem> media)  $default,) {final _that = this;
switch (_that) {
case _TravelService():
return $default(_that.id,_that.destinationId,_that.type,_that.name,_that.description,_that.address,_that.phone,_that.priceMin,_that.priceMax,_that.priceUnit,_that.rating,_that.maxGuests,_that.amenities,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String destinationId,  ServiceType type,  String name,  String description,  String address,  String? phone,  int priceMin,  int priceMax,  String priceUnit,  double rating,  int? maxGuests,  List<String> amenities,  List<MediaItem> media)?  $default,) {final _that = this;
switch (_that) {
case _TravelService() when $default != null:
return $default(_that.id,_that.destinationId,_that.type,_that.name,_that.description,_that.address,_that.phone,_that.priceMin,_that.priceMax,_that.priceUnit,_that.rating,_that.maxGuests,_that.amenities,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TravelService implements TravelService {
  const _TravelService({required this.id, required this.destinationId, required this.type, required this.name, required this.description, required this.address, this.phone, required this.priceMin, required this.priceMax, required this.priceUnit, required this.rating, this.maxGuests, final  List<String> amenities = const <String>[], final  List<MediaItem> media = const <MediaItem>[]}): _amenities = amenities,_media = media;
  factory _TravelService.fromJson(Map<String, dynamic> json) => _$TravelServiceFromJson(json);

@override final  String id;
@override final  String destinationId;
@override final  ServiceType type;
@override final  String name;
@override final  String description;
@override final  String address;
@override final  String? phone;
@override final  int priceMin;
@override final  int priceMax;
@override final  String priceUnit;
// "đêm" / "suất" / "vé" / "chuyến"
@override final  double rating;
@override final  int? maxGuests;
 final  List<String> _amenities;
@override@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

 final  List<MediaItem> _media;
@override@JsonKey() List<MediaItem> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}


/// Create a copy of TravelService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TravelServiceCopyWith<_TravelService> get copyWith => __$TravelServiceCopyWithImpl<_TravelService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TravelServiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TravelService&&(identical(other.id, id) || other.id == id)&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.priceMin, priceMin) || other.priceMin == priceMin)&&(identical(other.priceMax, priceMax) || other.priceMax == priceMax)&&(identical(other.priceUnit, priceUnit) || other.priceUnit == priceUnit)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&const DeepCollectionEquality().equals(other._amenities, _amenities)&&const DeepCollectionEquality().equals(other._media, _media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,destinationId,type,name,description,address,phone,priceMin,priceMax,priceUnit,rating,maxGuests,const DeepCollectionEquality().hash(_amenities),const DeepCollectionEquality().hash(_media));

@override
String toString() {
  return 'TravelService(id: $id, destinationId: $destinationId, type: $type, name: $name, description: $description, address: $address, phone: $phone, priceMin: $priceMin, priceMax: $priceMax, priceUnit: $priceUnit, rating: $rating, maxGuests: $maxGuests, amenities: $amenities, media: $media)';
}


}

/// @nodoc
abstract mixin class _$TravelServiceCopyWith<$Res> implements $TravelServiceCopyWith<$Res> {
  factory _$TravelServiceCopyWith(_TravelService value, $Res Function(_TravelService) _then) = __$TravelServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String destinationId, ServiceType type, String name, String description, String address, String? phone, int priceMin, int priceMax, String priceUnit, double rating, int? maxGuests, List<String> amenities, List<MediaItem> media
});




}
/// @nodoc
class __$TravelServiceCopyWithImpl<$Res>
    implements _$TravelServiceCopyWith<$Res> {
  __$TravelServiceCopyWithImpl(this._self, this._then);

  final _TravelService _self;
  final $Res Function(_TravelService) _then;

/// Create a copy of TravelService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? destinationId = null,Object? type = null,Object? name = null,Object? description = null,Object? address = null,Object? phone = freezed,Object? priceMin = null,Object? priceMax = null,Object? priceUnit = null,Object? rating = null,Object? maxGuests = freezed,Object? amenities = null,Object? media = null,}) {
  return _then(_TravelService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,destinationId: null == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ServiceType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,priceMin: null == priceMin ? _self.priceMin : priceMin // ignore: cast_nullable_to_non_nullable
as int,priceMax: null == priceMax ? _self.priceMax : priceMax // ignore: cast_nullable_to_non_nullable
as int,priceUnit: null == priceUnit ? _self.priceUnit : priceUnit // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,maxGuests: freezed == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,
  ));
}


}

// dart format on
