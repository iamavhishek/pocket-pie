// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent()';
}


}

/// @nodoc
class $BackupEventCopyWith<$Res>  {
$BackupEventCopyWith(BackupEvent _, $Res Function(BackupEvent) __);
}


/// Adds pattern-matching-related methods to [BackupEvent].
extension BackupEventPatterns on BackupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupFetched value)?  fetched,TResult Function( BackupBackUpRequested value)?  backUpRequested,TResult Function( BackupShareRequested value)?  shareRequested,TResult Function( BackupRestorePicked value)?  restorePicked,TResult Function( BackupRestoreConfirmed value)?  restoreConfirmed,TResult Function( BackupRestoreCancelled value)?  restoreCancelled,TResult Function( BackupAutoChanged value)?  autoChanged,TResult Function( BackupResultCleared value)?  resultCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupFetched() when fetched != null:
return fetched(_that);case BackupBackUpRequested() when backUpRequested != null:
return backUpRequested(_that);case BackupShareRequested() when shareRequested != null:
return shareRequested(_that);case BackupRestorePicked() when restorePicked != null:
return restorePicked(_that);case BackupRestoreConfirmed() when restoreConfirmed != null:
return restoreConfirmed(_that);case BackupRestoreCancelled() when restoreCancelled != null:
return restoreCancelled(_that);case BackupAutoChanged() when autoChanged != null:
return autoChanged(_that);case BackupResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupFetched value)  fetched,required TResult Function( BackupBackUpRequested value)  backUpRequested,required TResult Function( BackupShareRequested value)  shareRequested,required TResult Function( BackupRestorePicked value)  restorePicked,required TResult Function( BackupRestoreConfirmed value)  restoreConfirmed,required TResult Function( BackupRestoreCancelled value)  restoreCancelled,required TResult Function( BackupAutoChanged value)  autoChanged,required TResult Function( BackupResultCleared value)  resultCleared,}){
final _that = this;
switch (_that) {
case BackupFetched():
return fetched(_that);case BackupBackUpRequested():
return backUpRequested(_that);case BackupShareRequested():
return shareRequested(_that);case BackupRestorePicked():
return restorePicked(_that);case BackupRestoreConfirmed():
return restoreConfirmed(_that);case BackupRestoreCancelled():
return restoreCancelled(_that);case BackupAutoChanged():
return autoChanged(_that);case BackupResultCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupFetched value)?  fetched,TResult? Function( BackupBackUpRequested value)?  backUpRequested,TResult? Function( BackupShareRequested value)?  shareRequested,TResult? Function( BackupRestorePicked value)?  restorePicked,TResult? Function( BackupRestoreConfirmed value)?  restoreConfirmed,TResult? Function( BackupRestoreCancelled value)?  restoreCancelled,TResult? Function( BackupAutoChanged value)?  autoChanged,TResult? Function( BackupResultCleared value)?  resultCleared,}){
final _that = this;
switch (_that) {
case BackupFetched() when fetched != null:
return fetched(_that);case BackupBackUpRequested() when backUpRequested != null:
return backUpRequested(_that);case BackupShareRequested() when shareRequested != null:
return shareRequested(_that);case BackupRestorePicked() when restorePicked != null:
return restorePicked(_that);case BackupRestoreConfirmed() when restoreConfirmed != null:
return restoreConfirmed(_that);case BackupRestoreCancelled() when restoreCancelled != null:
return restoreCancelled(_that);case BackupAutoChanged() when autoChanged != null:
return autoChanged(_that);case BackupResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetched,TResult Function()?  backUpRequested,TResult Function( String path)?  shareRequested,TResult Function()?  restorePicked,TResult Function()?  restoreConfirmed,TResult Function()?  restoreCancelled,TResult Function( bool enabled)?  autoChanged,TResult Function()?  resultCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupFetched() when fetched != null:
return fetched();case BackupBackUpRequested() when backUpRequested != null:
return backUpRequested();case BackupShareRequested() when shareRequested != null:
return shareRequested(_that.path);case BackupRestorePicked() when restorePicked != null:
return restorePicked();case BackupRestoreConfirmed() when restoreConfirmed != null:
return restoreConfirmed();case BackupRestoreCancelled() when restoreCancelled != null:
return restoreCancelled();case BackupAutoChanged() when autoChanged != null:
return autoChanged(_that.enabled);case BackupResultCleared() when resultCleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetched,required TResult Function()  backUpRequested,required TResult Function( String path)  shareRequested,required TResult Function()  restorePicked,required TResult Function()  restoreConfirmed,required TResult Function()  restoreCancelled,required TResult Function( bool enabled)  autoChanged,required TResult Function()  resultCleared,}) {final _that = this;
switch (_that) {
case BackupFetched():
return fetched();case BackupBackUpRequested():
return backUpRequested();case BackupShareRequested():
return shareRequested(_that.path);case BackupRestorePicked():
return restorePicked();case BackupRestoreConfirmed():
return restoreConfirmed();case BackupRestoreCancelled():
return restoreCancelled();case BackupAutoChanged():
return autoChanged(_that.enabled);case BackupResultCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetched,TResult? Function()?  backUpRequested,TResult? Function( String path)?  shareRequested,TResult? Function()?  restorePicked,TResult? Function()?  restoreConfirmed,TResult? Function()?  restoreCancelled,TResult? Function( bool enabled)?  autoChanged,TResult? Function()?  resultCleared,}) {final _that = this;
switch (_that) {
case BackupFetched() when fetched != null:
return fetched();case BackupBackUpRequested() when backUpRequested != null:
return backUpRequested();case BackupShareRequested() when shareRequested != null:
return shareRequested(_that.path);case BackupRestorePicked() when restorePicked != null:
return restorePicked();case BackupRestoreConfirmed() when restoreConfirmed != null:
return restoreConfirmed();case BackupRestoreCancelled() when restoreCancelled != null:
return restoreCancelled();case BackupAutoChanged() when autoChanged != null:
return autoChanged(_that.enabled);case BackupResultCleared() when resultCleared != null:
return resultCleared();case _:
  return null;

}
}

}

