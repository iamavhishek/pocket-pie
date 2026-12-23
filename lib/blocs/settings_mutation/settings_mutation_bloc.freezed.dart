// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_mutation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsMutationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsMutationEvent()';
}


}

/// @nodoc
class $SettingsMutationEventCopyWith<$Res>  {
$SettingsMutationEventCopyWith(SettingsMutationEvent _, $Res Function(SettingsMutationEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsMutationEvent].
extension SettingsMutationEventPatterns on SettingsMutationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsMutationCurrencyChanged value)?  currencyChanged,TResult Function( SettingsMutationThemeChanged value)?  themeChanged,TResult Function( SettingsMutationProfileChanged value)?  profileChanged,TResult Function( SettingsMutationReminderChanged value)?  reminderChanged,TResult Function( SettingsMutationEraseAllRequested value)?  eraseAllRequested,TResult Function( SettingsMutationResultCleared value)?  resultCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsMutationCurrencyChanged() when currencyChanged != null:
return currencyChanged(_that);case SettingsMutationThemeChanged() when themeChanged != null:
return themeChanged(_that);case SettingsMutationProfileChanged() when profileChanged != null:
return profileChanged(_that);case SettingsMutationReminderChanged() when reminderChanged != null:
return reminderChanged(_that);case SettingsMutationEraseAllRequested() when eraseAllRequested != null:
return eraseAllRequested(_that);case SettingsMutationResultCleared() when resultCleared != null:
return resultCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsMutationCurrencyChanged value)  currencyChanged,required TResult Function( SettingsMutationThemeChanged value)  themeChanged,required TResult Function( SettingsMutationProfileChanged value)  profileChanged,required TResult Function( SettingsMutationReminderChanged value)  reminderChanged,required TResult Function( SettingsMutationEraseAllRequested value)  eraseAllRequested,required TResult Function( SettingsMutationResultCleared value)  resultCleared,}){
final _that = this;
switch (_that) {
case SettingsMutationCurrencyChanged():
return currencyChanged(_that);case SettingsMutationThemeChanged():
return themeChanged(_that);case SettingsMutationProfileChanged():
return profileChanged(_that);case SettingsMutationReminderChanged():
return reminderChanged(_that);case SettingsMutationEraseAllRequested():
return eraseAllRequested(_that);case SettingsMutationResultCleared():
return resultCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsMutationCurrencyChanged value)?  currencyChanged,TResult? Function( SettingsMutationThemeChanged value)?  themeChanged,TResult? Function( SettingsMutationProfileChanged value)?  profileChanged,TResult? Function( SettingsMutationReminderChanged value)?  reminderChanged,TResult? Function( SettingsMutationEraseAllRequested value)?  eraseAllRequested,TResult? Function( SettingsMutationResultCleared value)?  resultCleared,}){
final _that = this;
switch (_that) {
case SettingsMutationCurrencyChanged() when currencyChanged != null:
return currencyChanged(_that);case SettingsMutationThemeChanged() when themeChanged != null:
return themeChanged(_that);case SettingsMutationProfileChanged() when profileChanged != null:
return profileChanged(_that);case SettingsMutationReminderChanged() when reminderChanged != null:
return reminderChanged(_that);case SettingsMutationEraseAllRequested() when eraseAllRequested != null:
return eraseAllRequested(_that);case SettingsMutationResultCleared() when resultCleared != null:
return resultCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String code,  String symbol)?  currencyChanged,TResult Function( ThemePreference theme)?  themeChanged,TResult Function( String name,  String email)?  profileChanged,TResult Function( bool enabled,  int? minutes)?  reminderChanged,TResult Function()?  eraseAllRequested,TResult Function()?  resultCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsMutationCurrencyChanged() when currencyChanged != null:
return currencyChanged(_that.code,_that.symbol);case SettingsMutationThemeChanged() when themeChanged != null:
return themeChanged(_that.theme);case SettingsMutationProfileChanged() when profileChanged != null:
return profileChanged(_that.name,_that.email);case SettingsMutationReminderChanged() when reminderChanged != null:
return reminderChanged(_that.enabled,_that.minutes);case SettingsMutationEraseAllRequested() when eraseAllRequested != null:
return eraseAllRequested();case SettingsMutationResultCleared() when resultCleared != null:
return resultCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String code,  String symbol)  currencyChanged,required TResult Function( ThemePreference theme)  themeChanged,required TResult Function( String name,  String email)  profileChanged,required TResult Function( bool enabled,  int? minutes)  reminderChanged,required TResult Function()  eraseAllRequested,required TResult Function()  resultCleared,}) {final _that = this;
switch (_that) {
case SettingsMutationCurrencyChanged():
return currencyChanged(_that.code,_that.symbol);case SettingsMutationThemeChanged():
return themeChanged(_that.theme);case SettingsMutationProfileChanged():
return profileChanged(_that.name,_that.email);case SettingsMutationReminderChanged():
return reminderChanged(_that.enabled,_that.minutes);case SettingsMutationEraseAllRequested():
return eraseAllRequested();case SettingsMutationResultCleared():
return resultCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String code,  String symbol)?  currencyChanged,TResult? Function( ThemePreference theme)?  themeChanged,TResult? Function( String name,  String email)?  profileChanged,TResult? Function( bool enabled,  int? minutes)?  reminderChanged,TResult? Function()?  eraseAllRequested,TResult? Function()?  resultCleared,}) {final _that = this;
switch (_that) {
case SettingsMutationCurrencyChanged() when currencyChanged != null:
return currencyChanged(_that.code,_that.symbol);case SettingsMutationThemeChanged() when themeChanged != null:
return themeChanged(_that.theme);case SettingsMutationProfileChanged() when profileChanged != null:
return profileChanged(_that.name,_that.email);case SettingsMutationReminderChanged() when reminderChanged != null:
return reminderChanged(_that.enabled,_that.minutes);case SettingsMutationEraseAllRequested() when eraseAllRequested != null:
return eraseAllRequested();case SettingsMutationResultCleared() when resultCleared != null:
return resultCleared();case _:
  return null;

}
}

}

