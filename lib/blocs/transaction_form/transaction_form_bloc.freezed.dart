// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_form_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionFormEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionFormEvent()';
}


}

/// @nodoc
class $TransactionFormEventCopyWith<$Res>  {
$TransactionFormEventCopyWith(TransactionFormEvent _, $Res Function(TransactionFormEvent) __);
}


/// Adds pattern-matching-related methods to [TransactionFormEvent].
extension TransactionFormEventPatterns on TransactionFormEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionFormStarted value)?  started,TResult Function( TransactionFormTypeChanged value)?  typeChanged,TResult Function( TransactionFormAmountChanged value)?  amountChanged,TResult Function( TransactionFormCategorySelected value)?  categorySelected,TResult Function( TransactionFormSourceSelected value)?  sourceSelected,TResult Function( TransactionFormToSourceSelected value)?  toSourceSelected,TResult Function( TransactionFormSourcesSwapped value)?  sourcesSwapped,TResult Function( TransactionFormDateChanged value)?  dateChanged,TResult Function( TransactionFormNoteChanged value)?  noteChanged,TResult Function( TransactionFormSubmitted value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionFormStarted() when started != null:
return started(_that);case TransactionFormTypeChanged() when typeChanged != null:
return typeChanged(_that);case TransactionFormAmountChanged() when amountChanged != null:
return amountChanged(_that);case TransactionFormCategorySelected() when categorySelected != null:
return categorySelected(_that);case TransactionFormSourceSelected() when sourceSelected != null:
return sourceSelected(_that);case TransactionFormToSourceSelected() when toSourceSelected != null:
return toSourceSelected(_that);case TransactionFormSourcesSwapped() when sourcesSwapped != null:
return sourcesSwapped(_that);case TransactionFormDateChanged() when dateChanged != null:
return dateChanged(_that);case TransactionFormNoteChanged() when noteChanged != null:
return noteChanged(_that);case TransactionFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionFormStarted value)  started,required TResult Function( TransactionFormTypeChanged value)  typeChanged,required TResult Function( TransactionFormAmountChanged value)  amountChanged,required TResult Function( TransactionFormCategorySelected value)  categorySelected,required TResult Function( TransactionFormSourceSelected value)  sourceSelected,required TResult Function( TransactionFormToSourceSelected value)  toSourceSelected,required TResult Function( TransactionFormSourcesSwapped value)  sourcesSwapped,required TResult Function( TransactionFormDateChanged value)  dateChanged,required TResult Function( TransactionFormNoteChanged value)  noteChanged,required TResult Function( TransactionFormSubmitted value)  submitted,}){
final _that = this;
switch (_that) {
case TransactionFormStarted():
return started(_that);case TransactionFormTypeChanged():
return typeChanged(_that);case TransactionFormAmountChanged():
return amountChanged(_that);case TransactionFormCategorySelected():
return categorySelected(_that);case TransactionFormSourceSelected():
return sourceSelected(_that);case TransactionFormToSourceSelected():
return toSourceSelected(_that);case TransactionFormSourcesSwapped():
return sourcesSwapped(_that);case TransactionFormDateChanged():
return dateChanged(_that);case TransactionFormNoteChanged():
return noteChanged(_that);case TransactionFormSubmitted():
return submitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionFormStarted value)?  started,TResult? Function( TransactionFormTypeChanged value)?  typeChanged,TResult? Function( TransactionFormAmountChanged value)?  amountChanged,TResult? Function( TransactionFormCategorySelected value)?  categorySelected,TResult? Function( TransactionFormSourceSelected value)?  sourceSelected,TResult? Function( TransactionFormToSourceSelected value)?  toSourceSelected,TResult? Function( TransactionFormSourcesSwapped value)?  sourcesSwapped,TResult? Function( TransactionFormDateChanged value)?  dateChanged,TResult? Function( TransactionFormNoteChanged value)?  noteChanged,TResult? Function( TransactionFormSubmitted value)?  submitted,}){
final _that = this;
switch (_that) {
case TransactionFormStarted() when started != null:
return started(_that);case TransactionFormTypeChanged() when typeChanged != null:
return typeChanged(_that);case TransactionFormAmountChanged() when amountChanged != null:
return amountChanged(_that);case TransactionFormCategorySelected() when categorySelected != null:
return categorySelected(_that);case TransactionFormSourceSelected() when sourceSelected != null:
return sourceSelected(_that);case TransactionFormToSourceSelected() when toSourceSelected != null:
return toSourceSelected(_that);case TransactionFormSourcesSwapped() when sourcesSwapped != null:
return sourcesSwapped(_that);case TransactionFormDateChanged() when dateChanged != null:
return dateChanged(_that);case TransactionFormNoteChanged() when noteChanged != null:
return noteChanged(_that);case TransactionFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TransactionType type,  int? editId,  int? sourceId,  int? copyOfId)?  started,TResult Function( TransactionType type)?  typeChanged,TResult Function( String text)?  amountChanged,TResult Function( int categoryId)?  categorySelected,TResult Function( int sourceId)?  sourceSelected,TResult Function( int sourceId)?  toSourceSelected,TResult Function()?  sourcesSwapped,TResult Function( DateTime date)?  dateChanged,TResult Function( String note)?  noteChanged,TResult Function()?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionFormStarted() when started != null:
return started(_that.type,_that.editId,_that.sourceId,_that.copyOfId);case TransactionFormTypeChanged() when typeChanged != null:
return typeChanged(_that.type);case TransactionFormAmountChanged() when amountChanged != null:
return amountChanged(_that.text);case TransactionFormCategorySelected() when categorySelected != null:
return categorySelected(_that.categoryId);case TransactionFormSourceSelected() when sourceSelected != null:
return sourceSelected(_that.sourceId);case TransactionFormToSourceSelected() when toSourceSelected != null:
return toSourceSelected(_that.sourceId);case TransactionFormSourcesSwapped() when sourcesSwapped != null:
return sourcesSwapped();case TransactionFormDateChanged() when dateChanged != null:
return dateChanged(_that.date);case TransactionFormNoteChanged() when noteChanged != null:
return noteChanged(_that.note);case TransactionFormSubmitted() when submitted != null:
return submitted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TransactionType type,  int? editId,  int? sourceId,  int? copyOfId)  started,required TResult Function( TransactionType type)  typeChanged,required TResult Function( String text)  amountChanged,required TResult Function( int categoryId)  categorySelected,required TResult Function( int sourceId)  sourceSelected,required TResult Function( int sourceId)  toSourceSelected,required TResult Function()  sourcesSwapped,required TResult Function( DateTime date)  dateChanged,required TResult Function( String note)  noteChanged,required TResult Function()  submitted,}) {final _that = this;
switch (_that) {
case TransactionFormStarted():
return started(_that.type,_that.editId,_that.sourceId,_that.copyOfId);case TransactionFormTypeChanged():
return typeChanged(_that.type);case TransactionFormAmountChanged():
return amountChanged(_that.text);case TransactionFormCategorySelected():
return categorySelected(_that.categoryId);case TransactionFormSourceSelected():
return sourceSelected(_that.sourceId);case TransactionFormToSourceSelected():
return toSourceSelected(_that.sourceId);case TransactionFormSourcesSwapped():
return sourcesSwapped();case TransactionFormDateChanged():
return dateChanged(_that.date);case TransactionFormNoteChanged():
return noteChanged(_that.note);case TransactionFormSubmitted():
return submitted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TransactionType type,  int? editId,  int? sourceId,  int? copyOfId)?  started,TResult? Function( TransactionType type)?  typeChanged,TResult? Function( String text)?  amountChanged,TResult? Function( int categoryId)?  categorySelected,TResult? Function( int sourceId)?  sourceSelected,TResult? Function( int sourceId)?  toSourceSelected,TResult? Function()?  sourcesSwapped,TResult? Function( DateTime date)?  dateChanged,TResult? Function( String note)?  noteChanged,TResult? Function()?  submitted,}) {final _that = this;
switch (_that) {
case TransactionFormStarted() when started != null:
return started(_that.type,_that.editId,_that.sourceId,_that.copyOfId);case TransactionFormTypeChanged() when typeChanged != null:
return typeChanged(_that.type);case TransactionFormAmountChanged() when amountChanged != null:
return amountChanged(_that.text);case TransactionFormCategorySelected() when categorySelected != null:
return categorySelected(_that.categoryId);case TransactionFormSourceSelected() when sourceSelected != null:
return sourceSelected(_that.sourceId);case TransactionFormToSourceSelected() when toSourceSelected != null:
return toSourceSelected(_that.sourceId);case TransactionFormSourcesSwapped() when sourcesSwapped != null:
return sourcesSwapped();case TransactionFormDateChanged() when dateChanged != null:
return dateChanged(_that.date);case TransactionFormNoteChanged() when noteChanged != null:
return noteChanged(_that.note);case TransactionFormSubmitted() when submitted != null:
return submitted();case _:
  return null;

}
}

}

