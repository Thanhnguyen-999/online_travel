// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'destination.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DestinationUnitPrices {

 int get hotelPerRoomPerNight; int get foodPerPersonPerDay; int get entertainmentPerPersonPerDay;
/// Create a copy of DestinationUnitPrices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DestinationUnitPricesCopyWith<DestinationUnitPrices> get copyWith => _$DestinationUnitPricesCopyWithImpl<DestinationUnitPrices>(this as DestinationUnitPrices, _$identity);

  /// Serializes this DestinationUnitPrices to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DestinationUnitPrices&&(identical(other.hotelPerRoomPerNight, hotelPerRoomPerNight) || other.hotelPerRoomPerNight == hotelPerRoomPerNight)&&(identical(other.foodPerPersonPerDay, foodPerPersonPerDay) || other.foodPerPersonPerDay == foodPerPersonPerDay)&&(identical(other.entertainmentPerPersonPerDay, entertainmentPerPersonPerDay) || other.entertainmentPerPersonPerDay == entertainmentPerPersonPerDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hotelPerRoomPerNight,foodPerPersonPerDay,entertainmentPerPersonPerDay);

@override
String toString() {
  return 'DestinationUnitPrices(hotelPerRoomPerNight: $hotelPerRoomPerNight, foodPerPersonPerDay: $foodPerPersonPerDay, entertainmentPerPersonPerDay: $entertainmentPerPersonPerDay)';
}


}

