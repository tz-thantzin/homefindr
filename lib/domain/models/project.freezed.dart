// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Project {

 String get id; String get slug; String get nameEn; String get nameTh; String get kind; String get cityId; double get lat; double get lon; int get priceFrom; bool get sellsToForeigners; bool get isReady; DateTime get confirmedAt; Map<String, String> get about; List<String> get facilities; List<PropertyPhoto> get photos;@JsonKey(name: 'area') Area? get district; String? get developer; int? get bedroomsFrom; int? get bedroomsTo; double? get sizeFrom; double? get sizeTo; int? get homes; int? get floors;/// The first day of the month it should be ready in.
 DateTime? get readyOn; int? get bookingFee; int? get downPaymentPercent;/// What may be paid to the developer after moving in.
 int? get installmentPercent; int? get installmentMonths; double? get installmentInterest;
/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCopyWith<Project> get copyWith => _$ProjectCopyWithImpl<Project>(this as Project, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Project&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.cityId, cityId) || other.cityId == cityId)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.priceFrom, priceFrom) || other.priceFrom == priceFrom)&&(identical(other.sellsToForeigners, sellsToForeigners) || other.sellsToForeigners == sellsToForeigners)&&(identical(other.isReady, isReady) || other.isReady == isReady)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&const DeepCollectionEquality().equals(other.about, about)&&const DeepCollectionEquality().equals(other.facilities, facilities)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.district, district) || other.district == district)&&(identical(other.developer, developer) || other.developer == developer)&&(identical(other.bedroomsFrom, bedroomsFrom) || other.bedroomsFrom == bedroomsFrom)&&(identical(other.bedroomsTo, bedroomsTo) || other.bedroomsTo == bedroomsTo)&&(identical(other.sizeFrom, sizeFrom) || other.sizeFrom == sizeFrom)&&(identical(other.sizeTo, sizeTo) || other.sizeTo == sizeTo)&&(identical(other.homes, homes) || other.homes == homes)&&(identical(other.floors, floors) || other.floors == floors)&&(identical(other.readyOn, readyOn) || other.readyOn == readyOn)&&(identical(other.bookingFee, bookingFee) || other.bookingFee == bookingFee)&&(identical(other.downPaymentPercent, downPaymentPercent) || other.downPaymentPercent == downPaymentPercent)&&(identical(other.installmentPercent, installmentPercent) || other.installmentPercent == installmentPercent)&&(identical(other.installmentMonths, installmentMonths) || other.installmentMonths == installmentMonths)&&(identical(other.installmentInterest, installmentInterest) || other.installmentInterest == installmentInterest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,slug,nameEn,nameTh,kind,cityId,lat,lon,priceFrom,sellsToForeigners,isReady,confirmedAt,const DeepCollectionEquality().hash(about),const DeepCollectionEquality().hash(facilities),const DeepCollectionEquality().hash(photos),district,developer,bedroomsFrom,bedroomsTo,sizeFrom,sizeTo,homes,floors,readyOn,bookingFee,downPaymentPercent,installmentPercent,installmentMonths,installmentInterest]);

@override
String toString() {
  return 'Project(id: $id, slug: $slug, nameEn: $nameEn, nameTh: $nameTh, kind: $kind, cityId: $cityId, lat: $lat, lon: $lon, priceFrom: $priceFrom, sellsToForeigners: $sellsToForeigners, isReady: $isReady, confirmedAt: $confirmedAt, about: $about, facilities: $facilities, photos: $photos, district: $district, developer: $developer, bedroomsFrom: $bedroomsFrom, bedroomsTo: $bedroomsTo, sizeFrom: $sizeFrom, sizeTo: $sizeTo, homes: $homes, floors: $floors, readyOn: $readyOn, bookingFee: $bookingFee, downPaymentPercent: $downPaymentPercent, installmentPercent: $installmentPercent, installmentMonths: $installmentMonths, installmentInterest: $installmentInterest)';
}


}

/// @nodoc
abstract mixin class $ProjectCopyWith<$Res>  {
  factory $ProjectCopyWith(Project value, $Res Function(Project) _then) = _$ProjectCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String nameEn, String nameTh, String kind, String cityId, double lat, double lon, int priceFrom, bool sellsToForeigners, bool isReady, DateTime confirmedAt, Map<String, String> about, List<String> facilities, List<PropertyPhoto> photos,@JsonKey(name: 'area') Area? district, String? developer, int? bedroomsFrom, int? bedroomsTo, double? sizeFrom, double? sizeTo, int? homes, int? floors, DateTime? readyOn, int? bookingFee, int? downPaymentPercent, int? installmentPercent, int? installmentMonths, double? installmentInterest
});