/// @nodoc


class TransactionFormStarted implements TransactionFormEvent {
  const TransactionFormStarted({this.type = TransactionType.expense, this.editId, this.sourceId, this.copyOfId});
  

@JsonKey() final  TransactionType type;
 final  int? editId;
 final  int? sourceId;
/// Prefills a new transaction from this one (Duplicate), dated now.
 final  int? copyOfId;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormStartedCopyWith<TransactionFormStarted> get copyWith => _$TransactionFormStartedCopyWithImpl<TransactionFormStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormStarted&&(identical(other.type, type) || other.type == type)&&(identical(other.editId, editId) || other.editId == editId)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.copyOfId, copyOfId) || other.copyOfId == copyOfId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,editId,sourceId,copyOfId);
}

@override
String toString() {
    return 'TransactionFormEvent.started(type: $type, editId: $editId, sourceId: $sourceId, copyOfId: $copyOfId)';
}


}

/// @nodoc
abstract mixin class $TransactionFormStartedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormStartedCopyWith(TransactionFormStarted value, $Res Function(TransactionFormStarted) _then) = _$TransactionFormStartedCopyWithImpl;
@useResult
$Res call({
 TransactionType type, int? editId, int? sourceId, int? copyOfId
});




}
/// @nodoc
class _$TransactionFormStartedCopyWithImpl<$Res>
    implements $TransactionFormStartedCopyWith<$Res> {
  _$TransactionFormStartedCopyWithImpl(this._self, this._then);

  final TransactionFormStarted _self;
  final $Res Function(TransactionFormStarted) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,Object? editId = freezed,Object? sourceId = freezed,Object? copyOfId = freezed,}) {
  return _then(TransactionFormStarted(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,editId: freezed == editId ? _self.editId : editId // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,copyOfId: freezed == copyOfId ? _self.copyOfId : copyOfId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class TransactionFormTypeChanged implements TransactionFormEvent {
  const TransactionFormTypeChanged(this.type);
  

 final  TransactionType type;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormTypeChangedCopyWith<TransactionFormTypeChanged> get copyWith => _$TransactionFormTypeChangedCopyWithImpl<TransactionFormTypeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormTypeChanged&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString() {
    return 'TransactionFormEvent.typeChanged(type: $type)';
}


}

/// @nodoc
abstract mixin class $TransactionFormTypeChangedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormTypeChangedCopyWith(TransactionFormTypeChanged value, $Res Function(TransactionFormTypeChanged) _then) = _$TransactionFormTypeChangedCopyWithImpl;
@useResult
$Res call({
 TransactionType type
});




}
/// @nodoc
class _$TransactionFormTypeChangedCopyWithImpl<$Res>
    implements $TransactionFormTypeChangedCopyWith<$Res> {
  _$TransactionFormTypeChangedCopyWithImpl(this._self, this._then);

  final TransactionFormTypeChanged _self;
  final $Res Function(TransactionFormTypeChanged) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(TransactionFormTypeChanged(
null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,
  ));
}


}

