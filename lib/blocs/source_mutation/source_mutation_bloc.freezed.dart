// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'source_mutation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SourceMutationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceMutationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SourceMutationEvent()';
}


}

/// @nodoc
class $SourceMutationEventCopyWith<$Res>  {
$SourceMutationEventCopyWith(SourceMutationEvent _, $Res Function(SourceMutationEvent) __);
}


/// Adds pattern-matching-related methods to [SourceMutationEvent].
extension SourceMutationEventPatterns on SourceMutationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SourceMutationAdded value)?  added,TResult Function( SourceMutationEdited value)?  edited,TResult Function( SourceMutationArchived value)?  archived,TResult Function( SourceMutationResultCleared value)?  resultCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SourceMutationAdded() when added != null:
return added(_that);case SourceMutationEdited() when edited != null:
return edited(_that);case SourceMutationArchived() when archived != null:
return archived(_that);case SourceMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SourceMutationAdded value)  added,required TResult Function( SourceMutationEdited value)  edited,required TResult Function( SourceMutationArchived value)  archived,required TResult Function( SourceMutationResultCleared value)  resultCleared,}){
final _that = this;
switch (_that) {
case SourceMutationAdded():
return added(_that);case SourceMutationEdited():
return edited(_that);case SourceMutationArchived():
return archived(_that);case SourceMutationResultCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SourceMutationAdded value)?  added,TResult? Function( SourceMutationEdited value)?  edited,TResult? Function( SourceMutationArchived value)?  archived,TResult? Function( SourceMutationResultCleared value)?  resultCleared,}){
final _that = this;
switch (_that) {
case SourceMutationAdded() when added != null:
return added(_that);case SourceMutationEdited() when edited != null:
return edited(_that);case SourceMutationArchived() when archived != null:
return archived(_that);case SourceMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name,  SourceType type,  int openingBalance)?  added,TResult Function( int id,  String? name,  SourceType? type,  int? openingBalance)?  edited,TResult Function( int id)?  archived,TResult Function()?  resultCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SourceMutationAdded() when added != null:
return added(_that.name,_that.type,_that.openingBalance);case SourceMutationEdited() when edited != null:
return edited(_that.id,_that.name,_that.type,_that.openingBalance);case SourceMutationArchived() when archived != null:
return archived(_that.id);case SourceMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name,  SourceType type,  int openingBalance)  added,required TResult Function( int id,  String? name,  SourceType? type,  int? openingBalance)  edited,required TResult Function( int id)  archived,required TResult Function()  resultCleared,}) {final _that = this;
switch (_that) {
case SourceMutationAdded():
return added(_that.name,_that.type,_that.openingBalance);case SourceMutationEdited():
return edited(_that.id,_that.name,_that.type,_that.openingBalance);case SourceMutationArchived():
return archived(_that.id);case SourceMutationResultCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name,  SourceType type,  int openingBalance)?  added,TResult? Function( int id,  String? name,  SourceType? type,  int? openingBalance)?  edited,TResult? Function( int id)?  archived,TResult? Function()?  resultCleared,}) {final _that = this;
switch (_that) {
case SourceMutationAdded() when added != null:
return added(_that.name,_that.type,_that.openingBalance);case SourceMutationEdited() when edited != null:
return edited(_that.id,_that.name,_that.type,_that.openingBalance);case SourceMutationArchived() when archived != null:
return archived(_that.id);case SourceMutationResultCleared() when resultCleared != null:
return resultCleared();case _:
  return null;

}
}

}

/// @nodoc


class SourceMutationAdded implements SourceMutationEvent {
  const SourceMutationAdded({required this.name, required this.type, this.openingBalance = 0});
  

 final  String name;
 final  SourceType type;
@JsonKey() final  int openingBalance;

/// Create a copy of SourceMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceMutationAddedCopyWith<SourceMutationAdded> get copyWith => _$SourceMutationAddedCopyWithImpl<SourceMutationAdded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceMutationAdded&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,type,openingBalance);
}

@override
String toString() {
    return 'SourceMutationEvent.added(name: $name, type: $type, openingBalance: $openingBalance)';
}


}

