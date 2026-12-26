// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PropertyPhoto {

 String get path; String get altEn; String get altTh;/// Fills the frame until the photo arrives, such as `#736a63`.
 String get placeholderColour;
/// Create a copy of PropertyPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyPhotoCopyWith<PropertyPhoto> get copyWith => _$PropertyPhotoCopyWithImpl<PropertyPhoto>(this as PropertyPhoto, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyPhoto&&(identical(other.path, path) || other.path == path)&&(identical(other.altEn, altEn) || other.altEn == altEn)&&(identical(other.altTh, altTh) || other.altTh == altTh)&&(identical(other.placeholderColour, placeholderColour) || other.placeholderColour == placeholderColour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,path,altEn,altTh,placeholderColour);

@override
String toString() {
  return 'PropertyPhoto(path: $path, altEn: $altEn, altTh: $altTh, placeholderColour: $placeholderColour)';
}


}

/// @nodoc
abstract mixin class $PropertyPhotoCopyWith<$Res>  {
  factory $PropertyPhotoCopyWith(PropertyPhoto value, $Res Function(PropertyPhoto) _then) = _$PropertyPhotoCopyWithImpl;
@useResult
$Res call({
 String path, String altEn, String altTh, String placeholderColour
});




}
/// @nodoc
class _$PropertyPhotoCopyWithImpl<$Res>
    implements $PropertyPhotoCopyWith<$Res> {
  _$PropertyPhotoCopyWithImpl(this._self, this._then);

  final PropertyPhoto _self;
  final $Res Function(PropertyPhoto) _then;

/// Create a copy of PropertyPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? altEn = null,Object? altTh = null,Object? placeholderColour = null,}) {
  return _then(_self.copyWith(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,altEn: null == altEn ? _self.altEn : altEn // ignore: cast_nullable_to_non_nullable
as String,altTh: null == altTh ? _self.altTh : altTh // ignore: cast_nullable_to_non_nullable
as String,placeholderColour: null == placeholderColour ? _self.placeholderColour : placeholderColour // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyPhoto].
extension PropertyPhotoPatterns on PropertyPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyPhoto value)  $default,){
final _that = this;
switch (_that) {
case _PropertyPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String altEn,  String altTh,  String placeholderColour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyPhoto() when $default != null:
return $default(_that.path,_that.altEn,_that.altTh,_that.placeholderColour);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String altEn,  String altTh,  String placeholderColour)  $default,) {final _that = this;
switch (_that) {
case _PropertyPhoto():
return $default(_that.path,_that.altEn,_that.altTh,_that.placeholderColour);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String altEn,  String altTh,  String placeholderColour)?  $default,) {final _that = this;
switch (_that) {
case _PropertyPhoto() when $default != null:
return $default(_that.path,_that.altEn,_that.altTh,_that.placeholderColour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _PropertyPhoto extends PropertyPhoto {
  const _PropertyPhoto({required this.path, required this.altEn, required this.altTh, required this.placeholderColour}): super._();
  factory _PropertyPhoto.fromJson(Map<String, dynamic> json) => _$PropertyPhotoFromJson(json);

@override final  String path;
@override final  String altEn;
@override final  String altTh;
/// Fills the frame until the photo arrives, such as `#736a63`.
@override final  String placeholderColour;

/// Create a copy of PropertyPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyPhotoCopyWith<_PropertyPhoto> get copyWith => __$PropertyPhotoCopyWithImpl<_PropertyPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyPhoto&&(identical(other.path, path) || other.path == path)&&(identical(other.altEn, altEn) || other.altEn == altEn)&&(identical(other.altTh, altTh) || other.altTh == altTh)&&(identical(other.placeholderColour, placeholderColour) || other.placeholderColour == placeholderColour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,path,altEn,altTh,placeholderColour);

@override
String toString() {
  return 'PropertyPhoto(path: $path, altEn: $altEn, altTh: $altTh, placeholderColour: $placeholderColour)';
}


}

/// @nodoc
abstract mixin class _$PropertyPhotoCopyWith<$Res> implements $PropertyPhotoCopyWith<$Res> {
  factory _$PropertyPhotoCopyWith(_PropertyPhoto value, $Res Function(_PropertyPhoto) _then) = __$PropertyPhotoCopyWithImpl;
@override @useResult
$Res call({
 String path, String altEn, String altTh, String placeholderColour
});




}
/// @nodoc
class __$PropertyPhotoCopyWithImpl<$Res>
    implements _$PropertyPhotoCopyWith<$Res> {
  __$PropertyPhotoCopyWithImpl(this._self, this._then);

  final _PropertyPhoto _self;
  final $Res Function(_PropertyPhoto) _then;

/// Create a copy of PropertyPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? altEn = null,Object? altTh = null,Object? placeholderColour = null,}) {
  return _then(_PropertyPhoto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,altEn: null == altEn ? _self.altEn : altEn // ignore: cast_nullable_to_non_nullable
as String,altTh: null == altTh ? _self.altTh : altTh // ignore: cast_nullable_to_non_nullable
as String,placeholderColour: null == placeholderColour ? _self.placeholderColour : placeholderColour // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Agent {

 String get name; List<String> get languages; DateTime? get verifiedAt;@JsonKey(readValue: _readAgencyName) String? get agencyName;
/// Create a copy of Agent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgentCopyWith<Agent> get copyWith => _$AgentCopyWithImpl<Agent>(this as Agent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Agent&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.languages, languages)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.agencyName, agencyName) || other.agencyName == agencyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(languages),verifiedAt,agencyName);

@override
String toString() {
  return 'Agent(name: $name, languages: $languages, verifiedAt: $verifiedAt, agencyName: $agencyName)';
}


}

/// @nodoc
abstract mixin class $AgentCopyWith<$Res>  {
  factory $AgentCopyWith(Agent value, $Res Function(Agent) _then) = _$AgentCopyWithImpl;
@useResult
$Res call({
 String name, List<String> languages, DateTime? verifiedAt,@JsonKey(readValue: _readAgencyName) String? agencyName
});




}
/// @nodoc
class _$AgentCopyWithImpl<$Res>
    implements $AgentCopyWith<$Res> {
  _$AgentCopyWithImpl(this._self, this._then);

  final Agent _self;
  final $Res Function(Agent) _then;

/// Create a copy of Agent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? languages = null,Object? verifiedAt = freezed,Object? agencyName = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,agencyName: freezed == agencyName ? _self.agencyName : agencyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Agent].
extension AgentPatterns on Agent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Agent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Agent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Agent value)  $default,){
final _that = this;
switch (_that) {
case _Agent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Agent value)?  $default,){
final _that = this;
switch (_that) {
case _Agent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<String> languages,  DateTime? verifiedAt, @JsonKey(readValue: _readAgencyName)  String? agencyName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Agent() when $default != null:
return $default(_that.name,_that.languages,_that.verifiedAt,_that.agencyName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<String> languages,  DateTime? verifiedAt, @JsonKey(readValue: _readAgencyName)  String? agencyName)  $default,) {final _that = this;
switch (_that) {
case _Agent():
return $default(_that.name,_that.languages,_that.verifiedAt,_that.agencyName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<String> languages,  DateTime? verifiedAt, @JsonKey(readValue: _readAgencyName)  String? agencyName)?  $default,) {final _that = this;
switch (_that) {
case _Agent() when $default != null:
return $default(_that.name,_that.languages,_that.verifiedAt,_that.agencyName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Agent extends Agent {
  const _Agent({required this.name, final  List<String> languages = const <String>[], this.verifiedAt, @JsonKey(readValue: _readAgencyName) this.agencyName}): _languages = languages,super._();
  factory _Agent.fromJson(Map<String, dynamic> json) => _$AgentFromJson(json);

@override final  String name;
 final  List<String> _languages;
@override@JsonKey() List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

@override final  DateTime? verifiedAt;
@override@JsonKey(readValue: _readAgencyName) final  String? agencyName;

/// Create a copy of Agent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgentCopyWith<_Agent> get copyWith => __$AgentCopyWithImpl<_Agent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Agent&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._languages, _languages)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.agencyName, agencyName) || other.agencyName == agencyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_languages),verifiedAt,agencyName);

@override
String toString() {
  return 'Agent(name: $name, languages: $languages, verifiedAt: $verifiedAt, agencyName: $agencyName)';
}


}

/// @nodoc
abstract mixin class _$AgentCopyWith<$Res> implements $AgentCopyWith<$Res> {
  factory _$AgentCopyWith(_Agent value, $Res Function(_Agent) _then) = __$AgentCopyWithImpl;
@override @useResult
$Res call({
 String name, List<String> languages, DateTime? verifiedAt,@JsonKey(readValue: _readAgencyName) String? agencyName
});




}
/// @nodoc
class __$AgentCopyWithImpl<$Res>
    implements _$AgentCopyWith<$Res> {
  __$AgentCopyWithImpl(this._self, this._then);

  final _Agent _self;
  final $Res Function(_Agent) _then;

/// Create a copy of Agent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? languages = null,Object? verifiedAt = freezed,Object? agencyName = freezed,}) {
  return _then(_Agent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,agencyName: freezed == agencyName ? _self.agencyName : agencyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Property {

 String get id;/// Names the home in its address.
 String get slug; Deal get deal;@JsonKey(unknownEnumValue: PropertyStatus.hidden) PropertyStatus get status; DateTime get confirmedAt;/// Monthly rent, or the full price of a home for sale.
 int get price; int get bedrooms; int get bathrooms; double get sizeSqm; Furnishing get furnishing; bool get petsAllowed; Building get building; List<PropertyPhoto> get photos; int? get floor; String? get facing; String? get quota;/// Rent paid before moving in, the first month included.
 int? get advanceMonths; int? get depositMonths; int? get agentFee; int? get minimumLeaseMonths;/// Takes a home for sale off the market.
 int? get bookingDeposit; int? get downPaymentPercent;/// Null unless the agent chose to show it.
@JsonKey(readValue: _readLineId) String? get lineId;/// Only the page of one home asks for it.
 Agent? get agent;
/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyCopyWith<Property> get copyWith => _$PropertyCopyWithImpl<Property>(this as Property, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Property&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.deal, deal) || other.deal == deal)&&(identical(other.status, status) || other.status == status)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.sizeSqm, sizeSqm) || other.sizeSqm == sizeSqm)&&(identical(other.furnishing, furnishing) || other.furnishing == furnishing)&&(identical(other.petsAllowed, petsAllowed) || other.petsAllowed == petsAllowed)&&(identical(other.building, building) || other.building == building)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.floor, floor) || other.floor == floor)&&(identical(other.facing, facing) || other.facing == facing)&&(identical(other.quota, quota) || other.quota == quota)&&(identical(other.advanceMonths, advanceMonths) || other.advanceMonths == advanceMonths)&&(identical(other.depositMonths, depositMonths) || other.depositMonths == depositMonths)&&(identical(other.agentFee, agentFee) || other.agentFee == agentFee)&&(identical(other.minimumLeaseMonths, minimumLeaseMonths) || other.minimumLeaseMonths == minimumLeaseMonths)&&(identical(other.bookingDeposit, bookingDeposit) || other.bookingDeposit == bookingDeposit)&&(identical(other.downPaymentPercent, downPaymentPercent) || other.downPaymentPercent == downPaymentPercent)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.agent, agent) || other.agent == agent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,slug,deal,status,confirmedAt,price,bedrooms,bathrooms,sizeSqm,furnishing,petsAllowed,building,const DeepCollectionEquality().hash(photos),floor,facing,quota,advanceMonths,depositMonths,agentFee,minimumLeaseMonths,bookingDeposit,downPaymentPercent,lineId,agent]);

@override
String toString() {
  return 'Property(id: $id, slug: $slug, deal: $deal, status: $status, confirmedAt: $confirmedAt, price: $price, bedrooms: $bedrooms, bathrooms: $bathrooms, sizeSqm: $sizeSqm, furnishing: $furnishing, petsAllowed: $petsAllowed, building: $building, photos: $photos, floor: $floor, facing: $facing, quota: $quota, advanceMonths: $advanceMonths, depositMonths: $depositMonths, agentFee: $agentFee, minimumLeaseMonths: $minimumLeaseMonths, bookingDeposit: $bookingDeposit, downPaymentPercent: $downPaymentPercent, lineId: $lineId, agent: $agent)';
}


}

/// @nodoc
abstract mixin class $PropertyCopyWith<$Res>  {
  factory $PropertyCopyWith(Property value, $Res Function(Property) _then) = _$PropertyCopyWithImpl;
@useResult
$Res call({
 String id, String slug, Deal deal,@JsonKey(unknownEnumValue: PropertyStatus.hidden) PropertyStatus status, DateTime confirmedAt, int price, int bedrooms, int bathrooms, double sizeSqm, Furnishing furnishing, bool petsAllowed, Building building, List<PropertyPhoto> photos, int? floor, String? facing, String? quota, int? advanceMonths, int? depositMonths, int? agentFee, int? minimumLeaseMonths, int? bookingDeposit, int? downPaymentPercent,@JsonKey(readValue: _readLineId) String? lineId, Agent? agent
});


$BuildingCopyWith<$Res> get building;$AgentCopyWith<$Res>? get agent;

}
/// @nodoc
class _$PropertyCopyWithImpl<$Res>
    implements $PropertyCopyWith<$Res> {
  _$PropertyCopyWithImpl(this._self, this._then);

  final Property _self;
  final $Res Function(Property) _then;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? deal = null,Object? status = null,Object? confirmedAt = null,Object? price = null,Object? bedrooms = null,Object? bathrooms = null,Object? sizeSqm = null,Object? furnishing = null,Object? petsAllowed = null,Object? building = null,Object? photos = null,Object? floor = freezed,Object? facing = freezed,Object? quota = freezed,Object? advanceMonths = freezed,Object? depositMonths = freezed,Object? agentFee = freezed,Object? minimumLeaseMonths = freezed,Object? bookingDeposit = freezed,Object? downPaymentPercent = freezed,Object? lineId = freezed,Object? agent = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,deal: null == deal ? _self.deal : deal // ignore: cast_nullable_to_non_nullable
as Deal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PropertyStatus,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,bedrooms: null == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int,bathrooms: null == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int,sizeSqm: null == sizeSqm ? _self.sizeSqm : sizeSqm // ignore: cast_nullable_to_non_nullable
as double,furnishing: null == furnishing ? _self.furnishing : furnishing // ignore: cast_nullable_to_non_nullable
as Furnishing,petsAllowed: null == petsAllowed ? _self.petsAllowed : petsAllowed // ignore: cast_nullable_to_non_nullable
as bool,building: null == building ? _self.building : building // ignore: cast_nullable_to_non_nullable
as Building,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<PropertyPhoto>,floor: freezed == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as int?,facing: freezed == facing ? _self.facing : facing // ignore: cast_nullable_to_non_nullable
as String?,quota: freezed == quota ? _self.quota : quota // ignore: cast_nullable_to_non_nullable
as String?,advanceMonths: freezed == advanceMonths ? _self.advanceMonths : advanceMonths // ignore: cast_nullable_to_non_nullable
as int?,depositMonths: freezed == depositMonths ? _self.depositMonths : depositMonths // ignore: cast_nullable_to_non_nullable
as int?,agentFee: freezed == agentFee ? _self.agentFee : agentFee // ignore: cast_nullable_to_non_nullable
as int?,minimumLeaseMonths: freezed == minimumLeaseMonths ? _self.minimumLeaseMonths : minimumLeaseMonths // ignore: cast_nullable_to_non_nullable
as int?,bookingDeposit: freezed == bookingDeposit ? _self.bookingDeposit : bookingDeposit // ignore: cast_nullable_to_non_nullable
as int?,downPaymentPercent: freezed == downPaymentPercent ? _self.downPaymentPercent : downPaymentPercent // ignore: cast_nullable_to_non_nullable
as int?,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,agent: freezed == agent ? _self.agent : agent // ignore: cast_nullable_to_non_nullable
as Agent?,
  ));
}
/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BuildingCopyWith<$Res> get building {
  
  return $BuildingCopyWith<$Res>(_self.building, (value) {
    return _then(_self.copyWith(building: value));
  });
}/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgentCopyWith<$Res>? get agent {
    if (_self.agent == null) {
    return null;
  }

  return $AgentCopyWith<$Res>(_self.agent!, (value) {
    return _then(_self.copyWith(agent: value));
  });
}
}


