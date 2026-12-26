// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sent_enquiry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Names {

 String get nameEn; String get nameTh;
/// Create a copy of Names
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamesCopyWith<Names> get copyWith => _$NamesCopyWithImpl<Names>(this as Names, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Names&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nameEn,nameTh);

@override
String toString() {
  return 'Names(nameEn: $nameEn, nameTh: $nameTh)';
}


}

/// @nodoc
abstract mixin class $NamesCopyWith<$Res>  {
  factory $NamesCopyWith(Names value, $Res Function(Names) _then) = _$NamesCopyWithImpl;
@useResult
$Res call({
 String nameEn, String nameTh
});




}
/// @nodoc
class _$NamesCopyWithImpl<$Res>
    implements $NamesCopyWith<$Res> {
  _$NamesCopyWithImpl(this._self, this._then);

  final Names _self;
  final $Res Function(Names) _then;

/// Create a copy of Names
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameEn = null,Object? nameTh = null,}) {
  return _then(_self.copyWith(
nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Names].
extension NamesPatterns on Names {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Names value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Names() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Names value)  $default,){
final _that = this;
switch (_that) {
case _Names():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Names value)?  $default,){
final _that = this;
switch (_that) {
case _Names() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nameEn,  String nameTh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Names() when $default != null:
return $default(_that.nameEn,_that.nameTh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nameEn,  String nameTh)  $default,) {final _that = this;
switch (_that) {
case _Names():
return $default(_that.nameEn,_that.nameTh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nameEn,  String nameTh)?  $default,) {final _that = this;
switch (_that) {
case _Names() when $default != null:
return $default(_that.nameEn,_that.nameTh);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _Names implements Names {
  const _Names({required this.nameEn, required this.nameTh});
  factory _Names.fromJson(Map<String, dynamic> json) => _$NamesFromJson(json);

@override final  String nameEn;
@override final  String nameTh;

/// Create a copy of Names
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamesCopyWith<_Names> get copyWith => __$NamesCopyWithImpl<_Names>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Names&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nameEn,nameTh);

@override
String toString() {
  return 'Names(nameEn: $nameEn, nameTh: $nameTh)';
}


}

/// @nodoc
abstract mixin class _$NamesCopyWith<$Res> implements $NamesCopyWith<$Res> {
  factory _$NamesCopyWith(_Names value, $Res Function(_Names) _then) = __$NamesCopyWithImpl;
@override @useResult
$Res call({
 String nameEn, String nameTh
});




}
/// @nodoc
class __$NamesCopyWithImpl<$Res>
    implements _$NamesCopyWith<$Res> {
  __$NamesCopyWithImpl(this._self, this._then);

  final _Names _self;
  final $Res Function(_Names) _then;

/// Create a copy of Names
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameEn = null,Object? nameTh = null,}) {
  return _then(_Names(
nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EnquiredHome {

 String get slug; Names get building;
/// Create a copy of EnquiredHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnquiredHomeCopyWith<EnquiredHome> get copyWith => _$EnquiredHomeCopyWithImpl<EnquiredHome>(this as EnquiredHome, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnquiredHome&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.building, building) || other.building == building));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,building);

@override
String toString() {
  return 'EnquiredHome(slug: $slug, building: $building)';
}


}

/// @nodoc
abstract mixin class $EnquiredHomeCopyWith<$Res>  {
  factory $EnquiredHomeCopyWith(EnquiredHome value, $Res Function(EnquiredHome) _then) = _$EnquiredHomeCopyWithImpl;
@useResult
$Res call({
 String slug, Names building
});


$NamesCopyWith<$Res> get building;

}
/// @nodoc
class _$EnquiredHomeCopyWithImpl<$Res>
    implements $EnquiredHomeCopyWith<$Res> {
  _$EnquiredHomeCopyWithImpl(this._self, this._then);

  final EnquiredHome _self;
  final $Res Function(EnquiredHome) _then;

/// Create a copy of EnquiredHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? building = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,building: null == building ? _self.building : building // ignore: cast_nullable_to_non_nullable
as Names,
  ));
}
/// Create a copy of EnquiredHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamesCopyWith<$Res> get building {
  
  return $NamesCopyWith<$Res>(_self.building, (value) {
    return _then(_self.copyWith(building: value));
  });
}
}


/// Adds pattern-matching-related methods to [EnquiredHome].
extension EnquiredHomePatterns on EnquiredHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnquiredHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnquiredHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnquiredHome value)  $default,){
final _that = this;
switch (_that) {
case _EnquiredHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnquiredHome value)?  $default,){
final _that = this;
switch (_that) {
case _EnquiredHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  Names building)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnquiredHome() when $default != null:
return $default(_that.slug,_that.building);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  Names building)  $default,) {final _that = this;
switch (_that) {
case _EnquiredHome():
return $default(_that.slug,_that.building);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  Names building)?  $default,) {final _that = this;
switch (_that) {
case _EnquiredHome() when $default != null:
return $default(_that.slug,_that.building);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _EnquiredHome implements EnquiredHome {
  const _EnquiredHome({required this.slug, required this.building});
  factory _EnquiredHome.fromJson(Map<String, dynamic> json) => _$EnquiredHomeFromJson(json);

@override final  String slug;
@override final  Names building;

/// Create a copy of EnquiredHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnquiredHomeCopyWith<_EnquiredHome> get copyWith => __$EnquiredHomeCopyWithImpl<_EnquiredHome>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnquiredHome&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.building, building) || other.building == building));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,building);

@override
String toString() {
  return 'EnquiredHome(slug: $slug, building: $building)';
}


}

/// @nodoc
abstract mixin class _$EnquiredHomeCopyWith<$Res> implements $EnquiredHomeCopyWith<$Res> {
  factory _$EnquiredHomeCopyWith(_EnquiredHome value, $Res Function(_EnquiredHome) _then) = __$EnquiredHomeCopyWithImpl;
@override @useResult
$Res call({
 String slug, Names building
});


@override $NamesCopyWith<$Res> get building;

}
/// @nodoc
class __$EnquiredHomeCopyWithImpl<$Res>
    implements _$EnquiredHomeCopyWith<$Res> {
  __$EnquiredHomeCopyWithImpl(this._self, this._then);

  final _EnquiredHome _self;
  final $Res Function(_EnquiredHome) _then;

/// Create a copy of EnquiredHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? building = null,}) {
  return _then(_EnquiredHome(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,building: null == building ? _self.building : building // ignore: cast_nullable_to_non_nullable
as Names,
  ));
}

/// Create a copy of EnquiredHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamesCopyWith<$Res> get building {
  
  return $NamesCopyWith<$Res>(_self.building, (value) {
    return _then(_self.copyWith(building: value));
  });
}
}


