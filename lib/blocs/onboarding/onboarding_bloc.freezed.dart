// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OnboardingEvent()';
}


}

/// @nodoc
class $OnboardingEventCopyWith<$Res>  {
$OnboardingEventCopyWith(OnboardingEvent _, $Res Function(OnboardingEvent) __);
}


/// Adds pattern-matching-related methods to [OnboardingEvent].
extension OnboardingEventPatterns on OnboardingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OnboardingNextPressed value)?  nextPressed,TResult Function( OnboardingBackPressed value)?  backPressed,TResult Function( OnboardingCurrencyPicked value)?  currencyPicked,TResult Function( OnboardingSourceChanged value)?  sourceChanged,TResult Function( OnboardingCategoryToggled value)?  categoryToggled,TResult Function( OnboardingReminderChanged value)?  reminderChanged,TResult Function( OnboardingFinished value)?  finished,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OnboardingNextPressed() when nextPressed != null:
return nextPressed(_that);case OnboardingBackPressed() when backPressed != null:
return backPressed(_that);case OnboardingCurrencyPicked() when currencyPicked != null:
return currencyPicked(_that);case OnboardingSourceChanged() when sourceChanged != null:
return sourceChanged(_that);case OnboardingCategoryToggled() when categoryToggled != null:
return categoryToggled(_that);case OnboardingReminderChanged() when reminderChanged != null:
return reminderChanged(_that);case OnboardingFinished() when finished != null:
return finished(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OnboardingNextPressed value)  nextPressed,required TResult Function( OnboardingBackPressed value)  backPressed,required TResult Function( OnboardingCurrencyPicked value)  currencyPicked,required TResult Function( OnboardingSourceChanged value)  sourceChanged,required TResult Function( OnboardingCategoryToggled value)  categoryToggled,required TResult Function( OnboardingReminderChanged value)  reminderChanged,required TResult Function( OnboardingFinished value)  finished,}){
final _that = this;
switch (_that) {
case OnboardingNextPressed():
return nextPressed(_that);case OnboardingBackPressed():
return backPressed(_that);case OnboardingCurrencyPicked():
return currencyPicked(_that);case OnboardingSourceChanged():
return sourceChanged(_that);case OnboardingCategoryToggled():
return categoryToggled(_that);case OnboardingReminderChanged():
return reminderChanged(_that);case OnboardingFinished():
return finished(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OnboardingNextPressed value)?  nextPressed,TResult? Function( OnboardingBackPressed value)?  backPressed,TResult? Function( OnboardingCurrencyPicked value)?  currencyPicked,TResult? Function( OnboardingSourceChanged value)?  sourceChanged,TResult? Function( OnboardingCategoryToggled value)?  categoryToggled,TResult? Function( OnboardingReminderChanged value)?  reminderChanged,TResult? Function( OnboardingFinished value)?  finished,}){
final _that = this;
switch (_that) {
case OnboardingNextPressed() when nextPressed != null:
return nextPressed(_that);case OnboardingBackPressed() when backPressed != null:
return backPressed(_that);case OnboardingCurrencyPicked() when currencyPicked != null:
return currencyPicked(_that);case OnboardingSourceChanged() when sourceChanged != null:
return sourceChanged(_that);case OnboardingCategoryToggled() when categoryToggled != null:
return categoryToggled(_that);case OnboardingReminderChanged() when reminderChanged != null:
return reminderChanged(_that);case OnboardingFinished() when finished != null:
return finished(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  nextPressed,TResult Function()?  backPressed,TResult Function( String code,  String symbol)?  currencyPicked,TResult Function( String? name,  SourceType? type,  int? openingBalance)?  sourceChanged,TResult Function( StarterCategory category)?  categoryToggled,TResult Function( bool enabled,  int? minutes)?  reminderChanged,TResult Function()?  finished,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OnboardingNextPressed() when nextPressed != null:
return nextPressed();case OnboardingBackPressed() when backPressed != null:
return backPressed();case OnboardingCurrencyPicked() when currencyPicked != null:
return currencyPicked(_that.code,_that.symbol);case OnboardingSourceChanged() when sourceChanged != null:
return sourceChanged(_that.name,_that.type,_that.openingBalance);case OnboardingCategoryToggled() when categoryToggled != null:
return categoryToggled(_that.category);case OnboardingReminderChanged() when reminderChanged != null:
return reminderChanged(_that.enabled,_that.minutes);case OnboardingFinished() when finished != null:
return finished();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  nextPressed,required TResult Function()  backPressed,required TResult Function( String code,  String symbol)  currencyPicked,required TResult Function( String? name,  SourceType? type,  int? openingBalance)  sourceChanged,required TResult Function( StarterCategory category)  categoryToggled,required TResult Function( bool enabled,  int? minutes)  reminderChanged,required TResult Function()  finished,}) {final _that = this;
switch (_that) {
case OnboardingNextPressed():
return nextPressed();case OnboardingBackPressed():
return backPressed();case OnboardingCurrencyPicked():
return currencyPicked(_that.code,_that.symbol);case OnboardingSourceChanged():
return sourceChanged(_that.name,_that.type,_that.openingBalance);case OnboardingCategoryToggled():
return categoryToggled(_that.category);case OnboardingReminderChanged():
return reminderChanged(_that.enabled,_that.minutes);case OnboardingFinished():
return finished();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  nextPressed,TResult? Function()?  backPressed,TResult? Function( String code,  String symbol)?  currencyPicked,TResult? Function( String? name,  SourceType? type,  int? openingBalance)?  sourceChanged,TResult? Function( StarterCategory category)?  categoryToggled,TResult? Function( bool enabled,  int? minutes)?  reminderChanged,TResult? Function()?  finished,}) {final _that = this;
switch (_that) {
case OnboardingNextPressed() when nextPressed != null:
return nextPressed();case OnboardingBackPressed() when backPressed != null:
return backPressed();case OnboardingCurrencyPicked() when currencyPicked != null:
return currencyPicked(_that.code,_that.symbol);case OnboardingSourceChanged() when sourceChanged != null:
return sourceChanged(_that.name,_that.type,_that.openingBalance);case OnboardingCategoryToggled() when categoryToggled != null:
return categoryToggled(_that.category);case OnboardingReminderChanged() when reminderChanged != null:
return reminderChanged(_that.enabled,_that.minutes);case OnboardingFinished() when finished != null:
return finished();case _:
  return null;

}
}

}

