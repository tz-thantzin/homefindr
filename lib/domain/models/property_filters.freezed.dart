// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PropertyFilters {

 String get cityId; Deal get deal;/// The id of a [Place].
 String? get near;/// How many stops from the station the home may be. 0 is at the station itself.
 int get stops; int? get maxPrice;/// 0 is a studio, 3 means three or more.
 int? get bedrooms; Map<ExtraFilter, String> get extras; PropertySort get sort;
/// Create a copy of PropertyFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyFiltersCopyWith<PropertyFilters> get copyWith => _$PropertyFiltersCopyWithImpl<PropertyFilters>(this as PropertyFilters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyFilters&&(identical(other.cityId, cityId) || other.cityId == cityId)&&(identical(other.deal, deal) || other.deal == deal)&&(identical(other.near, near) || other.near == near)&&(identical(other.stops, stops) || other.stops == stops)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&const DeepCollectionEquality().equals(other.extras, extras)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,cityId,deal,near,stops,maxPrice,bedrooms,const DeepCollectionEquality().hash(extras),sort);

@override
String toString() {
  return 'PropertyFilters(cityId: $cityId, deal: $deal, near: $near, stops: $stops, maxPrice: $maxPrice, bedrooms: $bedrooms, extras: $extras, sort: $sort)';
}


}

/// @nodoc
abstract mixin class $PropertyFiltersCopyWith<$Res>  {
  factory $PropertyFiltersCopyWith(PropertyFilters value, $Res Function(PropertyFilters) _then) = _$PropertyFiltersCopyWithImpl;
@useResult
$Res call({
 String cityId, Deal deal, String? near, int stops, int? maxPrice, int? bedrooms, Map<ExtraFilter, String> extras, PropertySort sort
});




}
/// @nodoc
class _$PropertyFiltersCopyWithImpl<$Res>
    implements $PropertyFiltersCopyWith<$Res> {
  _$PropertyFiltersCopyWithImpl(this._self, this._then);

  final PropertyFilters _self;
  final $Res Function(PropertyFilters) _then;

/// Create a copy of PropertyFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cityId = null,Object? deal = null,Object? near = freezed,Object? stops = null,Object? maxPrice = freezed,Object? bedrooms = freezed,Object? extras = null,Object? sort = null,}) {
  return _then(_self.copyWith(
cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as String,deal: null == deal ? _self.deal : deal // ignore: cast_nullable_to_non_nullable
as Deal,near: freezed == near ? _self.near : near // ignore: cast_nullable_to_non_nullable
as String?,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as Map<ExtraFilter, String>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as PropertySort,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyFilters].
extension PropertyFiltersPatterns on PropertyFilters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyFilters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyFilters value)  $default,){
final _that = this;
switch (_that) {
case _PropertyFilters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyFilters value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyFilters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cityId,  Deal deal,  String? near,  int stops,  int? maxPrice,  int? bedrooms,  Map<ExtraFilter, String> extras,  PropertySort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyFilters() when $default != null:
return $default(_that.cityId,_that.deal,_that.near,_that.stops,_that.maxPrice,_that.bedrooms,_that.extras,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cityId,  Deal deal,  String? near,  int stops,  int? maxPrice,  int? bedrooms,  Map<ExtraFilter, String> extras,  PropertySort sort)  $default,) {final _that = this;
switch (_that) {
case _PropertyFilters():
return $default(_that.cityId,_that.deal,_that.near,_that.stops,_that.maxPrice,_that.bedrooms,_that.extras,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cityId,  Deal deal,  String? near,  int stops,  int? maxPrice,  int? bedrooms,  Map<ExtraFilter, String> extras,  PropertySort sort)?  $default,) {final _that = this;
switch (_that) {
case _PropertyFilters() when $default != null:
return $default(_that.cityId,_that.deal,_that.near,_that.stops,_that.maxPrice,_that.bedrooms,_that.extras,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _PropertyFilters extends PropertyFilters {
  const _PropertyFilters({this.cityId = City.firstId, this.deal = Deal.rent, this.near, this.stops = 0, this.maxPrice, this.bedrooms, final  Map<ExtraFilter, String> extras = const <ExtraFilter, String>{}, this.sort = PropertySort.confirmed}): _extras = extras,super._();
  

@override@JsonKey() final  String cityId;
@override@JsonKey() final  Deal deal;
/// The id of a [Place].
@override final  String? near;
/// How many stops from the station the home may be. 0 is at the station itself.
@override@JsonKey() final  int stops;
@override final  int? maxPrice;
/// 0 is a studio, 3 means three or more.
@override final  int? bedrooms;
 final  Map<ExtraFilter, String> _extras;
@override@JsonKey() Map<ExtraFilter, String> get extras {
  if (_extras is EqualUnmodifiableMapView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extras);
}

@override@JsonKey() final  PropertySort sort;

/// Create a copy of PropertyFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyFiltersCopyWith<_PropertyFilters> get copyWith => __$PropertyFiltersCopyWithImpl<_PropertyFilters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyFilters&&(identical(other.cityId, cityId) || other.cityId == cityId)&&(identical(other.deal, deal) || other.deal == deal)&&(identical(other.near, near) || other.near == near)&&(identical(other.stops, stops) || other.stops == stops)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&const DeepCollectionEquality().equals(other._extras, _extras)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,cityId,deal,near,stops,maxPrice,bedrooms,const DeepCollectionEquality().hash(_extras),sort);

@override
String toString() {
  return 'PropertyFilters(cityId: $cityId, deal: $deal, near: $near, stops: $stops, maxPrice: $maxPrice, bedrooms: $bedrooms, extras: $extras, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$PropertyFiltersCopyWith<$Res> implements $PropertyFiltersCopyWith<$Res> {
  factory _$PropertyFiltersCopyWith(_PropertyFilters value, $Res Function(_PropertyFilters) _then) = __$PropertyFiltersCopyWithImpl;
@override @useResult
$Res call({
 String cityId, Deal deal, String? near, int stops, int? maxPrice, int? bedrooms, Map<ExtraFilter, String> extras, PropertySort sort
});




}
/// @nodoc
class __$PropertyFiltersCopyWithImpl<$Res>
    implements _$PropertyFiltersCopyWith<$Res> {
  __$PropertyFiltersCopyWithImpl(this._self, this._then);

  final _PropertyFilters _self;
  final $Res Function(_PropertyFilters) _then;

/// Create a copy of PropertyFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cityId = null,Object? deal = null,Object? near = freezed,Object? stops = null,Object? maxPrice = freezed,Object? bedrooms = freezed,Object? extras = null,Object? sort = null,}) {
  return _then(_PropertyFilters(
cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as String,deal: null == deal ? _self.deal : deal // ignore: cast_nullable_to_non_nullable
as Deal,near: freezed == near ? _self.near : near // ignore: cast_nullable_to_non_nullable
as String?,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,bedrooms: freezed == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int?,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as Map<ExtraFilter, String>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as PropertySort,
  ));
}


}

// dart format on