/// @nodoc


class TransactionFormAmountChanged implements TransactionFormEvent {
  const TransactionFormAmountChanged(this.text);
  

 final  String text;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormAmountChangedCopyWith<TransactionFormAmountChanged> get copyWith => _$TransactionFormAmountChangedCopyWithImpl<TransactionFormAmountChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormAmountChanged&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'TransactionFormEvent.amountChanged(text: $text)';
}


}

/// @nodoc
abstract mixin class $TransactionFormAmountChangedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormAmountChangedCopyWith(TransactionFormAmountChanged value, $Res Function(TransactionFormAmountChanged) _then) = _$TransactionFormAmountChangedCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$TransactionFormAmountChangedCopyWithImpl<$Res>
    implements $TransactionFormAmountChangedCopyWith<$Res> {
  _$TransactionFormAmountChangedCopyWithImpl(this._self, this._then);

  final TransactionFormAmountChanged _self;
  final $Res Function(TransactionFormAmountChanged) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(TransactionFormAmountChanged(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TransactionFormCategorySelected implements TransactionFormEvent {
  const TransactionFormCategorySelected(this.categoryId);
  

 final  int categoryId;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormCategorySelectedCopyWith<TransactionFormCategorySelected> get copyWith => _$TransactionFormCategorySelectedCopyWithImpl<TransactionFormCategorySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormCategorySelected&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId);
}

@override
String toString() {
    return 'TransactionFormEvent.categorySelected(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $TransactionFormCategorySelectedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormCategorySelectedCopyWith(TransactionFormCategorySelected value, $Res Function(TransactionFormCategorySelected) _then) = _$TransactionFormCategorySelectedCopyWithImpl;
@useResult
$Res call({
 int categoryId
});




}
/// @nodoc
class _$TransactionFormCategorySelectedCopyWithImpl<$Res>
    implements $TransactionFormCategorySelectedCopyWith<$Res> {
  _$TransactionFormCategorySelectedCopyWithImpl(this._self, this._then);

  final TransactionFormCategorySelected _self;
  final $Res Function(TransactionFormCategorySelected) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = null,}) {
  return _then(TransactionFormCategorySelected(
null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TransactionFormSourceSelected implements TransactionFormEvent {
  const TransactionFormSourceSelected(this.sourceId);
  

 final  int sourceId;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormSourceSelectedCopyWith<TransactionFormSourceSelected> get copyWith => _$TransactionFormSourceSelectedCopyWithImpl<TransactionFormSourceSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormSourceSelected&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sourceId);
}

@override
String toString() {
    return 'TransactionFormEvent.sourceSelected(sourceId: $sourceId)';
}


}

/// @nodoc
abstract mixin class $TransactionFormSourceSelectedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormSourceSelectedCopyWith(TransactionFormSourceSelected value, $Res Function(TransactionFormSourceSelected) _then) = _$TransactionFormSourceSelectedCopyWithImpl;
@useResult
$Res call({
 int sourceId
});




}
/// @nodoc
class _$TransactionFormSourceSelectedCopyWithImpl<$Res>
    implements $TransactionFormSourceSelectedCopyWith<$Res> {
  _$TransactionFormSourceSelectedCopyWithImpl(this._self, this._then);

  final TransactionFormSourceSelected _self;
  final $Res Function(TransactionFormSourceSelected) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sourceId = null,}) {
  return _then(TransactionFormSourceSelected(
null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TransactionFormToSourceSelected implements TransactionFormEvent {
  const TransactionFormToSourceSelected(this.sourceId);
  

 final  int sourceId;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormToSourceSelectedCopyWith<TransactionFormToSourceSelected> get copyWith => _$TransactionFormToSourceSelectedCopyWithImpl<TransactionFormToSourceSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormToSourceSelected&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sourceId);
}

@override
String toString() {
    return 'TransactionFormEvent.toSourceSelected(sourceId: $sourceId)';
}


}

/// @nodoc
abstract mixin class $TransactionFormToSourceSelectedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormToSourceSelectedCopyWith(TransactionFormToSourceSelected value, $Res Function(TransactionFormToSourceSelected) _then) = _$TransactionFormToSourceSelectedCopyWithImpl;
@useResult
$Res call({
 int sourceId
});




}
/// @nodoc
class _$TransactionFormToSourceSelectedCopyWithImpl<$Res>
    implements $TransactionFormToSourceSelectedCopyWith<$Res> {
  _$TransactionFormToSourceSelectedCopyWithImpl(this._self, this._then);

  final TransactionFormToSourceSelected _self;
  final $Res Function(TransactionFormToSourceSelected) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sourceId = null,}) {
  return _then(TransactionFormToSourceSelected(
null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TransactionFormSourcesSwapped implements TransactionFormEvent {
  const TransactionFormSourcesSwapped();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormSourcesSwapped);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionFormEvent.sourcesSwapped()';
}


}




/// @nodoc


class TransactionFormDateChanged implements TransactionFormEvent {
  const TransactionFormDateChanged(this.date);
  

 final  DateTime date;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormDateChangedCopyWith<TransactionFormDateChanged> get copyWith => _$TransactionFormDateChangedCopyWithImpl<TransactionFormDateChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormDateChanged&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'TransactionFormEvent.dateChanged(date: $date)';
}


}