$AreaCopyWith<$Res>? get district;

}
/// @nodoc
class _$ProjectCopyWithImpl<$Res>
    implements $ProjectCopyWith<$Res> {
  _$ProjectCopyWithImpl(this._self, this._then);

  final Project _self;
  final $Res Function(Project) _then;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? nameEn = null,Object? nameTh = null,Object? kind = null,Object? cityId = null,Object? lat = null,Object? lon = null,Object? priceFrom = null,Object? sellsToForeigners = null,Object? isReady = null,Object? confirmedAt = null,Object? about = null,Object? facilities = null,Object? photos = null,Object? district = freezed,Object? developer = freezed,Object? bedroomsFrom = freezed,Object? bedroomsTo = freezed,Object? sizeFrom = freezed,Object? sizeTo = freezed,Object? homes = freezed,Object? floors = freezed,Object? readyOn = freezed,Object? bookingFee = freezed,Object? downPaymentPercent = freezed,Object? installmentPercent = freezed,Object? installmentMonths = freezed,Object? installmentInterest = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,priceFrom: null == priceFrom ? _self.priceFrom : priceFrom // ignore: cast_nullable_to_non_nullable
as int,sellsToForeigners: null == sellsToForeigners ? _self.sellsToForeigners : sellsToForeigners // ignore: cast_nullable_to_non_nullable
as bool,isReady: null == isReady ? _self.isReady : isReady // ignore: cast_nullable_to_non_nullable
as bool,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime,about: null == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as Map<String, String>,facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as List<String>,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<PropertyPhoto>,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as Area?,developer: freezed == developer ? _self.developer : developer // ignore: cast_nullable_to_non_nullable
as String?,bedroomsFrom: freezed == bedroomsFrom ? _self.bedroomsFrom : bedroomsFrom // ignore: cast_nullable_to_non_nullable
as int?,bedroomsTo: freezed == bedroomsTo ? _self.bedroomsTo : bedroomsTo // ignore: cast_nullable_to_non_nullable
as int?,sizeFrom: freezed == sizeFrom ? _self.sizeFrom : sizeFrom // ignore: cast_nullable_to_non_nullable
as double?,sizeTo: freezed == sizeTo ? _self.sizeTo : sizeTo // ignore: cast_nullable_to_non_nullable
as double?,homes: freezed == homes ? _self.homes : homes // ignore: cast_nullable_to_non_nullable
as int?,floors: freezed == floors ? _self.floors : floors // ignore: cast_nullable_to_non_nullable
as int?,readyOn: freezed == readyOn ? _self.readyOn : readyOn // ignore: cast_nullable_to_non_nullable
as DateTime?,bookingFee: freezed == bookingFee ? _self.bookingFee : bookingFee // ignore: cast_nullable_to_non_nullable
as int?,downPaymentPercent: freezed == downPaymentPercent ? _self.downPaymentPercent : downPaymentPercent // ignore: cast_nullable_to_non_nullable
as int?,installmentPercent: freezed == installmentPercent ? _self.installmentPercent : installmentPercent // ignore: cast_nullable_to_non_nullable
as int?,installmentMonths: freezed == installmentMonths ? _self.installmentMonths : installmentMonths // ignore: cast_nullable_to_non_nullable
as int?,installmentInterest: freezed == installmentInterest ? _self.installmentInterest : installmentInterest // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaCopyWith<$Res>? get district {
    if (_self.district == null) {
    return null;
  }

  return $AreaCopyWith<$Res>(_self.district!, (value) {
    return _then(_self.copyWith(district: value));
  });
}
}


