// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'building.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Area {

 String get id; String get nameEn; String get nameTh;
/// Create a copy of Area
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AreaCopyWith<Area> get copyWith => _$AreaCopyWithImpl<Area>(this as Area, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Area&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh);

@override
String toString() {
  return 'Area(id: $id, nameEn: $nameEn, nameTh: $nameTh)';
}


}

/// @nodoc
abstract mixin class $AreaCopyWith<$Res>  {
  factory $AreaCopyWith(Area value, $Res Function(Area) _then) = _$AreaCopyWithImpl;
@useResult
$Res call({
 String id, String nameEn, String nameTh
});




}
/// @nodoc
class _$AreaCopyWithImpl<$Res>
    implements $AreaCopyWith<$Res> {
  _$AreaCopyWithImpl(this._self, this._then);

  final Area _self;
  final $Res Function(Area) _then;

/// Create a copy of Area
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Area].
extension AreaPatterns on Area {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Area value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Area() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Area value)  $default,){
final _that = this;
switch (_that) {
case _Area():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Area value)?  $default,){
final _that = this;
switch (_that) {
case _Area() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Area() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh)  $default,) {final _that = this;
switch (_that) {
case _Area():
return $default(_that.id,_that.nameEn,_that.nameTh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameEn,  String nameTh)?  $default,) {final _that = this;
switch (_that) {
case _Area() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Area implements Area {
  const _Area({required this.id, required this.nameEn, required this.nameTh});
  factory _Area.fromJson(Map<String, dynamic> json) => _$AreaFromJson(json);

@override final  String id;
@override final  String nameEn;
@override final  String nameTh;

/// Create a copy of Area
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AreaCopyWith<_Area> get copyWith => __$AreaCopyWithImpl<_Area>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Area&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh);

@override
String toString() {
  return 'Area(id: $id, nameEn: $nameEn, nameTh: $nameTh)';
}


}

/// @nodoc
abstract mixin class _$AreaCopyWith<$Res> implements $AreaCopyWith<$Res> {
  factory _$AreaCopyWith(_Area value, $Res Function(_Area) _then) = __$AreaCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameEn, String nameTh
});




}
/// @nodoc
class __$AreaCopyWithImpl<$Res>
    implements _$AreaCopyWith<$Res> {
  __$AreaCopyWithImpl(this._self, this._then);

  final _Area _self;
  final $Res Function(_Area) _then;

/// Create a copy of Area
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,}) {
  return _then(_Area(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Building {

 String get id; String get nameEn; String get nameTh; String get cityId; double get lat; double get lon; int get floors; int get unitsPerFloor; int get builtIn;@JsonKey(unknownEnumValue: Crown.tank) Crown get crown;@JsonKey(unknownEnumValue: Glazing.punched) Glazing get glazing; List<String> get facilities; String? get stationId; int? get metresToStation; int? get metresToShoppingCenter;@JsonKey(name: 'area') Area? get district;@JsonKey(name: 'center') Area? get shoppingCenter;/// Only a home brings the whole station along.
 Station? get station;
/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuildingCopyWith<Building> get copyWith => _$BuildingCopyWithImpl<Building>(this as Building, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Building&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.cityId, cityId) || other.cityId == cityId)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.floors, floors) || other.floors == floors)&&(identical(other.unitsPerFloor, unitsPerFloor) || other.unitsPerFloor == unitsPerFloor)&&(identical(other.builtIn, builtIn) || other.builtIn == builtIn)&&(identical(other.crown, crown) || other.crown == crown)&&(identical(other.glazing, glazing) || other.glazing == glazing)&&const DeepCollectionEquality().equals(other.facilities, facilities)&&(identical(other.stationId, stationId) || other.stationId == stationId)&&(identical(other.metresToStation, metresToStation) || other.metresToStation == metresToStation)&&(identical(other.metresToShoppingCenter, metresToShoppingCenter) || other.metresToShoppingCenter == metresToShoppingCenter)&&(identical(other.district, district) || other.district == district)&&(identical(other.shoppingCenter, shoppingCenter) || other.shoppingCenter == shoppingCenter)&&(identical(other.station, station) || other.station == station));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh,cityId,lat,lon,floors,unitsPerFloor,builtIn,crown,glazing,const DeepCollectionEquality().hash(facilities),stationId,metresToStation,metresToShoppingCenter,district,shoppingCenter,station);

