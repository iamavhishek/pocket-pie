// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockSettingsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockSettingsEvent()';
}


}

/// @nodoc
class $AppLockSettingsEventCopyWith<$Res>  {
$AppLockSettingsEventCopyWith(AppLockSettingsEvent _, $Res Function(AppLockSettingsEvent) __);
}


/// Adds pattern-matching-related methods to [AppLockSettingsEvent].
extension AppLockSettingsEventPatterns on AppLockSettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppLockSettingsFetched value)?  fetched,TResult Function( AppLockSettingsEnabled value)?  enabled,TResult Function( AppLockSettingsDisabled value)?  disabled,TResult Function( AppLockSettingsBiometricChanged value)?  biometricChanged,TResult Function( AppLockSettingsLockAfterChanged value)?  lockAfterChanged,TResult Function( AppLockSettingsPinChanged value)?  pinChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppLockSettingsFetched() when fetched != null:
return fetched(_that);case AppLockSettingsEnabled() when enabled != null:
return enabled(_that);case AppLockSettingsDisabled() when disabled != null:
return disabled(_that);case AppLockSettingsBiometricChanged() when biometricChanged != null:
return biometricChanged(_that);case AppLockSettingsLockAfterChanged() when lockAfterChanged != null:
return lockAfterChanged(_that);case AppLockSettingsPinChanged() when pinChanged != null:
return pinChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppLockSettingsFetched value)  fetched,required TResult Function( AppLockSettingsEnabled value)  enabled,required TResult Function( AppLockSettingsDisabled value)  disabled,required TResult Function( AppLockSettingsBiometricChanged value)  biometricChanged,required TResult Function( AppLockSettingsLockAfterChanged value)  lockAfterChanged,required TResult Function( AppLockSettingsPinChanged value)  pinChanged,}){
final _that = this;
switch (_that) {
case AppLockSettingsFetched():
return fetched(_that);case AppLockSettingsEnabled():
return enabled(_that);case AppLockSettingsDisabled():
return disabled(_that);case AppLockSettingsBiometricChanged():
return biometricChanged(_that);case AppLockSettingsLockAfterChanged():
return lockAfterChanged(_that);case AppLockSettingsPinChanged():
return pinChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppLockSettingsFetched value)?  fetched,TResult? Function( AppLockSettingsEnabled value)?  enabled,TResult? Function( AppLockSettingsDisabled value)?  disabled,TResult? Function( AppLockSettingsBiometricChanged value)?  biometricChanged,TResult? Function( AppLockSettingsLockAfterChanged value)?  lockAfterChanged,TResult? Function( AppLockSettingsPinChanged value)?  pinChanged,}){
final _that = this;
switch (_that) {
case AppLockSettingsFetched() when fetched != null:
return fetched(_that);case AppLockSettingsEnabled() when enabled != null:
return enabled(_that);case AppLockSettingsDisabled() when disabled != null:
return disabled(_that);case AppLockSettingsBiometricChanged() when biometricChanged != null:
return biometricChanged(_that);case AppLockSettingsLockAfterChanged() when lockAfterChanged != null:
return lockAfterChanged(_that);case AppLockSettingsPinChanged() when pinChanged != null:
return pinChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,TResult Function( String pin)?  enabled,TResult Function()?  disabled,TResult Function( bool enabled)?  biometricChanged,TResult Function( int seconds)?  lockAfterChanged,TResult Function( String pin)?  pinChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppLockSettingsFetched() when fetched != null:
return fetched();case AppLockSettingsEnabled() when enabled != null:
return enabled(_that.pin);case AppLockSettingsDisabled() when disabled != null:
return disabled();case AppLockSettingsBiometricChanged() when biometricChanged != null:
return biometricChanged(_that.enabled);case AppLockSettingsLockAfterChanged() when lockAfterChanged != null:
return lockAfterChanged(_that.seconds);case AppLockSettingsPinChanged() when pinChanged != null:
return pinChanged(_that.pin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,required TResult Function( String pin)  enabled,required TResult Function()  disabled,required TResult Function( bool enabled)  biometricChanged,required TResult Function( int seconds)  lockAfterChanged,required TResult Function( String pin)  pinChanged,}) {final _that = this;
switch (_that) {
case AppLockSettingsFetched():
return fetched();case AppLockSettingsEnabled():
return enabled(_that.pin);case AppLockSettingsDisabled():
return disabled();case AppLockSettingsBiometricChanged():
return biometricChanged(_that.enabled);case AppLockSettingsLockAfterChanged():
return lockAfterChanged(_that.seconds);case AppLockSettingsPinChanged():
return pinChanged(_that.pin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,TResult? Function( String pin)?  enabled,TResult? Function()?  disabled,TResult? Function( bool enabled)?  biometricChanged,TResult? Function( int seconds)?  lockAfterChanged,TResult? Function( String pin)?  pinChanged,}) {final _that = this;
switch (_that) {
case AppLockSettingsFetched() when fetched != null:
return fetched();case AppLockSettingsEnabled() when enabled != null:
return enabled(_that.pin);case AppLockSettingsDisabled() when disabled != null:
return disabled();case AppLockSettingsBiometricChanged() when biometricChanged != null:
return biometricChanged(_that.enabled);case AppLockSettingsLockAfterChanged() when lockAfterChanged != null:
return lockAfterChanged(_that.seconds);case AppLockSettingsPinChanged() when pinChanged != null:
return pinChanged(_that.pin);case _:
  return null;

}
}

}

/// @nodoc


class AppLockSettingsFetched implements AppLockSettingsEvent {
  const AppLockSettingsFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockSettingsEvent.fetched()';
}


}




