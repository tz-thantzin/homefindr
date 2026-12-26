// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SitePage {

 String get id; Map<String, String> get title; Map<String, String> get body;/// Nobody with the right training has checked it yet.
 bool get isDraft; DateTime? get updatedAt;
/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SitePageCopyWith<SitePage> get copyWith => _$SitePageCopyWithImpl<SitePage>(this as SitePage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SitePage&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.title, title)&&const DeepCollectionEquality().equals(other.body, body)&&(identical(other.isDraft, isDraft) || other.isDraft == isDraft)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(title),const DeepCollectionEquality().hash(body),isDraft,updatedAt);

@override
String toString() {
  return 'SitePage(id: $id, title: $title, body: $body, isDraft: $isDraft, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SitePageCopyWith<$Res>  {
  factory $SitePageCopyWith(SitePage value, $Res Function(SitePage) _then) = _$SitePageCopyWithImpl;
@useResult
$Res call({
 String id, Map<String, String> title, Map<String, String> body, bool isDraft, DateTime? updatedAt
});




}
/// @nodoc
class _$SitePageCopyWithImpl<$Res>
    implements $SitePageCopyWith<$Res> {
  _$SitePageCopyWithImpl(this._self, this._then);

  final SitePage _self;
  final $Res Function(SitePage) _then;

/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? isDraft = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as Map<String, String>,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isDraft: null == isDraft ? _self.isDraft : isDraft // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SitePage].
extension SitePagePatterns on SitePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SitePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SitePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SitePage value)  $default,){
final _that = this;
switch (_that) {
case _SitePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SitePage value)?  $default,){
final _that = this;
switch (_that) {
case _SitePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Map<String, String> title,  Map<String, String> body,  bool isDraft,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SitePage() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.isDraft,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Map<String, String> title,  Map<String, String> body,  bool isDraft,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SitePage():
return $default(_that.id,_that.title,_that.body,_that.isDraft,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Map<String, String> title,  Map<String, String> body,  bool isDraft,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SitePage() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.isDraft,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _SitePage extends SitePage {
  const _SitePage({required this.id, required final  Map<String, String> title, final  Map<String, String> body = const <String, String>{}, this.isDraft = false, this.updatedAt}): _title = title,_body = body,super._();
  factory _SitePage.fromJson(Map<String, dynamic> json) => _$SitePageFromJson(json);

@override final  String id;
 final  Map<String, String> _title;
@override Map<String, String> get title {
  if (_title is EqualUnmodifiableMapView) return _title;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_title);
}

 final  Map<String, String> _body;
@override@JsonKey() Map<String, String> get body {
  if (_body is EqualUnmodifiableMapView) return _body;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_body);
}

/// Nobody with the right training has checked it yet.
@override@JsonKey() final  bool isDraft;
@override final  DateTime? updatedAt;

/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SitePageCopyWith<_SitePage> get copyWith => __$SitePageCopyWithImpl<_SitePage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SitePage&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._title, _title)&&const DeepCollectionEquality().equals(other._body, _body)&&(identical(other.isDraft, isDraft) || other.isDraft == isDraft)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_title),const DeepCollectionEquality().hash(_body),isDraft,updatedAt);

@override
String toString() {
  return 'SitePage(id: $id, title: $title, body: $body, isDraft: $isDraft, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SitePageCopyWith<$Res> implements $SitePageCopyWith<$Res> {
  factory _$SitePageCopyWith(_SitePage value, $Res Function(_SitePage) _then) = __$SitePageCopyWithImpl;
@override @useResult
$Res call({
 String id, Map<String, String> title, Map<String, String> body, bool isDraft, DateTime? updatedAt
});




}
/// @nodoc
class __$SitePageCopyWithImpl<$Res>
    implements _$SitePageCopyWith<$Res> {
  __$SitePageCopyWithImpl(this._self, this._then);

  final _SitePage _self;
  final $Res Function(_SitePage) _then;

/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? isDraft = null,Object? updatedAt = freezed,}) {
  return _then(_SitePage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self._title : title // ignore: cast_nullable_to_non_nullable
as Map<String, String>,body: null == body ? _self._body : body // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isDraft: null == isDraft ? _self.isDraft : isDraft // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