/// @nodoc


class SettingsMutationCurrencyChanged implements SettingsMutationEvent {
  const SettingsMutationCurrencyChanged({required this.code, required this.symbol});
  

 final  String code;
 final  String symbol;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsMutationCurrencyChangedCopyWith<SettingsMutationCurrencyChanged> get copyWith => _$SettingsMutationCurrencyChangedCopyWithImpl<SettingsMutationCurrencyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationCurrencyChanged&&(identical(other.code, code) || other.code == code)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,symbol);
}

@override
String toString() {
    return 'SettingsMutationEvent.currencyChanged(code: $code, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class $SettingsMutationCurrencyChangedCopyWith<$Res> implements $SettingsMutationEventCopyWith<$Res> {
  factory $SettingsMutationCurrencyChangedCopyWith(SettingsMutationCurrencyChanged value, $Res Function(SettingsMutationCurrencyChanged) _then) = _$SettingsMutationCurrencyChangedCopyWithImpl;
@useResult
$Res call({
 String code, String symbol
});




}
/// @nodoc
class _$SettingsMutationCurrencyChangedCopyWithImpl<$Res>
    implements $SettingsMutationCurrencyChangedCopyWith<$Res> {
  _$SettingsMutationCurrencyChangedCopyWithImpl(this._self, this._then);

  final SettingsMutationCurrencyChanged _self;
  final $Res Function(SettingsMutationCurrencyChanged) _then;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? symbol = null,}) {
  return _then(SettingsMutationCurrencyChanged(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SettingsMutationThemeChanged implements SettingsMutationEvent {
  const SettingsMutationThemeChanged(this.theme);
  

 final  ThemePreference theme;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsMutationThemeChangedCopyWith<SettingsMutationThemeChanged> get copyWith => _$SettingsMutationThemeChangedCopyWithImpl<SettingsMutationThemeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationThemeChanged&&(identical(other.theme, theme) || other.theme == theme));
}


@override
int get hashCode {
    return Object.hash(runtimeType,theme);
}

@override
String toString() {
    return 'SettingsMutationEvent.themeChanged(theme: $theme)';
}


}

/// @nodoc
abstract mixin class $SettingsMutationThemeChangedCopyWith<$Res> implements $SettingsMutationEventCopyWith<$Res> {
  factory $SettingsMutationThemeChangedCopyWith(SettingsMutationThemeChanged value, $Res Function(SettingsMutationThemeChanged) _then) = _$SettingsMutationThemeChangedCopyWithImpl;
@useResult
$Res call({
 ThemePreference theme
});




}
/// @nodoc
class _$SettingsMutationThemeChangedCopyWithImpl<$Res>
    implements $SettingsMutationThemeChangedCopyWith<$Res> {
  _$SettingsMutationThemeChangedCopyWithImpl(this._self, this._then);

  final SettingsMutationThemeChanged _self;
  final $Res Function(SettingsMutationThemeChanged) _then;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? theme = null,}) {
  return _then(SettingsMutationThemeChanged(
null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemePreference,
  ));
}


}

