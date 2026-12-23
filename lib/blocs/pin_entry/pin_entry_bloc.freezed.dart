// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pin_entry_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PinEntryEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PinEntryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PinEntryEvent()';
}


}

/// @nodoc
class $PinEntryEventCopyWith<$Res>  {
$PinEntryEventCopyWith(PinEntryEvent _, $Res Function(PinEntryEvent) __);
}


/// Adds pattern-matching-related methods to [PinEntryEvent].
extension PinEntryEventPatterns on PinEntryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PinEntryDigitPressed value)?  digitPressed,TResult Function( PinEntryDeletePressed value)?  deletePressed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PinEntryDigitPressed() when digitPressed != null:
return digitPressed(_that);case PinEntryDeletePressed() when deletePressed != null:
return deletePressed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PinEntryDigitPressed value)  digitPressed,required TResult Function( PinEntryDeletePressed value)  deletePressed,}){
final _that = this;
switch (_that) {
case PinEntryDigitPressed():
return digitPressed(_that);case PinEntryDeletePressed():
return deletePressed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PinEntryDigitPressed value)?  digitPressed,TResult? Function( PinEntryDeletePressed value)?  deletePressed,}){
final _that = this;
switch (_that) {
case PinEntryDigitPressed() when digitPressed != null:
return digitPressed(_that);case PinEntryDeletePressed() when deletePressed != null:
return deletePressed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String digit)?  digitPressed,TResult Function()?  deletePressed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PinEntryDigitPressed() when digitPressed != null:
return digitPressed(_that.digit);case PinEntryDeletePressed() when deletePressed != null:
return deletePressed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String digit)  digitPressed,required TResult Function()  deletePressed,}) {final _that = this;
switch (_that) {
case PinEntryDigitPressed():
return digitPressed(_that.digit);case PinEntryDeletePressed():
return deletePressed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String digit)?  digitPressed,TResult? Function()?  deletePressed,}) {final _that = this;
switch (_that) {
case PinEntryDigitPressed() when digitPressed != null:
return digitPressed(_that.digit);case PinEntryDeletePressed() when deletePressed != null:
return deletePressed();case _:
  return null;

}
}

}

/// @nodoc


class PinEntryDigitPressed implements PinEntryEvent {
  const PinEntryDigitPressed(this.digit);
  

 final  String digit;

/// Create a copy of PinEntryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PinEntryDigitPressedCopyWith<PinEntryDigitPressed> get copyWith => _$PinEntryDigitPressedCopyWithImpl<PinEntryDigitPressed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PinEntryDigitPressed&&(identical(other.digit, digit) || other.digit == digit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,digit);
}

@override
String toString() {
    return 'PinEntryEvent.digitPressed(digit: $digit)';
}


}