/// Adds pattern-matching-related methods to [Property].
extension PropertyPatterns on Property {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Property value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Property() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Property value)  $default,){
final _that = this;
switch (_that) {
case _Property():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Property value)?  $default,){
final _that = this;
switch (_that) {
case _Property() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  Deal deal, @JsonKey(unknownEnumValue: PropertyStatus.hidden)  PropertyStatus status,  DateTime confirmedAt,  int price,  int bedrooms,  int bathrooms,  double sizeSqm,  Furnishing furnishing,  bool petsAllowed,  Building building,  List<PropertyPhoto> photos,  int? floor,  String? facing,  String? quota,  int? advanceMonths,  int? depositMonths,  int? agentFee,  int? minimumLeaseMonths,  int? bookingDeposit,  int? downPaymentPercent, @JsonKey(readValue: _readLineId)  String? lineId,  Agent? agent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Property() when $default != null:
return $default(_that.id,_that.slug,_that.deal,_that.status,_that.confirmedAt,_that.price,_that.bedrooms,_that.bathrooms,_that.sizeSqm,_that.furnishing,_that.petsAllowed,_that.building,_that.photos,_that.floor,_that.facing,_that.quota,_that.advanceMonths,_that.depositMonths,_that.agentFee,_that.minimumLeaseMonths,_that.bookingDeposit,_that.downPaymentPercent,_that.lineId,_that.agent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  Deal deal, @JsonKey(unknownEnumValue: PropertyStatus.hidden)  PropertyStatus status,  DateTime confirmedAt,  int price,  int bedrooms,  int bathrooms,  double sizeSqm,  Furnishing furnishing,  bool petsAllowed,  Building building,  List<PropertyPhoto> photos,  int? floor,  String? facing,  String? quota,  int? advanceMonths,  int? depositMonths,  int? agentFee,  int? minimumLeaseMonths,  int? bookingDeposit,  int? downPaymentPercent, @JsonKey(readValue: _readLineId)  String? lineId,  Agent? agent)  $default,) {final _that = this;
switch (_that) {
case _Property():
return $default(_that.id,_that.slug,_that.deal,_that.status,_that.confirmedAt,_that.price,_that.bedrooms,_that.bathrooms,_that.sizeSqm,_that.furnishing,_that.petsAllowed,_that.building,_that.photos,_that.floor,_that.facing,_that.quota,_that.advanceMonths,_that.depositMonths,_that.agentFee,_that.minimumLeaseMonths,_that.bookingDeposit,_that.downPaymentPercent,_that.lineId,_that.agent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  Deal deal, @JsonKey(unknownEnumValue: PropertyStatus.hidden)  PropertyStatus status,  DateTime confirmedAt,  int price,  int bedrooms,  int bathrooms,  double sizeSqm,  Furnishing furnishing,  bool petsAllowed,  Building building,  List<PropertyPhoto> photos,  int? floor,  String? facing,  String? quota,  int? advanceMonths,  int? depositMonths,  int? agentFee,  int? minimumLeaseMonths,  int? bookingDeposit,  int? downPaymentPercent, @JsonKey(readValue: _readLineId)  String? lineId,  Agent? agent)?  $default,) {final _that = this;
switch (_that) {
case _Property() when $default != null:
return $default(_that.id,_that.slug,_that.deal,_that.status,_that.confirmedAt,_that.price,_that.bedrooms,_that.bathrooms,_that.sizeSqm,_that.furnishing,_that.petsAllowed,_that.building,_that.photos,_that.floor,_that.facing,_that.quota,_that.advanceMonths,_that.depositMonths,_that.agentFee,_that.minimumLeaseMonths,_that.bookingDeposit,_that.downPaymentPercent,_that.lineId,_that.agent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Property extends Property {
  const _Property({required this.id, required this.slug, required this.deal, @JsonKey(unknownEnumValue: PropertyStatus.hidden) required this.status, required this.confirmedAt, required this.price, required this.bedrooms, required this.bathrooms, required this.sizeSqm, required this.furnishing, required this.petsAllowed, required this.building, final  List<PropertyPhoto> photos = const <PropertyPhoto>[], this.floor, this.facing, this.quota, this.advanceMonths, this.depositMonths, this.agentFee, this.minimumLeaseMonths, this.bookingDeposit, this.downPaymentPercent, @JsonKey(readValue: _readLineId) this.lineId, this.agent}): _photos = photos,super._();
  factory _Property.fromJson(Map<String, dynamic> json) => _$PropertyFromJson(json);

@override final  String id;
/// Names the home in its address.
@override final  String slug;
@override final  Deal deal;
@override@JsonKey(unknownEnumValue: PropertyStatus.hidden) final  PropertyStatus status;
@override final  DateTime confirmedAt;
/// Monthly rent, or the full price of a home for sale.
@override final  int price;
@override final  int bedrooms;
@override final  int bathrooms;
@override final  double sizeSqm;
@override final  Furnishing furnishing;
@override final  bool petsAllowed;
@override final  Building building;
 final  List<PropertyPhoto> _photos;
@override@JsonKey() List<PropertyPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  int? floor;
@override final  String? facing;
@override final  String? quota;
/// Rent paid before moving in, the first month included.
@override final  int? advanceMonths;
@override final  int? depositMonths;
@override final  int? agentFee;
@override final  int? minimumLeaseMonths;
/// Takes a home for sale off the market.
@override final  int? bookingDeposit;
@override final  int? downPaymentPercent;
/// Null unless the agent chose to show it.
@override@JsonKey(readValue: _readLineId) final  String? lineId;
/// Only the page of one home asks for it.
@override final  Agent? agent;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyCopyWith<_Property> get copyWith => __$PropertyCopyWithImpl<_Property>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Property&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.deal, deal) || other.deal == deal)&&(identical(other.status, status) || other.status == status)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.bedrooms, bedrooms) || other.bedrooms == bedrooms)&&(identical(other.bathrooms, bathrooms) || other.bathrooms == bathrooms)&&(identical(other.sizeSqm, sizeSqm) || other.sizeSqm == sizeSqm)&&(identical(other.furnishing, furnishing) || other.furnishing == furnishing)&&(identical(other.petsAllowed, petsAllowed) || other.petsAllowed == petsAllowed)&&(identical(other.building, building) || other.building == building)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.floor, floor) || other.floor == floor)&&(identical(other.facing, facing) || other.facing == facing)&&(identical(other.quota, quota) || other.quota == quota)&&(identical(other.advanceMonths, advanceMonths) || other.advanceMonths == advanceMonths)&&(identical(other.depositMonths, depositMonths) || other.depositMonths == depositMonths)&&(identical(other.agentFee, agentFee) || other.agentFee == agentFee)&&(identical(other.minimumLeaseMonths, minimumLeaseMonths) || other.minimumLeaseMonths == minimumLeaseMonths)&&(identical(other.bookingDeposit, bookingDeposit) || other.bookingDeposit == bookingDeposit)&&(identical(other.downPaymentPercent, downPaymentPercent) || other.downPaymentPercent == downPaymentPercent)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.agent, agent) || other.agent == agent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,slug,deal,status,confirmedAt,price,bedrooms,bathrooms,sizeSqm,furnishing,petsAllowed,building,const DeepCollectionEquality().hash(_photos),floor,facing,quota,advanceMonths,depositMonths,agentFee,minimumLeaseMonths,bookingDeposit,downPaymentPercent,lineId,agent]);