/// @nodoc


class OnboardingNextPressed implements OnboardingEvent {
  const OnboardingNextPressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingNextPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OnboardingEvent.nextPressed()';
}


}




/// @nodoc


class OnboardingBackPressed implements OnboardingEvent {
  const OnboardingBackPressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingBackPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OnboardingEvent.backPressed()';
}


}




/// @nodoc


class OnboardingCurrencyPicked implements OnboardingEvent {
  const OnboardingCurrencyPicked({required this.code, required this.symbol});
  

 final  String code;
 final  String symbol;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingCurrencyPickedCopyWith<OnboardingCurrencyPicked> get copyWith => _$OnboardingCurrencyPickedCopyWithImpl<OnboardingCurrencyPicked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingCurrencyPicked&&(identical(other.code, code) || other.code == code)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,symbol);
}

@override
String toString() {
    return 'OnboardingEvent.currencyPicked(code: $code, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class $OnboardingCurrencyPickedCopyWith<$Res> implements $OnboardingEventCopyWith<$Res> {
  factory $OnboardingCurrencyPickedCopyWith(OnboardingCurrencyPicked value, $Res Function(OnboardingCurrencyPicked) _then) = _$OnboardingCurrencyPickedCopyWithImpl;
@useResult
$Res call({
 String code, String symbol
});




}
/// @nodoc
class _$OnboardingCurrencyPickedCopyWithImpl<$Res>
    implements $OnboardingCurrencyPickedCopyWith<$Res> {
  _$OnboardingCurrencyPickedCopyWithImpl(this._self, this._then);

  final OnboardingCurrencyPicked _self;
  final $Res Function(OnboardingCurrencyPicked) _then;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? symbol = null,}) {
  return _then(OnboardingCurrencyPicked(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OnboardingSourceChanged implements OnboardingEvent {
  const OnboardingSourceChanged({this.name, this.type, this.openingBalance});
  

 final  String? name;
 final  SourceType? type;
 final  int? openingBalance;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingSourceChangedCopyWith<OnboardingSourceChanged> get copyWith => _$OnboardingSourceChangedCopyWithImpl<OnboardingSourceChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingSourceChanged&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,type,openingBalance);
}

@override
String toString() {
    return 'OnboardingEvent.sourceChanged(name: $name, type: $type, openingBalance: $openingBalance)';
}


}

/// @nodoc
abstract mixin class $OnboardingSourceChangedCopyWith<$Res> implements $OnboardingEventCopyWith<$Res> {
  factory $OnboardingSourceChangedCopyWith(OnboardingSourceChanged value, $Res Function(OnboardingSourceChanged) _then) = _$OnboardingSourceChangedCopyWithImpl;
@useResult
$Res call({
 String? name, SourceType? type, int? openingBalance
});




}
/// @nodoc
class _$OnboardingSourceChangedCopyWithImpl<$Res>
    implements $OnboardingSourceChangedCopyWith<$Res> {
  _$OnboardingSourceChangedCopyWithImpl(this._self, this._then);

  final OnboardingSourceChanged _self;
  final $Res Function(OnboardingSourceChanged) _then;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? type = freezed,Object? openingBalance = freezed,}) {
  return _then(OnboardingSourceChanged(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SourceType?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class OnboardingCategoryToggled implements OnboardingEvent {
  const OnboardingCategoryToggled(this.category);
  

 final  StarterCategory category;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingCategoryToggledCopyWith<OnboardingCategoryToggled> get copyWith => _$OnboardingCategoryToggledCopyWithImpl<OnboardingCategoryToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingCategoryToggled&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category);
}

@override
String toString() {
    return 'OnboardingEvent.categoryToggled(category: $category)';
}


}

/// @nodoc
abstract mixin class $OnboardingCategoryToggledCopyWith<$Res> implements $OnboardingEventCopyWith<$Res> {
  factory $OnboardingCategoryToggledCopyWith(OnboardingCategoryToggled value, $Res Function(OnboardingCategoryToggled) _then) = _$OnboardingCategoryToggledCopyWithImpl;
@useResult
$Res call({
 StarterCategory category
});


$StarterCategoryCopyWith<$Res> get category;

}
/// @nodoc
class _$OnboardingCategoryToggledCopyWithImpl<$Res>
    implements $OnboardingCategoryToggledCopyWith<$Res> {
  _$OnboardingCategoryToggledCopyWithImpl(this._self, this._then);

  final OnboardingCategoryToggled _self;
  final $Res Function(OnboardingCategoryToggled) _then;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(OnboardingCategoryToggled(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as StarterCategory,
  ));
}

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StarterCategoryCopyWith<$Res> get category {
  
  return $StarterCategoryCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

/// @nodoc


class OnboardingReminderChanged implements OnboardingEvent {
  const OnboardingReminderChanged({required this.enabled, this.minutes});
  

 final  bool enabled;
 final  int? minutes;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingReminderChangedCopyWith<OnboardingReminderChanged> get copyWith => _$OnboardingReminderChangedCopyWithImpl<OnboardingReminderChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingReminderChanged&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled,minutes);
}

@override
String toString() {
    return 'OnboardingEvent.reminderChanged(enabled: $enabled, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $OnboardingReminderChangedCopyWith<$Res> implements $OnboardingEventCopyWith<$Res> {
  factory $OnboardingReminderChangedCopyWith(OnboardingReminderChanged value, $Res Function(OnboardingReminderChanged) _then) = _$OnboardingReminderChangedCopyWithImpl;
@useResult
$Res call({
 bool enabled, int? minutes
});




}
/// @nodoc
class _$OnboardingReminderChangedCopyWithImpl<$Res>
    implements $OnboardingReminderChangedCopyWith<$Res> {
  _$OnboardingReminderChangedCopyWithImpl(this._self, this._then);

  final OnboardingReminderChanged _self;
  final $Res Function(OnboardingReminderChanged) _then;

/// Create a copy of OnboardingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? minutes = freezed,}) {
  return _then(OnboardingReminderChanged(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class OnboardingFinished implements OnboardingEvent {
  const OnboardingFinished();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingFinished);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OnboardingEvent.finished()';
}


}




/// @nodoc
mixin _$OnboardingState {

 OnboardingStep get step; String get currencyCode; String get currencySymbol; String get sourceName; SourceType get sourceType;/// Minor units.
 int get openingBalance;/// True after Next with an empty source name.
 bool get sourceNameMissing; Set<StarterCategory> get categories; bool get reminderEnabled;/// Minutes after midnight; 1200 = 8:00 PM.
 int get reminderMinutes; OnboardingStatus get status;/// Null for an unexpected error.
 DbException? get error;
/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingStateCopyWith<OnboardingState> get copyWith => _$OnboardingStateCopyWithImpl<OnboardingState>(this as OnboardingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingState&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.openingBalance, _this.openingBalance) || other.openingBalance == _this.openingBalance)&&(identical(other.sourceNameMissing, _this.sourceNameMissing) || other.sourceNameMissing == _this.sourceNameMissing)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.reminderEnabled, _this.reminderEnabled) || other.reminderEnabled == _this.reminderEnabled)&&(identical(other.reminderMinutes, _this.reminderMinutes) || other.reminderMinutes == _this.reminderMinutes)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as OnboardingState;
  return Object.hash(runtimeType,_this.step,_this.currencyCode,_this.currencySymbol,_this.sourceName,_this.sourceType,_this.openingBalance,_this.sourceNameMissing,const DeepCollectionEquality().hash(_this.categories),_this.reminderEnabled,_this.reminderMinutes,_this.status,_this.error);
}

