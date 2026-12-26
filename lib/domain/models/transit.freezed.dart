// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Station {

 String get id; String get nameEn; String get nameTh; double get lat; double get lon;
/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationCopyWith<Station> get copyWith => _$StationCopyWithImpl<Station>(this as Station, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Station&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh,lat,lon);

@override
String toString() {
  return 'Station(id: $id, nameEn: $nameEn, nameTh: $nameTh, lat: $lat, lon: $lon)';
}


}

/// @nodoc
abstract mixin class $StationCopyWith<$Res>  {
  factory $StationCopyWith(Station value, $Res Function(Station) _then) = _$StationCopyWithImpl;
@useResult
$Res call({
 String id, String nameEn, String nameTh, double lat, double lon
});




}
/// @nodoc
class _$StationCopyWithImpl<$Res>
    implements $StationCopyWith<$Res> {
  _$StationCopyWithImpl(this._self, this._then);

  final Station _self;
  final $Res Function(Station) _then;

/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,Object? lat = null,Object? lon = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Station].
extension StationPatterns on Station {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Station value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Station() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Station value)  $default,){
final _that = this;
switch (_that) {
case _Station():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Station value)?  $default,){
final _that = this;
switch (_that) {
case _Station() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh,  double lat,  double lon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Station() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh,_that.lat,_that.lon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh,  double lat,  double lon)  $default,) {final _that = this;
switch (_that) {
case _Station():
return $default(_that.id,_that.nameEn,_that.nameTh,_that.lat,_that.lon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameEn,  String nameTh,  double lat,  double lon)?  $default,) {final _that = this;
switch (_that) {
case _Station() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh,_that.lat,_that.lon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Station extends Station {
  const _Station({required this.id, required this.nameEn, required this.nameTh, required this.lat, required this.lon}): super._();
  factory _Station.fromJson(Map<String, dynamic> json) => _$StationFromJson(json);

@override final  String id;
@override final  String nameEn;
@override final  String nameTh;
@override final  double lat;
@override final  double lon;

/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationCopyWith<_Station> get copyWith => __$StationCopyWithImpl<_Station>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Station&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh,lat,lon);

@override
String toString() {
  return 'Station(id: $id, nameEn: $nameEn, nameTh: $nameTh, lat: $lat, lon: $lon)';
}


}

/// @nodoc
abstract mixin class _$StationCopyWith<$Res> implements $StationCopyWith<$Res> {
  factory _$StationCopyWith(_Station value, $Res Function(_Station) _then) = __$StationCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameEn, String nameTh, double lat, double lon
});




}
/// @nodoc
class __$StationCopyWithImpl<$Res>
    implements _$StationCopyWith<$Res> {
  __$StationCopyWithImpl(this._self, this._then);

  final _Station _self;
  final $Res Function(_Station) _then;

/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,Object? lat = null,Object? lon = null,}) {
  return _then(_Station(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$TransitLine {

 String get id; String get nameEn; String get nameTh;/// As on the signs, such as `#65B724`.
 String get colour;/// In the order the train calls at them.
@JsonKey(name: 'stops', fromJson: _stationsOfStops) List<Station> get stations;
/// Create a copy of TransitLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransitLineCopyWith<TransitLine> get copyWith => _$TransitLineCopyWithImpl<TransitLine>(this as TransitLine, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransitLine&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.colour, colour) || other.colour == colour)&&const DeepCollectionEquality().equals(other.stations, stations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh,colour,const DeepCollectionEquality().hash(stations));

@override
String toString() {
  return 'TransitLine(id: $id, nameEn: $nameEn, nameTh: $nameTh, colour: $colour, stations: $stations)';
}


}

/// @nodoc
abstract mixin class $TransitLineCopyWith<$Res>  {
  factory $TransitLineCopyWith(TransitLine value, $Res Function(TransitLine) _then) = _$TransitLineCopyWithImpl;
@useResult
$Res call({
 String id, String nameEn, String nameTh, String colour,@JsonKey(name: 'stops', fromJson: _stationsOfStops) List<Station> stations
});




}
/// @nodoc
class _$TransitLineCopyWithImpl<$Res>
    implements $TransitLineCopyWith<$Res> {
  _$TransitLineCopyWithImpl(this._self, this._then);

  final TransitLine _self;
  final $Res Function(TransitLine) _then;

/// Create a copy of TransitLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,Object? colour = null,Object? stations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,colour: null == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as String,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,
  ));
}

}


