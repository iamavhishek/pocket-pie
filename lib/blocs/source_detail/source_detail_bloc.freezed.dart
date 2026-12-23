// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'source_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SourceDetailEvent {

 int get id;
/// Create a copy of SourceDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceDetailEventCopyWith<SourceDetailEvent> get copyWith => _$SourceDetailEventCopyWithImpl<SourceDetailEvent>(this as SourceDetailEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceDetailEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceDetailEvent&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as SourceDetailEvent;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as SourceDetailEvent;
  return 'SourceDetailEvent(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $SourceDetailEventCopyWith<$Res>  {
  factory $SourceDetailEventCopyWith(SourceDetailEvent value, $Res Function(SourceDetailEvent) _then) = _$SourceDetailEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SourceDetailEventCopyWithImpl<$Res>
    implements $SourceDetailEventCopyWith<$Res> {
  _$SourceDetailEventCopyWithImpl(this._self, this._then);

  final SourceDetailEvent _self;
  final $Res Function(SourceDetailEvent) _then;

/// Create a copy of SourceDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(SourceDetailEvent.fetched(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceDetailEvent].
extension SourceDetailEventPatterns on SourceDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SourceDetailFetched value)?  fetched,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SourceDetailFetched() when fetched != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SourceDetailFetched value)  fetched,}){
final _that = this;
switch (_that) {
case SourceDetailFetched():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SourceDetailFetched value)?  fetched,}){
final _that = this;
switch (_that) {
case SourceDetailFetched() when fetched != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  fetched,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SourceDetailFetched() when fetched != null:
return fetched(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  fetched,}) {final _that = this;
switch (_that) {
case SourceDetailFetched():
return fetched(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  fetched,}) {final _that = this;
switch (_that) {
case SourceDetailFetched() when fetched != null:
return fetched(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class SourceDetailFetched implements SourceDetailEvent {
  const SourceDetailFetched(this.id);
  

@override final  int id;

/// Create a copy of SourceDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceDetailFetchedCopyWith<SourceDetailFetched> get copyWith => _$SourceDetailFetchedCopyWithImpl<SourceDetailFetched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceDetailFetched&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'SourceDetailEvent.fetched(id: $id)';
}


}

/// @nodoc
abstract mixin class $SourceDetailFetchedCopyWith<$Res> implements $SourceDetailEventCopyWith<$Res> {
  factory $SourceDetailFetchedCopyWith(SourceDetailFetched value, $Res Function(SourceDetailFetched) _then) = _$SourceDetailFetchedCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SourceDetailFetchedCopyWithImpl<$Res>
    implements $SourceDetailFetchedCopyWith<$Res> {
  _$SourceDetailFetchedCopyWithImpl(this._self, this._then);

  final SourceDetailFetched _self;
  final $Res Function(SourceDetailFetched) _then;

/// Create a copy of SourceDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(SourceDetailFetched(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SourceDetailState {

 SourceDetailStatus get status; SourceWithBalance? get source; List<TransactionDetail> get transactions;/// `NotFoundException` when the source no longer exists.
 Object? get error;
/// Create a copy of SourceDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceDetailStateCopyWith<SourceDetailState> get copyWith => _$SourceDetailStateCopyWithImpl<SourceDetailState>(this as SourceDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceDetailState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions)&&const DeepCollectionEquality().equals(other.error, _this.error));
}


@override
int get hashCode {
  final _this = this as SourceDetailState;
  return Object.hash(runtimeType,_this.status,_this.source,const DeepCollectionEquality().hash(_this.transactions),const DeepCollectionEquality().hash(_this.error));
}

@override
String toString() {
  final _this = this as SourceDetailState;
  return 'SourceDetailState(status: ${_this.status}, source: ${_this.source}, transactions: ${_this.transactions}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $SourceDetailStateCopyWith<$Res>  {
  factory $SourceDetailStateCopyWith(SourceDetailState value, $Res Function(SourceDetailState) _then) = _$SourceDetailStateCopyWithImpl;
@useResult
$Res call({
 SourceDetailStatus status, SourceWithBalance? source, List<TransactionDetail> transactions, Object? error
});


$SourceWithBalanceCopyWith<$Res>? get source;

}
/// @nodoc
class _$SourceDetailStateCopyWithImpl<$Res>
    implements $SourceDetailStateCopyWith<$Res> {
  _$SourceDetailStateCopyWithImpl(this._self, this._then);

  final SourceDetailState _self;
  final $Res Function(SourceDetailState) _then;

/// Create a copy of SourceDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? source = freezed,Object? transactions = null,Object? error = freezed,}) {
  return _then(SourceDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceDetailStatus,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceWithBalance?,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionDetail>,error: freezed == error ? _self.error : error ,
  ));
}
/// Create a copy of SourceDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceWithBalanceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SourceWithBalanceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [SourceDetailState].
extension SourceDetailStatePatterns on SourceDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceDetailState value)  $default,){
final _that = this;
switch (_that) {
case _SourceDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _SourceDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SourceDetailStatus status,  SourceWithBalance? source,  List<TransactionDetail> transactions,  Object? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceDetailState() when $default != null:
return $default(_that.status,_that.source,_that.transactions,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SourceDetailStatus status,  SourceWithBalance? source,  List<TransactionDetail> transactions,  Object? error)  $default,) {final _that = this;
switch (_that) {
case _SourceDetailState():
return $default(_that.status,_that.source,_that.transactions,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SourceDetailStatus status,  SourceWithBalance? source,  List<TransactionDetail> transactions,  Object? error)?  $default,) {final _that = this;
switch (_that) {
case _SourceDetailState() when $default != null:
return $default(_that.status,_that.source,_that.transactions,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _SourceDetailState implements SourceDetailState {
  const _SourceDetailState({this.status = SourceDetailStatus.initial, this.source,  List<TransactionDetail> transactions = const <TransactionDetail>[], this.error}): _transactions = transactions;
  

@override@JsonKey() final  SourceDetailStatus status;
@override final  SourceWithBalance? source;
 final  List<TransactionDetail> _transactions;
@override@JsonKey() List<TransactionDetail> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

/// `NotFoundException` when the source no longer exists.
@override final  Object? error;

/// Create a copy of SourceDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceDetailStateCopyWith<_SourceDetailState> get copyWith => __$SourceDetailStateCopyWithImpl<_SourceDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,source,const DeepCollectionEquality().hash(_transactions),const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'SourceDetailState(status: $status, source: $source, transactions: $transactions, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SourceDetailStateCopyWith<$Res> implements $SourceDetailStateCopyWith<$Res> {
  factory _$SourceDetailStateCopyWith(_SourceDetailState value, $Res Function(_SourceDetailState) _then) = __$SourceDetailStateCopyWithImpl;
@override @useResult
$Res call({
 SourceDetailStatus status, SourceWithBalance? source, List<TransactionDetail> transactions, Object? error
});


@override $SourceWithBalanceCopyWith<$Res>? get source;

}
/// @nodoc
class __$SourceDetailStateCopyWithImpl<$Res>
    implements _$SourceDetailStateCopyWith<$Res> {
  __$SourceDetailStateCopyWithImpl(this._self, this._then);

  final _SourceDetailState _self;
  final $Res Function(_SourceDetailState) _then;

/// Create a copy of SourceDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? source = freezed,Object? transactions = null,Object? error = freezed,}) {
  return _then(_SourceDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceDetailStatus,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceWithBalance?,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionDetail>,error: freezed == error ? _self.error : error ,
  ));
}

/// Create a copy of SourceDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceWithBalanceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SourceWithBalanceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

// dart format on
