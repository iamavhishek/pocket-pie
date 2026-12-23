// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockConfig {

 bool get enabled; bool get biometric; int get lockAfterSeconds;/// The device can do Face ID / fingerprint.
 bool get biometricAvailable;/// "Face ID", "Fingerprint" or "Biometrics".
 String get biometricLabel;
/// Create a copy of AppLockConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockConfigCopyWith<AppLockConfig> get copyWith => _$AppLockConfigCopyWithImpl<AppLockConfig>(this as AppLockConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLockConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockConfig&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.biometric, _this.biometric) || other.biometric == _this.biometric)&&(identical(other.lockAfterSeconds, _this.lockAfterSeconds) || other.lockAfterSeconds == _this.lockAfterSeconds)&&(identical(other.biometricAvailable, _this.biometricAvailable) || other.biometricAvailable == _this.biometricAvailable)&&(identical(other.biometricLabel, _this.biometricLabel) || other.biometricLabel == _this.biometricLabel));
}


@override
int get hashCode {
  final _this = this as AppLockConfig;
  return Object.hash(runtimeType,_this.enabled,_this.biometric,_this.lockAfterSeconds,_this.biometricAvailable,_this.biometricLabel);
}

@override
String toString() {
  final _this = this as AppLockConfig;
  return 'AppLockConfig(enabled: ${_this.enabled}, biometric: ${_this.biometric}, lockAfterSeconds: ${_this.lockAfterSeconds}, biometricAvailable: ${_this.biometricAvailable}, biometricLabel: ${_this.biometricLabel})';
}


}

/// @nodoc
abstract mixin class $AppLockConfigCopyWith<$Res>  {
  factory $AppLockConfigCopyWith(AppLockConfig value, $Res Function(AppLockConfig) _then) = _$AppLockConfigCopyWithImpl;
@useResult
$Res call({
 bool enabled, bool biometric, int lockAfterSeconds, bool biometricAvailable, String biometricLabel
});




}
/// @nodoc
class _$AppLockConfigCopyWithImpl<$Res>
    implements $AppLockConfigCopyWith<$Res> {
  _$AppLockConfigCopyWithImpl(this._self, this._then);

  final AppLockConfig _self;
  final $Res Function(AppLockConfig) _then;

/// Create a copy of AppLockConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? biometric = null,Object? lockAfterSeconds = null,Object? biometricAvailable = null,Object? biometricLabel = null,}) {
  return _then(AppLockConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,biometric: null == biometric ? _self.biometric : biometric // ignore: cast_nullable_to_non_nullable
as bool,lockAfterSeconds: null == lockAfterSeconds ? _self.lockAfterSeconds : lockAfterSeconds // ignore: cast_nullable_to_non_nullable
as int,biometricAvailable: null == biometricAvailable ? _self.biometricAvailable : biometricAvailable // ignore: cast_nullable_to_non_nullable
as bool,biometricLabel: null == biometricLabel ? _self.biometricLabel : biometricLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLockConfig].
extension AppLockConfigPatterns on AppLockConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppLockConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  bool biometric,  int lockAfterSeconds,  bool biometricAvailable,  String biometricLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockConfig() when $default != null:
return $default(_that.enabled,_that.biometric,_that.lockAfterSeconds,_that.biometricAvailable,_that.biometricLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  bool biometric,  int lockAfterSeconds,  bool biometricAvailable,  String biometricLabel)  $default,) {final _that = this;
switch (_that) {
case _AppLockConfig():
return $default(_that.enabled,_that.biometric,_that.lockAfterSeconds,_that.biometricAvailable,_that.biometricLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  bool biometric,  int lockAfterSeconds,  bool biometricAvailable,  String biometricLabel)?  $default,) {final _that = this;
switch (_that) {
case _AppLockConfig() when $default != null:
return $default(_that.enabled,_that.biometric,_that.lockAfterSeconds,_that.biometricAvailable,_that.biometricLabel);case _:
  return null;

}
}

}

/// @nodoc


class _AppLockConfig implements AppLockConfig {
  const _AppLockConfig({required this.enabled, required this.biometric, required this.lockAfterSeconds, required this.biometricAvailable, required this.biometricLabel});
  

@override final  bool enabled;
@override final  bool biometric;
@override final  int lockAfterSeconds;
/// The device can do Face ID / fingerprint.
@override final  bool biometricAvailable;
/// "Face ID", "Fingerprint" or "Biometrics".
@override final  String biometricLabel;

/// Create a copy of AppLockConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockConfigCopyWith<_AppLockConfig> get copyWith => __$AppLockConfigCopyWithImpl<_AppLockConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockConfig&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.biometric, biometric) || other.biometric == biometric)&&(identical(other.lockAfterSeconds, lockAfterSeconds) || other.lockAfterSeconds == lockAfterSeconds)&&(identical(other.biometricAvailable, biometricAvailable) || other.biometricAvailable == biometricAvailable)&&(identical(other.biometricLabel, biometricLabel) || other.biometricLabel == biometricLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled,biometric,lockAfterSeconds,biometricAvailable,biometricLabel);
}

@override
String toString() {
    return 'AppLockConfig(enabled: $enabled, biometric: $biometric, lockAfterSeconds: $lockAfterSeconds, biometricAvailable: $biometricAvailable, biometricLabel: $biometricLabel)';
}


}

/// @nodoc
abstract mixin class _$AppLockConfigCopyWith<$Res> implements $AppLockConfigCopyWith<$Res> {
  factory _$AppLockConfigCopyWith(_AppLockConfig value, $Res Function(_AppLockConfig) _then) = __$AppLockConfigCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, bool biometric, int lockAfterSeconds, bool biometricAvailable, String biometricLabel
});




}
/// @nodoc
class __$AppLockConfigCopyWithImpl<$Res>
    implements _$AppLockConfigCopyWith<$Res> {
  __$AppLockConfigCopyWithImpl(this._self, this._then);

  final _AppLockConfig _self;
  final $Res Function(_AppLockConfig) _then;

/// Create a copy of AppLockConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? biometric = null,Object? lockAfterSeconds = null,Object? biometricAvailable = null,Object? biometricLabel = null,}) {
  return _then(_AppLockConfig(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,biometric: null == biometric ? _self.biometric : biometric // ignore: cast_nullable_to_non_nullable
as bool,lockAfterSeconds: null == lockAfterSeconds ? _self.lockAfterSeconds : lockAfterSeconds // ignore: cast_nullable_to_non_nullable
as int,biometricAvailable: null == biometricAvailable ? _self.biometricAvailable : biometricAvailable // ignore: cast_nullable_to_non_nullable
as bool,biometricLabel: null == biometricLabel ? _self.biometricLabel : biometricLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
