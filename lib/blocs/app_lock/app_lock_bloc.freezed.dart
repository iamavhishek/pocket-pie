// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent()';
}


}

/// @nodoc
class $AppLockEventCopyWith<$Res>  {
$AppLockEventCopyWith(AppLockEvent _, $Res Function(AppLockEvent) __);
}


/// Adds pattern-matching-related methods to [AppLockEvent].
extension AppLockEventPatterns on AppLockEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppLockStarted value)?  started,TResult Function( AppLockConfigRefreshed value)?  configRefreshed,TResult Function( AppLockBackgrounded value)?  backgrounded,TResult Function( AppLockResumed value)?  resumed,TResult Function( AppLockDigitPressed value)?  digitPressed,TResult Function( AppLockDeletePressed value)?  deletePressed,TResult Function( AppLockBiometricRequested value)?  biometricRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppLockStarted() when started != null:
return started(_that);case AppLockConfigRefreshed() when configRefreshed != null:
return configRefreshed(_that);case AppLockBackgrounded() when backgrounded != null:
return backgrounded(_that);case AppLockResumed() when resumed != null:
return resumed(_that);case AppLockDigitPressed() when digitPressed != null:
return digitPressed(_that);case AppLockDeletePressed() when deletePressed != null:
return deletePressed(_that);case AppLockBiometricRequested() when biometricRequested != null:
return biometricRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppLockStarted value)  started,required TResult Function( AppLockConfigRefreshed value)  configRefreshed,required TResult Function( AppLockBackgrounded value)  backgrounded,required TResult Function( AppLockResumed value)  resumed,required TResult Function( AppLockDigitPressed value)  digitPressed,required TResult Function( AppLockDeletePressed value)  deletePressed,required TResult Function( AppLockBiometricRequested value)  biometricRequested,}){
final _that = this;
switch (_that) {
case AppLockStarted():
return started(_that);case AppLockConfigRefreshed():
return configRefreshed(_that);case AppLockBackgrounded():
return backgrounded(_that);case AppLockResumed():
return resumed(_that);case AppLockDigitPressed():
return digitPressed(_that);case AppLockDeletePressed():
return deletePressed(_that);case AppLockBiometricRequested():
return biometricRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppLockStarted value)?  started,TResult? Function( AppLockConfigRefreshed value)?  configRefreshed,TResult? Function( AppLockBackgrounded value)?  backgrounded,TResult? Function( AppLockResumed value)?  resumed,TResult? Function( AppLockDigitPressed value)?  digitPressed,TResult? Function( AppLockDeletePressed value)?  deletePressed,TResult? Function( AppLockBiometricRequested value)?  biometricRequested,}){
final _that = this;
switch (_that) {
case AppLockStarted() when started != null:
return started(_that);case AppLockConfigRefreshed() when configRefreshed != null:
return configRefreshed(_that);case AppLockBackgrounded() when backgrounded != null:
return backgrounded(_that);case AppLockResumed() when resumed != null:
return resumed(_that);case AppLockDigitPressed() when digitPressed != null:
return digitPressed(_that);case AppLockDeletePressed() when deletePressed != null:
return deletePressed(_that);case AppLockBiometricRequested() when biometricRequested != null:
return biometricRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  configRefreshed,TResult Function()?  backgrounded,TResult Function()?  resumed,TResult Function( String digit)?  digitPressed,TResult Function()?  deletePressed,TResult Function()?  biometricRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppLockStarted() when started != null:
return started();case AppLockConfigRefreshed() when configRefreshed != null:
return configRefreshed();case AppLockBackgrounded() when backgrounded != null:
return backgrounded();case AppLockResumed() when resumed != null:
return resumed();case AppLockDigitPressed() when digitPressed != null:
return digitPressed(_that.digit);case AppLockDeletePressed() when deletePressed != null:
return deletePressed();case AppLockBiometricRequested() when biometricRequested != null:
return biometricRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  configRefreshed,required TResult Function()  backgrounded,required TResult Function()  resumed,required TResult Function( String digit)  digitPressed,required TResult Function()  deletePressed,required TResult Function()  biometricRequested,}) {final _that = this;
switch (_that) {
case AppLockStarted():
return started();case AppLockConfigRefreshed():
return configRefreshed();case AppLockBackgrounded():
return backgrounded();case AppLockResumed():
return resumed();case AppLockDigitPressed():
return digitPressed(_that.digit);case AppLockDeletePressed():
return deletePressed();case AppLockBiometricRequested():
return biometricRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  configRefreshed,TResult? Function()?  backgrounded,TResult? Function()?  resumed,TResult? Function( String digit)?  digitPressed,TResult? Function()?  deletePressed,TResult? Function()?  biometricRequested,}) {final _that = this;
switch (_that) {
case AppLockStarted() when started != null:
return started();case AppLockConfigRefreshed() when configRefreshed != null:
return configRefreshed();case AppLockBackgrounded() when backgrounded != null:
return backgrounded();case AppLockResumed() when resumed != null:
return resumed();case AppLockDigitPressed() when digitPressed != null:
return digitPressed(_that.digit);case AppLockDeletePressed() when deletePressed != null:
return deletePressed();case AppLockBiometricRequested() when biometricRequested != null:
return biometricRequested();case _:
  return null;

}
}

}