/// @nodoc
abstract mixin class $TransactionFormDateChangedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormDateChangedCopyWith(TransactionFormDateChanged value, $Res Function(TransactionFormDateChanged) _then) = _$TransactionFormDateChangedCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class _$TransactionFormDateChangedCopyWithImpl<$Res>
    implements $TransactionFormDateChangedCopyWith<$Res> {
  _$TransactionFormDateChangedCopyWithImpl(this._self, this._then);

  final TransactionFormDateChanged _self;
  final $Res Function(TransactionFormDateChanged) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(TransactionFormDateChanged(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class TransactionFormNoteChanged implements TransactionFormEvent {
  const TransactionFormNoteChanged(this.note);
  

 final  String note;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormNoteChangedCopyWith<TransactionFormNoteChanged> get copyWith => _$TransactionFormNoteChangedCopyWithImpl<TransactionFormNoteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormNoteChanged&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,note);
}

@override
String toString() {
    return 'TransactionFormEvent.noteChanged(note: $note)';
}


}

/// @nodoc
abstract mixin class $TransactionFormNoteChangedCopyWith<$Res> implements $TransactionFormEventCopyWith<$Res> {
  factory $TransactionFormNoteChangedCopyWith(TransactionFormNoteChanged value, $Res Function(TransactionFormNoteChanged) _then) = _$TransactionFormNoteChangedCopyWithImpl;
@useResult
$Res call({
 String note
});




}
/// @nodoc
class _$TransactionFormNoteChangedCopyWithImpl<$Res>
    implements $TransactionFormNoteChangedCopyWith<$Res> {
  _$TransactionFormNoteChangedCopyWithImpl(this._self, this._then);

  final TransactionFormNoteChanged _self;
  final $Res Function(TransactionFormNoteChanged) _then;

/// Create a copy of TransactionFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = null,}) {
  return _then(TransactionFormNoteChanged(
null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TransactionFormSubmitted implements TransactionFormEvent {
  const TransactionFormSubmitted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionFormEvent.submitted()';
}


}




/// @nodoc
mixin _$TransactionFormState {

/// Loading the transaction to edit; `loaded` right away for a new one.
 TransactionFormLoadStatus get loadStatus; Object? get loadError;/// Id of the transaction being edited; null when adding.
 int? get editingId; TransactionType get type;/// Keypad text, e.g. "12.4". See `amount` for minor units.
 String get amountText; int? get categoryId; int? get sourceId; int? get toSourceId; DateTime? get occurredAt; String get note;/// Required fields left empty on submit (add-error state).
 Set<TransactionFormField> get missing; TransactionFormStatus get status;/// The rule that blocked saving (overdraft → transfer-error state…);
/// null for missing fields or an unexpected error.
 DbException? get error;/// Id of the saved transaction, set with `TransactionFormStatus.success`.
 int? get savedId;
/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormStateCopyWith<TransactionFormState> get copyWith => _$TransactionFormStateCopyWithImpl<TransactionFormState>(this as TransactionFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormState&&(identical(other.loadStatus, _this.loadStatus) || other.loadStatus == _this.loadStatus)&&const DeepCollectionEquality().equals(other.loadError, _this.loadError)&&(identical(other.editingId, _this.editingId) || other.editingId == _this.editingId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amountText, _this.amountText) || other.amountText == _this.amountText)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.toSourceId, _this.toSourceId) || other.toSourceId == _this.toSourceId)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.note, _this.note) || other.note == _this.note)&&const DeepCollectionEquality().equals(other.missing, _this.missing)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.savedId, _this.savedId) || other.savedId == _this.savedId));
}