/// @nodoc
mixin _$EnquiredProject {

 String get slug; String get nameEn; String get nameTh;
/// Create a copy of EnquiredProject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnquiredProjectCopyWith<EnquiredProject> get copyWith => _$EnquiredProjectCopyWithImpl<EnquiredProject>(this as EnquiredProject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnquiredProject&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,nameEn,nameTh);

@override
String toString() {
  return 'EnquiredProject(slug: $slug, nameEn: $nameEn, nameTh: $nameTh)';
}


}

/// @nodoc
abstract mixin class $EnquiredProjectCopyWith<$Res>  {
  factory $EnquiredProjectCopyWith(EnquiredProject value, $Res Function(EnquiredProject) _then) = _$EnquiredProjectCopyWithImpl;
@useResult
$Res call({
 String slug, String nameEn, String nameTh
});




}
/// @nodoc
class _$EnquiredProjectCopyWithImpl<$Res>
    implements $EnquiredProjectCopyWith<$Res> {
  _$EnquiredProjectCopyWithImpl(this._self, this._then);

  final EnquiredProject _self;
  final $Res Function(EnquiredProject) _then;

/// Create a copy of EnquiredProject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? nameEn = null,Object? nameTh = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EnquiredProject].
extension EnquiredProjectPatterns on EnquiredProject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnquiredProject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnquiredProject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnquiredProject value)  $default,){
final _that = this;
switch (_that) {
case _EnquiredProject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnquiredProject value)?  $default,){
final _that = this;
switch (_that) {
case _EnquiredProject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String nameEn,  String nameTh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnquiredProject() when $default != null:
return $default(_that.slug,_that.nameEn,_that.nameTh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String nameEn,  String nameTh)  $default,) {final _that = this;
switch (_that) {
case _EnquiredProject():
return $default(_that.slug,_that.nameEn,_that.nameTh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String nameEn,  String nameTh)?  $default,) {final _that = this;
switch (_that) {
case _EnquiredProject() when $default != null:
return $default(_that.slug,_that.nameEn,_that.nameTh);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _EnquiredProject implements EnquiredProject {
  const _EnquiredProject({required this.slug, required this.nameEn, required this.nameTh});
  factory _EnquiredProject.fromJson(Map<String, dynamic> json) => _$EnquiredProjectFromJson(json);

@override final  String slug;
@override final  String nameEn;
@override final  String nameTh;

/// Create a copy of EnquiredProject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnquiredProjectCopyWith<_EnquiredProject> get copyWith => __$EnquiredProjectCopyWithImpl<_EnquiredProject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnquiredProject&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameTh, nameTh) || other.nameTh == nameTh));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,nameEn,nameTh);

@override
String toString() {
  return 'EnquiredProject(slug: $slug, nameEn: $nameEn, nameTh: $nameTh)';
}


}

/// @nodoc
abstract mixin class _$EnquiredProjectCopyWith<$Res> implements $EnquiredProjectCopyWith<$Res> {
  factory _$EnquiredProjectCopyWith(_EnquiredProject value, $Res Function(_EnquiredProject) _then) = __$EnquiredProjectCopyWithImpl;
@override @useResult
$Res call({
 String slug, String nameEn, String nameTh
});




}
/// @nodoc
class __$EnquiredProjectCopyWithImpl<$Res>
    implements _$EnquiredProjectCopyWith<$Res> {
  __$EnquiredProjectCopyWithImpl(this._self, this._then);

  final _EnquiredProject _self;
  final $Res Function(_EnquiredProject) _then;

/// Create a copy of EnquiredProject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? nameEn = null,Object? nameTh = null,}) {
  return _then(_EnquiredProject(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameTh: null == nameTh ? _self.nameTh : nameTh // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SentEnquiry {

 String get id; String get message;@JsonKey(name: 'created_at') DateTime get sentAt;@JsonKey(name: 'listing') EnquiredHome? get home; EnquiredProject? get project;
/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentEnquiryCopyWith<SentEnquiry> get copyWith => _$SentEnquiryCopyWithImpl<SentEnquiry>(this as SentEnquiry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SentEnquiry&&(identical(other.id, id) || other.id == id)&&(identical(other.message, message) || other.message == message)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.home, home) || other.home == home)&&(identical(other.project, project) || other.project == project));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,message,sentAt,home,project);

@override
String toString() {
  return 'SentEnquiry(id: $id, message: $message, sentAt: $sentAt, home: $home, project: $project)';
}


}

/// @nodoc
abstract mixin class $SentEnquiryCopyWith<$Res>  {
  factory $SentEnquiryCopyWith(SentEnquiry value, $Res Function(SentEnquiry) _then) = _$SentEnquiryCopyWithImpl;
@useResult
$Res call({
 String id, String message,@JsonKey(name: 'created_at') DateTime sentAt,@JsonKey(name: 'listing') EnquiredHome? home, EnquiredProject? project
});


$EnquiredHomeCopyWith<$Res>? get home;$EnquiredProjectCopyWith<$Res>? get project;

}
/// @nodoc
class _$SentEnquiryCopyWithImpl<$Res>
    implements $SentEnquiryCopyWith<$Res> {
  _$SentEnquiryCopyWithImpl(this._self, this._then);

  final SentEnquiry _self;
  final $Res Function(SentEnquiry) _then;

/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? message = null,Object? sentAt = null,Object? home = freezed,Object? project = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime,home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as EnquiredHome?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as EnquiredProject?,
  ));
}
/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnquiredHomeCopyWith<$Res>? get home {
    if (_self.home == null) {
    return null;
  }

  return $EnquiredHomeCopyWith<$Res>(_self.home!, (value) {
    return _then(_self.copyWith(home: value));
  });
}/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnquiredProjectCopyWith<$Res>? get project {
    if (_self.project == null) {
    return null;
  }

  return $EnquiredProjectCopyWith<$Res>(_self.project!, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}


/// Adds pattern-matching-related methods to [SentEnquiry].
extension SentEnquiryPatterns on SentEnquiry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SentEnquiry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SentEnquiry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SentEnquiry value)  $default,){
final _that = this;
switch (_that) {
case _SentEnquiry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SentEnquiry value)?  $default,){
final _that = this;
switch (_that) {
case _SentEnquiry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String message, @JsonKey(name: 'created_at')  DateTime sentAt, @JsonKey(name: 'listing')  EnquiredHome? home,  EnquiredProject? project)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SentEnquiry() when $default != null:
return $default(_that.id,_that.message,_that.sentAt,_that.home,_that.project);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String message, @JsonKey(name: 'created_at')  DateTime sentAt, @JsonKey(name: 'listing')  EnquiredHome? home,  EnquiredProject? project)  $default,) {final _that = this;
switch (_that) {
case _SentEnquiry():
return $default(_that.id,_that.message,_that.sentAt,_that.home,_that.project);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String message, @JsonKey(name: 'created_at')  DateTime sentAt, @JsonKey(name: 'listing')  EnquiredHome? home,  EnquiredProject? project)?  $default,) {final _that = this;
switch (_that) {
case _SentEnquiry() when $default != null:
return $default(_that.id,_that.message,_that.sentAt,_that.home,_that.project);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _SentEnquiry implements SentEnquiry {
  const _SentEnquiry({required this.id, required this.message, @JsonKey(name: 'created_at') required this.sentAt, @JsonKey(name: 'listing') this.home, this.project});
  factory _SentEnquiry.fromJson(Map<String, dynamic> json) => _$SentEnquiryFromJson(json);

@override final  String id;
@override final  String message;
@override@JsonKey(name: 'created_at') final  DateTime sentAt;
@override@JsonKey(name: 'listing') final  EnquiredHome? home;
@override final  EnquiredProject? project;

/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentEnquiryCopyWith<_SentEnquiry> get copyWith => __$SentEnquiryCopyWithImpl<_SentEnquiry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SentEnquiry&&(identical(other.id, id) || other.id == id)&&(identical(other.message, message) || other.message == message)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.home, home) || other.home == home)&&(identical(other.project, project) || other.project == project));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,message,sentAt,home,project);