/// @nodoc
abstract mixin class $DestinationUnitPricesCopyWith<$Res>  {
  factory $DestinationUnitPricesCopyWith(DestinationUnitPrices value, $Res Function(DestinationUnitPrices) _then) = _$DestinationUnitPricesCopyWithImpl;
@useResult
$Res call({
 int hotelPerRoomPerNight, int foodPerPersonPerDay, int entertainmentPerPersonPerDay
});




}
/// @nodoc
class _$DestinationUnitPricesCopyWithImpl<$Res>
    implements $DestinationUnitPricesCopyWith<$Res> {
  _$DestinationUnitPricesCopyWithImpl(this._self, this._then);

  final DestinationUnitPrices _self;
  final $Res Function(DestinationUnitPrices) _then;

/// Create a copy of DestinationUnitPrices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hotelPerRoomPerNight = null,Object? foodPerPersonPerDay = null,Object? entertainmentPerPersonPerDay = null,}) {
  return _then(_self.copyWith(
hotelPerRoomPerNight: null == hotelPerRoomPerNight ? _self.hotelPerRoomPerNight : hotelPerRoomPerNight // ignore: cast_nullable_to_non_nullable
as int,foodPerPersonPerDay: null == foodPerPersonPerDay ? _self.foodPerPersonPerDay : foodPerPersonPerDay // ignore: cast_nullable_to_non_nullable
as int,entertainmentPerPersonPerDay: null == entertainmentPerPersonPerDay ? _self.entertainmentPerPersonPerDay : entertainmentPerPersonPerDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DestinationUnitPrices].
extension DestinationUnitPricesPatterns on DestinationUnitPrices {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DestinationUnitPrices value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DestinationUnitPrices() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DestinationUnitPrices value)  $default,){
final _that = this;
switch (_that) {
case _DestinationUnitPrices():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DestinationUnitPrices value)?  $default,){
final _that = this;
switch (_that) {
case _DestinationUnitPrices() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int hotelPerRoomPerNight,  int foodPerPersonPerDay,  int entertainmentPerPersonPerDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DestinationUnitPrices() when $default != null:
return $default(_that.hotelPerRoomPerNight,_that.foodPerPersonPerDay,_that.entertainmentPerPersonPerDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int hotelPerRoomPerNight,  int foodPerPersonPerDay,  int entertainmentPerPersonPerDay)  $default,) {final _that = this;
switch (_that) {
case _DestinationUnitPrices():
return $default(_that.hotelPerRoomPerNight,_that.foodPerPersonPerDay,_that.entertainmentPerPersonPerDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int hotelPerRoomPerNight,  int foodPerPersonPerDay,  int entertainmentPerPersonPerDay)?  $default,) {final _that = this;
switch (_that) {
case _DestinationUnitPrices() when $default != null:
return $default(_that.hotelPerRoomPerNight,_that.foodPerPersonPerDay,_that.entertainmentPerPersonPerDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DestinationUnitPrices implements DestinationUnitPrices {
  const _DestinationUnitPrices({required this.hotelPerRoomPerNight, required this.foodPerPersonPerDay, required this.entertainmentPerPersonPerDay});
  factory _DestinationUnitPrices.fromJson(Map<String, dynamic> json) => _$DestinationUnitPricesFromJson(json);

@override final  int hotelPerRoomPerNight;
@override final  int foodPerPersonPerDay;
@override final  int entertainmentPerPersonPerDay;

/// Create a copy of DestinationUnitPrices
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DestinationUnitPricesCopyWith<_DestinationUnitPrices> get copyWith => __$DestinationUnitPricesCopyWithImpl<_DestinationUnitPrices>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DestinationUnitPricesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DestinationUnitPrices&&(identical(other.hotelPerRoomPerNight, hotelPerRoomPerNight) || other.hotelPerRoomPerNight == hotelPerRoomPerNight)&&(identical(other.foodPerPersonPerDay, foodPerPersonPerDay) || other.foodPerPersonPerDay == foodPerPersonPerDay)&&(identical(other.entertainmentPerPersonPerDay, entertainmentPerPersonPerDay) || other.entertainmentPerPersonPerDay == entertainmentPerPersonPerDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,hotelPerRoomPerNight,foodPerPersonPerDay,entertainmentPerPersonPerDay);

@override
String toString() {
  return 'DestinationUnitPrices(hotelPerRoomPerNight: $hotelPerRoomPerNight, foodPerPersonPerDay: $foodPerPersonPerDay, entertainmentPerPersonPerDay: $entertainmentPerPersonPerDay)';
}


}

/// @nodoc
abstract mixin class _$DestinationUnitPricesCopyWith<$Res> implements $DestinationUnitPricesCopyWith<$Res> {
  factory _$DestinationUnitPricesCopyWith(_DestinationUnitPrices value, $Res Function(_DestinationUnitPrices) _then) = __$DestinationUnitPricesCopyWithImpl;
@override @useResult
$Res call({
 int hotelPerRoomPerNight, int foodPerPersonPerDay, int entertainmentPerPersonPerDay
});




}
/// @nodoc
class __$DestinationUnitPricesCopyWithImpl<$Res>
    implements _$DestinationUnitPricesCopyWith<$Res> {
  __$DestinationUnitPricesCopyWithImpl(this._self, this._then);

  final _DestinationUnitPrices _self;
  final $Res Function(_DestinationUnitPrices) _then;

/// Create a copy of DestinationUnitPrices
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hotelPerRoomPerNight = null,Object? foodPerPersonPerDay = null,Object? entertainmentPerPersonPerDay = null,}) {
  return _then(_DestinationUnitPrices(
hotelPerRoomPerNight: null == hotelPerRoomPerNight ? _self.hotelPerRoomPerNight : hotelPerRoomPerNight // ignore: cast_nullable_to_non_nullable
as int,foodPerPersonPerDay: null == foodPerPersonPerDay ? _self.foodPerPersonPerDay : foodPerPersonPerDay // ignore: cast_nullable_to_non_nullable
as int,entertainmentPerPersonPerDay: null == entertainmentPerPersonPerDay ? _self.entertainmentPerPersonPerDay : entertainmentPerPersonPerDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Destination {

 String get id; String get name; String get province; String get description; String get coverImageUrl; List<Season> get suitableSeasons; int get maxGuests; int get avgPricePerPersonPerDay; double get rating; int get reviewCount; bool get isFeatured; List<String> get tags;/// Khoảng cách (km) từ các thành phố khởi hành: hanoi / danang / hcm.
 Map<String, int> get distancesKm; DestinationUnitPrices get unitPrices; List<MediaItem> get media; List<RouteStep> get route;
/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DestinationCopyWith<Destination> get copyWith => _$DestinationCopyWithImpl<Destination>(this as Destination, _$identity);

  /// Serializes this Destination to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Destination&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.province, province) || other.province == province)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&const DeepCollectionEquality().equals(other.suitableSeasons, suitableSeasons)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&(identical(other.avgPricePerPersonPerDay, avgPricePerPersonPerDay) || other.avgPricePerPersonPerDay == avgPricePerPersonPerDay)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.distancesKm, distancesKm)&&(identical(other.unitPrices, unitPrices) || other.unitPrices == unitPrices)&&const DeepCollectionEquality().equals(other.media, media)&&const DeepCollectionEquality().equals(other.route, route));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,province,description,coverImageUrl,const DeepCollectionEquality().hash(suitableSeasons),maxGuests,avgPricePerPersonPerDay,rating,reviewCount,isFeatured,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(distancesKm),unitPrices,const DeepCollectionEquality().hash(media),const DeepCollectionEquality().hash(route));

@override
String toString() {
  return 'Destination(id: $id, name: $name, province: $province, description: $description, coverImageUrl: $coverImageUrl, suitableSeasons: $suitableSeasons, maxGuests: $maxGuests, avgPricePerPersonPerDay: $avgPricePerPersonPerDay, rating: $rating, reviewCount: $reviewCount, isFeatured: $isFeatured, tags: $tags, distancesKm: $distancesKm, unitPrices: $unitPrices, media: $media, route: $route)';
}


}

/// @nodoc
abstract mixin class $DestinationCopyWith<$Res>  {
  factory $DestinationCopyWith(Destination value, $Res Function(Destination) _then) = _$DestinationCopyWithImpl;
@useResult
$Res call({
 String id, String name, String province, String description, String coverImageUrl, List<Season> suitableSeasons, int maxGuests, int avgPricePerPersonPerDay, double rating, int reviewCount, bool isFeatured, List<String> tags, Map<String, int> distancesKm, DestinationUnitPrices unitPrices, List<MediaItem> media, List<RouteStep> route
});


$DestinationUnitPricesCopyWith<$Res> get unitPrices;

}
/// @nodoc
class _$DestinationCopyWithImpl<$Res>
    implements $DestinationCopyWith<$Res> {
  _$DestinationCopyWithImpl(this._self, this._then);

  final Destination _self;
  final $Res Function(Destination) _then;

/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? province = null,Object? description = null,Object? coverImageUrl = null,Object? suitableSeasons = null,Object? maxGuests = null,Object? avgPricePerPersonPerDay = null,Object? rating = null,Object? reviewCount = null,Object? isFeatured = null,Object? tags = null,Object? distancesKm = null,Object? unitPrices = null,Object? media = null,Object? route = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,province: null == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: null == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String,suitableSeasons: null == suitableSeasons ? _self.suitableSeasons : suitableSeasons // ignore: cast_nullable_to_non_nullable
as List<Season>,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,avgPricePerPersonPerDay: null == avgPricePerPersonPerDay ? _self.avgPricePerPersonPerDay : avgPricePerPersonPerDay // ignore: cast_nullable_to_non_nullable
as int,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,isFeatured: null == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,distancesKm: null == distancesKm ? _self.distancesKm : distancesKm // ignore: cast_nullable_to_non_nullable
as Map<String, int>,unitPrices: null == unitPrices ? _self.unitPrices : unitPrices // ignore: cast_nullable_to_non_nullable
as DestinationUnitPrices,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as List<RouteStep>,
  ));
}
/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DestinationUnitPricesCopyWith<$Res> get unitPrices {
  
  return $DestinationUnitPricesCopyWith<$Res>(_self.unitPrices, (value) {
    return _then(_self.copyWith(unitPrices: value));
  });
}
}


/// Adds pattern-matching-related methods to [Destination].
extension DestinationPatterns on Destination {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Destination value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Destination() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Destination value)  $default,){
final _that = this;
switch (_that) {
case _Destination():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Destination value)?  $default,){
final _that = this;
switch (_that) {
case _Destination() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String province,  String description,  String coverImageUrl,  List<Season> suitableSeasons,  int maxGuests,  int avgPricePerPersonPerDay,  double rating,  int reviewCount,  bool isFeatured,  List<String> tags,  Map<String, int> distancesKm,  DestinationUnitPrices unitPrices,  List<MediaItem> media,  List<RouteStep> route)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Destination() when $default != null:
return $default(_that.id,_that.name,_that.province,_that.description,_that.coverImageUrl,_that.suitableSeasons,_that.maxGuests,_that.avgPricePerPersonPerDay,_that.rating,_that.reviewCount,_that.isFeatured,_that.tags,_that.distancesKm,_that.unitPrices,_that.media,_that.route);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String province,  String description,  String coverImageUrl,  List<Season> suitableSeasons,  int maxGuests,  int avgPricePerPersonPerDay,  double rating,  int reviewCount,  bool isFeatured,  List<String> tags,  Map<String, int> distancesKm,  DestinationUnitPrices unitPrices,  List<MediaItem> media,  List<RouteStep> route)  $default,) {final _that = this;
switch (_that) {
case _Destination():
return $default(_that.id,_that.name,_that.province,_that.description,_that.coverImageUrl,_that.suitableSeasons,_that.maxGuests,_that.avgPricePerPersonPerDay,_that.rating,_that.reviewCount,_that.isFeatured,_that.tags,_that.distancesKm,_that.unitPrices,_that.media,_that.route);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String province,  String description,  String coverImageUrl,  List<Season> suitableSeasons,  int maxGuests,  int avgPricePerPersonPerDay,  double rating,  int reviewCount,  bool isFeatured,  List<String> tags,  Map<String, int> distancesKm,  DestinationUnitPrices unitPrices,  List<MediaItem> media,  List<RouteStep> route)?  $default,) {final _that = this;
switch (_that) {
case _Destination() when $default != null:
return $default(_that.id,_that.name,_that.province,_that.description,_that.coverImageUrl,_that.suitableSeasons,_that.maxGuests,_that.avgPricePerPersonPerDay,_that.rating,_that.reviewCount,_that.isFeatured,_that.tags,_that.distancesKm,_that.unitPrices,_that.media,_that.route);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Destination extends Destination {
  const _Destination({required this.id, required this.name, required this.province, required this.description, required this.coverImageUrl, required final  List<Season> suitableSeasons, required this.maxGuests, required this.avgPricePerPersonPerDay, required this.rating, required this.reviewCount, this.isFeatured = false, final  List<String> tags = const <String>[], final  Map<String, int> distancesKm = const <String, int>{}, required this.unitPrices, final  List<MediaItem> media = const <MediaItem>[], final  List<RouteStep> route = const <RouteStep>[]}): _suitableSeasons = suitableSeasons,_tags = tags,_distancesKm = distancesKm,_media = media,_route = route,super._();
  factory _Destination.fromJson(Map<String, dynamic> json) => _$DestinationFromJson(json);

@override final  String id;
@override final  String name;
@override final  String province;
@override final  String description;
@override final  String coverImageUrl;
 final  List<Season> _suitableSeasons;
@override List<Season> get suitableSeasons {
  if (_suitableSeasons is EqualUnmodifiableListView) return _suitableSeasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suitableSeasons);
}

@override final  int maxGuests;
@override final  int avgPricePerPersonPerDay;
@override final  double rating;
@override final  int reviewCount;
@override@JsonKey() final  bool isFeatured;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

/// Khoảng cách (km) từ các thành phố khởi hành: hanoi / danang / hcm.
 final  Map<String, int> _distancesKm;
/// Khoảng cách (km) từ các thành phố khởi hành: hanoi / danang / hcm.
@override@JsonKey() Map<String, int> get distancesKm {
  if (_distancesKm is EqualUnmodifiableMapView) return _distancesKm;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_distancesKm);
}

@override final  DestinationUnitPrices unitPrices;
 final  List<MediaItem> _media;
@override@JsonKey() List<MediaItem> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

 final  List<RouteStep> _route;
@override@JsonKey() List<RouteStep> get route {
  if (_route is EqualUnmodifiableListView) return _route;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_route);
}


/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DestinationCopyWith<_Destination> get copyWith => __$DestinationCopyWithImpl<_Destination>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DestinationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Destination&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.province, province) || other.province == province)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&const DeepCollectionEquality().equals(other._suitableSeasons, _suitableSeasons)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&(identical(other.avgPricePerPersonPerDay, avgPricePerPersonPerDay) || other.avgPricePerPersonPerDay == avgPricePerPersonPerDay)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._distancesKm, _distancesKm)&&(identical(other.unitPrices, unitPrices) || other.unitPrices == unitPrices)&&const DeepCollectionEquality().equals(other._media, _media)&&const DeepCollectionEquality().equals(other._route, _route));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,province,description,coverImageUrl,const DeepCollectionEquality().hash(_suitableSeasons),maxGuests,avgPricePerPersonPerDay,rating,reviewCount,isFeatured,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_distancesKm),unitPrices,const DeepCollectionEquality().hash(_media),const DeepCollectionEquality().hash(_route));