/// @nodoc


class BackupFetched implements BackupEvent {
  const BackupFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.fetched()';
}


}




/// @nodoc


class BackupBackUpRequested implements BackupEvent {
  const BackupBackUpRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupBackUpRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.backUpRequested()';
}


}




/// @nodoc


class BackupShareRequested implements BackupEvent {
  const BackupShareRequested(this.path);
  

 final  String path;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupShareRequestedCopyWith<BackupShareRequested> get copyWith => _$BackupShareRequestedCopyWithImpl<BackupShareRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupShareRequested&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path);
}

@override
String toString() {
    return 'BackupEvent.shareRequested(path: $path)';
}


}

/// @nodoc
abstract mixin class $BackupShareRequestedCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $BackupShareRequestedCopyWith(BackupShareRequested value, $Res Function(BackupShareRequested) _then) = _$BackupShareRequestedCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$BackupShareRequestedCopyWithImpl<$Res>
    implements $BackupShareRequestedCopyWith<$Res> {
  _$BackupShareRequestedCopyWithImpl(this._self, this._then);

  final BackupShareRequested _self;
  final $Res Function(BackupShareRequested) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(BackupShareRequested(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BackupRestorePicked implements BackupEvent {
  const BackupRestorePicked();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupRestorePicked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.restorePicked()';
}


}




/// @nodoc


class BackupRestoreConfirmed implements BackupEvent {
  const BackupRestoreConfirmed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupRestoreConfirmed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.restoreConfirmed()';
}


}




/// @nodoc


class BackupRestoreCancelled implements BackupEvent {
  const BackupRestoreCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupRestoreCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.restoreCancelled()';
}


}




/// @nodoc


class BackupAutoChanged implements BackupEvent {
  const BackupAutoChanged(this.enabled);
  

