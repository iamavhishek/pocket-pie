// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExportEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExportEvent()';
}


}

/// @nodoc
class $ExportEventCopyWith<$Res>  {
$ExportEventCopyWith(ExportEvent _, $Res Function(ExportEvent) __);
}


/// Adds pattern-matching-related methods to [ExportEvent].
extension ExportEventPatterns on ExportEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExportStarted value)?  started,TResult Function( ExportPresetChanged value)?  presetChanged,TResult Function( ExportCustomRangeChanged value)?  customRangeChanged,TResult Function( ExportSourcesChanged value)?  sourcesChanged,TResult Function( ExportRequested value)?  exportRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExportStarted() when started != null:
return started(_that);case ExportPresetChanged() when presetChanged != null:
return presetChanged(_that);case ExportCustomRangeChanged() when customRangeChanged != null:
return customRangeChanged(_that);case ExportSourcesChanged() when sourcesChanged != null:
return sourcesChanged(_that);case ExportRequested() when exportRequested != null:
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExportStarted value)  started,required TResult Function( ExportPresetChanged value)  presetChanged,required TResult Function( ExportCustomRangeChanged value)  customRangeChanged,required TResult Function( ExportSourcesChanged value)  sourcesChanged,required TResult Function( ExportRequested value)  exportRequested,}){
final _that = this;
switch (_that) {
case ExportStarted():
return started(_that);case ExportPresetChanged():
return presetChanged(_that);case ExportCustomRangeChanged():
return customRangeChanged(_that);case ExportSourcesChanged():
return sourcesChanged(_that);case ExportRequested():
return exportRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExportStarted value)?  started,TResult? Function( ExportPresetChanged value)?  presetChanged,TResult? Function( ExportCustomRangeChanged value)?  customRangeChanged,TResult? Function( ExportSourcesChanged value)?  sourcesChanged,TResult? Function( ExportRequested value)?  exportRequested,}){
final _that = this;
switch (_that) {
case ExportStarted() when started != null:
return started(_that);case ExportPresetChanged() when presetChanged != null:
return presetChanged(_that);case ExportCustomRangeChanged() when customRangeChanged != null:
return customRangeChanged(_that);case ExportSourcesChanged() when sourcesChanged != null:
return sourcesChanged(_that);case ExportRequested() when exportRequested != null:
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( DatePreset preset)?  presetChanged,TResult Function( DateTime from,  DateTime to)?  customRangeChanged,TResult Function( Set<int> sourceIds)?  sourcesChanged,TResult Function()?  exportRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExportStarted() when started != null:
return started();case ExportPresetChanged() when presetChanged != null:
return presetChanged(_that.preset);case ExportCustomRangeChanged() when customRangeChanged != null:
return customRangeChanged(_that.from,_that.to);case ExportSourcesChanged() when sourcesChanged != null:
return sourcesChanged(_that.sourceIds);case ExportRequested() when exportRequested != null:
return exportRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( DatePreset preset)  presetChanged,required TResult Function( DateTime from,  DateTime to)  customRangeChanged,required TResult Function( Set<int> sourceIds)  sourcesChanged,required TResult Function()  exportRequested,}) {final _that = this;
switch (_that) {
case ExportStarted():
return started();case ExportPresetChanged():
return presetChanged(_that.preset);case ExportCustomRangeChanged():
return customRangeChanged(_that.from,_that.to);case ExportSourcesChanged():
return sourcesChanged(_that.sourceIds);case ExportRequested():
return exportRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( DatePreset preset)?  presetChanged,TResult? Function( DateTime from,  DateTime to)?  customRangeChanged,TResult? Function( Set<int> sourceIds)?  sourcesChanged,TResult? Function()?  exportRequested,}) {final _that = this;
switch (_that) {
case ExportStarted() when started != null:
return started();case ExportPresetChanged() when presetChanged != null:
return presetChanged(_that.preset);case ExportCustomRangeChanged() when customRangeChanged != null:
return customRangeChanged(_that.from,_that.to);case ExportSourcesChanged() when sourcesChanged != null:
return sourcesChanged(_that.sourceIds);case ExportRequested() when exportRequested != null:
return exportRequested();case _:
  return null;

}
}

}

/// @nodoc


class ExportStarted implements ExportEvent {
  const ExportStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExportEvent.started()';
}


}




/// @nodoc


class ExportPresetChanged implements ExportEvent {
  const ExportPresetChanged(this.preset);
  

 final  DatePreset preset;

/// Create a copy of ExportEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportPresetChangedCopyWith<ExportPresetChanged> get copyWith => _$ExportPresetChangedCopyWithImpl<ExportPresetChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportPresetChanged&&(identical(other.preset, preset) || other.preset == preset));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preset);
}

@override
String toString() {
    return 'ExportEvent.presetChanged(preset: $preset)';
}


}

