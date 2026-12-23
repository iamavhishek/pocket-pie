// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'source_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SourceListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SourceListEvent()';
}


}

/// @nodoc
class $SourceListEventCopyWith<$Res>  {
$SourceListEventCopyWith(SourceListEvent _, $Res Function(SourceListEvent) __);
}


/// Adds pattern-matching-related methods to [SourceListEvent].
extension SourceListEventPatterns on SourceListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SourceListFetched value)?  fetched,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SourceListFetched() when fetched != null:
return fetched(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SourceListFetched value)  fetched,}){
final _that = this;
switch (_that) {
case SourceListFetched():
return fetched(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SourceListFetched value)?  fetched,}){
final _that = this;
switch (_that) {
case SourceListFetched() when fetched != null:
return fetched(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SourceListFetched() when fetched != null:
return fetched();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,}) {final _that = this;
switch (_that) {
case SourceListFetched():
return fetched();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,}) {final _that = this;
switch (_that) {
case SourceListFetched() when fetched != null:
return fetched();case _:
  return null;

}
}

}

/// @nodoc


class SourceListFetched implements SourceListEvent {
  const SourceListFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceListFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SourceListEvent.fetched()';
}


}




/// @nodoc
mixin _$SourceListState {

 SourceListStatus get status; List<SourceWithBalance> get sources; Object? get error;
/// Create a copy of SourceListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceListStateCopyWith<SourceListState> get copyWith => _$SourceListStateCopyWithImpl<SourceListState>(this as SourceListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceListState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.error, _this.error));
}


@override
int get hashCode {
  final _this = this as SourceListState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.error));
}

@override
String toString() {
  final _this = this as SourceListState;
  return 'SourceListState(status: ${_this.status}, sources: ${_this.sources}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $SourceListStateCopyWith<$Res>  {
  factory $SourceListStateCopyWith(SourceListState value, $Res Function(SourceListState) _then) = _$SourceListStateCopyWithImpl;
@useResult
$Res call({
 SourceListStatus status, List<SourceWithBalance> sources, Object? error
});




}
/// @nodoc
class _$SourceListStateCopyWithImpl<$Res>
    implements $SourceListStateCopyWith<$Res> {
  _$SourceListStateCopyWithImpl(this._self, this._then);

  final SourceListState _self;
  final $Res Function(SourceListState) _then;

/// Create a copy of SourceListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? sources = null,Object? error = freezed,}) {
  return _then(SourceListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceListStatus,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceWithBalance>,error: freezed == error ? _self.error : error ,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceListState].
extension SourceListStatePatterns on SourceListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceListState value)  $default,){
final _that = this;
switch (_that) {
case _SourceListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceListState value)?  $default,){
final _that = this;
switch (_that) {
case _SourceListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SourceListStatus status,  List<SourceWithBalance> sources,  Object? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceListState() when $default != null:
return $default(_that.status,_that.sources,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SourceListStatus status,  List<SourceWithBalance> sources,  Object? error)  $default,) {final _that = this;
switch (_that) {
case _SourceListState():
return $default(_that.status,_that.sources,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SourceListStatus status,  List<SourceWithBalance> sources,  Object? error)?  $default,) {final _that = this;
switch (_that) {
case _SourceListState() when $default != null:
return $default(_that.status,_that.sources,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _SourceListState extends SourceListState {
  const _SourceListState({this.status = SourceListStatus.initial,  List<SourceWithBalance> sources = const <SourceWithBalance>[], this.error}): _sources = sources,super._();
  

@override@JsonKey() final  SourceListStatus status;
 final  List<SourceWithBalance> _sources;
@override@JsonKey() List<SourceWithBalance> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

@override final  Object? error;

/// Create a copy of SourceListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceListStateCopyWith<_SourceListState> get copyWith => __$SourceListStateCopyWithImpl<_SourceListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.sources, _sources)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'SourceListState(status: $status, sources: $sources, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SourceListStateCopyWith<$Res> implements $SourceListStateCopyWith<$Res> {
  factory _$SourceListStateCopyWith(_SourceListState value, $Res Function(_SourceListState) _then) = __$SourceListStateCopyWithImpl;
@override @useResult
$Res call({
 SourceListStatus status, List<SourceWithBalance> sources, Object? error
});




}
/// @nodoc
class __$SourceListStateCopyWithImpl<$Res>
    implements _$SourceListStateCopyWith<$Res> {
  __$SourceListStateCopyWithImpl(this._self, this._then);

  final _SourceListState _self;
  final $Res Function(_SourceListState) _then;

/// Create a copy of SourceListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? sources = null,Object? error = freezed,}) {
  return _then(_SourceListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceListStatus,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceWithBalance>,error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