/// Adds pattern-matching-related methods to [Project].
extension ProjectPatterns on Project {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Project value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Project() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Project value)  $default,){
final _that = this;
switch (_that) {
case _Project():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Project value)?  $default,){
final _that = this;
switch (_that) {
case _Project() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String nameEn,  String nameTh,  String kind,  String cityId,  double lat,  double lon,  int priceFrom,  bool sellsToForeigners,  bool isReady,  DateTime confirmedAt,  Map<String, String> about,  List<String> facilities,  List<PropertyPhoto> photos, @JsonKey(name: 'area')  Area? district,  String? developer,  int? bedroomsFrom,  int? bedroomsTo,  double? sizeFrom,  double? sizeTo,  int? homes,  int? floors,  DateTime? readyOn,  int? bookingFee,  int? downPaymentPercent,  int? installmentPercent,  int? installmentMonths,  double? installmentInterest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that.id,_that.slug,_that.nameEn,_that.nameTh,_that.kind,_that.cityId,_that.lat,_that.lon,_that.priceFrom,_that.sellsToForeigners,_that.isReady,_that.confirmedAt,_that.about,_that.facilities,_that.photos,_that.district,_that.developer,_that.bedroomsFrom,_that.bedroomsTo,_that.sizeFrom,_that.sizeTo,_that.homes,_that.floors,_that.readyOn,_that.bookingFee,_that.downPaymentPercent,_that.installmentPercent,_that.installmentMonths,_that.installmentInterest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String nameEn,  String nameTh,  String kind,  String cityId,  double lat,  double lon,  int priceFrom,  bool sellsToForeigners,  bool isReady,  DateTime confirmedAt,  Map<String, String> about,  List<String> facilities,  List<PropertyPhoto> photos, @JsonKey(name: 'area')  Area? district,  String? developer,  int? bedroomsFrom,  int? bedroomsTo,  double? sizeFrom,  double? sizeTo,  int? homes,  int? floors,  DateTime? readyOn,  int? bookingFee,  int? downPaymentPercent,  int? installmentPercent,  int? installmentMonths,  double? installmentInterest)  $default,) {final _that = this;
switch (_that) {
case _Project():
return $default(_that.id,_that.slug,_that.nameEn,_that.nameTh,_that.kind,_that.cityId,_that.lat,_that.lon,_that.priceFrom,_that.sellsToForeigners,_that.isReady,_that.confirmedAt,_that.about,_that.facilities,_that.photos,_that.district,_that.developer,_that.bedroomsFrom,_that.bedroomsTo,_that.sizeFrom,_that.sizeTo,_that.homes,_that.floors,_that.readyOn,_that.bookingFee,_that.downPaymentPercent,_that.installmentPercent,_that.installmentMonths,_that.installmentInterest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String nameEn,  String nameTh,  String kind,  String cityId,  double lat,  double lon,  int priceFrom,  bool sellsToForeigners,  bool isReady,  DateTime confirmedAt,  Map<String, String> about,  List<String> facilities,  List<PropertyPhoto> photos, @JsonKey(name: 'area')  Area? district,  String? developer,  int? bedroomsFrom,  int? bedroomsTo,  double? sizeFrom,  double? sizeTo,  int? homes,  int? floors,  DateTime? readyOn,  int? bookingFee,  int? downPaymentPercent,  int? installmentPercent,  int? installmentMonths,  double? installmentInterest)?  $default,) {final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that.id,_that.slug,_that.nameEn,_that.nameTh,_that.kind,_that.cityId,_that.lat,_that.lon,_that.priceFrom,_that.sellsToForeigners,_that.isReady,_that.confirmedAt,_that.about,_that.facilities,_that.photos,_that.district,_that.developer,_that.bedroomsFrom,_that.bedroomsTo,_that.sizeFrom,_that.sizeTo,_that.homes,_that.floors,_that.readyOn,_that.bookingFee,_that.downPaymentPercent,_that.installmentPercent,_that.installmentMonths,_that.installmentInterest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Project extends Project {
  const _Project({required this.id, required this.slug, required this.nameEn, required this.nameTh, required this.kind, required this.cityId, required this.lat, required this.lon, required this.priceFrom, required this.sellsToForeigners, required this.isReady, required this.confirmedAt, final  Map<String, String> about = const <String, String>{}, final  List<String> facilities = const <String>[], final  List<PropertyPhoto> photos = const <PropertyPhoto>[], @JsonKey(name: 'area') this.district, this.developer, this.bedroomsFrom, this.bedroomsTo, this.sizeFrom, this.sizeTo, this.homes, this.floors, this.readyOn, this.bookingFee, this.downPaymentPercent, this.installmentPercent, this.installmentMonths, this.installmentInterest}): _about = about,_facilities = facilities,_photos = photos,super._();
  factory _Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String nameEn;
@override final  String nameTh;
@override final  String kind;
@override final  String cityId;
@override final  double lat;
@override final  double lon;
@override final  int priceFrom;
@override final  bool sellsToForeigners;
@override final  bool isReady;
@override final  DateTime confirmedAt;
 final  Map<String, String> _about;
@override@JsonKey() Map<String, String> get about {
  if (_about is EqualUnmodifiableMapView) return _about;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_about);
}

 final  List<String> _facilities;
@override@JsonKey() List<String> get facilities {
  if (_facilities is EqualUnmodifiableListView) return _facilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_facilities);
}

 final  List<PropertyPhoto> _photos;
@override@JsonKey() List<PropertyPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override@JsonKey(name: 'area') final  Area? district;
@override final  String? developer;
@override final  int? bedroomsFrom;
@override final  int? bedroomsTo;
@override final  double? sizeFrom;
@override final  double? sizeTo;
@override final  int? homes;
@override final  int? floors;
/// The first day of the month it should be ready in.
@override final  DateTime? readyOn;
@override final  int? bookingFee;
@override final  int? downPaymentPercent;
/// What may be paid to the developer after moving in.
@override final  int? installmentPercent;
@override final  int? installmentMonths;
@override final  double? installmentInterest;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectCopyWith<_Project> get copyWith => __$ProjectCopyWithImpl<_Project>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Project&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.cityId, cityId) || other.cityId == cityId)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.priceFrom, priceFrom) || other.priceFrom == priceFrom)&&(identical(other.sellsToForeigners, sellsToForeigners) || other.sellsToForeigners == sellsToForeigners)&&(identical(other.isReady, isReady) || other.isReady == isReady)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&const DeepCollectionEquality().equals(other._about, _about)&&const DeepCollectionEquality().equals(other._facilities, _facilities)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.district, district) || other.district == district)&&(identical(other.developer, developer) || other.developer == developer)&&(identical(other.bedroomsFrom, bedroomsFrom) || other.bedroomsFrom == bedroomsFrom)&&(identical(other.bedroomsTo, bedroomsTo) || other.bedroomsTo == bedroomsTo)&&(identical(other.sizeFrom, sizeFrom) || other.sizeFrom == sizeFrom)&&(identical(other.sizeTo, sizeTo) || other.sizeTo == sizeTo)&&(identical(other.homes, homes) || other.homes == homes)&&(identical(other.floors, floors) || other.floors == floors)&&(identical(other.readyOn, readyOn) || other.readyOn == readyOn)&&(identical(other.bookingFee, bookingFee) || other.bookingFee == bookingFee)&&(identical(other.downPaymentPercent, downPaymentPercent) || other.downPaymentPercent == downPaymentPercent)&&(identical(other.installmentPercent, installmentPercent) || other.installmentPercent == installmentPercent)&&(identical(other.installmentMonths, installmentMonths) || other.installmentMonths == installmentMonths)&&(identical(other.installmentInterest, installmentInterest) || other.installmentInterest == installmentInterest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,slug,nameEn,nameTh,kind,cityId,lat,lon,priceFrom,sellsToForeigners,isReady,confirmedAt,const DeepCollectionEquality().hash(_about),const DeepCollectionEquality().hash(_facilities),const DeepCollectionEquality().hash(_photos),district,developer,bedroomsFrom,bedroomsTo,sizeFrom,sizeTo,homes,floors,readyOn,bookingFee,downPaymentPercent,installmentPercent,installmentMonths,installmentInterest]);