@override
String toString() {
  return 'SentEnquiry(id: $id, message: $message, sentAt: $sentAt, home: $home, project: $project)';
}


}

/// @nodoc
abstract mixin class _$SentEnquiryCopyWith<$Res> implements $SentEnquiryCopyWith<$Res> {
  factory _$SentEnquiryCopyWith(_SentEnquiry value, $Res Function(_SentEnquiry) _then) = __$SentEnquiryCopyWithImpl;
@override @useResult
$Res call({
 String id, String message,@JsonKey(name: 'created_at') DateTime sentAt,@JsonKey(name: 'listing') EnquiredHome? home, EnquiredProject? project
});


@override $EnquiredHomeCopyWith<$Res>? get home;@override $EnquiredProjectCopyWith<$Res>? get project;

}
/// @nodoc
class __$SentEnquiryCopyWithImpl<$Res>
    implements _$SentEnquiryCopyWith<$Res> {
  __$SentEnquiryCopyWithImpl(this._self, this._then);

  final _SentEnquiry _self;
  final $Res Function(_SentEnquiry) _then;

/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? message = null,Object? sentAt = null,Object? home = freezed,Object? project = freezed,}) {
  return _then(_SentEnquiry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime,home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as EnquiredHome?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as EnquiredProject?,
  ));
}

/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnquiredHomeCopyWith<$Res>? get home {
    if (_self.home == null) {
    return null;
  }

  return $EnquiredHomeCopyWith<$Res>(_self.home!, (value) {
    return _then(_self.copyWith(home: value));
  });
}/// Create a copy of SentEnquiry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnquiredProjectCopyWith<$Res>? get project {
    if (_self.project == null) {
    return null;
  }

  return $EnquiredProjectCopyWith<$Res>(_self.project!, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

// dart format on