 final  bool enabled;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupAutoChangedCopyWith<BackupAutoChanged> get copyWith => _$BackupAutoChangedCopyWithImpl<BackupAutoChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupAutoChanged&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'BackupEvent.autoChanged(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $BackupAutoChangedCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $BackupAutoChangedCopyWith(BackupAutoChanged value, $Res Function(BackupAutoChanged) _then) = _$BackupAutoChangedCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$BackupAutoChangedCopyWithImpl<$Res>
    implements $BackupAutoChangedCopyWith<$Res> {
  _$BackupAutoChangedCopyWithImpl(this._self, this._then);

  final BackupAutoChanged _self;
  final $Res Function(BackupAutoChanged) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(BackupAutoChanged(
null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BackupResultCleared implements BackupEvent {
  const BackupResultCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupResultCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.resultCleared()';
}


}




/// @nodoc
mixin _$BackupState {

 BackupStatus get status; BackupInfo? get info;/// Picked file waiting for the user to confirm the restore.
 BackupFile? get pending;/// Name of the file the last restore rejected (error banner).
 String? get failedFile; BackupResult? get result;/// Path of the backup just made (Share action).
 String? get savedPath;/// Backup progress: transactions copied of [progressTotal].
 int get progressDone; int get progressTotal;
/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupStateCopyWith<BackupState> get copyWith => _$BackupStateCopyWithImpl<BackupState>(this as BackupState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.info, _this.info) || other.info == _this.info)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.failedFile, _this.failedFile) || other.failedFile == _this.failedFile)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.savedPath, _this.savedPath) || other.savedPath == _this.savedPath)&&(identical(other.progressDone, _this.progressDone) || other.progressDone == _this.progressDone)&&(identical(other.progressTotal, _this.progressTotal) || other.progressTotal == _this.progressTotal));
}


@override
int get hashCode {
  final _this = this as BackupState;
  return Object.hash(runtimeType,_this.status,_this.info,_this.pending,_this.failedFile,_this.result,_this.savedPath,_this.progressDone,_this.progressTotal);
}

@override
String toString() {
  final _this = this as BackupState;
  return 'BackupState(status: ${_this.status}, info: ${_this.info}, pending: ${_this.pending}, failedFile: ${_this.failedFile}, result: ${_this.result}, savedPath: ${_this.savedPath}, progressDone: ${_this.progressDone}, progressTotal: ${_this.progressTotal})';
}


}

/// @nodoc
abstract mixin class $BackupStateCopyWith<$Res>  {
  factory $BackupStateCopyWith(BackupState value, $Res Function(BackupState) _then) = _$BackupStateCopyWithImpl;
@useResult
$Res call({
 BackupStatus status, BackupInfo? info, BackupFile? pending, String? failedFile, BackupResult? result, String? savedPath, int progressDone, int progressTotal
});


$BackupInfoCopyWith<$Res>? get info;$BackupFileCopyWith<$Res>? get pending;

}
/// @nodoc
class _$BackupStateCopyWithImpl<$Res>
    implements $BackupStateCopyWith<$Res> {
  _$BackupStateCopyWithImpl(this._self, this._then);

  final BackupState _self;
  final $Res Function(BackupState) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? info = freezed,Object? pending = freezed,Object? failedFile = freezed,Object? result = freezed,Object? savedPath = freezed,Object? progressDone = null,Object? progressTotal = null,}) {
  return _then(BackupState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BackupStatus,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as BackupInfo?,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as BackupFile?,failedFile: freezed == failedFile ? _self.failedFile : failedFile // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as BackupResult?,savedPath: freezed == savedPath ? _self.savedPath : savedPath // ignore: cast_nullable_to_non_nullable
as String?,progressDone: null == progressDone ? _self.progressDone : progressDone // ignore: cast_nullable_to_non_nullable
as int,progressTotal: null == progressTotal ? _self.progressTotal : progressTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupInfoCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $BackupInfoCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupFileCopyWith<$Res>? get pending {
    if (_self.pending == null) {
    return null;
  }

  return $BackupFileCopyWith<$Res>(_self.pending!, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupState].
extension BackupStatePatterns on BackupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupState value)  $default,){
final _that = this;
switch (_that) {
case _BackupState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupState value)?  $default,){
final _that = this;
switch (_that) {
case _BackupState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BackupStatus status,  BackupInfo? info,  BackupFile? pending,  String? failedFile,  BackupResult? result,  String? savedPath,  int progressDone,  int progressTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupState() when $default != null:
return $default(_that.status,_that.info,_that.pending,_that.failedFile,_that.result,_that.savedPath,_that.progressDone,_that.progressTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BackupStatus status,  BackupInfo? info,  BackupFile? pending,  String? failedFile,  BackupResult? result,  String? savedPath,  int progressDone,  int progressTotal)  $default,) {final _that = this;
switch (_that) {
case _BackupState():
return $default(_that.status,_that.info,_that.pending,_that.failedFile,_that.result,_that.savedPath,_that.progressDone,_that.progressTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BackupStatus status,  BackupInfo? info,  BackupFile? pending,  String? failedFile,  BackupResult? result,  String? savedPath,  int progressDone,  int progressTotal)?  $default,) {final _that = this;
switch (_that) {
case _BackupState() when $default != null:
return $default(_that.status,_that.info,_that.pending,_that.failedFile,_that.result,_that.savedPath,_that.progressDone,_that.progressTotal);case _:
  return null;

}
}

}

/// @nodoc


class _BackupState extends BackupState {
  const _BackupState({this.status = BackupStatus.loading, this.info, this.pending, this.failedFile, this.result, this.savedPath, this.progressDone = 0, this.progressTotal = 0}): super._();
  

@override@JsonKey() final  BackupStatus status;
@override final  BackupInfo? info;
/// Picked file waiting for the user to confirm the restore.
@override final  BackupFile? pending;
/// Name of the file the last restore rejected (error banner).
@override final  String? failedFile;
@override final  BackupResult? result;
/// Path of the backup just made (Share action).
@override final  String? savedPath;
/// Backup progress: transactions copied of [progressTotal].
@override@JsonKey() final  int progressDone;
@override@JsonKey() final  int progressTotal;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupStateCopyWith<_BackupState> get copyWith => __$BackupStateCopyWithImpl<_BackupState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupState&&(identical(other.status, status) || other.status == status)&&(identical(other.info, info) || other.info == info)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.failedFile, failedFile) || other.failedFile == failedFile)&&(identical(other.result, result) || other.result == result)&&(identical(other.savedPath, savedPath) || other.savedPath == savedPath)&&(identical(other.progressDone, progressDone) || other.progressDone == progressDone)&&(identical(other.progressTotal, progressTotal) || other.progressTotal == progressTotal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,info,pending,failedFile,result,savedPath,progressDone,progressTotal);
}

