// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_mutation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionMutationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionMutationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionMutationEvent()';
}


}

/// @nodoc
class $TransactionMutationEventCopyWith<$Res>  {
$TransactionMutationEventCopyWith(TransactionMutationEvent _, $Res Function(TransactionMutationEvent) __);
}


/// Adds pattern-matching-related methods to [TransactionMutationEvent].
extension TransactionMutationEventPatterns on TransactionMutationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionMutationDeleted value)?  deleted,TResult Function( TransactionMutationDeleteUndone value)?  deleteUndone,TResult Function( TransactionMutationResultCleared value)?  resultCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionMutationDeleted() when deleted != null:
return deleted(_that);case TransactionMutationDeleteUndone() when deleteUndone != null:
return deleteUndone(_that);case TransactionMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionMutationDeleted value)  deleted,required TResult Function( TransactionMutationDeleteUndone value)  deleteUndone,required TResult Function( TransactionMutationResultCleared value)  resultCleared,}){
final _that = this;
switch (_that) {
case TransactionMutationDeleted():
return deleted(_that);case TransactionMutationDeleteUndone():
return deleteUndone(_that);case TransactionMutationResultCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionMutationDeleted value)?  deleted,TResult? Function( TransactionMutationDeleteUndone value)?  deleteUndone,TResult? Function( TransactionMutationResultCleared value)?  resultCleared,}){
final _that = this;
switch (_that) {
case TransactionMutationDeleted() when deleted != null:
return deleted(_that);case TransactionMutationDeleteUndone() when deleteUndone != null:
return deleteUndone(_that);case TransactionMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  deleted,TResult Function()?  deleteUndone,TResult Function()?  resultCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionMutationDeleted() when deleted != null:
return deleted(_that.id);case TransactionMutationDeleteUndone() when deleteUndone != null:
return deleteUndone();case TransactionMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  deleted,required TResult Function()  deleteUndone,required TResult Function()  resultCleared,}) {final _that = this;
switch (_that) {
case TransactionMutationDeleted():
return deleted(_that.id);case TransactionMutationDeleteUndone():
return deleteUndone();case TransactionMutationResultCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  deleted,TResult? Function()?  deleteUndone,TResult? Function()?  resultCleared,}) {final _that = this;
switch (_that) {
case TransactionMutationDeleted() when deleted != null:
return deleted(_that.id);case TransactionMutationDeleteUndone() when deleteUndone != null:
return deleteUndone();case TransactionMutationResultCleared() when resultCleared != null:
return resultCleared();case _:
  return null;

}
}

}

/// @nodoc


class TransactionMutationDeleted implements TransactionMutationEvent {
  const TransactionMutationDeleted(this.id);
  

 final  int id;

/// Create a copy of TransactionMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionMutationDeletedCopyWith<TransactionMutationDeleted> get copyWith => _$TransactionMutationDeletedCopyWithImpl<TransactionMutationDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionMutationDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'TransactionMutationEvent.deleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $TransactionMutationDeletedCopyWith<$Res> implements $TransactionMutationEventCopyWith<$Res> {
  factory $TransactionMutationDeletedCopyWith(TransactionMutationDeleted value, $Res Function(TransactionMutationDeleted) _then) = _$TransactionMutationDeletedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$TransactionMutationDeletedCopyWithImpl<$Res>
    implements $TransactionMutationDeletedCopyWith<$Res> {
  _$TransactionMutationDeletedCopyWithImpl(this._self, this._then);

  final TransactionMutationDeleted _self;
  final $Res Function(TransactionMutationDeleted) _then;

/// Create a copy of TransactionMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(TransactionMutationDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TransactionMutationDeleteUndone implements TransactionMutationEvent {
  const TransactionMutationDeleteUndone();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionMutationDeleteUndone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionMutationEvent.deleteUndone()';
}


}




/// @nodoc


class TransactionMutationResultCleared implements TransactionMutationEvent {
  const TransactionMutationResultCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionMutationResultCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionMutationEvent.resultCleared()';
}


}




/// @nodoc
mixin _$TransactionMutationState {

 TransactionMutationStatus get status;/// The write that succeeded.
 TransactionMutationAction? get action;/// The rule that blocked the write; null for an unexpected error.
 DbException? get error;/// The last deleted row, kept until Undo or the next write.
 TransactionEntry? get lastDeleted;
/// Create a copy of TransactionMutationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionMutationStateCopyWith<TransactionMutationState> get copyWith => _$TransactionMutationStateCopyWithImpl<TransactionMutationState>(this as TransactionMutationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionMutationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionMutationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.lastDeleted, _this.lastDeleted) || other.lastDeleted == _this.lastDeleted));
}


