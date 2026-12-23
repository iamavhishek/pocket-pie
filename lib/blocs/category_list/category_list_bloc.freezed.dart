// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryListEvent()';
}


}

/// @nodoc
class $CategoryListEventCopyWith<$Res>  {
$CategoryListEventCopyWith(CategoryListEvent _, $Res Function(CategoryListEvent) __);
}


/// Adds pattern-matching-related methods to [CategoryListEvent].
extension CategoryListEventPatterns on CategoryListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoryListFetched value)?  fetched,TResult Function( CategoryListKindChanged value)?  kindChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoryListFetched() when fetched != null:
return fetched(_that);case CategoryListKindChanged() when kindChanged != null:
return kindChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoryListFetched value)  fetched,required TResult Function( CategoryListKindChanged value)  kindChanged,}){
final _that = this;
switch (_that) {
case CategoryListFetched():
return fetched(_that);case CategoryListKindChanged():
return kindChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoryListFetched value)?  fetched,TResult? Function( CategoryListKindChanged value)?  kindChanged,}){
final _that = this;
switch (_that) {
case CategoryListFetched() when fetched != null:
return fetched(_that);case CategoryListKindChanged() when kindChanged != null:
return kindChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,TResult Function( CategoryKind kind)?  kindChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoryListFetched() when fetched != null:
return fetched();case CategoryListKindChanged() when kindChanged != null:
return kindChanged(_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,required TResult Function( CategoryKind kind)  kindChanged,}) {final _that = this;
switch (_that) {
case CategoryListFetched():
return fetched();case CategoryListKindChanged():
return kindChanged(_that.kind);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,TResult? Function( CategoryKind kind)?  kindChanged,}) {final _that = this;
switch (_that) {
case CategoryListFetched() when fetched != null:
return fetched();case CategoryListKindChanged() when kindChanged != null:
return kindChanged(_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class CategoryListFetched implements CategoryListEvent {
  const CategoryListFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryListFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryListEvent.fetched()';
}


}




/// @nodoc


class CategoryListKindChanged implements CategoryListEvent {
  const CategoryListKindChanged(this.kind);
  

 final  CategoryKind kind;

/// Create a copy of CategoryListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryListKindChangedCopyWith<CategoryListKindChanged> get copyWith => _$CategoryListKindChangedCopyWithImpl<CategoryListKindChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryListKindChanged&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind);
}

@override
String toString() {
    return 'CategoryListEvent.kindChanged(kind: $kind)';
}


}

/// @nodoc
abstract mixin class $CategoryListKindChangedCopyWith<$Res> implements $CategoryListEventCopyWith<$Res> {
  factory $CategoryListKindChangedCopyWith(CategoryListKindChanged value, $Res Function(CategoryListKindChanged) _then) = _$CategoryListKindChangedCopyWithImpl;
@useResult
$Res call({
 CategoryKind kind
});




}
/// @nodoc
class _$CategoryListKindChangedCopyWithImpl<$Res>
    implements $CategoryListKindChangedCopyWith<$Res> {
  _$CategoryListKindChangedCopyWithImpl(this._self, this._then);

  final CategoryListKindChanged _self;
  final $Res Function(CategoryListKindChanged) _then;

/// Create a copy of CategoryListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(CategoryListKindChanged(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CategoryKind,
  ));
}


}

/// @nodoc
mixin _$CategoryListState {

 CategoryListStatus get status; CategoryKind get kind; List<CategoryEntry> get expense; List<CategoryEntry> get income;/// Transactions per category id (delete dialog copy).
 Map<int, int> get usageCounts; Object? get error;
/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryListStateCopyWith<CategoryListState> get copyWith => _$CategoryListStateCopyWithImpl<CategoryListState>(this as CategoryListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryListState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.expense, _this.expense)&&const DeepCollectionEquality().equals(other.income, _this.income)&&const DeepCollectionEquality().equals(other.usageCounts, _this.usageCounts)&&const DeepCollectionEquality().equals(other.error, _this.error));
}


@override
int get hashCode {
  final _this = this as CategoryListState;
  return Object.hash(runtimeType,_this.status,_this.kind,const DeepCollectionEquality().hash(_this.expense),const DeepCollectionEquality().hash(_this.income),const DeepCollectionEquality().hash(_this.usageCounts),const DeepCollectionEquality().hash(_this.error));
}