@override
String toString() {
  return 'Project(id: $id, slug: $slug, nameEn: $nameEn, nameTh: $nameTh, kind: $kind, cityId: $cityId, lat: $lat, lon: $lon, priceFrom: $priceFrom, sellsToForeigners: $sellsToForeigners, isReady: $isReady, confirmedAt: $confirmedAt, about: $about, facilities: $facilities, photos: $photos, district: $district, developer: $developer, bedroomsFrom: $bedroomsFrom, bedroomsTo: $bedroomsTo, sizeFrom: $sizeFrom, sizeTo: $sizeTo, homes: $homes, floors: $floors, readyOn: $readyOn, bookingFee: $bookingFee, downPaymentPercent: $downPaymentPercent, installmentPercent: $installmentPercent, installmentMonths: $installmentMonths, installmentInterest: $installmentInterest)';
}


}

/// @nodoc
abstract mixin class _$ProjectCopyWith<$Res> implements $ProjectCopyWith<$Res> {
  factory _$ProjectCopyWith(_Project value, $Res Function(_Project) _then) = __$ProjectCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String nameEn, String nameTh, String kind, String cityId, double lat, double lon, int priceFrom, bool sellsToForeigners, bool isReady, DateTime confirmedAt, Map<String, String> about, List<String> facilities, List<PropertyPhoto> photos,@JsonKey(name: 'area') Area? district, String? developer, int? bedroomsFrom, int? bedroomsTo, double? sizeFrom, double? sizeTo, int? homes, int? floors, DateTime? readyOn, int? bookingFee, int? downPaymentPercent, int? installmentPercent, int? installmentMonths, double? installmentInterest
});