@override
String toString() {
  return 'Property(id: $id, slug: $slug, deal: $deal, status: $status, confirmedAt: $confirmedAt, price: $price, bedrooms: $bedrooms, bathrooms: $bathrooms, sizeSqm: $sizeSqm, furnishing: $furnishing, petsAllowed: $petsAllowed, building: $building, photos: $photos, floor: $floor, facing: $facing, quota: $quota, advanceMonths: $advanceMonths, depositMonths: $depositMonths, agentFee: $agentFee, minimumLeaseMonths: $minimumLeaseMonths, bookingDeposit: $bookingDeposit, downPaymentPercent: $downPaymentPercent, lineId: $lineId, agent: $agent)';
}


}

/// @nodoc
abstract mixin class _$PropertyCopyWith<$Res> implements $PropertyCopyWith<$Res> {
  factory _$PropertyCopyWith(_Property value, $Res Function(_Property) _then) = __$PropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, Deal deal,@JsonKey(unknownEnumValue: PropertyStatus.hidden) PropertyStatus status, DateTime confirmedAt, int price, int bedrooms, int bathrooms, double sizeSqm, Furnishing furnishing, bool petsAllowed, Building building, List<PropertyPhoto> photos, int? floor, String? facing, String? quota, int? advanceMonths, int? depositMonths, int? agentFee, int? minimumLeaseMonths, int? bookingDeposit, int? downPaymentPercent,@JsonKey(readValue: _readLineId) String? lineId, Agent? agent
});