@override
String toString() {
  return 'Building(id: $id, nameEn: $nameEn, nameTh: $nameTh, cityId: $cityId, lat: $lat, lon: $lon, floors: $floors, unitsPerFloor: $unitsPerFloor, builtIn: $builtIn, crown: $crown, glazing: $glazing, facilities: $facilities, stationId: $stationId, metresToStation: $metresToStation, metresToShoppingCenter: $metresToShoppingCenter, district: $district, shoppingCenter: $shoppingCenter, station: $station)';
}


}

/// @nodoc
abstract mixin class $BuildingCopyWith<$Res>  {
  factory $BuildingCopyWith(Building value, $Res Function(Building) _then) = _$BuildingCopyWithImpl;
@useResult
$Res call({
 String id, String nameEn, String nameTh, String cityId, double lat, double lon, int floors, int unitsPerFloor, int builtIn,@JsonKey(unknownEnumValue: Crown.tank) Crown crown,@JsonKey(unknownEnumValue: Glazing.punched) Glazing glazing, List<String> facilities, String? stationId, int? metresToStation, int? metresToShoppingCenter,@JsonKey(name: 'area') Area? district,@JsonKey(name: 'center') Area? shoppingCenter, Station? station
});


$AreaCopyWith<$Res>? get district;$AreaCopyWith<$Res>? get shoppingCenter;$StationCopyWith<$Res>? get station;

}
/// @nodoc
class _$BuildingCopyWithImpl<$Res>
    implements $BuildingCopyWith<$Res> {
  _$BuildingCopyWithImpl(this._self, this._then);

  final Building _self;
  final $Res Function(Building) _then;

/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,Object? cityId = null,Object? lat = null,Object? lon = null,Object? floors = null,Object? unitsPerFloor = null,Object? builtIn = null,Object? crown = null,Object? glazing = null,Object? facilities = null,Object? stationId = freezed,Object? metresToStation = freezed,Object? metresToShoppingCenter = freezed,Object? district = freezed,Object? shoppingCenter = freezed,Object? station = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,floors: null == floors ? _self.floors : floors // ignore: cast_nullable_to_non_nullable
as int,unitsPerFloor: null == unitsPerFloor ? _self.unitsPerFloor : unitsPerFloor // ignore: cast_nullable_to_non_nullable
as int,builtIn: null == builtIn ? _self.builtIn : builtIn // ignore: cast_nullable_to_non_nullable
as int,crown: null == crown ? _self.crown : crown // ignore: cast_nullable_to_non_nullable
as Crown,glazing: null == glazing ? _self.glazing : glazing // ignore: cast_nullable_to_non_nullable
as Glazing,facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as List<String>,stationId: freezed == stationId ? _self.stationId : stationId // ignore: cast_nullable_to_non_nullable
as String?,metresToStation: freezed == metresToStation ? _self.metresToStation : metresToStation // ignore: cast_nullable_to_non_nullable
as int?,metresToShoppingCenter: freezed == metresToShoppingCenter ? _self.metresToShoppingCenter : metresToShoppingCenter // ignore: cast_nullable_to_non_nullable
as int?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as Area?,shoppingCenter: freezed == shoppingCenter ? _self.shoppingCenter : shoppingCenter // ignore: cast_nullable_to_non_nullable
as Area?,station: freezed == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as Station?,
  ));
}
/// Create a copy of Building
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
}/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaCopyWith<$Res>? get shoppingCenter {
    if (_self.shoppingCenter == null) {
    return null;
  }

  return $AreaCopyWith<$Res>(_self.shoppingCenter!, (value) {
    return _then(_self.copyWith(shoppingCenter: value));
  });
}/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StationCopyWith<$Res>? get station {
    if (_self.station == null) {
    return null;
  }

  return $StationCopyWith<$Res>(_self.station!, (value) {
    return _then(_self.copyWith(station: value));
  });
}
}


