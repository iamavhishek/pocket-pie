// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'db_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SourceWithBalance {

 SourceEntry get source; int get balance;/// Latest transaction from or to this source; null when unused.
 DateTime? get lastUsedAt;
/// Create a copy of SourceWithBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceWithBalanceCopyWith<SourceWithBalance> get copyWith => _$SourceWithBalanceCopyWithImpl<SourceWithBalance>(this as SourceWithBalance, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceWithBalance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceWithBalance&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.lastUsedAt, _this.lastUsedAt) || other.lastUsedAt == _this.lastUsedAt));
}


@override
int get hashCode {
  final _this = this as SourceWithBalance;
  return Object.hash(runtimeType,_this.source,_this.balance,_this.lastUsedAt);
}

@override
String toString() {
  final _this = this as SourceWithBalance;
  return 'SourceWithBalance(source: ${_this.source}, balance: ${_this.balance}, lastUsedAt: ${_this.lastUsedAt})';
}


}

/// @nodoc
abstract mixin class $SourceWithBalanceCopyWith<$Res>  {
  factory $SourceWithBalanceCopyWith(SourceWithBalance value, $Res Function(SourceWithBalance) _then) = _$SourceWithBalanceCopyWithImpl;
@useResult
$Res call({
 SourceEntry source, int balance, DateTime? lastUsedAt
});




}
/// @nodoc
class _$SourceWithBalanceCopyWithImpl<$Res>
    implements $SourceWithBalanceCopyWith<$Res> {
  _$SourceWithBalanceCopyWithImpl(this._self, this._then);

  final SourceWithBalance _self;
  final $Res Function(SourceWithBalance) _then;

/// Create a copy of SourceWithBalance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? balance = null,Object? lastUsedAt = freezed,}) {
  return _then(SourceWithBalance(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceEntry,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceWithBalance].
extension SourceWithBalancePatterns on SourceWithBalance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceWithBalance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceWithBalance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceWithBalance value)  $default,){
final _that = this;
switch (_that) {
case _SourceWithBalance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceWithBalance value)?  $default,){
final _that = this;
switch (_that) {
case _SourceWithBalance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SourceEntry source,  int balance,  DateTime? lastUsedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceWithBalance() when $default != null:
return $default(_that.source,_that.balance,_that.lastUsedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SourceEntry source,  int balance,  DateTime? lastUsedAt)  $default,) {final _that = this;
switch (_that) {
case _SourceWithBalance():
return $default(_that.source,_that.balance,_that.lastUsedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SourceEntry source,  int balance,  DateTime? lastUsedAt)?  $default,) {final _that = this;
switch (_that) {
case _SourceWithBalance() when $default != null:
return $default(_that.source,_that.balance,_that.lastUsedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SourceWithBalance implements SourceWithBalance {
  const _SourceWithBalance({required this.source, required this.balance, this.lastUsedAt});
  

@override final  SourceEntry source;
@override final  int balance;
/// Latest transaction from or to this source; null when unused.
@override final  DateTime? lastUsedAt;

/// Create a copy of SourceWithBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceWithBalanceCopyWith<_SourceWithBalance> get copyWith => __$SourceWithBalanceCopyWithImpl<_SourceWithBalance>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceWithBalance&&(identical(other.source, source) || other.source == source)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,balance,lastUsedAt);
}

@override
String toString() {
    return 'SourceWithBalance(source: $source, balance: $balance, lastUsedAt: $lastUsedAt)';
}


}

/// @nodoc
abstract mixin class _$SourceWithBalanceCopyWith<$Res> implements $SourceWithBalanceCopyWith<$Res> {
  factory _$SourceWithBalanceCopyWith(_SourceWithBalance value, $Res Function(_SourceWithBalance) _then) = __$SourceWithBalanceCopyWithImpl;
@override @useResult
$Res call({
 SourceEntry source, int balance, DateTime? lastUsedAt
});




}
/// @nodoc
class __$SourceWithBalanceCopyWithImpl<$Res>
    implements _$SourceWithBalanceCopyWith<$Res> {
  __$SourceWithBalanceCopyWithImpl(this._self, this._then);

  final _SourceWithBalance _self;
  final $Res Function(_SourceWithBalance) _then;

/// Create a copy of SourceWithBalance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? balance = null,Object? lastUsedAt = freezed,}) {
  return _then(_SourceWithBalance(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceEntry,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$PeriodSummary {

 int get income; int get expense;
/// Create a copy of PeriodSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeriodSummaryCopyWith<PeriodSummary> get copyWith => _$PeriodSummaryCopyWithImpl<PeriodSummary>(this as PeriodSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PeriodSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeriodSummary&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense));
}


@override
int get hashCode {
  final _this = this as PeriodSummary;
  return Object.hash(runtimeType,_this.income,_this.expense);
}

@override
String toString() {
  final _this = this as PeriodSummary;
  return 'PeriodSummary(income: ${_this.income}, expense: ${_this.expense})';
}


}

/// @nodoc
abstract mixin class $PeriodSummaryCopyWith<$Res>  {
  factory $PeriodSummaryCopyWith(PeriodSummary value, $Res Function(PeriodSummary) _then) = _$PeriodSummaryCopyWithImpl;
@useResult
$Res call({
 int income, int expense
});




}
/// @nodoc
class _$PeriodSummaryCopyWithImpl<$Res>
    implements $PeriodSummaryCopyWith<$Res> {
  _$PeriodSummaryCopyWithImpl(this._self, this._then);

  final PeriodSummary _self;
  final $Res Function(PeriodSummary) _then;

/// Create a copy of PeriodSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? income = null,Object? expense = null,}) {
  return _then(PeriodSummary(
income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PeriodSummary].
extension PeriodSummaryPatterns on PeriodSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeriodSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeriodSummary value)  $default,){
final _that = this;
switch (_that) {
case _PeriodSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeriodSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int income,  int expense)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
return $default(_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int income,  int expense)  $default,) {final _that = this;
switch (_that) {
case _PeriodSummary():
return $default(_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int income,  int expense)?  $default,) {final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
return $default(_that.income,_that.expense);case _:
  return null;

}
}

}

/// @nodoc


class _PeriodSummary extends PeriodSummary {
  const _PeriodSummary({required this.income, required this.expense}): super._();
  

@override final  int income;
@override final  int expense;

/// Create a copy of PeriodSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeriodSummaryCopyWith<_PeriodSummary> get copyWith => __$PeriodSummaryCopyWithImpl<_PeriodSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeriodSummary&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode {
    return Object.hash(runtimeType,income,expense);
}

@override
String toString() {
    return 'PeriodSummary(income: $income, expense: $expense)';
}


}

/// @nodoc
abstract mixin class _$PeriodSummaryCopyWith<$Res> implements $PeriodSummaryCopyWith<$Res> {
  factory _$PeriodSummaryCopyWith(_PeriodSummary value, $Res Function(_PeriodSummary) _then) = __$PeriodSummaryCopyWithImpl;
@override @useResult
$Res call({
 int income, int expense
});




}
/// @nodoc
class __$PeriodSummaryCopyWithImpl<$Res>
    implements _$PeriodSummaryCopyWith<$Res> {
  __$PeriodSummaryCopyWithImpl(this._self, this._then);

  final _PeriodSummary _self;
  final $Res Function(_PeriodSummary) _then;

/// Create a copy of PeriodSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? income = null,Object? expense = null,}) {
  return _then(_PeriodSummary(
income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CategoryTotal {

 CategoryEntry? get category; int get total; int get count;
/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTotalCopyWith<CategoryTotal> get copyWith => _$CategoryTotalCopyWithImpl<CategoryTotal>(this as CategoryTotal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTotal&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as CategoryTotal;
  return Object.hash(runtimeType,_this.category,_this.total,_this.count);
}

@override
String toString() {
  final _this = this as CategoryTotal;
  return 'CategoryTotal(category: ${_this.category}, total: ${_this.total}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $CategoryTotalCopyWith<$Res>  {
  factory $CategoryTotalCopyWith(CategoryTotal value, $Res Function(CategoryTotal) _then) = _$CategoryTotalCopyWithImpl;
@useResult
$Res call({
 CategoryEntry? category, int total, int count
});




}
/// @nodoc
class _$CategoryTotalCopyWithImpl<$Res>
    implements $CategoryTotalCopyWith<$Res> {
  _$CategoryTotalCopyWithImpl(this._self, this._then);

  final CategoryTotal _self;
  final $Res Function(CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = freezed,Object? total = null,Object? count = null,}) {
  return _then(CategoryTotal(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntry?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTotal].
extension CategoryTotalPatterns on CategoryTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTotal value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTotal value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryEntry? category,  int total,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.category,_that.total,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryEntry? category,  int total,  int count)  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal():
return $default(_that.category,_that.total,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryEntry? category,  int total,  int count)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.category,_that.total,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryTotal implements CategoryTotal {
  const _CategoryTotal({required this.category, required this.total, required this.count});
  

@override final  CategoryEntry? category;
@override final  int total;
@override final  int count;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTotalCopyWith<_CategoryTotal> get copyWith => __$CategoryTotalCopyWithImpl<_CategoryTotal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTotal&&(identical(other.category, category) || other.category == category)&&(identical(other.total, total) || other.total == total)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category,total,count);
}

@override
String toString() {
    return 'CategoryTotal(category: $category, total: $total, count: $count)';
}


}

/// @nodoc
abstract mixin class _$CategoryTotalCopyWith<$Res> implements $CategoryTotalCopyWith<$Res> {
  factory _$CategoryTotalCopyWith(_CategoryTotal value, $Res Function(_CategoryTotal) _then) = __$CategoryTotalCopyWithImpl;
@override @useResult
$Res call({
 CategoryEntry? category, int total, int count
});




}
/// @nodoc
class __$CategoryTotalCopyWithImpl<$Res>
    implements _$CategoryTotalCopyWith<$Res> {
  __$CategoryTotalCopyWithImpl(this._self, this._then);

  final _CategoryTotal _self;
  final $Res Function(_CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = freezed,Object? total = null,Object? count = null,}) {
  return _then(_CategoryTotal(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntry?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DailyTotal {

 DateTime get day; int get income; int get expense;
/// Create a copy of DailyTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyTotalCopyWith<DailyTotal> get copyWith => _$DailyTotalCopyWithImpl<DailyTotal>(this as DailyTotal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyTotal&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense));
}


@override
int get hashCode {
  final _this = this as DailyTotal;
  return Object.hash(runtimeType,_this.day,_this.income,_this.expense);
}

@override
String toString() {
  final _this = this as DailyTotal;
  return 'DailyTotal(day: ${_this.day}, income: ${_this.income}, expense: ${_this.expense})';
}


}

/// @nodoc
abstract mixin class $DailyTotalCopyWith<$Res>  {
  factory $DailyTotalCopyWith(DailyTotal value, $Res Function(DailyTotal) _then) = _$DailyTotalCopyWithImpl;
@useResult
$Res call({
 DateTime day, int income, int expense
});




}
/// @nodoc
class _$DailyTotalCopyWithImpl<$Res>
    implements $DailyTotalCopyWith<$Res> {
  _$DailyTotalCopyWithImpl(this._self, this._then);

  final DailyTotal _self;
  final $Res Function(DailyTotal) _then;

/// Create a copy of DailyTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? income = null,Object? expense = null,}) {
  return _then(DailyTotal(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyTotal].
extension DailyTotalPatterns on DailyTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyTotal value)  $default,){
final _that = this;
switch (_that) {
case _DailyTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyTotal value)?  $default,){
final _that = this;
switch (_that) {
case _DailyTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  int income,  int expense)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyTotal() when $default != null:
return $default(_that.day,_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  int income,  int expense)  $default,) {final _that = this;
switch (_that) {
case _DailyTotal():
return $default(_that.day,_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  int income,  int expense)?  $default,) {final _that = this;
switch (_that) {
case _DailyTotal() when $default != null:
return $default(_that.day,_that.income,_that.expense);case _:
  return null;

}
}

}

/// @nodoc


class _DailyTotal implements DailyTotal {
  const _DailyTotal({required this.day, required this.income, required this.expense});
  

@override final  DateTime day;
@override final  int income;
@override final  int expense;

/// Create a copy of DailyTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyTotalCopyWith<_DailyTotal> get copyWith => __$DailyTotalCopyWithImpl<_DailyTotal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyTotal&&(identical(other.day, day) || other.day == day)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,income,expense);
}

@override
String toString() {
    return 'DailyTotal(day: $day, income: $income, expense: $expense)';
}


}

/// @nodoc
abstract mixin class _$DailyTotalCopyWith<$Res> implements $DailyTotalCopyWith<$Res> {
  factory _$DailyTotalCopyWith(_DailyTotal value, $Res Function(_DailyTotal) _then) = __$DailyTotalCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, int income, int expense
});




}
/// @nodoc
class __$DailyTotalCopyWithImpl<$Res>
    implements _$DailyTotalCopyWith<$Res> {
  __$DailyTotalCopyWithImpl(this._self, this._then);

  final _DailyTotal _self;
  final $Res Function(_DailyTotal) _then;

/// Create a copy of DailyTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? income = null,Object? expense = null,}) {
  return _then(_DailyTotal(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TransactionDetail {

 TransactionEntry get transaction; SourceEntry get source; SourceEntry? get toSource; CategoryEntry? get category;
/// Create a copy of TransactionDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDetailCopyWith<TransactionDetail> get copyWith => _$TransactionDetailCopyWithImpl<TransactionDetail>(this as TransactionDetail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetail&&(identical(other.transaction, _this.transaction) || other.transaction == _this.transaction)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.toSource, _this.toSource) || other.toSource == _this.toSource)&&(identical(other.category, _this.category) || other.category == _this.category));
}


@override
int get hashCode {
  final _this = this as TransactionDetail;
  return Object.hash(runtimeType,_this.transaction,_this.source,_this.toSource,_this.category);
}

@override
String toString() {
  final _this = this as TransactionDetail;
  return 'TransactionDetail(transaction: ${_this.transaction}, source: ${_this.source}, toSource: ${_this.toSource}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $TransactionDetailCopyWith<$Res>  {
  factory $TransactionDetailCopyWith(TransactionDetail value, $Res Function(TransactionDetail) _then) = _$TransactionDetailCopyWithImpl;
@useResult
$Res call({
 TransactionEntry transaction, SourceEntry source, SourceEntry? toSource, CategoryEntry? category
});




}
/// @nodoc
class _$TransactionDetailCopyWithImpl<$Res>
    implements $TransactionDetailCopyWith<$Res> {
  _$TransactionDetailCopyWithImpl(this._self, this._then);

  final TransactionDetail _self;
  final $Res Function(TransactionDetail) _then;

/// Create a copy of TransactionDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transaction = null,Object? source = null,Object? toSource = freezed,Object? category = freezed,}) {
  return _then(TransactionDetail(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntry,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceEntry,toSource: freezed == toSource ? _self.toSource : toSource // ignore: cast_nullable_to_non_nullable
as SourceEntry?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntry?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionDetail].
extension TransactionDetailPatterns on TransactionDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionDetail value)  $default,){
final _that = this;
switch (_that) {
case _TransactionDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionDetail value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionEntry transaction,  SourceEntry source,  SourceEntry? toSource,  CategoryEntry? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDetail() when $default != null:
return $default(_that.transaction,_that.source,_that.toSource,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionEntry transaction,  SourceEntry source,  SourceEntry? toSource,  CategoryEntry? category)  $default,) {final _that = this;
switch (_that) {
case _TransactionDetail():
return $default(_that.transaction,_that.source,_that.toSource,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionEntry transaction,  SourceEntry source,  SourceEntry? toSource,  CategoryEntry? category)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDetail() when $default != null:
return $default(_that.transaction,_that.source,_that.toSource,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDetail implements TransactionDetail {
  const _TransactionDetail({required this.transaction, required this.source, this.toSource, this.category});
  

@override final  TransactionEntry transaction;
@override final  SourceEntry source;
@override final  SourceEntry? toSource;
@override final  CategoryEntry? category;

/// Create a copy of TransactionDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDetailCopyWith<_TransactionDetail> get copyWith => __$TransactionDetailCopyWithImpl<_TransactionDetail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDetail&&(identical(other.transaction, transaction) || other.transaction == transaction)&&(identical(other.source, source) || other.source == source)&&(identical(other.toSource, toSource) || other.toSource == toSource)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transaction,source,toSource,category);
}

@override
String toString() {
    return 'TransactionDetail(transaction: $transaction, source: $source, toSource: $toSource, category: $category)';
}


}

/// @nodoc
abstract mixin class _$TransactionDetailCopyWith<$Res> implements $TransactionDetailCopyWith<$Res> {
  factory _$TransactionDetailCopyWith(_TransactionDetail value, $Res Function(_TransactionDetail) _then) = __$TransactionDetailCopyWithImpl;
@override @useResult
$Res call({
 TransactionEntry transaction, SourceEntry source, SourceEntry? toSource, CategoryEntry? category
});




}
/// @nodoc
class __$TransactionDetailCopyWithImpl<$Res>
    implements _$TransactionDetailCopyWith<$Res> {
  __$TransactionDetailCopyWithImpl(this._self, this._then);

  final _TransactionDetail _self;
  final $Res Function(_TransactionDetail) _then;

/// Create a copy of TransactionDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transaction = null,Object? source = null,Object? toSource = freezed,Object? category = freezed,}) {
  return _then(_TransactionDetail(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntry,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SourceEntry,toSource: freezed == toSource ? _self.toSource : toSource // ignore: cast_nullable_to_non_nullable
as SourceEntry?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntry?,
  ));
}


}

/// @nodoc
mixin _$TransactionDraft {

 TransactionType get type; int get amount; int get sourceId; DateTime get occurredAt; int? get toSourceId; int? get categoryId; String? get note;
/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDraftCopyWith<TransactionDraft> get copyWith => _$TransactionDraftCopyWithImpl<TransactionDraft>(this as TransactionDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDraft&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.toSourceId, _this.toSourceId) || other.toSourceId == _this.toSourceId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as TransactionDraft;
  return Object.hash(runtimeType,_this.type,_this.amount,_this.sourceId,_this.occurredAt,_this.toSourceId,_this.categoryId,_this.note);
}

@override
String toString() {
  final _this = this as TransactionDraft;
  return 'TransactionDraft(type: ${_this.type}, amount: ${_this.amount}, sourceId: ${_this.sourceId}, occurredAt: ${_this.occurredAt}, toSourceId: ${_this.toSourceId}, categoryId: ${_this.categoryId}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TransactionDraftCopyWith<$Res>  {
  factory $TransactionDraftCopyWith(TransactionDraft value, $Res Function(TransactionDraft) _then) = _$TransactionDraftCopyWithImpl;
@useResult
$Res call({
 TransactionType type, int amount, int sourceId, DateTime occurredAt, int? toSourceId, int? categoryId, String? note
});




}
/// @nodoc
class _$TransactionDraftCopyWithImpl<$Res>
    implements $TransactionDraftCopyWith<$Res> {
  _$TransactionDraftCopyWithImpl(this._self, this._then);

  final TransactionDraft _self;
  final $Res Function(TransactionDraft) _then;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? amount = null,Object? sourceId = null,Object? occurredAt = null,Object? toSourceId = freezed,Object? categoryId = freezed,Object? note = freezed,}) {
  return _then(TransactionDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,toSourceId: freezed == toSourceId ? _self.toSourceId : toSourceId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionDraft].
extension TransactionDraftPatterns on TransactionDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionDraft value)  $default,){
final _that = this;
switch (_that) {
case _TransactionDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionDraft value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type,  int amount,  int sourceId,  DateTime occurredAt,  int? toSourceId,  int? categoryId,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
return $default(_that.type,_that.amount,_that.sourceId,_that.occurredAt,_that.toSourceId,_that.categoryId,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type,  int amount,  int sourceId,  DateTime occurredAt,  int? toSourceId,  int? categoryId,  String? note)  $default,) {final _that = this;
switch (_that) {
case _TransactionDraft():
return $default(_that.type,_that.amount,_that.sourceId,_that.occurredAt,_that.toSourceId,_that.categoryId,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type,  int amount,  int sourceId,  DateTime occurredAt,  int? toSourceId,  int? categoryId,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
return $default(_that.type,_that.amount,_that.sourceId,_that.occurredAt,_that.toSourceId,_that.categoryId,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDraft implements TransactionDraft {
  const _TransactionDraft({required this.type, required this.amount, required this.sourceId, required this.occurredAt, this.toSourceId, this.categoryId, this.note});
  

@override final  TransactionType type;
@override final  int amount;
@override final  int sourceId;
@override final  DateTime occurredAt;
@override final  int? toSourceId;
@override final  int? categoryId;
@override final  String? note;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDraftCopyWith<_TransactionDraft> get copyWith => __$TransactionDraftCopyWithImpl<_TransactionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDraft&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.toSourceId, toSourceId) || other.toSourceId == toSourceId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,amount,sourceId,occurredAt,toSourceId,categoryId,note);
}

@override
String toString() {
    return 'TransactionDraft(type: $type, amount: $amount, sourceId: $sourceId, occurredAt: $occurredAt, toSourceId: $toSourceId, categoryId: $categoryId, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TransactionDraftCopyWith<$Res> implements $TransactionDraftCopyWith<$Res> {
  factory _$TransactionDraftCopyWith(_TransactionDraft value, $Res Function(_TransactionDraft) _then) = __$TransactionDraftCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type, int amount, int sourceId, DateTime occurredAt, int? toSourceId, int? categoryId, String? note
});




}
/// @nodoc
class __$TransactionDraftCopyWithImpl<$Res>
    implements _$TransactionDraftCopyWith<$Res> {
  __$TransactionDraftCopyWithImpl(this._self, this._then);

  final _TransactionDraft _self;
  final $Res Function(_TransactionDraft) _then;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? amount = null,Object? sourceId = null,Object? occurredAt = null,Object? toSourceId = freezed,Object? categoryId = freezed,Object? note = freezed,}) {
  return _then(_TransactionDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,toSourceId: freezed == toSourceId ? _self.toSourceId : toSourceId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$TransactionFilter {

 Set<TransactionType> get types; Set<int> get categoryIds; Set<int> get sourceIds; DateTime? get from; DateTime? get to; int? get minAmount; int? get maxAmount; String? get query; TransactionSort get sort; int? get limit; int get offset;
/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<TransactionFilter> get copyWith => _$TransactionFilterCopyWithImpl<TransactionFilter>(this as TransactionFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFilter&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.categoryIds, _this.categoryIds)&&const DeepCollectionEquality().equals(other.sourceIds, _this.sourceIds)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.minAmount, _this.minAmount) || other.minAmount == _this.minAmount)&&(identical(other.maxAmount, _this.maxAmount) || other.maxAmount == _this.maxAmount)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}


@override
int get hashCode {
  final _this = this as TransactionFilter;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.categoryIds),const DeepCollectionEquality().hash(_this.sourceIds),_this.from,_this.to,_this.minAmount,_this.maxAmount,_this.query,_this.sort,_this.limit,_this.offset);
}

@override
String toString() {
  final _this = this as TransactionFilter;
  return 'TransactionFilter(types: ${_this.types}, categoryIds: ${_this.categoryIds}, sourceIds: ${_this.sourceIds}, from: ${_this.from}, to: ${_this.to}, minAmount: ${_this.minAmount}, maxAmount: ${_this.maxAmount}, query: ${_this.query}, sort: ${_this.sort}, limit: ${_this.limit}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $TransactionFilterCopyWith<$Res>  {
  factory $TransactionFilterCopyWith(TransactionFilter value, $Res Function(TransactionFilter) _then) = _$TransactionFilterCopyWithImpl;
@useResult
$Res call({
 Set<TransactionType> types, Set<int> categoryIds, Set<int> sourceIds, DateTime? from, DateTime? to, int? minAmount, int? maxAmount, String? query, TransactionSort sort, int? limit, int offset
});




}
/// @nodoc
class _$TransactionFilterCopyWithImpl<$Res>
    implements $TransactionFilterCopyWith<$Res> {
  _$TransactionFilterCopyWithImpl(this._self, this._then);

  final TransactionFilter _self;
  final $Res Function(TransactionFilter) _then;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? types = null,Object? categoryIds = null,Object? sourceIds = null,Object? from = freezed,Object? to = freezed,Object? minAmount = freezed,Object? maxAmount = freezed,Object? query = freezed,Object? sort = null,Object? limit = freezed,Object? offset = null,}) {
  return _then(TransactionFilter(
types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Set<TransactionType>,categoryIds: null == categoryIds ? _self.categoryIds : categoryIds // ignore: cast_nullable_to_non_nullable
as Set<int>,sourceIds: null == sourceIds ? _self.sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as Set<int>,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,maxAmount: freezed == maxAmount ? _self.maxAmount : maxAmount // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as TransactionSort,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionFilter].
extension TransactionFilterPatterns on TransactionFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionFilter value)  $default,){
final _that = this;
switch (_that) {
case _TransactionFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionFilter value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<TransactionType> types,  Set<int> categoryIds,  Set<int> sourceIds,  DateTime? from,  DateTime? to,  int? minAmount,  int? maxAmount,  String? query,  TransactionSort sort,  int? limit,  int offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
return $default(_that.types,_that.categoryIds,_that.sourceIds,_that.from,_that.to,_that.minAmount,_that.maxAmount,_that.query,_that.sort,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<TransactionType> types,  Set<int> categoryIds,  Set<int> sourceIds,  DateTime? from,  DateTime? to,  int? minAmount,  int? maxAmount,  String? query,  TransactionSort sort,  int? limit,  int offset)  $default,) {final _that = this;
switch (_that) {
case _TransactionFilter():
return $default(_that.types,_that.categoryIds,_that.sourceIds,_that.from,_that.to,_that.minAmount,_that.maxAmount,_that.query,_that.sort,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<TransactionType> types,  Set<int> categoryIds,  Set<int> sourceIds,  DateTime? from,  DateTime? to,  int? minAmount,  int? maxAmount,  String? query,  TransactionSort sort,  int? limit,  int offset)?  $default,) {final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
return $default(_that.types,_that.categoryIds,_that.sourceIds,_that.from,_that.to,_that.minAmount,_that.maxAmount,_that.query,_that.sort,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionFilter implements TransactionFilter {
  const _TransactionFilter({ Set<TransactionType> types = const <TransactionType>{},  Set<int> categoryIds = const <int>{},  Set<int> sourceIds = const <int>{}, this.from, this.to, this.minAmount, this.maxAmount, this.query, this.sort = TransactionSort.newest, this.limit, this.offset = 0}): _types = types,_categoryIds = categoryIds,_sourceIds = sourceIds;
  

 final  Set<TransactionType> _types;
@override@JsonKey() Set<TransactionType> get types {
  if (_types is EqualUnmodifiableSetView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_types);
}

 final  Set<int> _categoryIds;
@override@JsonKey() Set<int> get categoryIds {
  if (_categoryIds is EqualUnmodifiableSetView) return _categoryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_categoryIds);
}

 final  Set<int> _sourceIds;
@override@JsonKey() Set<int> get sourceIds {
  if (_sourceIds is EqualUnmodifiableSetView) return _sourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_sourceIds);
}

@override final  DateTime? from;
@override final  DateTime? to;
@override final  int? minAmount;
@override final  int? maxAmount;
@override final  String? query;
@override@JsonKey() final  TransactionSort sort;
@override final  int? limit;
@override@JsonKey() final  int offset;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionFilterCopyWith<_TransactionFilter> get copyWith => __$TransactionFilterCopyWithImpl<_TransactionFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionFilter&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.categoryIds, _categoryIds)&&const DeepCollectionEquality().equals(other.sourceIds, _sourceIds)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.maxAmount, maxAmount) || other.maxAmount == maxAmount)&&(identical(other.query, query) || other.query == query)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_categoryIds),const DeepCollectionEquality().hash(_sourceIds),from,to,minAmount,maxAmount,query,sort,limit,offset);
}

@override
String toString() {
    return 'TransactionFilter(types: $types, categoryIds: $categoryIds, sourceIds: $sourceIds, from: $from, to: $to, minAmount: $minAmount, maxAmount: $maxAmount, query: $query, sort: $sort, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$TransactionFilterCopyWith<$Res> implements $TransactionFilterCopyWith<$Res> {
  factory _$TransactionFilterCopyWith(_TransactionFilter value, $Res Function(_TransactionFilter) _then) = __$TransactionFilterCopyWithImpl;
@override @useResult
$Res call({
 Set<TransactionType> types, Set<int> categoryIds, Set<int> sourceIds, DateTime? from, DateTime? to, int? minAmount, int? maxAmount, String? query, TransactionSort sort, int? limit, int offset
});




}
/// @nodoc
class __$TransactionFilterCopyWithImpl<$Res>
    implements _$TransactionFilterCopyWith<$Res> {
  __$TransactionFilterCopyWithImpl(this._self, this._then);

  final _TransactionFilter _self;
  final $Res Function(_TransactionFilter) _then;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? types = null,Object? categoryIds = null,Object? sourceIds = null,Object? from = freezed,Object? to = freezed,Object? minAmount = freezed,Object? maxAmount = freezed,Object? query = freezed,Object? sort = null,Object? limit = freezed,Object? offset = null,}) {
  return _then(_TransactionFilter(
types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Set<TransactionType>,categoryIds: null == categoryIds ? _self._categoryIds : categoryIds // ignore: cast_nullable_to_non_nullable
as Set<int>,sourceIds: null == sourceIds ? _self._sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as Set<int>,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as int?,maxAmount: freezed == maxAmount ? _self.maxAmount : maxAmount // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as TransactionSort,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$StarterCategory {

 String get name; CategoryKind get kind; String get icon; int get color; bool get selectedByDefault;
/// Create a copy of StarterCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StarterCategoryCopyWith<StarterCategory> get copyWith => _$StarterCategoryCopyWithImpl<StarterCategory>(this as StarterCategory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StarterCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StarterCategory&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.selectedByDefault, _this.selectedByDefault) || other.selectedByDefault == _this.selectedByDefault));
}


@override
int get hashCode {
  final _this = this as StarterCategory;
  return Object.hash(runtimeType,_this.name,_this.kind,_this.icon,_this.color,_this.selectedByDefault);
}

@override
String toString() {
  final _this = this as StarterCategory;
  return 'StarterCategory(name: ${_this.name}, kind: ${_this.kind}, icon: ${_this.icon}, color: ${_this.color}, selectedByDefault: ${_this.selectedByDefault})';
}


}

/// @nodoc
abstract mixin class $StarterCategoryCopyWith<$Res>  {
  factory $StarterCategoryCopyWith(StarterCategory value, $Res Function(StarterCategory) _then) = _$StarterCategoryCopyWithImpl;
@useResult
$Res call({
 String name, CategoryKind kind, String icon, int color, bool selectedByDefault
});




}
/// @nodoc
class _$StarterCategoryCopyWithImpl<$Res>
    implements $StarterCategoryCopyWith<$Res> {
  _$StarterCategoryCopyWithImpl(this._self, this._then);

  final StarterCategory _self;
  final $Res Function(StarterCategory) _then;

/// Create a copy of StarterCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? kind = null,Object? icon = null,Object? color = null,Object? selectedByDefault = null,}) {
  return _then(StarterCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CategoryKind,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,selectedByDefault: null == selectedByDefault ? _self.selectedByDefault : selectedByDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StarterCategory].
extension StarterCategoryPatterns on StarterCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StarterCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StarterCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StarterCategory value)  $default,){
final _that = this;
switch (_that) {
case _StarterCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StarterCategory value)?  $default,){
final _that = this;
switch (_that) {
case _StarterCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  CategoryKind kind,  String icon,  int color,  bool selectedByDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StarterCategory() when $default != null:
return $default(_that.name,_that.kind,_that.icon,_that.color,_that.selectedByDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  CategoryKind kind,  String icon,  int color,  bool selectedByDefault)  $default,) {final _that = this;
switch (_that) {
case _StarterCategory():
return $default(_that.name,_that.kind,_that.icon,_that.color,_that.selectedByDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  CategoryKind kind,  String icon,  int color,  bool selectedByDefault)?  $default,) {final _that = this;
switch (_that) {
case _StarterCategory() when $default != null:
return $default(_that.name,_that.kind,_that.icon,_that.color,_that.selectedByDefault);case _:
  return null;

}
}

}

/// @nodoc


class _StarterCategory implements StarterCategory {
  const _StarterCategory({required this.name, required this.kind, required this.icon, required this.color, required this.selectedByDefault});
  

@override final  String name;
@override final  CategoryKind kind;
@override final  String icon;
@override final  int color;
@override final  bool selectedByDefault;

/// Create a copy of StarterCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StarterCategoryCopyWith<_StarterCategory> get copyWith => __$StarterCategoryCopyWithImpl<_StarterCategory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StarterCategory&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.selectedByDefault, selectedByDefault) || other.selectedByDefault == selectedByDefault));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,kind,icon,color,selectedByDefault);
}

@override
String toString() {
    return 'StarterCategory(name: $name, kind: $kind, icon: $icon, color: $color, selectedByDefault: $selectedByDefault)';
}


}

/// @nodoc
abstract mixin class _$StarterCategoryCopyWith<$Res> implements $StarterCategoryCopyWith<$Res> {
  factory _$StarterCategoryCopyWith(_StarterCategory value, $Res Function(_StarterCategory) _then) = __$StarterCategoryCopyWithImpl;
@override @useResult
$Res call({
 String name, CategoryKind kind, String icon, int color, bool selectedByDefault
});




}
/// @nodoc
class __$StarterCategoryCopyWithImpl<$Res>
    implements _$StarterCategoryCopyWith<$Res> {
  __$StarterCategoryCopyWithImpl(this._self, this._then);

  final _StarterCategory _self;
  final $Res Function(_StarterCategory) _then;

/// Create a copy of StarterCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? kind = null,Object? icon = null,Object? color = null,Object? selectedByDefault = null,}) {
  return _then(_StarterCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CategoryKind,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,selectedByDefault: null == selectedByDefault ? _self.selectedByDefault : selectedByDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$OnboardingSetup {

 String get currencyCode; String get currencySymbol; String get sourceName; SourceType get sourceType; int get openingBalance; List<StarterCategory> get categories; bool get reminderEnabled; int get reminderMinutes;
/// Create a copy of OnboardingSetup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingSetupCopyWith<OnboardingSetup> get copyWith => _$OnboardingSetupCopyWithImpl<OnboardingSetup>(this as OnboardingSetup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingSetup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingSetup&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.openingBalance, _this.openingBalance) || other.openingBalance == _this.openingBalance)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.reminderEnabled, _this.reminderEnabled) || other.reminderEnabled == _this.reminderEnabled)&&(identical(other.reminderMinutes, _this.reminderMinutes) || other.reminderMinutes == _this.reminderMinutes));
}


@override
int get hashCode {
  final _this = this as OnboardingSetup;
  return Object.hash(runtimeType,_this.currencyCode,_this.currencySymbol,_this.sourceName,_this.sourceType,_this.openingBalance,const DeepCollectionEquality().hash(_this.categories),_this.reminderEnabled,_this.reminderMinutes);
}

@override
String toString() {
  final _this = this as OnboardingSetup;
  return 'OnboardingSetup(currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, sourceName: ${_this.sourceName}, sourceType: ${_this.sourceType}, openingBalance: ${_this.openingBalance}, categories: ${_this.categories}, reminderEnabled: ${_this.reminderEnabled}, reminderMinutes: ${_this.reminderMinutes})';
}


}

/// @nodoc
abstract mixin class $OnboardingSetupCopyWith<$Res>  {
  factory $OnboardingSetupCopyWith(OnboardingSetup value, $Res Function(OnboardingSetup) _then) = _$OnboardingSetupCopyWithImpl;
@useResult
$Res call({
 String currencyCode, String currencySymbol, String sourceName, SourceType sourceType, int openingBalance, List<StarterCategory> categories, bool reminderEnabled, int reminderMinutes
});




}
/// @nodoc
class _$OnboardingSetupCopyWithImpl<$Res>
    implements $OnboardingSetupCopyWith<$Res> {
  _$OnboardingSetupCopyWithImpl(this._self, this._then);

  final OnboardingSetup _self;
  final $Res Function(OnboardingSetup) _then;

/// Create a copy of OnboardingSetup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currencyCode = null,Object? currencySymbol = null,Object? sourceName = null,Object? sourceType = null,Object? openingBalance = null,Object? categories = null,Object? reminderEnabled = null,Object? reminderMinutes = null,}) {
  return _then(OnboardingSetup(
currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SourceType,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<StarterCategory>,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderMinutes: null == reminderMinutes ? _self.reminderMinutes : reminderMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingSetup].
extension OnboardingSetupPatterns on OnboardingSetup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingSetup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingSetup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingSetup value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingSetup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingSetup value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingSetup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currencyCode,  String currencySymbol,  String sourceName,  SourceType sourceType,  int openingBalance,  List<StarterCategory> categories,  bool reminderEnabled,  int reminderMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingSetup() when $default != null:
return $default(_that.currencyCode,_that.currencySymbol,_that.sourceName,_that.sourceType,_that.openingBalance,_that.categories,_that.reminderEnabled,_that.reminderMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currencyCode,  String currencySymbol,  String sourceName,  SourceType sourceType,  int openingBalance,  List<StarterCategory> categories,  bool reminderEnabled,  int reminderMinutes)  $default,) {final _that = this;
switch (_that) {
case _OnboardingSetup():
return $default(_that.currencyCode,_that.currencySymbol,_that.sourceName,_that.sourceType,_that.openingBalance,_that.categories,_that.reminderEnabled,_that.reminderMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currencyCode,  String currencySymbol,  String sourceName,  SourceType sourceType,  int openingBalance,  List<StarterCategory> categories,  bool reminderEnabled,  int reminderMinutes)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingSetup() when $default != null:
return $default(_that.currencyCode,_that.currencySymbol,_that.sourceName,_that.sourceType,_that.openingBalance,_that.categories,_that.reminderEnabled,_that.reminderMinutes);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingSetup implements OnboardingSetup {
  const _OnboardingSetup({required this.currencyCode, required this.currencySymbol, required this.sourceName, required this.sourceType, required this.openingBalance, required  List<StarterCategory> categories, required this.reminderEnabled, required this.reminderMinutes}): _categories = categories;
  

@override final  String currencyCode;
@override final  String currencySymbol;
@override final  String sourceName;
@override final  SourceType sourceType;
@override final  int openingBalance;
 final  List<StarterCategory> _categories;
@override List<StarterCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  bool reminderEnabled;
@override final  int reminderMinutes;

/// Create a copy of OnboardingSetup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingSetupCopyWith<_OnboardingSetup> get copyWith => __$OnboardingSetupCopyWithImpl<_OnboardingSetup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingSetup&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&(identical(other.reminderMinutes, reminderMinutes) || other.reminderMinutes == reminderMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currencyCode,currencySymbol,sourceName,sourceType,openingBalance,const DeepCollectionEquality().hash(_categories),reminderEnabled,reminderMinutes);
}

@override
String toString() {
    return 'OnboardingSetup(currencyCode: $currencyCode, currencySymbol: $currencySymbol, sourceName: $sourceName, sourceType: $sourceType, openingBalance: $openingBalance, categories: $categories, reminderEnabled: $reminderEnabled, reminderMinutes: $reminderMinutes)';
}


}

/// @nodoc
abstract mixin class _$OnboardingSetupCopyWith<$Res> implements $OnboardingSetupCopyWith<$Res> {
  factory _$OnboardingSetupCopyWith(_OnboardingSetup value, $Res Function(_OnboardingSetup) _then) = __$OnboardingSetupCopyWithImpl;
@override @useResult
$Res call({
 String currencyCode, String currencySymbol, String sourceName, SourceType sourceType, int openingBalance, List<StarterCategory> categories, bool reminderEnabled, int reminderMinutes
});




}
/// @nodoc
class __$OnboardingSetupCopyWithImpl<$Res>
    implements _$OnboardingSetupCopyWith<$Res> {
  __$OnboardingSetupCopyWithImpl(this._self, this._then);

  final _OnboardingSetup _self;
  final $Res Function(_OnboardingSetup) _then;

/// Create a copy of OnboardingSetup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currencyCode = null,Object? currencySymbol = null,Object? sourceName = null,Object? sourceType = null,Object? openingBalance = null,Object? categories = null,Object? reminderEnabled = null,Object? reminderMinutes = null,}) {
  return _then(_OnboardingSetup(
currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as SourceType,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<StarterCategory>,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderMinutes: null == reminderMinutes ? _self.reminderMinutes : reminderMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