@override $BuildingCopyWith<$Res> get building;@override $AgentCopyWith<$Res>? get agent;

}
/// @nodoc
class __$PropertyCopyWithImpl<$Res>
    implements _$PropertyCopyWith<$Res> {
  __$PropertyCopyWithImpl(this._self, this._then);

  final _Property _self;
  final $Res Function(_Property) _then;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? deal = null,Object? status = null,Object? confirmedAt = null,Object? price = null,Object? bedrooms = null,Object? bathrooms = null,Object? sizeSqm = null,Object? furnishing = null,Object? petsAllowed = null,Object? building = null,Object? photos = null,Object? floor = freezed,Object? facing = freezed,Object? quota = freezed,Object? advanceMonths = freezed,Object? depositMonths = freezed,Object? agentFee = freezed,Object? minimumLeaseMonths = freezed,Object? bookingDeposit = freezed,Object? downPaymentPercent = freezed,Object? lineId = freezed,Object? agent = freezed,}) {
  return _then(_Property(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,deal: null == deal ? _self.deal : deal // ignore: cast_nullable_to_non_nullable
as Deal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PropertyStatus,confirmedAt: null == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,bedrooms: null == bedrooms ? _self.bedrooms : bedrooms // ignore: cast_nullable_to_non_nullable
as int,bathrooms: null == bathrooms ? _self.bathrooms : bathrooms // ignore: cast_nullable_to_non_nullable
as int,sizeSqm: null == sizeSqm ? _self.sizeSqm : sizeSqm // ignore: cast_nullable_to_non_nullable
as double,furnishing: null == furnishing ? _self.furnishing : furnishing // ignore: cast_nullable_to_non_nullable
as Furnishing,petsAllowed: null == petsAllowed ? _self.petsAllowed : petsAllowed // ignore: cast_nullable_to_non_nullable
as bool,building: null == building ? _self.building : building // ignore: cast_nullable_to_non_nullable
as Building,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<PropertyPhoto>,floor: freezed == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as int?,facing: freezed == facing ? _self.facing : facing // ignore: cast_nullable_to_non_nullable
as String?,quota: freezed == quota ? _self.quota : quota // ignore: cast_nullable_to_non_nullable
as String?,advanceMonths: freezed == advanceMonths ? _self.advanceMonths : advanceMonths // ignore: cast_nullable_to_non_nullable
as int?,depositMonths: freezed == depositMonths ? _self.depositMonths : depositMonths // ignore: cast_nullable_to_non_nullable
as int?,agentFee: freezed == agentFee ? _self.agentFee : agentFee // ignore: cast_nullable_to_non_nullable
as int?,minimumLeaseMonths: freezed == minimumLeaseMonths ? _self.minimumLeaseMonths : minimumLeaseMonths // ignore: cast_nullable_to_non_nullable
as int?,bookingDeposit: freezed == bookingDeposit ? _self.bookingDeposit : bookingDeposit // ignore: cast_nullable_to_non_nullable
as int?,downPaymentPercent: freezed == downPaymentPercent ? _self.downPaymentPercent : downPaymentPercent // ignore: cast_nullable_to_non_nullable
as int?,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,agent: freezed == agent ? _self.agent : agent // ignore: cast_nullable_to_non_nullable
as Agent?,
  ));
}

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BuildingCopyWith<$Res> get building {
  
  return $BuildingCopyWith<$Res>(_self.building, (value) {
    return _then(_self.copyWith(building: value));
  });
}/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgentCopyWith<$Res>? get agent {
    if (_self.agent == null) {
    return null;
  }

  return $AgentCopyWith<$Res>(_self.agent!, (value) {
    return _then(_self.copyWith(agent: value));
  });
}
}

// dart format on