/// @nodoc
abstract mixin class $PinEntryDigitPressedCopyWith<$Res> implements $PinEntryEventCopyWith<$Res> {
  factory $PinEntryDigitPressedCopyWith(PinEntryDigitPressed value, $Res Function(PinEntryDigitPressed) _then) = _$PinEntryDigitPressedCopyWithImpl;
@useResult
$Res call({
 String digit
});




}
/// @nodoc
class _$PinEntryDigitPressedCopyWithImpl<$Res>
    implements $PinEntryDigitPressedCopyWith<$Res> {
  _$PinEntryDigitPressedCopyWithImpl(this._self, this._then);

  final PinEntryDigitPressed _self;
  final $Res Function(PinEntryDigitPressed) _then;

/// Create a copy of PinEntryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? digit = null,}) {
  return _then(PinEntryDigitPressed(
null == digit ? _self.digit : digit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PinEntryDeletePressed implements PinEntryEvent {
  const PinEntryDeletePressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PinEntryDeletePressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PinEntryEvent.deletePressed()';
}


}




/// @nodoc
mixin _$PinEntryState {

 PinEntryMode get mode; PinEntryStep get step; String get digits;/// The PIN typed at [PinEntryStep.enter], waiting for confirmation.
 String? get first; PinEntryError? get error;/// The accepted PIN; the screen pops with it.
 String? get result;
/// Create a copy of PinEntryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PinEntryStateCopyWith<PinEntryState> get copyWith => _$PinEntryStateCopyWithImpl<PinEntryState>(this as PinEntryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PinEntryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PinEntryState&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.digits, _this.digits) || other.digits == _this.digits)&&(identical(other.first, _this.first) || other.first == _this.first)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.result, _this.result) || other.result == _this.result));
}


@override
int get hashCode {
  final _this = this as PinEntryState;
  return Object.hash(runtimeType,_this.mode,_this.step,_this.digits,_this.first,_this.error,_this.result);
}

@override
String toString() {
  final _this = this as PinEntryState;
  return 'PinEntryState(mode: ${_this.mode}, step: ${_this.step}, digits: ${_this.digits}, first: ${_this.first}, error: ${_this.error}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $PinEntryStateCopyWith<$Res>  {
  factory $PinEntryStateCopyWith(PinEntryState value, $Res Function(PinEntryState) _then) = _$PinEntryStateCopyWithImpl;
@useResult
$Res call({
 PinEntryMode mode, PinEntryStep step, String digits, String? first, PinEntryError? error, String? result
});




}
/// @nodoc
class _$PinEntryStateCopyWithImpl<$Res>
    implements $PinEntryStateCopyWith<$Res> {
  _$PinEntryStateCopyWithImpl(this._self, this._then);

  final PinEntryState _self;
  final $Res Function(PinEntryState) _then;

/// Create a copy of PinEntryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? step = null,Object? digits = null,Object? first = freezed,Object? error = freezed,Object? result = freezed,}) {
  return _then(PinEntryState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PinEntryMode,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as PinEntryStep,digits: null == digits ? _self.digits : digits // ignore: cast_nullable_to_non_nullable
as String,first: freezed == first ? _self.first : first // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as PinEntryError?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PinEntryState].
extension PinEntryStatePatterns on PinEntryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PinEntryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PinEntryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PinEntryState value)  $default,){
final _that = this;
switch (_that) {
case _PinEntryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PinEntryState value)?  $default,){
final _that = this;
switch (_that) {
case _PinEntryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PinEntryMode mode,  PinEntryStep step,  String digits,  String? first,  PinEntryError? error,  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PinEntryState() when $default != null:
return $default(_that.mode,_that.step,_that.digits,_that.first,_that.error,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PinEntryMode mode,  PinEntryStep step,  String digits,  String? first,  PinEntryError? error,  String? result)  $default,) {final _that = this;
switch (_that) {
case _PinEntryState():
return $default(_that.mode,_that.step,_that.digits,_that.first,_that.error,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PinEntryMode mode,  PinEntryStep step,  String digits,  String? first,  PinEntryError? error,  String? result)?  $default,) {final _that = this;
switch (_that) {
case _PinEntryState() when $default != null:
return $default(_that.mode,_that.step,_that.digits,_that.first,_that.error,_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _PinEntryState implements PinEntryState {
  const _PinEntryState({required this.mode, required this.step, this.digits = '', this.first, this.error, this.result});
  

@override final  PinEntryMode mode;
@override final  PinEntryStep step;
@override@JsonKey() final  String digits;
/// The PIN typed at [PinEntryStep.enter], waiting for confirmation.
@override final  String? first;
@override final  PinEntryError? error;
/// The accepted PIN; the screen pops with it.
@override final  String? result;

/// Create a copy of PinEntryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PinEntryStateCopyWith<_PinEntryState> get copyWith => __$PinEntryStateCopyWithImpl<_PinEntryState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PinEntryState&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.step, step) || other.step == step)&&(identical(other.digits, digits) || other.digits == digits)&&(identical(other.first, first) || other.first == first)&&(identical(other.error, error) || other.error == error)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,step,digits,first,error,result);
}

@override
String toString() {
    return 'PinEntryState(mode: $mode, step: $step, digits: $digits, first: $first, error: $error, result: $result)';
}


}

/// @nodoc
abstract mixin class _$PinEntryStateCopyWith<$Res> implements $PinEntryStateCopyWith<$Res> {
  factory _$PinEntryStateCopyWith(_PinEntryState value, $Res Function(_PinEntryState) _then) = __$PinEntryStateCopyWithImpl;
@override @useResult
$Res call({
 PinEntryMode mode, PinEntryStep step, String digits, String? first, PinEntryError? error, String? result
});




}
/// @nodoc
class __$PinEntryStateCopyWithImpl<$Res>
    implements _$PinEntryStateCopyWith<$Res> {
  __$PinEntryStateCopyWithImpl(this._self, this._then);

  final _PinEntryState _self;
  final $Res Function(_PinEntryState) _then;

/// Create a copy of PinEntryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? step = null,Object? digits = null,Object? first = freezed,Object? error = freezed,Object? result = freezed,}) {
  return _then(_PinEntryState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PinEntryMode,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as PinEntryStep,digits: null == digits ? _self.digits : digits // ignore: cast_nullable_to_non_nullable
as String,first: freezed == first ? _self.first : first // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as PinEntryError?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