/// @nodoc


class AppLockSettingsEnabled implements AppLockSettingsEvent {
  const AppLockSettingsEnabled(this.pin);
  

 final  String pin;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockSettingsEnabledCopyWith<AppLockSettingsEnabled> get copyWith => _$AppLockSettingsEnabledCopyWithImpl<AppLockSettingsEnabled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsEnabled&&(identical(other.pin, pin) || other.pin == pin));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pin);
}

@override
String toString() {
    return 'AppLockSettingsEvent.enabled(pin: $pin)';
}


}

/// @nodoc
abstract mixin class $AppLockSettingsEnabledCopyWith<$Res> implements $AppLockSettingsEventCopyWith<$Res> {
  factory $AppLockSettingsEnabledCopyWith(AppLockSettingsEnabled value, $Res Function(AppLockSettingsEnabled) _then) = _$AppLockSettingsEnabledCopyWithImpl;
@useResult
$Res call({
 String pin
});




}
/// @nodoc
class _$AppLockSettingsEnabledCopyWithImpl<$Res>
    implements $AppLockSettingsEnabledCopyWith<$Res> {
  _$AppLockSettingsEnabledCopyWithImpl(this._self, this._then);

  final AppLockSettingsEnabled _self;
  final $Res Function(AppLockSettingsEnabled) _then;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,}) {
  return _then(AppLockSettingsEnabled(
null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AppLockSettingsDisabled implements AppLockSettingsEvent {
  const AppLockSettingsDisabled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsDisabled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockSettingsEvent.disabled()';
}


}




/// @nodoc


class AppLockSettingsBiometricChanged implements AppLockSettingsEvent {
  const AppLockSettingsBiometricChanged(this.enabled);
  

 final  bool enabled;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockSettingsBiometricChangedCopyWith<AppLockSettingsBiometricChanged> get copyWith => _$AppLockSettingsBiometricChangedCopyWithImpl<AppLockSettingsBiometricChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsBiometricChanged&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'AppLockSettingsEvent.biometricChanged(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $AppLockSettingsBiometricChangedCopyWith<$Res> implements $AppLockSettingsEventCopyWith<$Res> {
  factory $AppLockSettingsBiometricChangedCopyWith(AppLockSettingsBiometricChanged value, $Res Function(AppLockSettingsBiometricChanged) _then) = _$AppLockSettingsBiometricChangedCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$AppLockSettingsBiometricChangedCopyWithImpl<$Res>
    implements $AppLockSettingsBiometricChangedCopyWith<$Res> {
  _$AppLockSettingsBiometricChangedCopyWithImpl(this._self, this._then);

  final AppLockSettingsBiometricChanged _self;
  final $Res Function(AppLockSettingsBiometricChanged) _then;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(AppLockSettingsBiometricChanged(
null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AppLockSettingsLockAfterChanged implements AppLockSettingsEvent {
  const AppLockSettingsLockAfterChanged(this.seconds);
  

 final  int seconds;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockSettingsLockAfterChangedCopyWith<AppLockSettingsLockAfterChanged> get copyWith => _$AppLockSettingsLockAfterChangedCopyWithImpl<AppLockSettingsLockAfterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsLockAfterChanged&&(identical(other.seconds, seconds) || other.seconds == seconds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seconds);
}

@override
String toString() {
    return 'AppLockSettingsEvent.lockAfterChanged(seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class $AppLockSettingsLockAfterChangedCopyWith<$Res> implements $AppLockSettingsEventCopyWith<$Res> {
  factory $AppLockSettingsLockAfterChangedCopyWith(AppLockSettingsLockAfterChanged value, $Res Function(AppLockSettingsLockAfterChanged) _then) = _$AppLockSettingsLockAfterChangedCopyWithImpl;
@useResult
$Res call({
 int seconds
});




}
/// @nodoc
class _$AppLockSettingsLockAfterChangedCopyWithImpl<$Res>
    implements $AppLockSettingsLockAfterChangedCopyWith<$Res> {
  _$AppLockSettingsLockAfterChangedCopyWithImpl(this._self, this._then);

  final AppLockSettingsLockAfterChanged _self;
  final $Res Function(AppLockSettingsLockAfterChanged) _then;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seconds = null,}) {
  return _then(AppLockSettingsLockAfterChanged(
null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class AppLockSettingsPinChanged implements AppLockSettingsEvent {
  const AppLockSettingsPinChanged(this.pin);
  

 final  String pin;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockSettingsPinChangedCopyWith<AppLockSettingsPinChanged> get copyWith => _$AppLockSettingsPinChangedCopyWithImpl<AppLockSettingsPinChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsPinChanged&&(identical(other.pin, pin) || other.pin == pin));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pin);
}

@override
String toString() {
    return 'AppLockSettingsEvent.pinChanged(pin: $pin)';
}


}

/// @nodoc
abstract mixin class $AppLockSettingsPinChangedCopyWith<$Res> implements $AppLockSettingsEventCopyWith<$Res> {
  factory $AppLockSettingsPinChangedCopyWith(AppLockSettingsPinChanged value, $Res Function(AppLockSettingsPinChanged) _then) = _$AppLockSettingsPinChangedCopyWithImpl;
@useResult
$Res call({
 String pin
});




}
/// @nodoc
class _$AppLockSettingsPinChangedCopyWithImpl<$Res>
    implements $AppLockSettingsPinChangedCopyWith<$Res> {
  _$AppLockSettingsPinChangedCopyWithImpl(this._self, this._then);

  final AppLockSettingsPinChanged _self;
  final $Res Function(AppLockSettingsPinChanged) _then;

/// Create a copy of AppLockSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,}) {
  return _then(AppLockSettingsPinChanged(
null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AppLockSettingsState {

 AppLockSettingsStatus get status; AppLockConfig? get config; AppLockSettingsAction? get action;
/// Create a copy of AppLockSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockSettingsStateCopyWith<AppLockSettingsState> get copyWith => _$AppLockSettingsStateCopyWithImpl<AppLockSettingsState>(this as AppLockSettingsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLockSettingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSettingsState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.action, _this.action) || other.action == _this.action));
}


@override
int get hashCode {
  final _this = this as AppLockSettingsState;
  return Object.hash(runtimeType,_this.status,_this.config,_this.action);
}

@override
String toString() {
  final _this = this as AppLockSettingsState;
  return 'AppLockSettingsState(status: ${_this.status}, config: ${_this.config}, action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $AppLockSettingsStateCopyWith<$Res>  {
  factory $AppLockSettingsStateCopyWith(AppLockSettingsState value, $Res Function(AppLockSettingsState) _then) = _$AppLockSettingsStateCopyWithImpl;
@useResult
$Res call({
 AppLockSettingsStatus status, AppLockConfig? config, AppLockSettingsAction? action
});


$AppLockConfigCopyWith<$Res>? get config;

}
/// @nodoc
class _$AppLockSettingsStateCopyWithImpl<$Res>
    implements $AppLockSettingsStateCopyWith<$Res> {
  _$AppLockSettingsStateCopyWithImpl(this._self, this._then);

  final AppLockSettingsState _self;
  final $Res Function(AppLockSettingsState) _then;

/// Create a copy of AppLockSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? config = freezed,Object? action = freezed,}) {
  return _then(AppLockSettingsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppLockSettingsStatus,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as AppLockConfig?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as AppLockSettingsAction?,
  ));
}
/// Create a copy of AppLockSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppLockConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $AppLockConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppLockSettingsState].
extension AppLockSettingsStatePatterns on AppLockSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockSettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockSettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockSettingsState value)  $default,){
final _that = this;
switch (_that) {
case _AppLockSettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockSettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockSettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppLockSettingsStatus status,  AppLockConfig? config,  AppLockSettingsAction? action)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockSettingsState() when $default != null:
return $default(_that.status,_that.config,_that.action);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppLockSettingsStatus status,  AppLockConfig? config,  AppLockSettingsAction? action)  $default,) {final _that = this;
switch (_that) {
case _AppLockSettingsState():
return $default(_that.status,_that.config,_that.action);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppLockSettingsStatus status,  AppLockConfig? config,  AppLockSettingsAction? action)?  $default,) {final _that = this;
switch (_that) {
case _AppLockSettingsState() when $default != null:
return $default(_that.status,_that.config,_that.action);case _:
  return null;

}
}

}

/// @nodoc


class _AppLockSettingsState implements AppLockSettingsState {
  const _AppLockSettingsState({this.status = AppLockSettingsStatus.loading, this.config, this.action});
  

@override@JsonKey() final  AppLockSettingsStatus status;
@override final  AppLockConfig? config;
@override final  AppLockSettingsAction? action;

/// Create a copy of AppLockSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockSettingsStateCopyWith<_AppLockSettingsState> get copyWith => __$AppLockSettingsStateCopyWithImpl<_AppLockSettingsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockSettingsState&&(identical(other.status, status) || other.status == status)&&(identical(other.config, config) || other.config == config)&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,config,action);
}

@override
String toString() {
    return 'AppLockSettingsState(status: $status, config: $config, action: $action)';
}


}

/// @nodoc
abstract mixin class _$AppLockSettingsStateCopyWith<$Res> implements $AppLockSettingsStateCopyWith<$Res> {
  factory _$AppLockSettingsStateCopyWith(_AppLockSettingsState value, $Res Function(_AppLockSettingsState) _then) = __$AppLockSettingsStateCopyWithImpl;
@override @useResult
$Res call({
 AppLockSettingsStatus status, AppLockConfig? config, AppLockSettingsAction? action
});


@override $AppLockConfigCopyWith<$Res>? get config;

}
/// @nodoc
class __$AppLockSettingsStateCopyWithImpl<$Res>
    implements _$AppLockSettingsStateCopyWith<$Res> {
  __$AppLockSettingsStateCopyWithImpl(this._self, this._then);

  final _AppLockSettingsState _self;
  final $Res Function(_AppLockSettingsState) _then;

/// Create a copy of AppLockSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? config = freezed,Object? action = freezed,}) {
  return _then(_AppLockSettingsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppLockSettingsStatus,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as AppLockConfig?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as AppLockSettingsAction?,
  ));
}

/// Create a copy of AppLockSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppLockConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $AppLockConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
