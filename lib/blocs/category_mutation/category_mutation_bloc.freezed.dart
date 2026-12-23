// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_mutation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryMutationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryMutationEvent()';
}


}

/// @nodoc
class $CategoryMutationEventCopyWith<$Res>  {
$CategoryMutationEventCopyWith(CategoryMutationEvent _, $Res Function(CategoryMutationEvent) __);
}


/// Adds pattern-matching-related methods to [CategoryMutationEvent].
extension CategoryMutationEventPatterns on CategoryMutationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoryMutationAdded value)?  added,TResult Function( CategoryMutationEdited value)?  edited,TResult Function( CategoryMutationDeleted value)?  deleted,TResult Function( CategoryMutationReordered value)?  reordered,TResult Function( CategoryMutationResultCleared value)?  resultCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoryMutationAdded() when added != null:
return added(_that);case CategoryMutationEdited() when edited != null:
return edited(_that);case CategoryMutationDeleted() when deleted != null:
return deleted(_that);case CategoryMutationReordered() when reordered != null:
return reordered(_that);case CategoryMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoryMutationAdded value)  added,required TResult Function( CategoryMutationEdited value)  edited,required TResult Function( CategoryMutationDeleted value)  deleted,required TResult Function( CategoryMutationReordered value)  reordered,required TResult Function( CategoryMutationResultCleared value)  resultCleared,}){
final _that = this;
switch (_that) {
case CategoryMutationAdded():
return added(_that);case CategoryMutationEdited():
return edited(_that);case CategoryMutationDeleted():
return deleted(_that);case CategoryMutationReordered():
return reordered(_that);case CategoryMutationResultCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoryMutationAdded value)?  added,TResult? Function( CategoryMutationEdited value)?  edited,TResult? Function( CategoryMutationDeleted value)?  deleted,TResult? Function( CategoryMutationReordered value)?  reordered,TResult? Function( CategoryMutationResultCleared value)?  resultCleared,}){
final _that = this;
switch (_that) {
case CategoryMutationAdded() when added != null:
return added(_that);case CategoryMutationEdited() when edited != null:
return edited(_that);case CategoryMutationDeleted() when deleted != null:
return deleted(_that);case CategoryMutationReordered() when reordered != null:
return reordered(_that);case CategoryMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name,  CategoryKind kind,  String icon,  int color)?  added,TResult Function( int id,  String? name,  String? icon,  int? color)?  edited,TResult Function( int id)?  deleted,TResult Function( List<int> orderedIds)?  reordered,TResult Function()?  resultCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoryMutationAdded() when added != null:
return added(_that.name,_that.kind,_that.icon,_that.color);case CategoryMutationEdited() when edited != null:
return edited(_that.id,_that.name,_that.icon,_that.color);case CategoryMutationDeleted() when deleted != null:
return deleted(_that.id);case CategoryMutationReordered() when reordered != null:
return reordered(_that.orderedIds);case CategoryMutationResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name,  CategoryKind kind,  String icon,  int color)  added,required TResult Function( int id,  String? name,  String? icon,  int? color)  edited,required TResult Function( int id)  deleted,required TResult Function( List<int> orderedIds)  reordered,required TResult Function()  resultCleared,}) {final _that = this;
switch (_that) {
case CategoryMutationAdded():
return added(_that.name,_that.kind,_that.icon,_that.color);case CategoryMutationEdited():
return edited(_that.id,_that.name,_that.icon,_that.color);case CategoryMutationDeleted():
return deleted(_that.id);case CategoryMutationReordered():
return reordered(_that.orderedIds);case CategoryMutationResultCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name,  CategoryKind kind,  String icon,  int color)?  added,TResult? Function( int id,  String? name,  String? icon,  int? color)?  edited,TResult? Function( int id)?  deleted,TResult? Function( List<int> orderedIds)?  reordered,TResult? Function()?  resultCleared,}) {final _that = this;
switch (_that) {
case CategoryMutationAdded() when added != null:
return added(_that.name,_that.kind,_that.icon,_that.color);case CategoryMutationEdited() when edited != null:
return edited(_that.id,_that.name,_that.icon,_that.color);case CategoryMutationDeleted() when deleted != null:
return deleted(_that.id);case CategoryMutationReordered() when reordered != null:
return reordered(_that.orderedIds);case CategoryMutationResultCleared() when resultCleared != null:
return resultCleared();case _:
  return null;

}
}

}

/// @nodoc


class CategoryMutationAdded implements CategoryMutationEvent {
  const CategoryMutationAdded({required this.name, required this.kind, required this.icon, this.color = 0});
  

 final  String name;
 final  CategoryKind kind;
 final  String icon;
@JsonKey() final  int color;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryMutationAddedCopyWith<CategoryMutationAdded> get copyWith => _$CategoryMutationAddedCopyWithImpl<CategoryMutationAdded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationAdded&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,kind,icon,color);
}

