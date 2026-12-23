// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionListEvent()';
}


}

/// @nodoc
class $TransactionListEventCopyWith<$Res>  {
$TransactionListEventCopyWith(TransactionListEvent _, $Res Function(TransactionListEvent) __);
}


/// Adds pattern-matching-related methods to [TransactionListEvent].
extension TransactionListEventPatterns on TransactionListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionListFetched value)?  fetched,TResult Function( TransactionListFilterChanged value)?  filterChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionListFetched() when fetched != null:
return fetched(_that);case TransactionListFilterChanged() when filterChanged != null:
return filterChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionListFetched value)  fetched,required TResult Function( TransactionListFilterChanged value)  filterChanged,}){
final _that = this;
switch (_that) {
case TransactionListFetched():
return fetched(_that);case TransactionListFilterChanged():
return filterChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionListFetched value)?  fetched,TResult? Function( TransactionListFilterChanged value)?  filterChanged,}){
final _that = this;
switch (_that) {
case TransactionListFetched() when fetched != null:
return fetched(_that);case TransactionListFilterChanged() when filterChanged != null:
return filterChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,TResult Function( TransactionFilter filter)?  filterChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionListFetched() when fetched != null:
return fetched();case TransactionListFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,required TResult Function( TransactionFilter filter)  filterChanged,}) {final _that = this;
switch (_that) {
case TransactionListFetched():
return fetched();case TransactionListFilterChanged():
return filterChanged(_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,TResult? Function( TransactionFilter filter)?  filterChanged,}) {final _that = this;
switch (_that) {
case TransactionListFetched() when fetched != null:
return fetched();case TransactionListFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class TransactionListFetched implements TransactionListEvent {
  const TransactionListFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionListEvent.fetched()';
}


}




/// @nodoc


class TransactionListFilterChanged implements TransactionListEvent {
  const TransactionListFilterChanged(this.filter);
  

 final  TransactionFilter filter;

/// Create a copy of TransactionListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListFilterChangedCopyWith<TransactionListFilterChanged> get copyWith => _$TransactionListFilterChangedCopyWithImpl<TransactionListFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListFilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'TransactionListEvent.filterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $TransactionListFilterChangedCopyWith<$Res> implements $TransactionListEventCopyWith<$Res> {
  factory $TransactionListFilterChangedCopyWith(TransactionListFilterChanged value, $Res Function(TransactionListFilterChanged) _then) = _$TransactionListFilterChangedCopyWithImpl;
@useResult
$Res call({
 TransactionFilter filter
});


$TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$TransactionListFilterChangedCopyWithImpl<$Res>
    implements $TransactionListFilterChangedCopyWith<$Res> {
  _$TransactionListFilterChangedCopyWithImpl(this._self, this._then);

  final TransactionListFilterChanged _self;
  final $Res Function(TransactionListFilterChanged) _then;

/// Create a copy of TransactionListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(TransactionListFilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,
  ));
}

/// Create a copy of TransactionListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc
mixin _$TransactionListState {

 TransactionListStatus get status; List<TransactionDetail> get transactions; TransactionFilter get filter; Object? get error;
/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListStateCopyWith<TransactionListState> get copyWith => _$TransactionListStateCopyWithImpl<TransactionListState>(this as TransactionListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&const DeepCollectionEquality().equals(other.error, _this.error));
}


@override
int get hashCode {
  final _this = this as TransactionListState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.transactions),_this.filter,const DeepCollectionEquality().hash(_this.error));
}

@override
String toString() {
  final _this = this as TransactionListState;
  return 'TransactionListState(status: ${_this.status}, transactions: ${_this.transactions}, filter: ${_this.filter}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $TransactionListStateCopyWith<$Res>  {
  factory $TransactionListStateCopyWith(TransactionListState value, $Res Function(TransactionListState) _then) = _$TransactionListStateCopyWithImpl;
@useResult
$Res call({
 TransactionListStatus status, List<TransactionDetail> transactions, TransactionFilter filter, Object? error
});


$TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$TransactionListStateCopyWithImpl<$Res>
    implements $TransactionListStateCopyWith<$Res> {
  _$TransactionListStateCopyWithImpl(this._self, this._then);

  final TransactionListState _self;
  final $Res Function(TransactionListState) _then;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? transactions = null,Object? filter = null,Object? error = freezed,}) {
  return _then(TransactionListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionListStatus,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionDetail>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,error: freezed == error ? _self.error : error ,
  ));
}
/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [TransactionListState].
extension TransactionListStatePatterns on TransactionListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionListState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionListState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionListStatus status,  List<TransactionDetail> transactions,  TransactionFilter filter,  Object? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
return $default(_that.status,_that.transactions,_that.filter,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionListStatus status,  List<TransactionDetail> transactions,  TransactionFilter filter,  Object? error)  $default,) {final _that = this;
switch (_that) {
case _TransactionListState():
return $default(_that.status,_that.transactions,_that.filter,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionListStatus status,  List<TransactionDetail> transactions,  TransactionFilter filter,  Object? error)?  $default,) {final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
return $default(_that.status,_that.transactions,_that.filter,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionListState extends TransactionListState {
  const _TransactionListState({this.status = TransactionListStatus.initial,  List<TransactionDetail> transactions = const <TransactionDetail>[], this.filter = const TransactionFilter(), this.error}): _transactions = transactions,super._();
  

@override@JsonKey() final  TransactionListStatus status;
 final  List<TransactionDetail> _transactions;
@override@JsonKey() List<TransactionDetail> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

@override@JsonKey() final  TransactionFilter filter;
@override final  Object? error;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionListStateCopyWith<_TransactionListState> get copyWith => __$TransactionListStateCopyWithImpl<_TransactionListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_transactions),filter,const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'TransactionListState(status: $status, transactions: $transactions, filter: $filter, error: $error)';
}


}

/// @nodoc
abstract mixin class _$TransactionListStateCopyWith<$Res> implements $TransactionListStateCopyWith<$Res> {
  factory _$TransactionListStateCopyWith(_TransactionListState value, $Res Function(_TransactionListState) _then) = __$TransactionListStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionListStatus status, List<TransactionDetail> transactions, TransactionFilter filter, Object? error
});


@override $TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class __$TransactionListStateCopyWithImpl<$Res>
    implements _$TransactionListStateCopyWith<$Res> {
  __$TransactionListStateCopyWithImpl(this._self, this._then);

  final _TransactionListState _self;
  final $Res Function(_TransactionListState) _then;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? transactions = null,Object? filter = null,Object? error = freezed,}) {
  return _then(_TransactionListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionListStatus,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionDetail>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,error: freezed == error ? _self.error : error ,
  ));
}

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

// dart format on