@override
int get hashCode {
  final _this = this as TransactionFormState;
  return Object.hash(runtimeType,_this.loadStatus,const DeepCollectionEquality().hash(_this.loadError),_this.editingId,_this.type,_this.amountText,_this.categoryId,_this.sourceId,_this.toSourceId,_this.occurredAt,_this.note,const DeepCollectionEquality().hash(_this.missing),_this.status,_this.error,_this.savedId);
}

@override
String toString() {
  final _this = this as TransactionFormState;
  return 'TransactionFormState(loadStatus: ${_this.loadStatus}, loadError: ${_this.loadError}, editingId: ${_this.editingId}, type: ${_this.type}, amountText: ${_this.amountText}, categoryId: ${_this.categoryId}, sourceId: ${_this.sourceId}, toSourceId: ${_this.toSourceId}, occurredAt: ${_this.occurredAt}, note: ${_this.note}, missing: ${_this.missing}, status: ${_this.status}, error: ${_this.error}, savedId: ${_this.savedId})';
}


}

/// @nodoc
abstract mixin class $TransactionFormStateCopyWith<$Res>  {
  factory $TransactionFormStateCopyWith(TransactionFormState value, $Res Function(TransactionFormState) _then) = _$TransactionFormStateCopyWithImpl;
@useResult
$Res call({
 TransactionFormLoadStatus loadStatus, Object? loadError, int? editingId, TransactionType type, String amountText, int? categoryId, int? sourceId, int? toSourceId, DateTime? occurredAt, String note, Set<TransactionFormField> missing, TransactionFormStatus status, DbException? error, int? savedId
});




}
/// @nodoc
class _$TransactionFormStateCopyWithImpl<$Res>
    implements $TransactionFormStateCopyWith<$Res> {
  _$TransactionFormStateCopyWithImpl(this._self, this._then);

  final TransactionFormState _self;
  final $Res Function(TransactionFormState) _then;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? loadError = freezed,Object? editingId = freezed,Object? type = null,Object? amountText = null,Object? categoryId = freezed,Object? sourceId = freezed,Object? toSourceId = freezed,Object? occurredAt = freezed,Object? note = null,Object? missing = null,Object? status = null,Object? error = freezed,Object? savedId = freezed,}) {
  return _then(TransactionFormState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as TransactionFormLoadStatus,loadError: freezed == loadError ? _self.loadError : loadError ,editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,toSourceId: freezed == toSourceId ? _self.toSourceId : toSourceId // ignore: cast_nullable_to_non_nullable
as int?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as Set<TransactionFormField>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionFormStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,savedId: freezed == savedId ? _self.savedId : savedId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionFormState].
extension TransactionFormStatePatterns on TransactionFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionFormState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionFormState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionFormLoadStatus loadStatus,  Object? loadError,  int? editingId,  TransactionType type,  String amountText,  int? categoryId,  int? sourceId,  int? toSourceId,  DateTime? occurredAt,  String note,  Set<TransactionFormField> missing,  TransactionFormStatus status,  DbException? error,  int? savedId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
return $default(_that.loadStatus,_that.loadError,_that.editingId,_that.type,_that.amountText,_that.categoryId,_that.sourceId,_that.toSourceId,_that.occurredAt,_that.note,_that.missing,_that.status,_that.error,_that.savedId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionFormLoadStatus loadStatus,  Object? loadError,  int? editingId,  TransactionType type,  String amountText,  int? categoryId,  int? sourceId,  int? toSourceId,  DateTime? occurredAt,  String note,  Set<TransactionFormField> missing,  TransactionFormStatus status,  DbException? error,  int? savedId)  $default,) {final _that = this;
switch (_that) {
case _TransactionFormState():
return $default(_that.loadStatus,_that.loadError,_that.editingId,_that.type,_that.amountText,_that.categoryId,_that.sourceId,_that.toSourceId,_that.occurredAt,_that.note,_that.missing,_that.status,_that.error,_that.savedId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionFormLoadStatus loadStatus,  Object? loadError,  int? editingId,  TransactionType type,  String amountText,  int? categoryId,  int? sourceId,  int? toSourceId,  DateTime? occurredAt,  String note,  Set<TransactionFormField> missing,  TransactionFormStatus status,  DbException? error,  int? savedId)?  $default,) {final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
return $default(_that.loadStatus,_that.loadError,_that.editingId,_that.type,_that.amountText,_that.categoryId,_that.sourceId,_that.toSourceId,_that.occurredAt,_that.note,_that.missing,_that.status,_that.error,_that.savedId);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionFormState extends TransactionFormState {
  const _TransactionFormState({this.loadStatus = TransactionFormLoadStatus.initial, this.loadError, this.editingId, this.type = TransactionType.expense, this.amountText = '', this.categoryId, this.sourceId, this.toSourceId, this.occurredAt, this.note = '',  Set<TransactionFormField> missing = const <TransactionFormField>{}, this.status = TransactionFormStatus.idle, this.error, this.savedId}): _missing = missing,super._();
  

/// Loading the transaction to edit; `loaded` right away for a new one.
@override@JsonKey() final  TransactionFormLoadStatus loadStatus;
@override final  Object? loadError;
/// Id of the transaction being edited; null when adding.
@override final  int? editingId;
@override@JsonKey() final  TransactionType type;
/// Keypad text, e.g. "12.4". See `amount` for minor units.
@override@JsonKey() final  String amountText;
@override final  int? categoryId;
@override final  int? sourceId;
@override final  int? toSourceId;
@override final  DateTime? occurredAt;
@override@JsonKey() final  String note;
/// Required fields left empty on submit (add-error state).
 final  Set<TransactionFormField> _missing;
/// Required fields left empty on submit (add-error state).
@override@JsonKey() Set<TransactionFormField> get missing {
  if (_missing is EqualUnmodifiableSetView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_missing);
}

@override@JsonKey() final  TransactionFormStatus status;
/// The rule that blocked saving (overdraft → transfer-error state…);
/// null for missing fields or an unexpected error.
@override final  DbException? error;
/// Id of the saved transaction, set with `TransactionFormStatus.success`.
@override final  int? savedId;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionFormStateCopyWith<_TransactionFormState> get copyWith => __$TransactionFormStateCopyWithImpl<_TransactionFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionFormState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&const DeepCollectionEquality().equals(other.loadError, loadError)&&(identical(other.editingId, editingId) || other.editingId == editingId)&&(identical(other.type, type) || other.type == type)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.toSourceId, toSourceId) || other.toSourceId == toSourceId)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.missing, _missing)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.savedId, savedId) || other.savedId == savedId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loadStatus,const DeepCollectionEquality().hash(loadError),editingId,type,amountText,categoryId,sourceId,toSourceId,occurredAt,note,const DeepCollectionEquality().hash(_missing),status,error,savedId);
}