@override
String toString() {
    return 'BackupState(status: $status, info: $info, pending: $pending, failedFile: $failedFile, result: $result, savedPath: $savedPath, progressDone: $progressDone, progressTotal: $progressTotal)';
}


}

/// @nodoc
abstract mixin class _$BackupStateCopyWith<$Res> implements $BackupStateCopyWith<$Res> {
  factory _$BackupStateCopyWith(_BackupState value, $Res Function(_BackupState) _then) = __$BackupStateCopyWithImpl;
@override @useResult
$Res call({
 BackupStatus status, BackupInfo? info, BackupFile? pending, String? failedFile, BackupResult? result, String? savedPath, int progressDone, int progressTotal
});


@override $BackupInfoCopyWith<$Res>? get info;@override $BackupFileCopyWith<$Res>? get pending;

}
/// @nodoc
class __$BackupStateCopyWithImpl<$Res>
    implements _$BackupStateCopyWith<$Res> {
  __$BackupStateCopyWithImpl(this._self, this._then);

  final _BackupState _self;
  final $Res Function(_BackupState) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? info = freezed,Object? pending = freezed,Object? failedFile = freezed,Object? result = freezed,Object? savedPath = freezed,Object? progressDone = null,Object? progressTotal = null,}) {
  return _then(_BackupState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BackupStatus,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as BackupInfo?,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as BackupFile?,failedFile: freezed == failedFile ? _self.failedFile : failedFile // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as BackupResult?,savedPath: freezed == savedPath ? _self.savedPath : savedPath // ignore: cast_nullable_to_non_nullable
as String?,progressDone: null == progressDone ? _self.progressDone : progressDone // ignore: cast_nullable_to_non_nullable
as int,progressTotal: null == progressTotal ? _self.progressTotal : progressTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupInfoCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $BackupInfoCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupFileCopyWith<$Res>? get pending {
    if (_self.pending == null) {
    return null;
  }

  return $BackupFileCopyWith<$Res>(_self.pending!, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}

// dart format on
