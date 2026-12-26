// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SiteSettings {

 String? get phone; String? get email; String? get lineUrl; String? get facebookUrl; String? get instagramUrl; Map<String, String> get address;/// News from the people behind the site, by language.
 Map<String, String> get notice; bool get isNoticeShown;/// A page of this site when it starts with a slash.
 String? get noticeUrl;/// Parts of the front page that are switched off.
 List<String> get hiddenSections;/// The homes are invented, and the foot of every page has to say so.
 bool get isPreview;
/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteSettingsCopyWith<SiteSettings> get copyWith => _$SiteSettingsCopyWithImpl<SiteSettings>(this as SiteSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteSettings&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.lineUrl, lineUrl) || other.lineUrl == lineUrl)&&(identical(other.facebookUrl, facebookUrl) || other.facebookUrl == facebookUrl)&&(identical(other.instagramUrl, instagramUrl) || other.instagramUrl == instagramUrl)&&const DeepCollectionEquality().equals(other.address, address)&&const DeepCollectionEquality().equals(other.notice, notice)&&(identical(other.isNoticeShown, isNoticeShown) || other.isNoticeShown == isNoticeShown)&&(identical(other.noticeUrl, noticeUrl) || other.noticeUrl == noticeUrl)&&const DeepCollectionEquality().equals(other.hiddenSections, hiddenSections)&&(identical(other.isPreview, isPreview) || other.isPreview == isPreview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,email,lineUrl,facebookUrl,instagramUrl,const DeepCollectionEquality().hash(address),const DeepCollectionEquality().hash(notice),isNoticeShown,noticeUrl,const DeepCollectionEquality().hash(hiddenSections),isPreview);

@override
String toString() {
  return 'SiteSettings(phone: $phone, email: $email, lineUrl: $lineUrl, facebookUrl: $facebookUrl, instagramUrl: $instagramUrl, address: $address, notice: $notice, isNoticeShown: $isNoticeShown, noticeUrl: $noticeUrl, hiddenSections: $hiddenSections, isPreview: $isPreview)';
}


}

/// @nodoc
abstract mixin class $SiteSettingsCopyWith<$Res>  {
  factory $SiteSettingsCopyWith(SiteSettings value, $Res Function(SiteSettings) _then) = _$SiteSettingsCopyWithImpl;
@useResult
$Res call({
 String? phone, String? email, String? lineUrl, String? facebookUrl, String? instagramUrl, Map<String, String> address, Map<String, String> notice, bool isNoticeShown, String? noticeUrl, List<String> hiddenSections, bool isPreview
});




}
/// @nodoc
class _$SiteSettingsCopyWithImpl<$Res>
    implements $SiteSettingsCopyWith<$Res> {
  _$SiteSettingsCopyWithImpl(this._self, this._then);

  final SiteSettings _self;
  final $Res Function(SiteSettings) _then;

/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = freezed,Object? email = freezed,Object? lineUrl = freezed,Object? facebookUrl = freezed,Object? instagramUrl = freezed,Object? address = null,Object? notice = null,Object? isNoticeShown = null,Object? noticeUrl = freezed,Object? hiddenSections = null,Object? isPreview = null,}) {
  return _then(_self.copyWith(
phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,lineUrl: freezed == lineUrl ? _self.lineUrl : lineUrl // ignore: cast_nullable_to_non_nullable
as String?,facebookUrl: freezed == facebookUrl ? _self.facebookUrl : facebookUrl // ignore: cast_nullable_to_non_nullable
as String?,instagramUrl: freezed == instagramUrl ? _self.instagramUrl : instagramUrl // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Map<String, String>,notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isNoticeShown: null == isNoticeShown ? _self.isNoticeShown : isNoticeShown // ignore: cast_nullable_to_non_nullable
as bool,noticeUrl: freezed == noticeUrl ? _self.noticeUrl : noticeUrl // ignore: cast_nullable_to_non_nullable
as String?,hiddenSections: null == hiddenSections ? _self.hiddenSections : hiddenSections // ignore: cast_nullable_to_non_nullable
as List<String>,isPreview: null == isPreview ? _self.isPreview : isPreview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SiteSettings].
extension SiteSettingsPatterns on SiteSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteSettings value)  $default,){
final _that = this;
switch (_that) {
case _SiteSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? phone,  String? email,  String? lineUrl,  String? facebookUrl,  String? instagramUrl,  Map<String, String> address,  Map<String, String> notice,  bool isNoticeShown,  String? noticeUrl,  List<String> hiddenSections,  bool isPreview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
return $default(_that.phone,_that.email,_that.lineUrl,_that.facebookUrl,_that.instagramUrl,_that.address,_that.notice,_that.isNoticeShown,_that.noticeUrl,_that.hiddenSections,_that.isPreview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? phone,  String? email,  String? lineUrl,  String? facebookUrl,  String? instagramUrl,  Map<String, String> address,  Map<String, String> notice,  bool isNoticeShown,  String? noticeUrl,  List<String> hiddenSections,  bool isPreview)  $default,) {final _that = this;
switch (_that) {
case _SiteSettings():
return $default(_that.phone,_that.email,_that.lineUrl,_that.facebookUrl,_that.instagramUrl,_that.address,_that.notice,_that.isNoticeShown,_that.noticeUrl,_that.hiddenSections,_that.isPreview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? phone,  String? email,  String? lineUrl,  String? facebookUrl,  String? instagramUrl,  Map<String, String> address,  Map<String, String> notice,  bool isNoticeShown,  String? noticeUrl,  List<String> hiddenSections,  bool isPreview)?  $default,) {final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
return $default(_that.phone,_that.email,_that.lineUrl,_that.facebookUrl,_that.instagramUrl,_that.address,_that.notice,_that.isNoticeShown,_that.noticeUrl,_that.hiddenSections,_that.isPreview);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _SiteSettings extends SiteSettings {
  const _SiteSettings({this.phone, this.email, this.lineUrl, this.facebookUrl, this.instagramUrl, final  Map<String, String> address = const <String, String>{}, final  Map<String, String> notice = const <String, String>{}, this.isNoticeShown = false, this.noticeUrl, final  List<String> hiddenSections = const <String>[], this.isPreview = true}): _address = address,_notice = notice,_hiddenSections = hiddenSections,super._();
  factory _SiteSettings.fromJson(Map<String, dynamic> json) => _$SiteSettingsFromJson(json);

@override final  String? phone;
@override final  String? email;
@override final  String? lineUrl;
@override final  String? facebookUrl;
@override final  String? instagramUrl;
 final  Map<String, String> _address;
@override@JsonKey() Map<String, String> get address {
  if (_address is EqualUnmodifiableMapView) return _address;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_address);
}

/// News from the people behind the site, by language.
 final  Map<String, String> _notice;
/// News from the people behind the site, by language.
@override@JsonKey() Map<String, String> get notice {
  if (_notice is EqualUnmodifiableMapView) return _notice;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_notice);
}

@override@JsonKey() final  bool isNoticeShown;
/// A page of this site when it starts with a slash.
@override final  String? noticeUrl;
/// Parts of the front page that are switched off.
 final  List<String> _hiddenSections;
/// Parts of the front page that are switched off.
@override@JsonKey() List<String> get hiddenSections {
  if (_hiddenSections is EqualUnmodifiableListView) return _hiddenSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hiddenSections);
}

/// The homes are invented, and the foot of every page has to say so.
@override@JsonKey() final  bool isPreview;

/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteSettingsCopyWith<_SiteSettings> get copyWith => __$SiteSettingsCopyWithImpl<_SiteSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteSettings&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.lineUrl, lineUrl) || other.lineUrl == lineUrl)&&(identical(other.facebookUrl, facebookUrl) || other.facebookUrl == facebookUrl)&&(identical(other.instagramUrl, instagramUrl) || other.instagramUrl == instagramUrl)&&const DeepCollectionEquality().equals(other._address, _address)&&const DeepCollectionEquality().equals(other._notice, _notice)&&(identical(other.isNoticeShown, isNoticeShown) || other.isNoticeShown == isNoticeShown)&&(identical(other.noticeUrl, noticeUrl) || other.noticeUrl == noticeUrl)&&const DeepCollectionEquality().equals(other._hiddenSections, _hiddenSections)&&(identical(other.isPreview, isPreview) || other.isPreview == isPreview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,email,lineUrl,facebookUrl,instagramUrl,const DeepCollectionEquality().hash(_address),const DeepCollectionEquality().hash(_notice),isNoticeShown,noticeUrl,const DeepCollectionEquality().hash(_hiddenSections),isPreview);