@override
String toString() {
  final _this = this as OnboardingState;
  return 'OnboardingState(step: ${_this.step}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, sourceName: ${_this.sourceName}, sourceType: ${_this.sourceType}, openingBalance: ${_this.openingBalance}, sourceNameMissing: ${_this.sourceNameMissing}, categories: ${_this.categories}, reminderEnabled: ${_this.reminderEnabled}, reminderMinutes: ${_this.reminderMinutes}, status: ${_this.status}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OnboardingStateCopyWith<$Res>  {
  factory $OnboardingStateCopyWith(OnboardingState value, $Res Function(OnboardingState) _then) = _$OnboardingStateCopyWithImpl;
@useResult
$Res call({
 OnboardingStep step, String currencyCode, String currencySymbol, String sourceName, SourceType sourceType, int openingBalance, bool sourceNameMissing, Set<StarterCategory> categories, bool reminderEnabled, int reminderMinutes, OnboardingStatus status, DbException? error
});




}
/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._self, this._then);

  final OnboardingState _self;
  final $Res Function(OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? currencyCode = null,Object? currencySymbol = null,Object? sourceName = null,Object? sourceType = null,Object? openingBalance = null,Object? sourceNameMissing = null,Object? categories = null,Object? reminderEnabled = null,Object? reminderMinutes = null,Object? status = null,Object? error = freezed,}) {
  return _then(OnboardingState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OnboardingStep,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SourceType,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int,sourceNameMissing: null == sourceNameMissing ? _self.sourceNameMissing : sourceNameMissing // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as Set<StarterCategory>,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderMinutes: null == reminderMinutes ? _self.reminderMinutes : reminderMinutes // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnboardingStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingState].
extension OnboardingStatePatterns on OnboardingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OnboardingStep step,  String currencyCode,  String currencySymbol,  String sourceName,  SourceType sourceType,  int openingBalance,  bool sourceNameMissing,  Set<StarterCategory> categories,  bool reminderEnabled,  int reminderMinutes,  OnboardingStatus status,  DbException? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.step,_that.currencyCode,_that.currencySymbol,_that.sourceName,_that.sourceType,_that.openingBalance,_that.sourceNameMissing,_that.categories,_that.reminderEnabled,_that.reminderMinutes,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OnboardingStep step,  String currencyCode,  String currencySymbol,  String sourceName,  SourceType sourceType,  int openingBalance,  bool sourceNameMissing,  Set<StarterCategory> categories,  bool reminderEnabled,  int reminderMinutes,  OnboardingStatus status,  DbException? error)  $default,) {final _that = this;
switch (_that) {
case _OnboardingState():
return $default(_that.step,_that.currencyCode,_that.currencySymbol,_that.sourceName,_that.sourceType,_that.openingBalance,_that.sourceNameMissing,_that.categories,_that.reminderEnabled,_that.reminderMinutes,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OnboardingStep step,  String currencyCode,  String currencySymbol,  String sourceName,  SourceType sourceType,  int openingBalance,  bool sourceNameMissing,  Set<StarterCategory> categories,  bool reminderEnabled,  int reminderMinutes,  OnboardingStatus status,  DbException? error)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.step,_that.currencyCode,_that.currencySymbol,_that.sourceName,_that.sourceType,_that.openingBalance,_that.sourceNameMissing,_that.categories,_that.reminderEnabled,_that.reminderMinutes,_that.status,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingState extends OnboardingState {
  const _OnboardingState({this.step = OnboardingStep.welcome, this.currencyCode = 'USD', this.currencySymbol = r'$', this.sourceName = 'Cash', this.sourceType = SourceType.cash, this.openingBalance = 0, this.sourceNameMissing = false,  Set<StarterCategory> categories = const <StarterCategory>{}, this.reminderEnabled = true, this.reminderMinutes = 1200, this.status = OnboardingStatus.idle, this.error}): _categories = categories,super._();
  

@override@JsonKey() final  OnboardingStep step;
@override@JsonKey() final  String currencyCode;
@override@JsonKey() final  String currencySymbol;
@override@JsonKey() final  String sourceName;
@override@JsonKey() final  SourceType sourceType;
/// Minor units.
@override@JsonKey() final  int openingBalance;
/// True after Next with an empty source name.
@override@JsonKey() final  bool sourceNameMissing;
 final  Set<StarterCategory> _categories;
@override@JsonKey() Set<StarterCategory> get categories {
  if (_categories is EqualUnmodifiableSetView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_categories);
}

@override@JsonKey() final  bool reminderEnabled;
/// Minutes after midnight; 1200 = 8:00 PM.
@override@JsonKey() final  int reminderMinutes;
@override@JsonKey() final  OnboardingStatus status;
/// Null for an unexpected error.
@override final  DbException? error;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingStateCopyWith<_OnboardingState> get copyWith => __$OnboardingStateCopyWithImpl<_OnboardingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingState&&(identical(other.step, step) || other.step == step)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.sourceNameMissing, sourceNameMissing) || other.sourceNameMissing == sourceNameMissing)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&(identical(other.reminderMinutes, reminderMinutes) || other.reminderMinutes == reminderMinutes)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,currencyCode,currencySymbol,sourceName,sourceType,openingBalance,sourceNameMissing,const DeepCollectionEquality().hash(_categories),reminderEnabled,reminderMinutes,status,error);
}

