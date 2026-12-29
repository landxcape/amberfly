// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent()';
}


}

/// @nodoc
class $SyncEventCopyWith<$Res>  {
$SyncEventCopyWith(SyncEvent _, $Res Function(SyncEvent) __);
}


/// Adds pattern-matching-related methods to [SyncEvent].
extension SyncEventPatterns on SyncEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SyncLoadRequested value)?  loadRequested,TResult Function( SyncRefreshRequested value)?  refreshRequested,TResult Function( SyncNowRequested value)?  syncRequested,TResult Function( SyncFullNowRequested value)?  fullSyncRequested,TResult Function( SyncRetryItemRequested value)?  retryItemRequested,TResult Function( SyncDiscardItemRequested value)?  discardItemRequested,TResult Function( SyncAcceptServerRequested value)?  acceptServerRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SyncLoadRequested() when loadRequested != null:
return loadRequested(_that);case SyncRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case SyncNowRequested() when syncRequested != null:
return syncRequested(_that);case SyncFullNowRequested() when fullSyncRequested != null:
return fullSyncRequested(_that);case SyncRetryItemRequested() when retryItemRequested != null:
return retryItemRequested(_that);case SyncDiscardItemRequested() when discardItemRequested != null:
return discardItemRequested(_that);case SyncAcceptServerRequested() when acceptServerRequested != null:
return acceptServerRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SyncLoadRequested value)  loadRequested,required TResult Function( SyncRefreshRequested value)  refreshRequested,required TResult Function( SyncNowRequested value)  syncRequested,required TResult Function( SyncFullNowRequested value)  fullSyncRequested,required TResult Function( SyncRetryItemRequested value)  retryItemRequested,required TResult Function( SyncDiscardItemRequested value)  discardItemRequested,required TResult Function( SyncAcceptServerRequested value)  acceptServerRequested,}){
final _that = this;
switch (_that) {
case SyncLoadRequested():
return loadRequested(_that);case SyncRefreshRequested():
return refreshRequested(_that);case SyncNowRequested():
return syncRequested(_that);case SyncFullNowRequested():
return fullSyncRequested(_that);case SyncRetryItemRequested():
return retryItemRequested(_that);case SyncDiscardItemRequested():
return discardItemRequested(_that);case SyncAcceptServerRequested():
return acceptServerRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SyncLoadRequested value)?  loadRequested,TResult? Function( SyncRefreshRequested value)?  refreshRequested,TResult? Function( SyncNowRequested value)?  syncRequested,TResult? Function( SyncFullNowRequested value)?  fullSyncRequested,TResult? Function( SyncRetryItemRequested value)?  retryItemRequested,TResult? Function( SyncDiscardItemRequested value)?  discardItemRequested,TResult? Function( SyncAcceptServerRequested value)?  acceptServerRequested,}){
final _that = this;
switch (_that) {
case SyncLoadRequested() when loadRequested != null:
return loadRequested(_that);case SyncRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case SyncNowRequested() when syncRequested != null:
return syncRequested(_that);case SyncFullNowRequested() when fullSyncRequested != null:
return fullSyncRequested(_that);case SyncRetryItemRequested() when retryItemRequested != null:
return retryItemRequested(_that);case SyncDiscardItemRequested() when discardItemRequested != null:
return discardItemRequested(_that);case SyncAcceptServerRequested() when acceptServerRequested != null:
return acceptServerRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function()?  refreshRequested,TResult Function()?  syncRequested,TResult Function()?  fullSyncRequested,TResult Function( String itemId)?  retryItemRequested,TResult Function( String itemId)?  discardItemRequested,TResult Function( String itemId)?  acceptServerRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SyncLoadRequested() when loadRequested != null:
return loadRequested();case SyncRefreshRequested() when refreshRequested != null:
return refreshRequested();case SyncNowRequested() when syncRequested != null:
return syncRequested();case SyncFullNowRequested() when fullSyncRequested != null:
return fullSyncRequested();case SyncRetryItemRequested() when retryItemRequested != null:
return retryItemRequested(_that.itemId);case SyncDiscardItemRequested() when discardItemRequested != null:
return discardItemRequested(_that.itemId);case SyncAcceptServerRequested() when acceptServerRequested != null:
return acceptServerRequested(_that.itemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function()  refreshRequested,required TResult Function()  syncRequested,required TResult Function()  fullSyncRequested,required TResult Function( String itemId)  retryItemRequested,required TResult Function( String itemId)  discardItemRequested,required TResult Function( String itemId)  acceptServerRequested,}) {final _that = this;
switch (_that) {
case SyncLoadRequested():
return loadRequested();case SyncRefreshRequested():
return refreshRequested();case SyncNowRequested():
return syncRequested();case SyncFullNowRequested():
return fullSyncRequested();case SyncRetryItemRequested():
return retryItemRequested(_that.itemId);case SyncDiscardItemRequested():
return discardItemRequested(_that.itemId);case SyncAcceptServerRequested():
return acceptServerRequested(_that.itemId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function()?  refreshRequested,TResult? Function()?  syncRequested,TResult? Function()?  fullSyncRequested,TResult? Function( String itemId)?  retryItemRequested,TResult? Function( String itemId)?  discardItemRequested,TResult? Function( String itemId)?  acceptServerRequested,}) {final _that = this;
switch (_that) {
case SyncLoadRequested() when loadRequested != null:
return loadRequested();case SyncRefreshRequested() when refreshRequested != null:
return refreshRequested();case SyncNowRequested() when syncRequested != null:
return syncRequested();case SyncFullNowRequested() when fullSyncRequested != null:
return fullSyncRequested();case SyncRetryItemRequested() when retryItemRequested != null:
return retryItemRequested(_that.itemId);case SyncDiscardItemRequested() when discardItemRequested != null:
return discardItemRequested(_that.itemId);case SyncAcceptServerRequested() when acceptServerRequested != null:
return acceptServerRequested(_that.itemId);case _:
  return null;

}
}

}

/// @nodoc


class SyncLoadRequested implements SyncEvent {
  const SyncLoadRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncLoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent.loadRequested()';
}


}