/// Adds pattern-matching-related methods to [TransitLine].
extension TransitLinePatterns on TransitLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransitLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransitLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransitLine value)  $default,){
final _that = this;
switch (_that) {
case _TransitLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransitLine value)?  $default,){
final _that = this;
switch (_that) {
case _TransitLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh,  String colour, @JsonKey(name: 'stops', fromJson: _stationsOfStops)  List<Station> stations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransitLine() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh,_that.colour,_that.stations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameEn,  String nameTh,  String colour, @JsonKey(name: 'stops', fromJson: _stationsOfStops)  List<Station> stations)  $default,) {final _that = this;
switch (_that) {
case _TransitLine():
return $default(_that.id,_that.nameEn,_that.nameTh,_that.colour,_that.stations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameEn,  String nameTh,  String colour, @JsonKey(name: 'stops', fromJson: _stationsOfStops)  List<Station> stations)?  $default,) {final _that = this;
switch (_that) {
case _TransitLine() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameTh,_that.colour,_that.stations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _TransitLine implements TransitLine {
  const _TransitLine({required this.id, required this.nameEn, required this.nameTh, required this.colour, @JsonKey(name: 'stops', fromJson: _stationsOfStops) required final  List<Station> stations}): _stations = stations;
  factory _TransitLine.fromJson(Map<String, dynamic> json) => _$TransitLineFromJson(json);

@override final  String id;
@override final  String nameEn;
@override final  String nameTh;
/// As on the signs, such as `#65B724`.
@override final  String colour;
/// In the order the train calls at them.
 final  List<Station> _stations;
/// In the order the train calls at them.
@override@JsonKey(name: 'stops', fromJson: _stationsOfStops) List<Station> get stations {
  if (_stations is EqualUnmodifiableListView) return _stations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stations);
}


/// Create a copy of TransitLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransitLineCopyWith<_TransitLine> get copyWith => __$TransitLineCopyWithImpl<_TransitLine>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransitLine&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh)&&(identical(other.colour, colour) || other.colour == colour)&&const DeepCollectionEquality().equals(other._stations, _stations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameTh,colour,const DeepCollectionEquality().hash(_stations));

@override
String toString() {
  return 'TransitLine(id: $id, nameEn: $nameEn, nameTh: $nameTh, colour: $colour, stations: $stations)';
}


}

/// @nodoc
abstract mixin class _$TransitLineCopyWith<$Res> implements $TransitLineCopyWith<$Res> {
  factory _$TransitLineCopyWith(_TransitLine value, $Res Function(_TransitLine) _then) = __$TransitLineCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameEn, String nameTh, String colour,@JsonKey(name: 'stops', fromJson: _stationsOfStops) List<Station> stations
});




}
/// @nodoc
class __$TransitLineCopyWithImpl<$Res>
    implements _$TransitLineCopyWith<$Res> {
  __$TransitLineCopyWithImpl(this._self, this._then);

  final _TransitLine _self;
  final $Res Function(_TransitLine) _then;

/// Create a copy of TransitLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameEn = null,Object? nameTh = null,Object? colour = null,Object? stations = null,}) {
  return _then(_TransitLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,colour: null == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as String,stations: null == stations ? _self._stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,
  ));
}


}


