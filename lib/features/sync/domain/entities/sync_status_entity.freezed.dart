// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_status_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncStatusEntity {

 bool get isOnline; bool get isSyncing; int get pendingCount; int get failedCount; int get pendingCreates; int get pendingUpdates; int get pendingDeletes; ServerReachability get reachability; int? get lastStatusCode; String? get lastServerError; DateTime? get lastCheckedAt; DateTime? get lastSyncedAt; String? get lastSummary;
/// Create a copy of SyncStatusEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStatusEntityCopyWith<SyncStatusEntity> get copyWith => _$SyncStatusEntityCopyWithImpl<SyncStatusEntity>(this as SyncStatusEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncStatusEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStatusEntity&&(identical(other.isOnline, _this.isOnline) || other.isOnline == _this.isOnline)&&(identical(other.isSyncing, _this.isSyncing) || other.isSyncing == _this.isSyncing)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount)&&(identical(other.failedCount, _this.failedCount) || other.failedCount == _this.failedCount)&&(identical(other.pendingCreates, _this.pendingCreates) || other.pendingCreates == _this.pendingCreates)&&(identical(other.pendingUpdates, _this.pendingUpdates) || other.pendingUpdates == _this.pendingUpdates)&&(identical(other.pendingDeletes, _this.pendingDeletes) || other.pendingDeletes == _this.pendingDeletes)&&(identical(other.reachability, _this.reachability) || other.reachability == _this.reachability)&&(identical(other.lastStatusCode, _this.lastStatusCode) || other.lastStatusCode == _this.lastStatusCode)&&(identical(other.lastServerError, _this.lastServerError) || other.lastServerError == _this.lastServerError)&&(identical(other.lastCheckedAt, _this.lastCheckedAt) || other.lastCheckedAt == _this.lastCheckedAt)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt)&&(identical(other.lastSummary, _this.lastSummary) || other.lastSummary == _this.lastSummary));
}


@override
int get hashCode {
  final _this = this as SyncStatusEntity;
  return Object.hash(runtimeType,_this.isOnline,_this.isSyncing,_this.pendingCount,_this.failedCount,_this.pendingCreates,_this.pendingUpdates,_this.pendingDeletes,_this.reachability,_this.lastStatusCode,_this.lastServerError,_this.lastCheckedAt,_this.lastSyncedAt,_this.lastSummary);
}

@override
String toString() {
  final _this = this as SyncStatusEntity;
  return 'SyncStatusEntity(isOnline: ${_this.isOnline}, isSyncing: ${_this.isSyncing}, pendingCount: ${_this.pendingCount}, failedCount: ${_this.failedCount}, pendingCreates: ${_this.pendingCreates}, pendingUpdates: ${_this.pendingUpdates}, pendingDeletes: ${_this.pendingDeletes}, reachability: ${_this.reachability}, lastStatusCode: ${_this.lastStatusCode}, lastServerError: ${_this.lastServerError}, lastCheckedAt: ${_this.lastCheckedAt}, lastSyncedAt: ${_this.lastSyncedAt}, lastSummary: ${_this.lastSummary})';
}


}