@override
int get hashCode {
  final _this = this as TransactionMutationState;
  return Object.hash(runtimeType,_this.status,_this.action,_this.error,_this.lastDeleted);
}

@override
String toString() {
  final _this = this as TransactionMutationState;
  return 'TransactionMutationState(status: ${_this.status}, action: ${_this.action}, error: ${_this.error}, lastDeleted: ${_this.lastDeleted})';
}


}

/// @nodoc
abstract mixin class $TransactionMutationStateCopyWith<$Res>  {
  factory $TransactionMutationStateCopyWith(TransactionMutationState value, $Res Function(TransactionMutationState) _then) = _$TransactionMutationStateCopyWithImpl;
@useResult
$Res call({
 TransactionMutationStatus status, TransactionMutationAction? action, DbException? error, TransactionEntry? lastDeleted
});




}
/// @nodoc
class _$TransactionMutationStateCopyWithImpl<$Res>
    implements $TransactionMutationStateCopyWith<$Res> {
  _$TransactionMutationStateCopyWithImpl(this._self, this._then);

  final TransactionMutationState _self;
  final $Res Function(TransactionMutationState) _then;

/// Create a copy of TransactionMutationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? action = freezed,Object? error = freezed,Object? lastDeleted = freezed,}) {
  return _then(TransactionMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TransactionMutationAction?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,lastDeleted: freezed == lastDeleted ? _self.lastDeleted : lastDeleted // ignore: cast_nullable_to_non_nullable
as TransactionEntry?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionMutationState].
extension TransactionMutationStatePatterns on TransactionMutationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionMutationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionMutationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionMutationState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionMutationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionMutationState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionMutationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionMutationStatus status,  TransactionMutationAction? action,  DbException? error,  TransactionEntry? lastDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionMutationState() when $default != null:
return $default(_that.status,_that.action,_that.error,_that.lastDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionMutationStatus status,  TransactionMutationAction? action,  DbException? error,  TransactionEntry? lastDeleted)  $default,) {final _that = this;
switch (_that) {
case _TransactionMutationState():
return $default(_that.status,_that.action,_that.error,_that.lastDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionMutationStatus status,  TransactionMutationAction? action,  DbException? error,  TransactionEntry? lastDeleted)?  $default,) {final _that = this;
switch (_that) {
case _TransactionMutationState() when $default != null:
return $default(_that.status,_that.action,_that.error,_that.lastDeleted);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionMutationState extends TransactionMutationState {
  const _TransactionMutationState({this.status = TransactionMutationStatus.idle, this.action, this.error, this.lastDeleted}): super._();
  

@override@JsonKey() final  TransactionMutationStatus status;
/// The write that succeeded.
@override final  TransactionMutationAction? action;
/// The rule that blocked the write; null for an unexpected error.
@override final  DbException? error;
/// The last deleted row, kept until Undo or the next write.
@override final  TransactionEntry? lastDeleted;

/// Create a copy of TransactionMutationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionMutationStateCopyWith<_TransactionMutationState> get copyWith => __$TransactionMutationStateCopyWithImpl<_TransactionMutationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionMutationState&&(identical(other.status, status) || other.status == status)&&(identical(other.action, action) || other.action == action)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastDeleted, lastDeleted) || other.lastDeleted == lastDeleted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,action,error,lastDeleted);
}

@override
String toString() {
    return 'TransactionMutationState(status: $status, action: $action, error: $error, lastDeleted: $lastDeleted)';
}


}

/// @nodoc
abstract mixin class _$TransactionMutationStateCopyWith<$Res> implements $TransactionMutationStateCopyWith<$Res> {
  factory _$TransactionMutationStateCopyWith(_TransactionMutationState value, $Res Function(_TransactionMutationState) _then) = __$TransactionMutationStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionMutationStatus status, TransactionMutationAction? action, DbException? error, TransactionEntry? lastDeleted
});




}
/// @nodoc
class __$TransactionMutationStateCopyWithImpl<$Res>
    implements _$TransactionMutationStateCopyWith<$Res> {
  __$TransactionMutationStateCopyWithImpl(this._self, this._then);

  final _TransactionMutationState _self;
  final $Res Function(_TransactionMutationState) _then;

/// Create a copy of TransactionMutationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? action = freezed,Object? error = freezed,Object? lastDeleted = freezed,}) {
  return _then(_TransactionMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TransactionMutationAction?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,lastDeleted: freezed == lastDeleted ? _self.lastDeleted : lastDeleted // ignore: cast_nullable_to_non_nullable
as TransactionEntry?,
  ));
}


}

// dart format on