/// Adds pattern-matching-related methods to [Building].
extension BuildingPatterns on Building {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Building value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Building() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Building value)  $default,){
final _that = this;
switch (_that) {
case _Building():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Building value)?  $default,){
final _that = this;
switch (_that) {
case _Building() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh,  String cityId,  double lat,  double lon,  int floors,  int unitsPerFloor,  int builtIn, @JsonKey(unknownEnumValue: Crown.tank)  Crown crown, @JsonKey(unknownEnumValue: Glazing.punched)  Glazing glazing,  List<String> facilities,  String? stationId,  int? metresToStation,  int? metresToShoppingCenter, @JsonKey(name: 'area')  Area? district, @JsonKey(name: 'center')  Area? shoppingCenter,  Station? station)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Building() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh,_that.cityId,_that.lat,_that.lon,_that.floors,_that.unitsPerFloor,_that.builtIn,_that.crown,_that.glazing,_that.facilities,_that.stationId,_that.metresToStation,_that.metresToShoppingCenter,_that.district,_that.shoppingCenter,_that.station);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh,  String cityId,  double lat,  double lon,  int floors,  int unitsPerFloor,  int builtIn, @JsonKey(unknownEnumValue: Crown.tank)  Crown crown, @JsonKey(unknownEnumValue: Glazing.punched)  Glazing glazing,  List<String> facilities,  String? stationId,  int? metresToStation,  int? metresToShoppingCenter, @JsonKey(name: 'area')  Area? district, @JsonKey(name: 'center')  Area? shoppingCenter,  Station? station)  $default,) {final _that = this;
switch (_that) {
case _Building():
return $default(_that.id,_that.nameEn,_that.nameTh,_that.cityId,_that.lat,_that.lon,_that.floors,_that.unitsPerFloor,_that.builtIn,_that.crown,_that.glazing,_that.facilities,_that.stationId,_that.metresToStation,_that.metresToShoppingCenter,_that.district,_that.shoppingCenter,_that.station);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameEn,  String nameTh,  String cityId,  double lat,  double lon,  int floors,  int unitsPerFloor,  int builtIn, @JsonKey(unknownEnumValue: Crown.tank)  Crown crown, @JsonKey(unknownEnumValue: Glazing.punched)  Glazing glazing,  List<String> facilities,  String? stationId,  int? metresToStation,  int? metresToShoppingCenter, @JsonKey(name: 'area')  Area? district, @JsonKey(name: 'center')  Area? shoppingCenter,  Station? station)?  $default,) {final _that = this;
switch (_that) {
case _Building() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh,_that.cityId,_that.lat,_that.lon,_that.floors,_that.unitsPerFloor,_that.builtIn,_that.crown,_that.glazing,_that.facilities,_that.stationId,_that.metresToStation,_that.metresToShoppingCenter,_that.district,_that.shoppingCenter,_that.station);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Building extends Building {
  const _Building({required this.id, required this.nameEn, required this.nameTh, required this.cityId, required this.lat, required this.lon, required this.floors, required this.unitsPerFloor, required this.builtIn, @JsonKey(unknownEnumValue: Crown.tank) required this.crown, @JsonKey(unknownEnumValue: Glazing.punched) required this.glazing, final  List<String> facilities = const <String>[], this.stationId, this.metresToStation, this.metresToShoppingCenter, @JsonKey(name: 'area') this.district, @JsonKey(name: 'center') this.shoppingCenter, this.station}): _facilities = facilities,super._();
  factory _Building.fromJson(Map<String, dynamic> json) => _$BuildingFromJson(json);

@override final  String id;
@override final  String nameEn;
@override final  String nameTh;
@override final  String cityId;
@override final  double lat;
@override final  double lon;
@override final  int floors;
@override final  int unitsPerFloor;
@override final  int builtIn;
@override@JsonKey(unknownEnumValue: Crown.tank) final  Crown crown;
@override@JsonKey(unknownEnumValue: Glazing.punched) final  Glazing glazing;
 final  List<String> _facilities;
@override@JsonKey() List<String> get facilities {
  if (_facilities is EqualUnmodifiableListView) return _facilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_facilities);
}

@override final  String? stationId;
@override final  int? metresToStation;
@override final  int? metresToShoppingCenter;
@override@JsonKey(name: 'area') final  Area? district;
@override@JsonKey(name: 'center') final  Area? shoppingCenter;
/// Only a home brings the whole station along.
@override final  Station? station;

/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuildingCopyWith<_Building> get copyWith => __$BuildingCopyWithImpl<_Building>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Building&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.cityId, cityId) || other.cityId == cityId)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.floors, floors) || other.floors == floors)&&(identical(other.unitsPerFloor, unitsPerFloor) || other.unitsPerFloor == unitsPerFloor)&&(identical(other.builtIn, builtIn) || other.builtIn == builtIn)&&(identical(other.crown, crown) || other.crown == crown)&&(identical(other.glazing, glazing) || other.glazing == glazing)&&const DeepCollectionEquality().equals(other._facilities, _facilities)&&(identical(other.stationId, stationId) || other.stationId == stationId)&&(identical(other.metresToStation, metresToStation) || other.metresToStation == metresToStation)&&(identical(other.metresToShoppingCenter, metresToShoppingCenter) || other.metresToShoppingCenter == metresToShoppingCenter)&&(identical(other.district, district) || other.district == district)&&(identical(other.shoppingCenter, shoppingCenter) || other.shoppingCenter == shoppingCenter)&&(identical(other.station, station) || other.station == station));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh,cityId,lat,lon,floors,unitsPerFloor,builtIn,crown,glazing,const DeepCollectionEquality().hash(_facilities),stationId,metresToStation,metresToShoppingCenter,district,shoppingCenter,station);