@override
String toString() {
  return 'SiteSettings(phone: $phone, email: $email, lineUrl: $lineUrl, facebookUrl: $facebookUrl, instagramUrl: $instagramUrl, address: $address, notice: $notice, isNoticeShown: $isNoticeShown, noticeUrl: $noticeUrl, hiddenSections: $hiddenSections, isPreview: $isPreview)';
}


}

/// @nodoc
abstract mixin class _$SiteSettingsCopyWith<$Res> implements $SiteSettingsCopyWith<$Res> {
  factory _$SiteSettingsCopyWith(_SiteSettings value, $Res Function(_SiteSettings) _then) = __$SiteSettingsCopyWithImpl;
@override @useResult
$Res call({
 String? phone, String? email, String? lineUrl, String? facebookUrl, String? instagramUrl, Map<String, String> address, Map<String, String> notice, bool isNoticeShown, String? noticeUrl, List<String> hiddenSections, bool isPreview
});




}
/// @nodoc
class __$SiteSettingsCopyWithImpl<$Res>
    implements _$SiteSettingsCopyWith<$Res> {
  __$SiteSettingsCopyWithImpl(this._self, this._then);

  final _SiteSettings _self;
  final $Res Function(_SiteSettings) _then;

/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = freezed,Object? email = freezed,Object? lineUrl = freezed,Object? facebookUrl = freezed,Object? instagramUrl = freezed,Object? address = null,Object? notice = null,Object? isNoticeShown = null,Object? noticeUrl = freezed,Object? hiddenSections = null,Object? isPreview = null,}) {
  return _then(_SiteSettings(
phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,lineUrl: freezed == lineUrl ? _self.lineUrl : lineUrl // ignore: cast_nullable_to_non_nullable
as String?,facebookUrl: freezed == facebookUrl ? _self.facebookUrl : facebookUrl // ignore: cast_nullable_to_non_nullable
as String?,instagramUrl: freezed == instagramUrl ? _self.instagramUrl : instagramUrl // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self._address : address // ignore: cast_nullable_to_non_nullable
as Map<String, String>,notice: null == notice ? _self._notice : notice // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isNoticeShown: null == isNoticeShown ? _self.isNoticeShown : isNoticeShown // ignore: cast_nullable_to_non_nullable
as bool,noticeUrl: freezed == noticeUrl ? _self.noticeUrl : noticeUrl // ignore: cast_nullable_to_non_nullable
as String?,hiddenSections: null == hiddenSections ? _self._hiddenSections : hiddenSections // ignore: cast_nullable_to_non_nullable
as List<String>,isPreview: null == isPreview ? _self.isPreview : isPreview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