/// @nodoc
abstract mixin class $SyncStatusEntityCopyWith<$Res>  {
  factory $SyncStatusEntityCopyWith(SyncStatusEntity value, $Res Function(SyncStatusEntity) _then) = _$SyncStatusEntityCopyWithImpl;
@useResult
$Res call({
 bool isOnline, bool isSyncing, int pendingCount, int failedCount, int pendingCreates, int pendingUpdates, int pendingDeletes, ServerReachability reachability, int? lastStatusCode, String? lastServerError, DateTime? lastCheckedAt, DateTime? lastSyncedAt, String? lastSummary
});




}
/// @nodoc
class _$SyncStatusEntityCopyWithImpl<$Res>
    implements $SyncStatusEntityCopyWith<$Res> {
  _$SyncStatusEntityCopyWithImpl(this._self, this._then);

  final SyncStatusEntity _self;
  final $Res Function(SyncStatusEntity) _then;

/// Create a copy of SyncStatusEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOnline = null,Object? isSyncing = null,Object? pendingCount = null,Object? failedCount = null,Object? pendingCreates = null,Object? pendingUpdates = null,Object? pendingDeletes = null,Object? reachability = null,Object? lastStatusCode = freezed,Object? lastServerError = freezed,Object? lastCheckedAt = freezed,Object? lastSyncedAt = freezed,Object? lastSummary = freezed,}) {
  return _then(SyncStatusEntity(
isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,pendingCreates: null == pendingCreates ? _self.pendingCreates : pendingCreates // ignore: cast_nullable_to_non_nullable
as int,pendingUpdates: null == pendingUpdates ? _self.pendingUpdates : pendingUpdates // ignore: cast_nullable_to_non_nullable
as int,pendingDeletes: null == pendingDeletes ? _self.pendingDeletes : pendingDeletes // ignore: cast_nullable_to_non_nullable
as int,reachability: null == reachability ? _self.reachability : reachability // ignore: cast_nullable_to_non_nullable
as ServerReachability,lastStatusCode: freezed == lastStatusCode ? _self.lastStatusCode : lastStatusCode // ignore: cast_nullable_to_non_nullable
as int?,lastServerError: freezed == lastServerError ? _self.lastServerError : lastServerError // ignore: cast_nullable_to_non_nullable
as String?,lastCheckedAt: freezed == lastCheckedAt ? _self.lastCheckedAt : lastCheckedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncStatusEntity].
extension SyncStatusEntityPatterns on SyncStatusEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncStatusEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncStatusEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncStatusEntity value)  $default,){
final _that = this;
switch (_that) {
case _SyncStatusEntity():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncStatusEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SyncStatusEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOnline,  bool isSyncing,  int pendingCount,  int failedCount,  int pendingCreates,  int pendingUpdates,  int pendingDeletes,  ServerReachability reachability,  int? lastStatusCode,  String? lastServerError,  DateTime? lastCheckedAt,  DateTime? lastSyncedAt,  String? lastSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncStatusEntity() when $default != null:
return $default(_that.isOnline,_that.isSyncing,_that.pendingCount,_that.failedCount,_that.pendingCreates,_that.pendingUpdates,_that.pendingDeletes,_that.reachability,_that.lastStatusCode,_that.lastServerError,_that.lastCheckedAt,_that.lastSyncedAt,_that.lastSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOnline,  bool isSyncing,  int pendingCount,  int failedCount,  int pendingCreates,  int pendingUpdates,  int pendingDeletes,  ServerReachability reachability,  int? lastStatusCode,  String? lastServerError,  DateTime? lastCheckedAt,  DateTime? lastSyncedAt,  String? lastSummary)  $default,) {final _that = this;
switch (_that) {
case _SyncStatusEntity():
return $default(_that.isOnline,_that.isSyncing,_that.pendingCount,_that.failedCount,_that.pendingCreates,_that.pendingUpdates,_that.pendingDeletes,_that.reachability,_that.lastStatusCode,_that.lastServerError,_that.lastCheckedAt,_that.lastSyncedAt,_that.lastSummary);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOnline,  bool isSyncing,  int pendingCount,  int failedCount,  int pendingCreates,  int pendingUpdates,  int pendingDeletes,  ServerReachability reachability,  int? lastStatusCode,  String? lastServerError,  DateTime? lastCheckedAt,  DateTime? lastSyncedAt,  String? lastSummary)?  $default,) {final _that = this;
switch (_that) {
case _SyncStatusEntity() when $default != null:
return $default(_that.isOnline,_that.isSyncing,_that.pendingCount,_that.failedCount,_that.pendingCreates,_that.pendingUpdates,_that.pendingDeletes,_that.reachability,_that.lastStatusCode,_that.lastServerError,_that.lastCheckedAt,_that.lastSyncedAt,_that.lastSummary);case _:
  return null;

}
}

}

/// @nodoc