/// @nodoc
mixin _$StationLink {

 String get fromId; String get toId; int get stops;
/// Create a copy of StationLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationLinkCopyWith<StationLink> get copyWith => _$StationLinkCopyWithImpl<StationLink>(this as StationLink, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StationLink&&(identical(other.fromId, fromId) || other.fromId == fromId)&&(identical(other.toId, toId) || other.toId == toId)&&(identical(other.stops, stops) || other.stops == stops));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fromId,toId,stops);

@override
String toString() {
  return 'StationLink(fromId: $fromId, toId: $toId, stops: $stops)';
}


}

/// @nodoc
abstract mixin class $StationLinkCopyWith<$Res>  {
  factory $StationLinkCopyWith(StationLink value, $Res Function(StationLink) _then) = _$StationLinkCopyWithImpl;
@useResult
$Res call({
 String fromId, String toId, int stops
});




}
/// @nodoc
class _$StationLinkCopyWithImpl<$Res>
    implements $StationLinkCopyWith<$Res> {
  _$StationLinkCopyWithImpl(this._self, this._then);

  final StationLink _self;
  final $Res Function(StationLink) _then;

/// Create a copy of StationLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromId = null,Object? toId = null,Object? stops = null,}) {
  return _then(_self.copyWith(
fromId: null == fromId ? _self.fromId : fromId // ignore: cast_nullable_to_non_nullable
as String,toId: null == toId ? _self.toId : toId // ignore: cast_nullable_to_non_nullable
as String,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StationLink].
extension StationLinkPatterns on StationLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StationLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StationLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StationLink value)  $default,){
final _that = this;
switch (_that) {
case _StationLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StationLink value)?  $default,){
final _that = this;
switch (_that) {
case _StationLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fromId,  String toId,  int stops)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StationLink() when $default != null:
return $default(_that.fromId,_that.toId,_that.stops);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fromId,  String toId,  int stops)  $default,) {final _that = this;
switch (_that) {
case _StationLink():
return $default(_that.fromId,_that.toId,_that.stops);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fromId,  String toId,  int stops)?  $default,) {final _that = this;
switch (_that) {
case _StationLink() when $default != null:
return $default(_that.fromId,_that.toId,_that.stops);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _StationLink implements StationLink {
  const _StationLink({required this.fromId, required this.toId, required this.stops});
  factory _StationLink.fromJson(Map<String, dynamic> json) => _$StationLinkFromJson(json);

@override final  String fromId;
@override final  String toId;
@override final  int stops;

/// Create a copy of StationLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationLinkCopyWith<_StationLink> get copyWith => __$StationLinkCopyWithImpl<_StationLink>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StationLink&&(identical(other.fromId, fromId) || other.fromId == fromId)&&(identical(other.toId, toId) || other.toId == toId)&&(identical(other.stops, stops) || other.stops == stops));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fromId,toId,stops);

@override
String toString() {
  return 'StationLink(fromId: $fromId, toId: $toId, stops: $stops)';
}


}

/// @nodoc
abstract mixin class _$StationLinkCopyWith<$Res> implements $StationLinkCopyWith<$Res> {
  factory _$StationLinkCopyWith(_StationLink value, $Res Function(_StationLink) _then) = __$StationLinkCopyWithImpl;
@override @useResult
$Res call({
 String fromId, String toId, int stops
});




}
/// @nodoc
class __$StationLinkCopyWithImpl<$Res>
    implements _$StationLinkCopyWith<$Res> {
  __$StationLinkCopyWithImpl(this._self, this._then);

  final _StationLink _self;
  final $Res Function(_StationLink) _then;

/// Create a copy of StationLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromId = null,Object? toId = null,Object? stops = null,}) {
  return _then(_StationLink(
fromId: null == fromId ? _self.fromId : fromId // ignore: cast_nullable_to_non_nullable
as String,toId: null == toId ? _self.toId : toId // ignore: cast_nullable_to_non_nullable
as String,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
