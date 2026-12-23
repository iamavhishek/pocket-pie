// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeFetched value)?  fetched,TResult Function( HomeMonthChanged value)?  monthChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeFetched() when fetched != null:
return fetched(_that);case HomeMonthChanged() when monthChanged != null:
return monthChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeFetched value)  fetched,required TResult Function( HomeMonthChanged value)  monthChanged,}){
final _that = this;
switch (_that) {
case HomeFetched():
return fetched(_that);case HomeMonthChanged():
return monthChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeFetched value)?  fetched,TResult? Function( HomeMonthChanged value)?  monthChanged,}){
final _that = this;
switch (_that) {
case HomeFetched() when fetched != null:
return fetched(_that);case HomeMonthChanged() when monthChanged != null:
return monthChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,TResult Function( DateTime month)?  monthChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeFetched() when fetched != null:
return fetched();case HomeMonthChanged() when monthChanged != null:
return monthChanged(_that.month);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,required TResult Function( DateTime month)  monthChanged,}) {final _that = this;
switch (_that) {
case HomeFetched():
return fetched();case HomeMonthChanged():
return monthChanged(_that.month);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,TResult? Function( DateTime month)?  monthChanged,}) {final _that = this;
switch (_that) {
case HomeFetched() when fetched != null:
return fetched();case HomeMonthChanged() when monthChanged != null:
return monthChanged(_that.month);case _:
  return null;

}
}

}

/// @nodoc


class HomeFetched implements HomeEvent {
  const HomeFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.fetched()';
}


}




/// @nodoc


class HomeMonthChanged implements HomeEvent {
  const HomeMonthChanged(this.month);
  

 final  DateTime month;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeMonthChangedCopyWith<HomeMonthChanged> get copyWith => _$HomeMonthChangedCopyWithImpl<HomeMonthChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeMonthChanged&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month);
}

@override
String toString() {
    return 'HomeEvent.monthChanged(month: $month)';
}


}

/// @nodoc
abstract mixin class $HomeMonthChangedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $HomeMonthChangedCopyWith(HomeMonthChanged value, $Res Function(HomeMonthChanged) _then) = _$HomeMonthChangedCopyWithImpl;
@useResult
$Res call({
 DateTime month
});




}
/// @nodoc
class _$HomeMonthChangedCopyWithImpl<$Res>
    implements $HomeMonthChangedCopyWith<$Res> {
  _$HomeMonthChangedCopyWithImpl(this._self, this._then);

  final HomeMonthChanged _self;
  final $Res Function(HomeMonthChanged) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? month = null,}) {
  return _then(HomeMonthChanged(
null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$HomeState {

 HomeStatus get status;/// First day of the shown month; null before the first fetch.
 DateTime? get month;/// Sum of all active source balances (not month-bound).
 int get totalBalance; PeriodSummary get summary;/// Expense totals per category, largest first (donut).
 List<CategoryTotal> get spending;/// Income and expense of the shown month and the five before it,
/// oldest first (chart).
 List<MonthTotal> get flow; List<TransactionDetail> get recent; Object? get error;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.totalBalance, _this.totalBalance) || other.totalBalance == _this.totalBalance)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&const DeepCollectionEquality().equals(other.spending, _this.spending)&&const DeepCollectionEquality().equals(other.flow, _this.flow)&&const DeepCollectionEquality().equals(other.recent, _this.recent)&&const DeepCollectionEquality().equals(other.error, _this.error));
}


@override
int get hashCode {
  final _this = this as HomeState;
  return Object.hash(runtimeType,_this.status,_this.month,_this.totalBalance,_this.summary,const DeepCollectionEquality().hash(_this.spending),const DeepCollectionEquality().hash(_this.flow),const DeepCollectionEquality().hash(_this.recent),const DeepCollectionEquality().hash(_this.error));
}

@override
String toString() {
  final _this = this as HomeState;
  return 'HomeState(status: ${_this.status}, month: ${_this.month}, totalBalance: ${_this.totalBalance}, summary: ${_this.summary}, spending: ${_this.spending}, flow: ${_this.flow}, recent: ${_this.recent}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 HomeStatus status, DateTime? month, int totalBalance, PeriodSummary summary, List<CategoryTotal> spending, List<MonthTotal> flow, List<TransactionDetail> recent, Object? error
});


$PeriodSummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? month = freezed,Object? totalBalance = null,Object? summary = null,Object? spending = null,Object? flow = null,Object? recent = null,Object? error = freezed,}) {
  return _then(HomeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HomeStatus,month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime?,totalBalance: null == totalBalance ? _self.totalBalance : totalBalance // ignore: cast_nullable_to_non_nullable
as int,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PeriodSummary,spending: null == spending ? _self.spending : spending // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,flow: null == flow ? _self.flow : flow // ignore: cast_nullable_to_non_nullable
as List<MonthTotal>,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<TransactionDetail>,error: freezed == error ? _self.error : error ,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeriodSummaryCopyWith<$Res> get summary {
  
  return $PeriodSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomeStatus status,  DateTime? month,  int totalBalance,  PeriodSummary summary,  List<CategoryTotal> spending,  List<MonthTotal> flow,  List<TransactionDetail> recent,  Object? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.status,_that.month,_that.totalBalance,_that.summary,_that.spending,_that.flow,_that.recent,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomeStatus status,  DateTime? month,  int totalBalance,  PeriodSummary summary,  List<CategoryTotal> spending,  List<MonthTotal> flow,  List<TransactionDetail> recent,  Object? error)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.status,_that.month,_that.totalBalance,_that.summary,_that.spending,_that.flow,_that.recent,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomeStatus status,  DateTime? month,  int totalBalance,  PeriodSummary summary,  List<CategoryTotal> spending,  List<MonthTotal> flow,  List<TransactionDetail> recent,  Object? error)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.status,_that.month,_that.totalBalance,_that.summary,_that.spending,_that.flow,_that.recent,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState extends HomeState {
  const _HomeState({this.status = HomeStatus.initial, this.month, this.totalBalance = 0, this.summary = const PeriodSummary(income: 0, expense: 0),  List<CategoryTotal> spending = const <CategoryTotal>[],  List<MonthTotal> flow = const <MonthTotal>[],  List<TransactionDetail> recent = const <TransactionDetail>[], this.error}): _spending = spending,_flow = flow,_recent = recent,super._();
  

@override@JsonKey() final  HomeStatus status;
/// First day of the shown month; null before the first fetch.
@override final  DateTime? month;
/// Sum of all active source balances (not month-bound).
@override@JsonKey() final  int totalBalance;
@override@JsonKey() final  PeriodSummary summary;
/// Expense totals per category, largest first (donut).
 final  List<CategoryTotal> _spending;
/// Expense totals per category, largest first (donut).
@override@JsonKey() List<CategoryTotal> get spending {
  if (_spending is EqualUnmodifiableListView) return _spending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spending);
}

/// Income and expense of the shown month and the five before it,
/// oldest first (chart).
 final  List<MonthTotal> _flow;
/// Income and expense of the shown month and the five before it,
/// oldest first (chart).
@override@JsonKey() List<MonthTotal> get flow {
  if (_flow is EqualUnmodifiableListView) return _flow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flow);
}

 final  List<TransactionDetail> _recent;
@override@JsonKey() List<TransactionDetail> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}

@override final  Object? error;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.status, status) || other.status == status)&&(identical(other.month, month) || other.month == month)&&(identical(other.totalBalance, totalBalance) || other.totalBalance == totalBalance)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.spending, _spending)&&const DeepCollectionEquality().equals(other.flow, _flow)&&const DeepCollectionEquality().equals(other.recent, _recent)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,month,totalBalance,summary,const DeepCollectionEquality().hash(_spending),const DeepCollectionEquality().hash(_flow),const DeepCollectionEquality().hash(_recent),const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'HomeState(status: $status, month: $month, totalBalance: $totalBalance, summary: $summary, spending: $spending, flow: $flow, recent: $recent, error: $error)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 HomeStatus status, DateTime? month, int totalBalance, PeriodSummary summary, List<CategoryTotal> spending, List<MonthTotal> flow, List<TransactionDetail> recent, Object? error
});


@override $PeriodSummaryCopyWith<$Res> get summary;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? month = freezed,Object? totalBalance = null,Object? summary = null,Object? spending = null,Object? flow = null,Object? recent = null,Object? error = freezed,}) {
  return _then(_HomeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HomeStatus,month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime?,totalBalance: null == totalBalance ? _self.totalBalance : totalBalance // ignore: cast_nullable_to_non_nullable
as int,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PeriodSummary,spending: null == spending ? _self._spending : spending // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,flow: null == flow ? _self._flow : flow // ignore: cast_nullable_to_non_nullable
as List<MonthTotal>,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<TransactionDetail>,error: freezed == error ? _self.error : error ,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeriodSummaryCopyWith<$Res> get summary {
  
  return $PeriodSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