/// @nodoc


class SyncRefreshRequested implements SyncEvent {
  const SyncRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent.refreshRequested()';
}


}




/// @nodoc


class SyncNowRequested implements SyncEvent {
  const SyncNowRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncNowRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent.syncRequested()';
}


}




/// @nodoc


class SyncFullNowRequested implements SyncEvent {
  const SyncFullNowRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncFullNowRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent.fullSyncRequested()';
}


}




/// @nodoc


class SyncRetryItemRequested implements SyncEvent {
  const SyncRetryItemRequested(this.itemId);
  

 final  String itemId;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncRetryItemRequestedCopyWith<SyncRetryItemRequested> get copyWith => _$SyncRetryItemRequestedCopyWithImpl<SyncRetryItemRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncRetryItemRequested&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'SyncEvent.retryItemRequested(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $SyncRetryItemRequestedCopyWith<$Res> implements $SyncEventCopyWith<$Res> {
  factory $SyncRetryItemRequestedCopyWith(SyncRetryItemRequested value, $Res Function(SyncRetryItemRequested) _then) = _$SyncRetryItemRequestedCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$SyncRetryItemRequestedCopyWithImpl<$Res>
    implements $SyncRetryItemRequestedCopyWith<$Res> {
  _$SyncRetryItemRequestedCopyWithImpl(this._self, this._then);

  final SyncRetryItemRequested _self;
  final $Res Function(SyncRetryItemRequested) _then;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(SyncRetryItemRequested(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SyncDiscardItemRequested implements SyncEvent {
  const SyncDiscardItemRequested(this.itemId);
  

 final  String itemId;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncDiscardItemRequestedCopyWith<SyncDiscardItemRequested> get copyWith => _$SyncDiscardItemRequestedCopyWithImpl<SyncDiscardItemRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncDiscardItemRequested&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'SyncEvent.discardItemRequested(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $SyncDiscardItemRequestedCopyWith<$Res> implements $SyncEventCopyWith<$Res> {
  factory $SyncDiscardItemRequestedCopyWith(SyncDiscardItemRequested value, $Res Function(SyncDiscardItemRequested) _then) = _$SyncDiscardItemRequestedCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$SyncDiscardItemRequestedCopyWithImpl<$Res>
    implements $SyncDiscardItemRequestedCopyWith<$Res> {
  _$SyncDiscardItemRequestedCopyWithImpl(this._self, this._then);

  final SyncDiscardItemRequested _self;
  final $Res Function(SyncDiscardItemRequested) _then;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(SyncDiscardItemRequested(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SyncAcceptServerRequested implements SyncEvent {
  const SyncAcceptServerRequested(this.itemId);
  

 final  String itemId;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncAcceptServerRequestedCopyWith<SyncAcceptServerRequested> get copyWith => _$SyncAcceptServerRequestedCopyWithImpl<SyncAcceptServerRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncAcceptServerRequested&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'SyncEvent.acceptServerRequested(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $SyncAcceptServerRequestedCopyWith<$Res> implements $SyncEventCopyWith<$Res> {
  factory $SyncAcceptServerRequestedCopyWith(SyncAcceptServerRequested value, $Res Function(SyncAcceptServerRequested) _then) = _$SyncAcceptServerRequestedCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$SyncAcceptServerRequestedCopyWithImpl<$Res>
    implements $SyncAcceptServerRequestedCopyWith<$Res> {
  _$SyncAcceptServerRequestedCopyWithImpl(this._self, this._then);

  final SyncAcceptServerRequested _self;
  final $Res Function(SyncAcceptServerRequested) _then;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(SyncAcceptServerRequested(
null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SyncState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncState()';
}


}

/// @nodoc
class $SyncStateCopyWith<$Res>  {
$SyncStateCopyWith(SyncState _, $Res Function(SyncState) __);
}


/// Adds pattern-matching-related methods to [SyncState].
extension SyncStatePatterns on SyncState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SyncInitial value)?  initial,TResult Function( SyncLoading value)?  loading,TResult Function( SyncLoaded value)?  loaded,TResult Function( SyncError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SyncInitial() when initial != null:
return initial(_that);case SyncLoading() when loading != null:
return loading(_that);case SyncLoaded() when loaded != null:
return loaded(_that);case SyncError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SyncInitial value)  initial,required TResult Function( SyncLoading value)  loading,required TResult Function( SyncLoaded value)  loaded,required TResult Function( SyncError value)  error,}){
final _that = this;
switch (_that) {
case SyncInitial():
return initial(_that);case SyncLoading():
return loading(_that);case SyncLoaded():
return loaded(_that);case SyncError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SyncInitial value)?  initial,TResult? Function( SyncLoading value)?  loading,TResult? Function( SyncLoaded value)?  loaded,TResult? Function( SyncError value)?  error,}){
final _that = this;
switch (_that) {
case SyncInitial() when initial != null:
return initial(_that);case SyncLoading() when loading != null:
return loading(_that);case SyncLoaded() when loaded != null:
return loaded(_that);case SyncError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( SyncStatusEntity status,  List<SyncQueueItemEntity> items,  SyncRunResultEntity? lastResult,  AppError? actionError)?  loaded,TResult Function( AppError error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SyncInitial() when initial != null:
return initial();case SyncLoading() when loading != null:
return loading();case SyncLoaded() when loaded != null:
return loaded(_that.status,_that.items,_that.lastResult,_that.actionError);case SyncError() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( SyncStatusEntity status,  List<SyncQueueItemEntity> items,  SyncRunResultEntity? lastResult,  AppError? actionError)  loaded,required TResult Function( AppError error)  error,}) {final _that = this;
switch (_that) {
case SyncInitial():
return initial();case SyncLoading():
return loading();case SyncLoaded():
return loaded(_that.status,_that.items,_that.lastResult,_that.actionError);case SyncError():
return error(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( SyncStatusEntity status,  List<SyncQueueItemEntity> items,  SyncRunResultEntity? lastResult,  AppError? actionError)?  loaded,TResult? Function( AppError error)?  error,}) {final _that = this;
switch (_that) {
case SyncInitial() when initial != null:
return initial();case SyncLoading() when loading != null:
return loading();case SyncLoaded() when loaded != null:
return loaded(_that.status,_that.items,_that.lastResult,_that.actionError);case SyncError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class SyncInitial implements SyncState {
  const SyncInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncState.initial()';
}


}




/// @nodoc


class SyncLoading implements SyncState {
  const SyncLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncState.loading()';
}


}




/// @nodoc


class SyncLoaded implements SyncState {
  const SyncLoaded({required this.status, required  List<SyncQueueItemEntity> items, this.lastResult, this.actionError}): _items = items;
  

 final  SyncStatusEntity status;
 final  List<SyncQueueItemEntity> _items;
 List<SyncQueueItemEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  SyncRunResultEntity? lastResult;
 final  AppError? actionError;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncLoadedCopyWith<SyncLoaded> get copyWith => _$SyncLoadedCopyWithImpl<SyncLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncLoaded&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.lastResult, lastResult) || other.lastResult == lastResult)&&(identical(other.actionError, actionError) || other.actionError == actionError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),lastResult,actionError);
}

@override
String toString() {
    return 'SyncState.loaded(status: $status, items: $items, lastResult: $lastResult, actionError: $actionError)';
}


}

/// @nodoc
abstract mixin class $SyncLoadedCopyWith<$Res> implements $SyncStateCopyWith<$Res> {
  factory $SyncLoadedCopyWith(SyncLoaded value, $Res Function(SyncLoaded) _then) = _$SyncLoadedCopyWithImpl;
@useResult
$Res call({
 SyncStatusEntity status, List<SyncQueueItemEntity> items, SyncRunResultEntity? lastResult, AppError? actionError
});


$SyncStatusEntityCopyWith<$Res> get status;$SyncRunResultEntityCopyWith<$Res>? get lastResult;$AppErrorCopyWith<$Res>? get actionError;

}
/// @nodoc
class _$SyncLoadedCopyWithImpl<$Res>
    implements $SyncLoadedCopyWith<$Res> {
  _$SyncLoadedCopyWithImpl(this._self, this._then);

  final SyncLoaded _self;
  final $Res Function(SyncLoaded) _then;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? lastResult = freezed,Object? actionError = freezed,}) {
  return _then(SyncLoaded(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SyncStatusEntity,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SyncQueueItemEntity>,lastResult: freezed == lastResult ? _self.lastResult : lastResult // ignore: cast_nullable_to_non_nullable
as SyncRunResultEntity?,actionError: freezed == actionError ? _self.actionError : actionError // ignore: cast_nullable_to_non_nullable
as AppError?,
  ));
}

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncStatusEntityCopyWith<$Res> get status {
  
  return $SyncStatusEntityCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SyncRunResultEntityCopyWith<$Res>? get lastResult {
    if (_self.lastResult == null) {
    return null;
  }

  return $SyncRunResultEntityCopyWith<$Res>(_self.lastResult!, (value) {
    return _then(_self.copyWith(lastResult: value));
  });
}/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppErrorCopyWith<$Res>? get actionError {
    if (_self.actionError == null) {
    return null;
  }

  return $AppErrorCopyWith<$Res>(_self.actionError!, (value) {
    return _then(_self.copyWith(actionError: value));
  });
}
}

/// @nodoc


class SyncError implements SyncState {
  const SyncError(this.error);
  

 final  AppError error;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncErrorCopyWith<SyncError> get copyWith => _$SyncErrorCopyWithImpl<SyncError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'SyncState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $SyncErrorCopyWith<$Res> implements $SyncStateCopyWith<$Res> {
  factory $SyncErrorCopyWith(SyncError value, $Res Function(SyncError) _then) = _$SyncErrorCopyWithImpl;
@useResult
$Res call({
 AppError error
});


$AppErrorCopyWith<$Res> get error;

}
/// @nodoc
class _$SyncErrorCopyWithImpl<$Res>
    implements $SyncErrorCopyWith<$Res> {
  _$SyncErrorCopyWithImpl(this._self, this._then);

  final SyncError _self;
  final $Res Function(SyncError) _then;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(SyncError(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,
  ));
}

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppErrorCopyWith<$Res> get error {
  
  return $AppErrorCopyWith<$Res>(_self.error, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