@override $AreaCopyWith<$Res>? get district;

}
/// @nodoc
class __$ProjectCopyWithImpl<$Res>
    implements _$ProjectCopyWith<$Res> {
  __$ProjectCopyWithImpl(this._self, this._then);

  final _Project _self;
  final $Res Function(_Project) _then;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? nameEn = null,Object? nameTh = null,Object? kind = null,Object? cityId = null,Object? lat = null,Object? lon = null,Object? priceFrom = null,Object? sellsToForeigners = null,Object? isReady = null,Object? confirmedAt = null,Object? about = null,Object? facilities = null,Object? photos = null,Object? district = freezed,Object? developer = freezed,Object? bedroomsFrom = freezed,Object? bedroomsTo = freezed,Object? sizeFrom = freezed,Object? sizeTo = freezed,Object? homes = freezed,Object? floors = freezed,Object? readyOn = freezed,Object? bookingFee = freezed,Object? downPaymentPercent = freezed,Object? installmentPercent = freezed,Object? installmentMonths = freezed,Object? installmentInterest = freezed,}) {
  return _then(_Project(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,priceFrom: null == priceFrom ? _self.priceFrom : priceFrom // ignore: cast_nullable_to_non_nullable
as int,sellsToForeigners: null == sellsToForeigners ? _self.sellsToForeigners : sellsToForeigners // ignore: cast_nullable_to_non_nullable
as bool,isReady: null == isReady ? _self.isReady : isReady // ignore: cast_nullable_to_non_nullable
as bool,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime,about: null == about ? _self._about : about // ignore: cast_nullable_to_non_nullable
as Map<String, String>,facilities: null == facilities ? _self._facilities : facilities // ignore: cast_nullable_to_non_nullable
as List<String>,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<PropertyPhoto>,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as Area?,developer: freezed == developer ? _self.developer : developer // ignore: cast_nullable_to_non_nullable
as String?,bedroomsFrom: freezed == bedroomsFrom ? _self.bedroomsFrom : bedroomsFrom // ignore: cast_nullable_to_non_nullable
as int?,bedroomsTo: freezed == bedroomsTo ? _self.bedroomsTo : bedroomsTo // ignore: cast_nullable_to_non_nullable
as int?,sizeFrom: freezed == sizeFrom ? _self.sizeFrom : sizeFrom // ignore: cast_nullable_to_non_nullable
as double?,sizeTo: freezed == sizeTo ? _self.sizeTo : sizeTo // ignore: cast_nullable_to_non_nullable
as double?,homes: freezed == homes ? _self.homes : homes // ignore: cast_nullable_to_non_nullable
as int?,floors: freezed == floors ? _self.floors : floors // ignore: cast_nullable_to_non_nullable
as int?,readyOn: freezed == readyOn ? _self.readyOn : readyOn // ignore: cast_nullable_to_non_nullable
as DateTime?,bookingFee: freezed == bookingFee ? _self.bookingFee : bookingFee // ignore: cast_nullable_to_non_nullable
as int?,downPaymentPercent: freezed == downPaymentPercent ? _self.downPaymentPercent : downPaymentPercent // ignore: cast_nullable_to_non_nullable
as int?,installmentPercent: freezed == installmentPercent ? _self.installmentPercent : installmentPercent // ignore: cast_nullable_to_non_nullable
as int?,installmentMonths: freezed == installmentMonths ? _self.installmentMonths : installmentMonths // ignore: cast_nullable_to_non_nullable
as int?,installmentInterest: freezed == installmentInterest ? _self.installmentInterest : installmentInterest // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaCopyWith<$Res>? get district {
    if (_self.district == null) {
    return null;
  }

  return $AreaCopyWith<$Res>(_self.district!, (value) {
    return _then(_self.copyWith(district: value));
  });
}
}

// dart format on