@override
String toString() {
    return 'TransactionFormState(loadStatus: $loadStatus, loadError: $loadError, editingId: $editingId, type: $type, amountText: $amountText, categoryId: $categoryId, sourceId: $sourceId, toSourceId: $toSourceId, occurredAt: $occurredAt, note: $note, missing: $missing, status: $status, error: $error, savedId: $savedId)';
}


}

/// @nodoc
abstract mixin class _$TransactionFormStateCopyWith<$Res> implements $TransactionFormStateCopyWith<$Res> {
  factory _$TransactionFormStateCopyWith(_TransactionFormState value, $Res Function(_TransactionFormState) _then) = __$TransactionFormStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionFormLoadStatus loadStatus, Object? loadError, int? editingId, TransactionType type, String amountText, int? categoryId, int? sourceId, int? toSourceId, DateTime? occurredAt, String note, Set<TransactionFormField> missing, TransactionFormStatus status, DbException? error, int? savedId
});




}
/// @nodoc
class __$TransactionFormStateCopyWithImpl<$Res>
    implements _$TransactionFormStateCopyWith<$Res> {
  __$TransactionFormStateCopyWithImpl(this._self, this._then);

  final _TransactionFormState _self;
  final $Res Function(_TransactionFormState) _then;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? loadError = freezed,Object? editingId = freezed,Object? type = null,Object? amountText = null,Object? categoryId = freezed,Object? sourceId = freezed,Object? toSourceId = freezed,Object? occurredAt = freezed,Object? note = null,Object? missing = null,Object? status = null,Object? error = freezed,Object? savedId = freezed,}) {
  return _then(_TransactionFormState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as TransactionFormLoadStatus,loadError: freezed == loadError ? _self.loadError : loadError ,editingId: freezed == editingId ? _self.editingId : editingId // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as int?,toSourceId: freezed == toSourceId ? _self.toSourceId : toSourceId // ignore: cast_nullable_to_non_nullable
as int?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as Set<TransactionFormField>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionFormStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as DbException?,savedId: freezed == savedId ? _self.savedId : savedId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