@override
String toString() {
  final _this = this as CategoryListState;
  return 'CategoryListState(status: ${_this.status}, kind: ${_this.kind}, expense: ${_this.expense}, income: ${_this.income}, usageCounts: ${_this.usageCounts}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $CategoryListStateCopyWith<$Res>  {
  factory $CategoryListStateCopyWith(CategoryListState value, $Res Function(CategoryListState) _then) = _$CategoryListStateCopyWithImpl;
@useResult
$Res call({
 CategoryListStatus status, CategoryKind kind, List<CategoryEntry> expense, List<CategoryEntry> income, Map<int, int> usageCounts, Object? error
});




}
/// @nodoc
class _$CategoryListStateCopyWithImpl<$Res>
    implements $CategoryListStateCopyWith<$Res> {
  _$CategoryListStateCopyWithImpl(this._self, this._then);

  final CategoryListState _self;
  final $Res Function(CategoryListState) _then;

/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? kind = null,Object? expense = null,Object? income = null,Object? usageCounts = null,Object? error = freezed,}) {
  return _then(CategoryListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CategoryListStatus,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CategoryKind,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as List<CategoryEntry>,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as List<CategoryEntry>,usageCounts: null == usageCounts ? _self.usageCounts : usageCounts // ignore: cast_nullable_to_non_nullable
as Map<int, int>,error: freezed == error ? _self.error : error ,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryListState].
extension CategoryListStatePatterns on CategoryListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryListState value)  $default,){
final _that = this;
switch (_that) {
case _CategoryListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryListState value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryListStatus status,  CategoryKind kind,  List<CategoryEntry> expense,  List<CategoryEntry> income,  Map<int, int> usageCounts,  Object? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
return $default(_that.status,_that.kind,_that.expense,_that.income,_that.usageCounts,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryListStatus status,  CategoryKind kind,  List<CategoryEntry> expense,  List<CategoryEntry> income,  Map<int, int> usageCounts,  Object? error)  $default,) {final _that = this;
switch (_that) {
case _CategoryListState():
return $default(_that.status,_that.kind,_that.expense,_that.income,_that.usageCounts,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryListStatus status,  CategoryKind kind,  List<CategoryEntry> expense,  List<CategoryEntry> income,  Map<int, int> usageCounts,  Object? error)?  $default,) {final _that = this;
switch (_that) {
case _CategoryListState() when $default != null:
return $default(_that.status,_that.kind,_that.expense,_that.income,_that.usageCounts,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryListState extends CategoryListState {
  const _CategoryListState({this.status = CategoryListStatus.initial, this.kind = CategoryKind.expense,  List<CategoryEntry> expense = const <CategoryEntry>[],  List<CategoryEntry> income = const <CategoryEntry>[],  Map<int, int> usageCounts = const <int, int>{}, this.error}): _expense = expense,_income = income,_usageCounts = usageCounts,super._();
  

@override@JsonKey() final  CategoryListStatus status;
@override@JsonKey() final  CategoryKind kind;
 final  List<CategoryEntry> _expense;
@override@JsonKey() List<CategoryEntry> get expense {
  if (_expense is EqualUnmodifiableListView) return _expense;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expense);
}

 final  List<CategoryEntry> _income;
@override@JsonKey() List<CategoryEntry> get income {
  if (_income is EqualUnmodifiableListView) return _income;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_income);
}

/// Transactions per category id (delete dialog copy).
 final  Map<int, int> _usageCounts;
/// Transactions per category id (delete dialog copy).
@override@JsonKey() Map<int, int> get usageCounts {
  if (_usageCounts is EqualUnmodifiableMapView) return _usageCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_usageCounts);
}

@override final  Object? error;

/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryListStateCopyWith<_CategoryListState> get copyWith => __$CategoryListStateCopyWithImpl<_CategoryListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryListState&&(identical(other.status, status) || other.status == status)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.expense, _expense)&&const DeepCollectionEquality().equals(other.income, _income)&&const DeepCollectionEquality().equals(other.usageCounts, _usageCounts)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,kind,const DeepCollectionEquality().hash(_expense),const DeepCollectionEquality().hash(_income),const DeepCollectionEquality().hash(_usageCounts),const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'CategoryListState(status: $status, kind: $kind, expense: $expense, income: $income, usageCounts: $usageCounts, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CategoryListStateCopyWith<$Res> implements $CategoryListStateCopyWith<$Res> {
  factory _$CategoryListStateCopyWith(_CategoryListState value, $Res Function(_CategoryListState) _then) = __$CategoryListStateCopyWithImpl;
@override @useResult
$Res call({
 CategoryListStatus status, CategoryKind kind, List<CategoryEntry> expense, List<CategoryEntry> income, Map<int, int> usageCounts, Object? error
});




}
/// @nodoc
class __$CategoryListStateCopyWithImpl<$Res>
    implements _$CategoryListStateCopyWith<$Res> {
  __$CategoryListStateCopyWithImpl(this._self, this._then);

  final _CategoryListState _self;
  final $Res Function(_CategoryListState) _then;

/// Create a copy of CategoryListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? kind = null,Object? expense = null,Object? income = null,Object? usageCounts = null,Object? error = freezed,}) {
  return _then(_CategoryListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CategoryListStatus,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CategoryKind,expense: null == expense ? _self._expense : expense // ignore: cast_nullable_to_non_nullable
as List<CategoryEntry>,income: null == income ? _self._income : income // ignore: cast_nullable_to_non_nullable
as List<CategoryEntry>,usageCounts: null == usageCounts ? _self._usageCounts : usageCounts // ignore: cast_nullable_to_non_nullable
as Map<int, int>,error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