@override
String toString() {
  return 'Building(id: $id, nameEn: $nameEn, nameTh: $nameTh, cityId: $cityId, lat: $lat, lon: $lon, floors: $floors, unitsPerFloor: $unitsPerFloor, builtIn: $builtIn, crown: $crown, glazing: $glazing, facilities: $facilities, stationId: $stationId, metresToStation: $metresToStation, metresToShoppingCenter: $metresToShoppingCenter, district: $district, shoppingCenter: $shoppingCenter, station: $station)';
}


}

/// @nodoc
abstract mixin class _$BuildingCopyWith<$Res> implements $BuildingCopyWith<$Res> {
  factory _$BuildingCopyWith(_Building value, $Res Function(_Building) _then) = __$BuildingCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameEn, String nameTh, String cityId, double lat, double lon, int floors, int unitsPerFloor, int builtIn,@JsonKey(unknownEnumValue: Crown.tank) Crown crown,@JsonKey(unknownEnumValue: Glazing.punched) Glazing glazing, List<String> facilities, String? stationId, int? metresToStation, int? metresToShoppingCenter,@JsonKey(name: 'area') Area? district,@JsonKey(name: 'center') Area? shoppingCenter, Station? station
});


@override $AreaCopyWith<$Res>? get district;@override $AreaCopyWith<$Res>? get shoppingCenter;@override $StationCopyWith<$Res>? get station;

}
/// @nodoc
class __$BuildingCopyWithImpl<$Res>
    implements _$BuildingCopyWith<$Res> {
  __$BuildingCopyWithImpl(this._self, this._then);

  final _Building _self;
  final $Res Function(_Building) _then;

/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,Object? cityId = null,Object? lat = null,Object? lon = null,Object? floors = null,Object? unitsPerFloor = null,Object? builtIn = null,Object? crown = null,Object? glazing = null,Object? facilities = null,Object? stationId = freezed,Object? metresToStation = freezed,Object? metresToShoppingCenter = freezed,Object? district = freezed,Object? shoppingCenter = freezed,Object? station = freezed,}) {
  return _then(_Building(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,floors: null == floors ? _self.floors : floors // ignore: cast_nullable_to_non_nullable
as int,unitsPerFloor: null == unitsPerFloor ? _self.unitsPerFloor : unitsPerFloor // ignore: cast_nullable_to_non_nullable
as int,builtIn: null == builtIn ? _self.builtIn : builtIn // ignore: cast_nullable_to_non_nullable
as int,crown: null == crown ? _self.crown : crown // ignore: cast_nullable_to_non_nullable
as Crown,glazing: null == glazing ? _self.glazing : glazing // ignore: cast_nullable_to_non_nullable
as Glazing,facilities: null == facilities ? _self._facilities : facilities // ignore: cast_nullable_to_non_nullable
as List<String>,stationId: freezed == stationId ? _self.stationId : stationId // ignore: cast_nullable_to_non_nullable
as String?,metresToStation: freezed == metresToStation ? _self.metresToStation : metresToStation // ignore: cast_nullable_to_non_nullable
as int?,metresToShoppingCenter: freezed == metresToShoppingCenter ? _self.metresToShoppingCenter : metresToShoppingCenter // ignore: cast_nullable_to_non_nullable
as int?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as Area?,shoppingCenter: freezed == shoppingCenter ? _self.shoppingCenter : shoppingCenter // ignore: cast_nullable_to_non_nullable
as Area?,station: freezed == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as Station?,
  ));
}

/// Create a copy of Building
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
}/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaCopyWith<$Res>? get shoppingCenter {
    if (_self.shoppingCenter == null) {
    return null;
  }

  return $AreaCopyWith<$Res>(_self.shoppingCenter!, (value) {
    return _then(_self.copyWith(shoppingCenter: value));
  });
}/// Create a copy of Building
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StationCopyWith<$Res>? get station {
    if (_self.station == null) {
    return null;
  }

  return $StationCopyWith<$Res>(_self.station!, (value) {
    return _then(_self.copyWith(station: value));
  });
}
}