@override
String toString() {
    return 'OnboardingState(step: $step, currencyCode: $currencyCode, currencySymbol: $currencySymbol, sourceName: $sourceName, sourceType: $sourceType, openingBalance: $openingBalance, sourceNameMissing: $sourceNameMissing, categories: $categories, reminderEnabled: $reminderEnabled, reminderMinutes: $reminderMinutes, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OnboardingStateCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory _$OnboardingStateCopyWith(_OnboardingState value, $Res Function(_OnboardingState) _then) = __$OnboardingStateCopyWithImpl;
@override @useResult
$Res call({
 OnboardingStep step, String currencyCode, String currencySymbol, String sourceName, SourceType sourceType, int openingBalance, bool sourceNameMissing, Set<StarterCategory> categories, bool reminderEnabled, int reminderMinutes, OnboardingStatus status, DbException? error
});




}
/// @nodoc
class __$OnboardingStateCopyWithImpl<$Res>
    implements _$OnboardingStateCopyWith<$Res> {
  __$OnboardingStateCopyWithImpl(this._self, this._then);

  final _OnboardingState _self;
  final $Res Function(_OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? currencyCode = null,Object? currencySymbol = null,Object? sourceName = null,Object? sourceType = null,Object? openingBalance = null,Object? sourceNameMissing = null,Object? categories = null,Object? reminderEnabled = null,Object? reminderMinutes = null,Object? status = null,Object? error = freezed,}) {
  return _then(_OnboardingState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OnboardingStep,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SourceType,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int,sourceNameMissing: null == sourceNameMissing ? _self.sourceNameMissing : sourceNameMissing // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Set<StarterCategory>,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderMinutes: null == reminderMinutes ? _self.reminderMinutes : reminderMinutes // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnboardingStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}


}

// dart format on