/// @nodoc


class AppLockStarted implements AppLockEvent {
  const AppLockStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent.started()';
}


}




/// @nodoc


class AppLockConfigRefreshed implements AppLockEvent {
  const AppLockConfigRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockConfigRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent.configRefreshed()';
}


}




/// @nodoc


class AppLockBackgrounded implements AppLockEvent {
  const AppLockBackgrounded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockBackgrounded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent.backgrounded()';
}


}




/// @nodoc


class AppLockResumed implements AppLockEvent {
  const AppLockResumed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockResumed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent.resumed()';
}


}




/// @nodoc


class AppLockDigitPressed implements AppLockEvent {
  const AppLockDigitPressed(this.digit);
  

 final  String digit;

/// Create a copy of AppLockEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockDigitPressedCopyWith<AppLockDigitPressed> get copyWith => _$AppLockDigitPressedCopyWithImpl<AppLockDigitPressed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockDigitPressed&&(identical(other.digit, digit) || other.digit == digit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,digit);
}

@override
String toString() {
    return 'AppLockEvent.digitPressed(digit: $digit)';
}


}

/// @nodoc
abstract mixin class $AppLockDigitPressedCopyWith<$Res> implements $AppLockEventCopyWith<$Res> {
  factory $AppLockDigitPressedCopyWith(AppLockDigitPressed value, $Res Function(AppLockDigitPressed) _then) = _$AppLockDigitPressedCopyWithImpl;
@useResult
$Res call({
 String digit
});




}
/// @nodoc
class _$AppLockDigitPressedCopyWithImpl<$Res>
    implements $AppLockDigitPressedCopyWith<$Res> {
  _$AppLockDigitPressedCopyWithImpl(this._self, this._then);

  final AppLockDigitPressed _self;
  final $Res Function(AppLockDigitPressed) _then;

/// Create a copy of AppLockEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? digit = null,}) {
  return _then(AppLockDigitPressed(
null == digit ? _self.digit : digit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AppLockDeletePressed implements AppLockEvent {
  const AppLockDeletePressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockDeletePressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent.deletePressed()';
}


}




/// @nodoc


class AppLockBiometricRequested implements AppLockEvent {
  const AppLockBiometricRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockBiometricRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockEvent.biometricRequested()';
}


}




/// @nodoc
mixin _$AppLockState {

 AppLockStatus get status; AppLockConfig? get config;/// PIN digits typed so far.
 String get digits;/// The last PIN was wrong.
 bool get wrong; int get attempts;
/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockStateCopyWith<AppLockState> get copyWith => _$AppLockStateCopyWithImpl<AppLockState>(this as AppLockState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLockState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.digits, _this.digits) || other.digits == _this.digits)&&(identical(other.wrong, _this.wrong) || other.wrong == _this.wrong)&&(identical(other.attempts, _this.attempts) || other.attempts == _this.attempts));
}


@override
int get hashCode {
  final _this = this as AppLockState;
  return Object.hash(runtimeType,_this.status,_this.config,_this.digits,_this.wrong,_this.attempts);
}

@override
String toString() {
  final _this = this as AppLockState;
  return 'AppLockState(status: ${_this.status}, config: ${_this.config}, digits: ${_this.digits}, wrong: ${_this.wrong}, attempts: ${_this.attempts})';
}


}