/// @nodoc
mixin _$BuildingMatch {

 String get buildingId; int get homes; int get lowestPrice;
/// Create a copy of BuildingMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuildingMatchCopyWith<BuildingMatch> get copyWith => _$BuildingMatchCopyWithImpl<BuildingMatch>(this as BuildingMatch, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuildingMatch&&(identical(other.buildingId, buildingId) || other.buildingId == buildingId)&&(identical(other.homes, homes) || other.homes == homes)&&(identical(other.lowestPrice, lowestPrice) || other.lowestPrice == lowestPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buildingId,homes,lowestPrice);

@override
String toString() {
  return 'BuildingMatch(buildingId: $buildingId, homes: $homes, lowestPrice: $lowestPrice)';
}


}

/// @nodoc
abstract mixin class $BuildingMatchCopyWith<$Res>  {
  factory $BuildingMatchCopyWith(BuildingMatch value, $Res Function(BuildingMatch) _then) = _$BuildingMatchCopyWithImpl;
@useResult
$Res call({
 String buildingId, int homes, int lowestPrice
});




}
/// @nodoc
class _$BuildingMatchCopyWithImpl<$Res>
    implements $BuildingMatchCopyWith<$Res> {
  _$BuildingMatchCopyWithImpl(this._self, this._then);

  final BuildingMatch _self;
  final $Res Function(BuildingMatch) _then;

/// Create a copy of BuildingMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buildingId = null,Object? homes = null,Object? lowestPrice = null,}) {
  return _then(_self.copyWith(
buildingId: null == buildingId ? _self.buildingId : buildingId // ignore: cast_nullable_to_non_nullable
as String,homes: null == homes ? _self.homes : homes // ignore: cast_nullable_to_non_nullable
as int,lowestPrice: null == lowestPrice ? _self.lowestPrice : lowestPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BuildingMatch].
extension BuildingMatchPatterns on BuildingMatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BuildingMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BuildingMatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BuildingMatch value)  $default,){
final _that = this;
switch (_that) {
case _BuildingMatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BuildingMatch value)?  $default,){
final _that = this;
switch (_that) {
case _BuildingMatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String buildingId,  int homes,  int lowestPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BuildingMatch() when $default != null:
return $default(_that.buildingId,_that.homes,_that.lowestPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String buildingId,  int homes,  int lowestPrice)  $default,) {final _that = this;
switch (_that) {
case _BuildingMatch():
return $default(_that.buildingId,_that.homes,_that.lowestPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String buildingId,  int homes,  int lowestPrice)?  $default,) {final _that = this;
switch (_that) {
case _BuildingMatch() when $default != null:
return $default(_that.buildingId,_that.homes,_that.lowestPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _BuildingMatch implements BuildingMatch {
  const _BuildingMatch({required this.buildingId, required this.homes, required this.lowestPrice});
  factory _BuildingMatch.fromJson(Map<String, dynamic> json) => _$BuildingMatchFromJson(json);

@override final  String buildingId;
@override final  int homes;
@override final  int lowestPrice;

/// Create a copy of BuildingMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuildingMatchCopyWith<_BuildingMatch> get copyWith => __$BuildingMatchCopyWithImpl<_BuildingMatch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuildingMatch&&(identical(other.buildingId, buildingId) || other.buildingId == buildingId)&&(identical(other.homes, homes) || other.homes == homes)&&(identical(other.lowestPrice, lowestPrice) || other.lowestPrice == lowestPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,buildingId,homes,lowestPrice);

@override
String toString() {
  return 'BuildingMatch(buildingId: $buildingId, homes: $homes, lowestPrice: $lowestPrice)';
}


}

/// @nodoc
abstract mixin class _$BuildingMatchCopyWith<$Res> implements $BuildingMatchCopyWith<$Res> {
  factory _$BuildingMatchCopyWith(_BuildingMatch value, $Res Function(_BuildingMatch) _then) = __$BuildingMatchCopyWithImpl;
@override @useResult
$Res call({
 String buildingId, int homes, int lowestPrice
});




}
/// @nodoc
class __$BuildingMatchCopyWithImpl<$Res>
    implements _$BuildingMatchCopyWith<$Res> {
  __$BuildingMatchCopyWithImpl(this._self, this._then);

  final _BuildingMatch _self;
  final $Res Function(_BuildingMatch) _then;

/// Create a copy of BuildingMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buildingId = null,Object? homes = null,Object? lowestPrice = null,}) {
  return _then(_BuildingMatch(
buildingId: null == buildingId ? _self.buildingId : buildingId // ignore: cast_nullable_to_non_nullable
as String,homes: null == homes ? _self.homes : homes // ignore: cast_nullable_to_non_nullable
as int,lowestPrice: null == lowestPrice ? _self.lowestPrice : lowestPrice // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