/// @nodoc
abstract mixin class $ExportPresetChangedCopyWith<$Res> implements $ExportEventCopyWith<$Res> {
  factory $ExportPresetChangedCopyWith(ExportPresetChanged value, $Res Function(ExportPresetChanged) _then) = _$ExportPresetChangedCopyWithImpl;
@useResult
$Res call({
 DatePreset preset
});




}
/// @nodoc
class _$ExportPresetChangedCopyWithImpl<$Res>
    implements $ExportPresetChangedCopyWith<$Res> {
  _$ExportPresetChangedCopyWithImpl(this._self, this._then);

  final ExportPresetChanged _self;
  final $Res Function(ExportPresetChanged) _then;

/// Create a copy of ExportEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? preset = null,}) {
  return _then(ExportPresetChanged(
null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as DatePreset,
  ));
}


}

/// @nodoc


class ExportCustomRangeChanged implements ExportEvent {
  const ExportCustomRangeChanged({required this.from, required this.to});
  

 final  DateTime from;
 final  DateTime to;

/// Create a copy of ExportEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportCustomRangeChangedCopyWith<ExportCustomRangeChanged> get copyWith => _$ExportCustomRangeChangedCopyWithImpl<ExportCustomRangeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportCustomRangeChanged&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from,to);
}

@override
String toString() {
    return 'ExportEvent.customRangeChanged(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $ExportCustomRangeChangedCopyWith<$Res> implements $ExportEventCopyWith<$Res> {
  factory $ExportCustomRangeChangedCopyWith(ExportCustomRangeChanged value, $Res Function(ExportCustomRangeChanged) _then) = _$ExportCustomRangeChangedCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime to
});




}
/// @nodoc
class _$ExportCustomRangeChangedCopyWithImpl<$Res>
    implements $ExportCustomRangeChangedCopyWith<$Res> {
  _$ExportCustomRangeChangedCopyWithImpl(this._self, this._then);

  final ExportCustomRangeChanged _self;
  final $Res Function(ExportCustomRangeChanged) _then;

/// Create a copy of ExportEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,}) {
  return _then(ExportCustomRangeChanged(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class ExportSourcesChanged implements ExportEvent {
  const ExportSourcesChanged( Set<int> sourceIds): _sourceIds = sourceIds;
  

 final  Set<int> _sourceIds;
 Set<int> get sourceIds {
  if (_sourceIds is EqualUnmodifiableSetView) return _sourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_sourceIds);
}


/// Create a copy of ExportEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportSourcesChangedCopyWith<ExportSourcesChanged> get copyWith => _$ExportSourcesChangedCopyWithImpl<ExportSourcesChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportSourcesChanged&&const DeepCollectionEquality().equals(other.sourceIds, _sourceIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sourceIds));
}

@override
String toString() {
    return 'ExportEvent.sourcesChanged(sourceIds: $sourceIds)';
}


}

/// @nodoc
abstract mixin class $ExportSourcesChangedCopyWith<$Res> implements $ExportEventCopyWith<$Res> {
  factory $ExportSourcesChangedCopyWith(ExportSourcesChanged value, $Res Function(ExportSourcesChanged) _then) = _$ExportSourcesChangedCopyWithImpl;
@useResult
$Res call({
 Set<int> sourceIds
});




}
/// @nodoc
class _$ExportSourcesChangedCopyWithImpl<$Res>
    implements $ExportSourcesChangedCopyWith<$Res> {
  _$ExportSourcesChangedCopyWithImpl(this._self, this._then);

  final ExportSourcesChanged _self;
  final $Res Function(ExportSourcesChanged) _then;

/// Create a copy of ExportEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sourceIds = null,}) {
  return _then(ExportSourcesChanged(
null == sourceIds ? _self._sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

/// @nodoc


class ExportRequested implements ExportEvent {
  const ExportRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExportEvent.exportRequested()';
}


}




/// @nodoc
mixin _$ExportState {

 ExportStatus get status; DatePreset get preset; DateTime? get customFrom; DateTime? get customTo;/// Empty means all sources.
 Set<int> get sourceIds; int get count;
/// Create a copy of ExportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportStateCopyWith<ExportState> get copyWith => _$ExportStateCopyWithImpl<ExportState>(this as ExportState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExportState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.preset, _this.preset) || other.preset == _this.preset)&&(identical(other.customFrom, _this.customFrom) || other.customFrom == _this.customFrom)&&(identical(other.customTo, _this.customTo) || other.customTo == _this.customTo)&&const DeepCollectionEquality().equals(other.sourceIds, _this.sourceIds)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as ExportState;
  return Object.hash(runtimeType,_this.status,_this.preset,_this.customFrom,_this.customTo,const DeepCollectionEquality().hash(_this.sourceIds),_this.count);
}

@override
String toString() {
  final _this = this as ExportState;
  return 'ExportState(status: ${_this.status}, preset: ${_this.preset}, customFrom: ${_this.customFrom}, customTo: ${_this.customTo}, sourceIds: ${_this.sourceIds}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $ExportStateCopyWith<$Res>  {
  factory $ExportStateCopyWith(ExportState value, $Res Function(ExportState) _then) = _$ExportStateCopyWithImpl;
@useResult
$Res call({
 ExportStatus status, DatePreset preset, DateTime? customFrom, DateTime? customTo, Set<int> sourceIds, int count
});




}
/// @nodoc
class _$ExportStateCopyWithImpl<$Res>
    implements $ExportStateCopyWith<$Res> {
  _$ExportStateCopyWithImpl(this._self, this._then);

  final ExportState _self;
  final $Res Function(ExportState) _then;

/// Create a copy of ExportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? preset = null,Object? customFrom = freezed,Object? customTo = freezed,Object? sourceIds = null,Object? count = null,}) {
  return _then(ExportState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExportStatus,preset: null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as DatePreset,customFrom: freezed == customFrom ? _self.customFrom : customFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,customTo: freezed == customTo ? _self.customTo : customTo // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceIds: null == sourceIds ? _self.sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as Set<int>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExportState].
extension ExportStatePatterns on ExportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExportState value)  $default,){
final _that = this;
switch (_that) {
case _ExportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExportState value)?  $default,){
final _that = this;
switch (_that) {
case _ExportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExportStatus status,  DatePreset preset,  DateTime? customFrom,  DateTime? customTo,  Set<int> sourceIds,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExportState() when $default != null:
return $default(_that.status,_that.preset,_that.customFrom,_that.customTo,_that.sourceIds,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExportStatus status,  DatePreset preset,  DateTime? customFrom,  DateTime? customTo,  Set<int> sourceIds,  int count)  $default,) {final _that = this;
switch (_that) {
case _ExportState():
return $default(_that.status,_that.preset,_that.customFrom,_that.customTo,_that.sourceIds,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExportStatus status,  DatePreset preset,  DateTime? customFrom,  DateTime? customTo,  Set<int> sourceIds,  int count)?  $default,) {final _that = this;
switch (_that) {
case _ExportState() when $default != null:
return $default(_that.status,_that.preset,_that.customFrom,_that.customTo,_that.sourceIds,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _ExportState implements ExportState {
  const _ExportState({this.status = ExportStatus.loading, this.preset = DatePreset.thisMonth, this.customFrom, this.customTo,  Set<int> sourceIds = const <int>{}, this.count = 0}): _sourceIds = sourceIds;
  

@override@JsonKey() final  ExportStatus status;
@override@JsonKey() final  DatePreset preset;
@override final  DateTime? customFrom;
@override final  DateTime? customTo;
/// Empty means all sources.
 final  Set<int> _sourceIds;
/// Empty means all sources.
@override@JsonKey() Set<int> get sourceIds {
  if (_sourceIds is EqualUnmodifiableSetView) return _sourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_sourceIds);
}

@override@JsonKey() final  int count;

/// Create a copy of ExportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportStateCopyWith<_ExportState> get copyWith => __$ExportStateCopyWithImpl<_ExportState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportState&&(identical(other.status, status) || other.status == status)&&(identical(other.preset, preset) || other.preset == preset)&&(identical(other.customFrom, customFrom) || other.customFrom == customFrom)&&(identical(other.customTo, customTo) || other.customTo == customTo)&&const DeepCollectionEquality().equals(other.sourceIds, _sourceIds)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,preset,customFrom,customTo,const DeepCollectionEquality().hash(_sourceIds),count);
}

@override
String toString() {
    return 'ExportState(status: $status, preset: $preset, customFrom: $customFrom, customTo: $customTo, sourceIds: $sourceIds, count: $count)';
}


}

/// @nodoc
abstract mixin class _$ExportStateCopyWith<$Res> implements $ExportStateCopyWith<$Res> {
  factory _$ExportStateCopyWith(_ExportState value, $Res Function(_ExportState) _then) = __$ExportStateCopyWithImpl;
@override @useResult
$Res call({
 ExportStatus status, DatePreset preset, DateTime? customFrom, DateTime? customTo, Set<int> sourceIds, int count
});




}
/// @nodoc
class __$ExportStateCopyWithImpl<$Res>
    implements _$ExportStateCopyWith<$Res> {
  __$ExportStateCopyWithImpl(this._self, this._then);

  final _ExportState _self;
  final $Res Function(_ExportState) _then;

/// Create a copy of ExportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? preset = null,Object? customFrom = freezed,Object? customTo = freezed,Object? sourceIds = null,Object? count = null,}) {
  return _then(_ExportState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExportStatus,preset: null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as DatePreset,customFrom: freezed == customFrom ? _self.customFrom : customFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,customTo: freezed == customTo ? _self.customTo : customTo // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceIds: null == sourceIds ? _self._sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as Set<int>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