/// @nodoc
abstract mixin class $AppLockStateCopyWith<$Res>  {
  factory $AppLockStateCopyWith(AppLockState value, $Res Function(AppLockState) _then) = _$AppLockStateCopyWithImpl;
@useResult
$Res call({
 AppLockStatus status, AppLockConfig? config, String digits, bool wrong, int attempts
});


$AppLockConfigCopyWith<$Res>? get config;

}
/// @nodoc
class _$AppLockStateCopyWithImpl<$Res>
    implements $AppLockStateCopyWith<$Res> {
  _$AppLockStateCopyWithImpl(this._self, this._then);

  final AppLockState _self;
  final $Res Function(AppLockState) _then;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? config = freezed,Object? digits = null,Object? wrong = null,Object? attempts = null,}) {
  return _then(AppLockState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppLockStatus,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as AppLockConfig?,digits: null == digits ? _self.digits : digits // ignore: cast_nullable_to_non_nullable
as String,wrong: null == wrong ? _self.wrong : wrong // ignore: cast_nullable_to_non_nullable
as bool,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AppLockState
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


/// Adds pattern-matching-related methods to [AppLockState].
extension AppLockStatePatterns on AppLockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockState value)  $default,){
final _that = this;
switch (_that) {
case _AppLockState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockState value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppLockStatus status,  AppLockConfig? config,  String digits,  bool wrong,  int attempts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
return $default(_that.status,_that.config,_that.digits,_that.wrong,_that.attempts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppLockStatus status,  AppLockConfig? config,  String digits,  bool wrong,  int attempts)  $default,) {final _that = this;
switch (_that) {
case _AppLockState():
return $default(_that.status,_that.config,_that.digits,_that.wrong,_that.attempts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppLockStatus status,  AppLockConfig? config,  String digits,  bool wrong,  int attempts)?  $default,) {final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
return $default(_that.status,_that.config,_that.digits,_that.wrong,_that.attempts);case _:
  return null;

}
}

}

/// @nodoc


class _AppLockState implements AppLockState {
  const _AppLockState({this.status = AppLockStatus.checking, this.config, this.digits = '', this.wrong = false, this.attempts = 0});
  

@override@JsonKey() final  AppLockStatus status;
@override final  AppLockConfig? config;
/// PIN digits typed so far.
@override@JsonKey() final  String digits;
/// The last PIN was wrong.
@override@JsonKey() final  bool wrong;
@override@JsonKey() final  int attempts;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockStateCopyWith<_AppLockState> get copyWith => __$AppLockStateCopyWithImpl<_AppLockState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockState&&(identical(other.status, status) || other.status == status)&&(identical(other.config, config) || other.config == config)&&(identical(other.digits, digits) || other.digits == digits)&&(identical(other.wrong, wrong) || other.wrong == wrong)&&(identical(other.attempts, attempts) || other.attempts == attempts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,config,digits,wrong,attempts);
}

@override
String toString() {
    return 'AppLockState(status: $status, config: $config, digits: $digits, wrong: $wrong, attempts: $attempts)';
}


}

/// @nodoc
abstract mixin class _$AppLockStateCopyWith<$Res> implements $AppLockStateCopyWith<$Res> {
  factory _$AppLockStateCopyWith(_AppLockState value, $Res Function(_AppLockState) _then) = __$AppLockStateCopyWithImpl;
@override @useResult
$Res call({
 AppLockStatus status, AppLockConfig? config, String digits, bool wrong, int attempts
});


@override $AppLockConfigCopyWith<$Res>? get config;

}
/// @nodoc
class __$AppLockStateCopyWithImpl<$Res>
    implements _$AppLockStateCopyWith<$Res> {
  __$AppLockStateCopyWithImpl(this._self, this._then);

  final _AppLockState _self;
  final $Res Function(_AppLockState) _then;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? config = freezed,Object? digits = null,Object? wrong = null,Object? attempts = null,}) {
  return _then(_AppLockState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppLockStatus,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as AppLockConfig?,digits: null == digits ? _self.digits : digits // ignore: cast_nullable_to_non_nullable
as String,wrong: null == wrong ? _self.wrong : wrong // ignore: cast_nullable_to_non_nullable
as bool,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AppLockState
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