/// @nodoc
abstract mixin class $SourceMutationAddedCopyWith<$Res> implements $SourceMutationEventCopyWith<$Res> {
  factory $SourceMutationAddedCopyWith(SourceMutationAdded value, $Res Function(SourceMutationAdded) _then) = _$SourceMutationAddedCopyWithImpl;
@useResult
$Res call({
 String name, SourceType type, int openingBalance
});




}
/// @nodoc
class _$SourceMutationAddedCopyWithImpl<$Res>
    implements $SourceMutationAddedCopyWith<$Res> {
  _$SourceMutationAddedCopyWithImpl(this._self, this._then);

  final SourceMutationAdded _self;
  final $Res Function(SourceMutationAdded) _then;

/// Create a copy of SourceMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? openingBalance = null,}) {
  return _then(SourceMutationAdded(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SourceType,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SourceMutationEdited implements SourceMutationEvent {
  const SourceMutationEdited(this.id, {this.name, this.type, this.openingBalance});
  

 final  int id;
 final  String? name;
 final  SourceType? type;
 final  int? openingBalance;

/// Create a copy of SourceMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceMutationEditedCopyWith<SourceMutationEdited> get copyWith => _$SourceMutationEditedCopyWithImpl<SourceMutationEdited>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceMutationEdited&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,openingBalance);
}

@override
String toString() {
    return 'SourceMutationEvent.edited(id: $id, name: $name, type: $type, openingBalance: $openingBalance)';
}


}

/// @nodoc
abstract mixin class $SourceMutationEditedCopyWith<$Res> implements $SourceMutationEventCopyWith<$Res> {
  factory $SourceMutationEditedCopyWith(SourceMutationEdited value, $Res Function(SourceMutationEdited) _then) = _$SourceMutationEditedCopyWithImpl;
@useResult
$Res call({
 int id, String? name, SourceType? type, int? openingBalance
});




}
/// @nodoc
class _$SourceMutationEditedCopyWithImpl<$Res>
    implements $SourceMutationEditedCopyWith<$Res> {
  _$SourceMutationEditedCopyWithImpl(this._self, this._then);

  final SourceMutationEdited _self;
  final $Res Function(SourceMutationEdited) _then;

/// Create a copy of SourceMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? type = freezed,Object? openingBalance = freezed,}) {
  return _then(SourceMutationEdited(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SourceType?,openingBalance: freezed == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class SourceMutationArchived implements SourceMutationEvent {
  const SourceMutationArchived(this.id);
  

 final  int id;

/// Create a copy of SourceMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceMutationArchivedCopyWith<SourceMutationArchived> get copyWith => _$SourceMutationArchivedCopyWithImpl<SourceMutationArchived>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceMutationArchived&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'SourceMutationEvent.archived(id: $id)';
}


}

/// @nodoc
abstract mixin class $SourceMutationArchivedCopyWith<$Res> implements $SourceMutationEventCopyWith<$Res> {
  factory $SourceMutationArchivedCopyWith(SourceMutationArchived value, $Res Function(SourceMutationArchived) _then) = _$SourceMutationArchivedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SourceMutationArchivedCopyWithImpl<$Res>
    implements $SourceMutationArchivedCopyWith<$Res> {
  _$SourceMutationArchivedCopyWithImpl(this._self, this._then);

  final SourceMutationArchived _self;
  final $Res Function(SourceMutationArchived) _then;

/// Create a copy of SourceMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(SourceMutationArchived(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SourceMutationResultCleared implements SourceMutationEvent {
  const SourceMutationResultCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceMutationResultCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SourceMutationEvent.resultCleared()';
}


}




/// @nodoc
mixin _$SourceMutationState {

 SourceMutationStatus get status; SourceMutationAction? get action;/// Id of the added / edited / archived source.
 int? get sourceId;/// `DuplicateNameException`, `InvalidNameException`,
/// `SourceHasBalanceException`, `LastSourceException`…; null for an
/// unexpected error.
 DbException? get error;
/// Create a copy of SourceMutationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceMutationStateCopyWith<SourceMutationState> get copyWith => _$SourceMutationStateCopyWithImpl<SourceMutationState>(this as SourceMutationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceMutationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceMutationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as SourceMutationState;
  return Object.hash(runtimeType,_this.status,_this.action,_this.sourceId,_this.error);
}

@override
String toString() {
  final _this = this as SourceMutationState;
  return 'SourceMutationState(status: ${_this.status}, action: ${_this.action}, sourceId: ${_this.sourceId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $SourceMutationStateCopyWith<$Res>  {
  factory $SourceMutationStateCopyWith(SourceMutationState value, $Res Function(SourceMutationState) _then) = _$SourceMutationStateCopyWithImpl;
@useResult
$Res call({
 SourceMutationStatus status, SourceMutationAction? action, int? sourceId, DbException? error
});




}
/// @nodoc
class _$SourceMutationStateCopyWithImpl<$Res>
    implements $SourceMutationStateCopyWith<$Res> {
  _$SourceMutationStateCopyWithImpl(this._self, this._then);

  final SourceMutationState _self;
  final $Res Function(SourceMutationState) _then;

/// Create a copy of SourceMutationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? action = freezed,Object? sourceId = freezed,Object? error = freezed,}) {
  return _then(SourceMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SourceMutationAction?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceMutationState].
extension SourceMutationStatePatterns on SourceMutationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceMutationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceMutationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceMutationState value)  $default,){
final _that = this;
switch (_that) {
case _SourceMutationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceMutationState value)?  $default,){
final _that = this;
switch (_that) {
case _SourceMutationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SourceMutationStatus status,  SourceMutationAction? action,  int? sourceId,  DbException? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceMutationState() when $default != null:
return $default(_that.status,_that.action,_that.sourceId,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SourceMutationStatus status,  SourceMutationAction? action,  int? sourceId,  DbException? error)  $default,) {final _that = this;
switch (_that) {
case _SourceMutationState():
return $default(_that.status,_that.action,_that.sourceId,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SourceMutationStatus status,  SourceMutationAction? action,  int? sourceId,  DbException? error)?  $default,) {final _that = this;
switch (_that) {
case _SourceMutationState() when $default != null:
return $default(_that.status,_that.action,_that.sourceId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _SourceMutationState implements SourceMutationState {
  const _SourceMutationState({this.status = SourceMutationStatus.idle, this.action, this.sourceId, this.error});
  

@override@JsonKey() final  SourceMutationStatus status;
@override final  SourceMutationAction? action;
/// Id of the added / edited / archived source.
@override final  int? sourceId;
/// `DuplicateNameException`, `InvalidNameException`,
/// `SourceHasBalanceException`, `LastSourceException`…; null for an
/// unexpected error.
@override final  DbException? error;

/// Create a copy of SourceMutationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceMutationStateCopyWith<_SourceMutationState> get copyWith => __$SourceMutationStateCopyWithImpl<_SourceMutationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceMutationState&&(identical(other.status, status) || other.status == status)&&(identical(other.action, action) || other.action == action)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,action,sourceId,error);
}

@override
String toString() {
    return 'SourceMutationState(status: $status, action: $action, sourceId: $sourceId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SourceMutationStateCopyWith<$Res> implements $SourceMutationStateCopyWith<$Res> {
  factory _$SourceMutationStateCopyWith(_SourceMutationState value, $Res Function(_SourceMutationState) _then) = __$SourceMutationStateCopyWithImpl;
@override @useResult
$Res call({
 SourceMutationStatus status, SourceMutationAction? action, int? sourceId, DbException? error
});




}
/// @nodoc
class __$SourceMutationStateCopyWithImpl<$Res>
    implements _$SourceMutationStateCopyWith<$Res> {
  __$SourceMutationStateCopyWithImpl(this._self, this._then);

  final _SourceMutationState _self;
  final $Res Function(_SourceMutationState) _then;

/// Create a copy of SourceMutationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? action = freezed,Object? sourceId = freezed,Object? error = freezed,}) {
  return _then(_SourceMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SourceMutationAction?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}


}

// dart format on