@override
String toString() {
  return 'Destination(id: $id, name: $name, province: $province, description: $description, coverImageUrl: $coverImageUrl, suitableSeasons: $suitableSeasons, maxGuests: $maxGuests, avgPricePerPersonPerDay: $avgPricePerPersonPerDay, rating: $rating, reviewCount: $reviewCount, isFeatured: $isFeatured, tags: $tags, distancesKm: $distancesKm, unitPrices: $unitPrices, media: $media, route: $route)';
}


}

/// @nodoc
abstract mixin class _$DestinationCopyWith<$Res> implements $DestinationCopyWith<$Res> {
  factory _$DestinationCopyWith(_Destination value, $Res Function(_Destination) _then) = __$DestinationCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String province, String description, String coverImageUrl, List<Season> suitableSeasons, int maxGuests, int avgPricePerPersonPerDay, double rating, int reviewCount, bool isFeatured, List<String> tags, Map<String, int> distancesKm, DestinationUnitPrices unitPrices, List<MediaItem> media, List<RouteStep> route
});


@override $DestinationUnitPricesCopyWith<$Res> get unitPrices;

}
/// @nodoc
class __$DestinationCopyWithImpl<$Res>
    implements _$DestinationCopyWith<$Res> {
  __$DestinationCopyWithImpl(this._self, this._then);

  final _Destination _self;
  final $Res Function(_Destination) _then;

/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? province = null,Object? description = null,Object? coverImageUrl = null,Object? suitableSeasons = null,Object? maxGuests = null,Object? avgPricePerPersonPerDay = null,Object? rating = null,Object? reviewCount = null,Object? isFeatured = null,Object? tags = null,Object? distancesKm = null,Object? unitPrices = null,Object? media = null,Object? route = null,}) {
  return _then(_Destination(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,province: null == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: null == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String,suitableSeasons: null == suitableSeasons ? _self._suitableSeasons : suitableSeasons // ignore: cast_nullable_to_non_nullable
as List<Season>,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,avgPricePerPersonPerDay: null == avgPricePerPersonPerDay ? _self.avgPricePerPersonPerDay : avgPricePerPersonPerDay // ignore: cast_nullable_to_non_nullable
as int,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,isFeatured: null == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,distancesKm: null == distancesKm ? _self._distancesKm : distancesKm // ignore: cast_nullable_to_non_nullable
as Map<String, int>,unitPrices: null == unitPrices ? _self.unitPrices : unitPrices // ignore: cast_nullable_to_non_nullable
as DestinationUnitPrices,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,route: null == route ? _self._route : route // ignore: cast_nullable_to_non_nullable
as List<RouteStep>,
  ));
}

/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DestinationUnitPricesCopyWith<$Res> get unitPrices {
  
  return $DestinationUnitPricesCopyWith<$Res>(_self.unitPrices, (value) {
    return _then(_self.copyWith(unitPrices: value));
  });
}
}

// dart format on
