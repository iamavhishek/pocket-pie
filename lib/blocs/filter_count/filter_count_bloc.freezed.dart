// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filter_count_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FilterCountEvent {

 TransactionFilter get filter;
/// Create a copy of FilterCountEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterCountEventCopyWith<FilterCountEvent> get copyWith => _$FilterCountEventCopyWithImpl<FilterCountEvent>(this as FilterCountEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FilterCountEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterCountEvent&&(identical(other.filter, _this.filter) || other.filter == _this.filter));
}


@override
int get hashCode {
  final _this = this as FilterCountEvent;
  return Object.hash(runtimeType,_this.filter);
}

@override
String toString() {
  final _this = this as FilterCountEvent;
  return 'FilterCountEvent(filter: ${_this.filter})';
}


}

/// @nodoc
abstract mixin class $FilterCountEventCopyWith<$Res>  {
  factory $FilterCountEventCopyWith(FilterCountEvent value, $Res Function(FilterCountEvent) _then) = _$FilterCountEventCopyWithImpl;
@useResult
$Res call({
 TransactionFilter filter
});


$TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$FilterCountEventCopyWithImpl<$Res>
    implements $FilterCountEventCopyWith<$Res> {
  _$FilterCountEventCopyWithImpl(this._self, this._then);

  final FilterCountEvent _self;
  final $Res Function(FilterCountEvent) _then;

/// Create a copy of FilterCountEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,}) {
  return _then(FilterCountEvent.requested(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,
  ));
}
/// Create a copy of FilterCountEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [FilterCountEvent].
extension FilterCountEventPatterns on FilterCountEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FilterCountRequested value)?  requested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FilterCountRequested() when requested != null:
return requested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FilterCountRequested value)  requested,}){
final _that = this;
switch (_that) {
case FilterCountRequested():
return requested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FilterCountRequested value)?  requested,}){
final _that = this;
switch (_that) {
case FilterCountRequested() when requested != null:
return requested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TransactionFilter filter)?  requested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FilterCountRequested() when requested != null:
return requested(_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TransactionFilter filter)  requested,}) {final _that = this;
switch (_that) {
case FilterCountRequested():
return requested(_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TransactionFilter filter)?  requested,}) {final _that = this;
switch (_that) {
case FilterCountRequested() when requested != null:
return requested(_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class FilterCountRequested implements FilterCountEvent {
  const FilterCountRequested(this.filter);
  

@override final  TransactionFilter filter;

/// Create a copy of FilterCountEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterCountRequestedCopyWith<FilterCountRequested> get copyWith => _$FilterCountRequestedCopyWithImpl<FilterCountRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterCountRequested&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'FilterCountEvent.requested(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $FilterCountRequestedCopyWith<$Res> implements $FilterCountEventCopyWith<$Res> {
  factory $FilterCountRequestedCopyWith(FilterCountRequested value, $Res Function(FilterCountRequested) _then) = _$FilterCountRequestedCopyWithImpl;
@override @useResult
$Res call({
 TransactionFilter filter
});


@override $TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$FilterCountRequestedCopyWithImpl<$Res>
    implements $FilterCountRequestedCopyWith<$Res> {
  _$FilterCountRequestedCopyWithImpl(this._self, this._then);

  final FilterCountRequested _self;
  final $Res Function(FilterCountRequested) _then;

/// Create a copy of FilterCountEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(FilterCountRequested(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,
  ));
}

/// Create a copy of FilterCountEvent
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