class _SyncStatusEntity extends SyncStatusEntity {
  const _SyncStatusEntity({required this.isOnline, required this.isSyncing, required this.pendingCount, required this.failedCount, this.pendingCreates = 0, this.pendingUpdates = 0, this.pendingDeletes = 0, this.reachability = ServerReachability.unknown, this.lastStatusCode, this.lastServerError, this.lastCheckedAt, this.lastSyncedAt, this.lastSummary}): super._();
  

@override final  bool isOnline;
@override final  bool isSyncing;
@override final  int pendingCount;
@override final  int failedCount;
@override@JsonKey() final  int pendingCreates;
@override@JsonKey() final  int pendingUpdates;
@override@JsonKey() final  int pendingDeletes;
@override@JsonKey() final  ServerReachability reachability;
@override final  int? lastStatusCode;
@override final  String? lastServerError;
@override final  DateTime? lastCheckedAt;
@override final  DateTime? lastSyncedAt;
@override final  String? lastSummary;

/// Create a copy of SyncStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStatusEntityCopyWith<_SyncStatusEntity> get copyWith => __$SyncStatusEntityCopyWithImpl<_SyncStatusEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStatusEntity&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isSyncing, isSyncing) || other.isSyncing == isSyncing)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.pendingCreates, pendingCreates) || other.pendingCreates == pendingCreates)&&(identical(other.pendingUpdates, pendingUpdates) || other.pendingUpdates == pendingUpdates)&&(identical(other.pendingDeletes, pendingDeletes) || other.pendingDeletes == pendingDeletes)&&(identical(other.reachability, reachability) || other.reachability == reachability)&&(identical(other.lastStatusCode, lastStatusCode) || other.lastStatusCode == lastStatusCode)&&(identical(other.lastServerError, lastServerError) || other.lastServerError == lastServerError)&&(identical(other.lastCheckedAt, lastCheckedAt) || other.lastCheckedAt == lastCheckedAt)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isOnline,isSyncing,pendingCount,failedCount,pendingCreates,pendingUpdates,pendingDeletes,reachability,lastStatusCode,lastServerError,lastCheckedAt,lastSyncedAt,lastSummary);
}

@override
String toString() {
    return 'SyncStatusEntity(isOnline: $isOnline, isSyncing: $isSyncing, pendingCount: $pendingCount, failedCount: $failedCount, pendingCreates: $pendingCreates, pendingUpdates: $pendingUpdates, pendingDeletes: $pendingDeletes, reachability: $reachability, lastStatusCode: $lastStatusCode, lastServerError: $lastServerError, lastCheckedAt: $lastCheckedAt, lastSyncedAt: $lastSyncedAt, lastSummary: $lastSummary)';
}


}

/// @nodoc
abstract mixin class _$SyncStatusEntityCopyWith<$Res> implements $SyncStatusEntityCopyWith<$Res> {
  factory _$SyncStatusEntityCopyWith(_SyncStatusEntity value, $Res Function(_SyncStatusEntity) _then) = __$SyncStatusEntityCopyWithImpl;
@override @useResult
$Res call({
 bool isOnline, bool isSyncing, int pendingCount, int failedCount, int pendingCreates, int pendingUpdates, int pendingDeletes, ServerReachability reachability, int? lastStatusCode, String? lastServerError, DateTime? lastCheckedAt, DateTime? lastSyncedAt, String? lastSummary
});




}
/// @nodoc
class __$SyncStatusEntityCopyWithImpl<$Res>
    implements _$SyncStatusEntityCopyWith<$Res> {
  __$SyncStatusEntityCopyWithImpl(this._self, this._then);

  final _SyncStatusEntity _self;
  final $Res Function(_SyncStatusEntity) _then;

/// Create a copy of SyncStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOnline = null,Object? isSyncing = null,Object? pendingCount = null,Object? failedCount = null,Object? pendingCreates = null,Object? pendingUpdates = null,Object? pendingDeletes = null,Object? reachability = null,Object? lastStatusCode = freezed,Object? lastServerError = freezed,Object? lastCheckedAt = freezed,Object? lastSyncedAt = freezed,Object? lastSummary = freezed,}) {
  return _then(_SyncStatusEntity(
isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,pendingCreates: null == pendingCreates ? _self.pendingCreates : pendingCreates // ignore: cast_nullable_to_non_nullable
as int,pendingUpdates: null == pendingUpdates ? _self.pendingUpdates : pendingUpdates // ignore: cast_nullable_to_non_nullable
as int,pendingDeletes: null == pendingDeletes ? _self.pendingDeletes : pendingDeletes // ignore: cast_nullable_to_non_nullable
as int,reachability: null == reachability ? _self.reachability : reachability // ignore: cast_nullable_to_non_nullable
as ServerReachability,lastStatusCode: freezed == lastStatusCode ? _self.lastStatusCode : lastStatusCode // ignore: cast_nullable_to_non_nullable
as int?,lastServerError: freezed == lastServerError ? _self.lastServerError : lastServerError // ignore: cast_nullable_to_non_nullable
as String?,lastCheckedAt: freezed == lastCheckedAt ? _self.lastCheckedAt : lastCheckedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