/// @nodoc


class SettingsMutationProfileChanged implements SettingsMutationEvent {
  const SettingsMutationProfileChanged({required this.name, required this.email});
  

 final  String name;
 final  String email;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsMutationProfileChangedCopyWith<SettingsMutationProfileChanged> get copyWith => _$SettingsMutationProfileChangedCopyWithImpl<SettingsMutationProfileChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationProfileChanged&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,email);
}

@override
String toString() {
    return 'SettingsMutationEvent.profileChanged(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class $SettingsMutationProfileChangedCopyWith<$Res> implements $SettingsMutationEventCopyWith<$Res> {
  factory $SettingsMutationProfileChangedCopyWith(SettingsMutationProfileChanged value, $Res Function(SettingsMutationProfileChanged) _then) = _$SettingsMutationProfileChangedCopyWithImpl;
@useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class _$SettingsMutationProfileChangedCopyWithImpl<$Res>
    implements $SettingsMutationProfileChangedCopyWith<$Res> {
  _$SettingsMutationProfileChangedCopyWithImpl(this._self, this._then);

  final SettingsMutationProfileChanged _self;
  final $Res Function(SettingsMutationProfileChanged) _then;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,}) {
  return _then(SettingsMutationProfileChanged(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SettingsMutationReminderChanged implements SettingsMutationEvent {
  const SettingsMutationReminderChanged({required this.enabled, this.minutes});
  

 final  bool enabled;
 final  int? minutes;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsMutationReminderChangedCopyWith<SettingsMutationReminderChanged> get copyWith => _$SettingsMutationReminderChangedCopyWithImpl<SettingsMutationReminderChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationReminderChanged&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled,minutes);
}

@override
String toString() {
    return 'SettingsMutationEvent.reminderChanged(enabled: $enabled, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $SettingsMutationReminderChangedCopyWith<$Res> implements $SettingsMutationEventCopyWith<$Res> {
  factory $SettingsMutationReminderChangedCopyWith(SettingsMutationReminderChanged value, $Res Function(SettingsMutationReminderChanged) _then) = _$SettingsMutationReminderChangedCopyWithImpl;
@useResult
$Res call({
 bool enabled, int? minutes
});




}
/// @nodoc
class _$SettingsMutationReminderChangedCopyWithImpl<$Res>
    implements $SettingsMutationReminderChangedCopyWith<$Res> {
  _$SettingsMutationReminderChangedCopyWithImpl(this._self, this._then);

  final SettingsMutationReminderChanged _self;
  final $Res Function(SettingsMutationReminderChanged) _then;

/// Create a copy of SettingsMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? minutes = freezed,}) {
  return _then(SettingsMutationReminderChanged(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class SettingsMutationEraseAllRequested implements SettingsMutationEvent {
  const SettingsMutationEraseAllRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationEraseAllRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsMutationEvent.eraseAllRequested()';
}


}




/// @nodoc


class SettingsMutationResultCleared implements SettingsMutationEvent {
  const SettingsMutationResultCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationResultCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsMutationEvent.resultCleared()';
}


}




/// @nodoc
mixin _$SettingsMutationState {

 SettingsMutationStatus get status; SettingsMutationAction? get action;/// Null for an unexpected error.
 DbException? get error;
/// Create a copy of SettingsMutationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsMutationStateCopyWith<SettingsMutationState> get copyWith => _$SettingsMutationStateCopyWithImpl<SettingsMutationState>(this as SettingsMutationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SettingsMutationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsMutationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as SettingsMutationState;
  return Object.hash(runtimeType,_this.status,_this.action,_this.error);
}

@override
String toString() {
  final _this = this as SettingsMutationState;
  return 'SettingsMutationState(status: ${_this.status}, action: ${_this.action}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $SettingsMutationStateCopyWith<$Res>  {
  factory $SettingsMutationStateCopyWith(SettingsMutationState value, $Res Function(SettingsMutationState) _then) = _$SettingsMutationStateCopyWithImpl;
@useResult
$Res call({
 SettingsMutationStatus status, SettingsMutationAction? action, DbException? error
});




}
/// @nodoc
class _$SettingsMutationStateCopyWithImpl<$Res>
    implements $SettingsMutationStateCopyWith<$Res> {
  _$SettingsMutationStateCopyWithImpl(this._self, this._then);

  final SettingsMutationState _self;
  final $Res Function(SettingsMutationState) _then;

/// Create a copy of SettingsMutationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? action = freezed,Object? error = freezed,}) {
  return _then(SettingsMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SettingsMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SettingsMutationAction?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsMutationState].
extension SettingsMutationStatePatterns on SettingsMutationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsMutationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsMutationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsMutationState value)  $default,){
final _that = this;
switch (_that) {
case _SettingsMutationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsMutationState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsMutationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SettingsMutationStatus status,  SettingsMutationAction? action,  DbException? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsMutationState() when $default != null:
return $default(_that.status,_that.action,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SettingsMutationStatus status,  SettingsMutationAction? action,  DbException? error)  $default,) {final _that = this;
switch (_that) {
case _SettingsMutationState():
return $default(_that.status,_that.action,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SettingsMutationStatus status,  SettingsMutationAction? action,  DbException? error)?  $default,) {final _that = this;
switch (_that) {
case _SettingsMutationState() when $default != null:
return $default(_that.status,_that.action,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _SettingsMutationState implements SettingsMutationState {
  const _SettingsMutationState({this.status = SettingsMutationStatus.idle, this.action, this.error});
  

@override@JsonKey() final  SettingsMutationStatus status;
@override final  SettingsMutationAction? action;
/// Null for an unexpected error.
@override final  DbException? error;

/// Create a copy of SettingsMutationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsMutationStateCopyWith<_SettingsMutationState> get copyWith => __$SettingsMutationStateCopyWithImpl<_SettingsMutationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsMutationState&&(identical(other.status, status) || other.status == status)&&(identical(other.action, action) || other.action == action)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,action,error);
}

@override
String toString() {
    return 'SettingsMutationState(status: $status, action: $action, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SettingsMutationStateCopyWith<$Res> implements $SettingsMutationStateCopyWith<$Res> {
  factory _$SettingsMutationStateCopyWith(_SettingsMutationState value, $Res Function(_SettingsMutationState) _then) = __$SettingsMutationStateCopyWithImpl;
@override @useResult
$Res call({
 SettingsMutationStatus status, SettingsMutationAction? action, DbException? error
});




}
/// @nodoc
class __$SettingsMutationStateCopyWithImpl<$Res>
    implements _$SettingsMutationStateCopyWith<$Res> {
  __$SettingsMutationStateCopyWithImpl(this._self, this._then);

  final _SettingsMutationState _self;
  final $Res Function(_SettingsMutationState) _then;

/// Create a copy of SettingsMutationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? action = freezed,Object? error = freezed,}) {
  return _then(_SettingsMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SettingsMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SettingsMutationAction?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}


}

// dart format on