@override
String toString() {
    return 'CategoryMutationEvent.added(name: $name, kind: $kind, icon: $icon, color: $color)';
}


}

/// @nodoc
abstract mixin class $CategoryMutationAddedCopyWith<$Res> implements $CategoryMutationEventCopyWith<$Res> {
  factory $CategoryMutationAddedCopyWith(CategoryMutationAdded value, $Res Function(CategoryMutationAdded) _then) = _$CategoryMutationAddedCopyWithImpl;
@useResult
$Res call({
 String name, CategoryKind kind, String icon, int color
});




}
/// @nodoc
class _$CategoryMutationAddedCopyWithImpl<$Res>
    implements $CategoryMutationAddedCopyWith<$Res> {
  _$CategoryMutationAddedCopyWithImpl(this._self, this._then);

  final CategoryMutationAdded _self;
  final $Res Function(CategoryMutationAdded) _then;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? kind = null,Object? icon = null,Object? color = null,}) {
  return _then(CategoryMutationAdded(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CategoryKind,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CategoryMutationEdited implements CategoryMutationEvent {
  const CategoryMutationEdited(this.id, {this.name, this.icon, this.color});
  

 final  int id;
 final  String? name;
 final  String? icon;
 final  int? color;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryMutationEditedCopyWith<CategoryMutationEdited> get copyWith => _$CategoryMutationEditedCopyWithImpl<CategoryMutationEdited>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationEdited&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,icon,color);
}

@override
String toString() {
    return 'CategoryMutationEvent.edited(id: $id, name: $name, icon: $icon, color: $color)';
}


}

/// @nodoc
abstract mixin class $CategoryMutationEditedCopyWith<$Res> implements $CategoryMutationEventCopyWith<$Res> {
  factory $CategoryMutationEditedCopyWith(CategoryMutationEdited value, $Res Function(CategoryMutationEdited) _then) = _$CategoryMutationEditedCopyWithImpl;
@useResult
$Res call({
 int id, String? name, String? icon, int? color
});




}
/// @nodoc
class _$CategoryMutationEditedCopyWithImpl<$Res>
    implements $CategoryMutationEditedCopyWith<$Res> {
  _$CategoryMutationEditedCopyWithImpl(this._self, this._then);

  final CategoryMutationEdited _self;
  final $Res Function(CategoryMutationEdited) _then;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? icon = freezed,Object? color = freezed,}) {
  return _then(CategoryMutationEdited(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class CategoryMutationDeleted implements CategoryMutationEvent {
  const CategoryMutationDeleted(this.id);
  

 final  int id;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryMutationDeletedCopyWith<CategoryMutationDeleted> get copyWith => _$CategoryMutationDeletedCopyWithImpl<CategoryMutationDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'CategoryMutationEvent.deleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $CategoryMutationDeletedCopyWith<$Res> implements $CategoryMutationEventCopyWith<$Res> {
  factory $CategoryMutationDeletedCopyWith(CategoryMutationDeleted value, $Res Function(CategoryMutationDeleted) _then) = _$CategoryMutationDeletedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$CategoryMutationDeletedCopyWithImpl<$Res>
    implements $CategoryMutationDeletedCopyWith<$Res> {
  _$CategoryMutationDeletedCopyWithImpl(this._self, this._then);

  final CategoryMutationDeleted _self;
  final $Res Function(CategoryMutationDeleted) _then;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(CategoryMutationDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CategoryMutationReordered implements CategoryMutationEvent {
  const CategoryMutationReordered( List<int> orderedIds): _orderedIds = orderedIds;
  

 final  List<int> _orderedIds;
 List<int> get orderedIds {
  if (_orderedIds is EqualUnmodifiableListView) return _orderedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderedIds);
}


/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryMutationReorderedCopyWith<CategoryMutationReordered> get copyWith => _$CategoryMutationReorderedCopyWithImpl<CategoryMutationReordered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationReordered&&const DeepCollectionEquality().equals(other.orderedIds, _orderedIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_orderedIds));
}

@override
String toString() {
    return 'CategoryMutationEvent.reordered(orderedIds: $orderedIds)';
}


}

/// @nodoc
abstract mixin class $CategoryMutationReorderedCopyWith<$Res> implements $CategoryMutationEventCopyWith<$Res> {
  factory $CategoryMutationReorderedCopyWith(CategoryMutationReordered value, $Res Function(CategoryMutationReordered) _then) = _$CategoryMutationReorderedCopyWithImpl;
@useResult
$Res call({
 List<int> orderedIds
});




}
/// @nodoc
class _$CategoryMutationReorderedCopyWithImpl<$Res>
    implements $CategoryMutationReorderedCopyWith<$Res> {
  _$CategoryMutationReorderedCopyWithImpl(this._self, this._then);

  final CategoryMutationReordered _self;
  final $Res Function(CategoryMutationReordered) _then;

/// Create a copy of CategoryMutationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orderedIds = null,}) {
  return _then(CategoryMutationReordered(
null == orderedIds ? _self._orderedIds : orderedIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc


class CategoryMutationResultCleared implements CategoryMutationEvent {
  const CategoryMutationResultCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationResultCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryMutationEvent.resultCleared()';
}


}




/// @nodoc
mixin _$CategoryMutationState {

 CategoryMutationStatus get status; CategoryMutationAction? get action;/// Id of the added / edited / deleted category; null for a reorder.
 int? get categoryId;/// `DuplicateNameException`, `InvalidNameException`,
/// `NotFoundException`; null for an unexpected error.
 DbException? get error;
/// Create a copy of CategoryMutationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryMutationStateCopyWith<CategoryMutationState> get copyWith => _$CategoryMutationStateCopyWithImpl<CategoryMutationState>(this as CategoryMutationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryMutationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryMutationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as CategoryMutationState;
  return Object.hash(runtimeType,_this.status,_this.action,_this.categoryId,_this.error);
}

@override
String toString() {
  final _this = this as CategoryMutationState;
  return 'CategoryMutationState(status: ${_this.status}, action: ${_this.action}, categoryId: ${_this.categoryId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $CategoryMutationStateCopyWith<$Res>  {
  factory $CategoryMutationStateCopyWith(CategoryMutationState value, $Res Function(CategoryMutationState) _then) = _$CategoryMutationStateCopyWithImpl;
@useResult
$Res call({
 CategoryMutationStatus status, CategoryMutationAction? action, int? categoryId, DbException? error
});




}
/// @nodoc
class _$CategoryMutationStateCopyWithImpl<$Res>
    implements $CategoryMutationStateCopyWith<$Res> {
  _$CategoryMutationStateCopyWithImpl(this._self, this._then);

  final CategoryMutationState _self;
  final $Res Function(CategoryMutationState) _then;

/// Create a copy of CategoryMutationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? action = freezed,Object? categoryId = freezed,Object? error = freezed,}) {
  return _then(CategoryMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CategoryMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as CategoryMutationAction?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryMutationState].
extension CategoryMutationStatePatterns on CategoryMutationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryMutationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryMutationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryMutationState value)  $default,){
final _that = this;
switch (_that) {
case _CategoryMutationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryMutationState value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryMutationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryMutationStatus status,  CategoryMutationAction? action,  int? categoryId,  DbException? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryMutationState() when $default != null:
return $default(_that.status,_that.action,_that.categoryId,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryMutationStatus status,  CategoryMutationAction? action,  int? categoryId,  DbException? error)  $default,) {final _that = this;
switch (_that) {
case _CategoryMutationState():
return $default(_that.status,_that.action,_that.categoryId,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryMutationStatus status,  CategoryMutationAction? action,  int? categoryId,  DbException? error)?  $default,) {final _that = this;
switch (_that) {
case _CategoryMutationState() when $default != null:
return $default(_that.status,_that.action,_that.categoryId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryMutationState implements CategoryMutationState {
  const _CategoryMutationState({this.status = CategoryMutationStatus.idle, this.action, this.categoryId, this.error});
  

@override@JsonKey() final  CategoryMutationStatus status;
@override final  CategoryMutationAction? action;
/// Id of the added / edited / deleted category; null for a reorder.
@override final  int? categoryId;
/// `DuplicateNameException`, `InvalidNameException`,
/// `NotFoundException`; null for an unexpected error.
@override final  DbException? error;

/// Create a copy of CategoryMutationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryMutationStateCopyWith<_CategoryMutationState> get copyWith => __$CategoryMutationStateCopyWithImpl<_CategoryMutationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryMutationState&&(identical(other.status, status) || other.status == status)&&(identical(other.action, action) || other.action == action)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,action,categoryId,error);
}

@override
String toString() {
    return 'CategoryMutationState(status: $status, action: $action, categoryId: $categoryId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CategoryMutationStateCopyWith<$Res> implements $CategoryMutationStateCopyWith<$Res> {
  factory _$CategoryMutationStateCopyWith(_CategoryMutationState value, $Res Function(_CategoryMutationState) _then) = __$CategoryMutationStateCopyWithImpl;
@override @useResult
$Res call({
 CategoryMutationStatus status, CategoryMutationAction? action, int? categoryId, DbException? error
});




}
/// @nodoc
class __$CategoryMutationStateCopyWithImpl<$Res>
    implements _$CategoryMutationStateCopyWith<$Res> {
  __$CategoryMutationStateCopyWithImpl(this._self, this._then);

  final _CategoryMutationState _self;
  final $Res Function(_CategoryMutationState) _then;

/// Create a copy of CategoryMutationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? action = freezed,Object? categoryId = freezed,Object? error = freezed,}) {
  return _then(_CategoryMutationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CategoryMutationStatus,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as CategoryMutationAction?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,
  ));
}


}

// dart format on
