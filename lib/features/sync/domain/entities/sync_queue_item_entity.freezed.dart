// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_queue_item_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncQueueItemEntity {

 String get id; String get entityType; String get entityLocalId; String get operation; String get status; int get attempts; DateTime get createdAt; DateTime get updatedAt; String? get lastError; int? get lastStatusCode; String? get externalId; String? get remoteId; String? get transactionJournalId; String? get summary;
/// Create a copy of SyncQueueItemEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncQueueItemEntityCopyWith<SyncQueueItemEntity> get copyWith => _$SyncQueueItemEntityCopyWithImpl<SyncQueueItemEntity>(this as SyncQueueItemEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncQueueItemEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncQueueItemEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.entityLocalId, _this.entityLocalId) || other.entityLocalId == _this.entityLocalId)&&(identical(other.operation, _this.operation) || other.operation == _this.operation)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.attempts, _this.attempts) || other.attempts == _this.attempts)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError)&&(identical(other.lastStatusCode, _this.lastStatusCode) || other.lastStatusCode == _this.lastStatusCode)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.remoteId, _this.remoteId) || other.remoteId == _this.remoteId)&&(identical(other.transactionJournalId, _this.transactionJournalId) || other.transactionJournalId == _this.transactionJournalId)&&(identical(other.summary, _this.summary) || other.summary == _this.summary));
}


@override
int get hashCode {
  final _this = this as SyncQueueItemEntity;
  return Object.hash(runtimeType,_this.id,_this.entityType,_this.entityLocalId,_this.operation,_this.status,_this.attempts,_this.createdAt,_this.updatedAt,_this.lastError,_this.lastStatusCode,_this.externalId,_this.remoteId,_this.transactionJournalId,_this.summary);
}

@override
String toString() {
  final _this = this as SyncQueueItemEntity;
  return 'SyncQueueItemEntity(id: ${_this.id}, entityType: ${_this.entityType}, entityLocalId: ${_this.entityLocalId}, operation: ${_this.operation}, status: ${_this.status}, attempts: ${_this.attempts}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, lastError: ${_this.lastError}, lastStatusCode: ${_this.lastStatusCode}, externalId: ${_this.externalId}, remoteId: ${_this.remoteId}, transactionJournalId: ${_this.transactionJournalId}, summary: ${_this.summary})';
}


}

/// @nodoc
abstract mixin class $SyncQueueItemEntityCopyWith<$Res>  {
  factory $SyncQueueItemEntityCopyWith(SyncQueueItemEntity value, $Res Function(SyncQueueItemEntity) _then) = _$SyncQueueItemEntityCopyWithImpl;
@useResult
$Res call({
 String id, String entityType, String entityLocalId, String operation, String status, int attempts, DateTime createdAt, DateTime updatedAt, String? lastError, int? lastStatusCode, String? externalId, String? remoteId, String? transactionJournalId, String? summary
});




}
/// @nodoc
class _$SyncQueueItemEntityCopyWithImpl<$Res>
    implements $SyncQueueItemEntityCopyWith<$Res> {
  _$SyncQueueItemEntityCopyWithImpl(this._self, this._then);

  final SyncQueueItemEntity _self;
  final $Res Function(SyncQueueItemEntity) _then;

/// Create a copy of SyncQueueItemEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entityType = null,Object? entityLocalId = null,Object? operation = null,Object? status = null,Object? attempts = null,Object? createdAt = null,Object? updatedAt = null,Object? lastError = freezed,Object? lastStatusCode = freezed,Object? externalId = freezed,Object? remoteId = freezed,Object? transactionJournalId = freezed,Object? summary = freezed,}) {
  return _then(SyncQueueItemEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityLocalId: null == entityLocalId ? _self.entityLocalId : entityLocalId // ignore: cast_nullable_to_non_nullable
as String,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,lastStatusCode: freezed == lastStatusCode ? _self.lastStatusCode : lastStatusCode // ignore: cast_nullable_to_non_nullable
as int?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,transactionJournalId: freezed == transactionJournalId ? _self.transactionJournalId : transactionJournalId // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncQueueItemEntity].
extension SyncQueueItemEntityPatterns on SyncQueueItemEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncQueueItemEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncQueueItemEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncQueueItemEntity value)  $default,){
final _that = this;
switch (_that) {
case _SyncQueueItemEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncQueueItemEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SyncQueueItemEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String entityType,  String entityLocalId,  String operation,  String status,  int attempts,  DateTime createdAt,  DateTime updatedAt,  String? lastError,  int? lastStatusCode,  String? externalId,  String? remoteId,  String? transactionJournalId,  String? summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncQueueItemEntity() when $default != null:
return $default(_that.id,_that.entityType,_that.entityLocalId,_that.operation,_that.status,_that.attempts,_that.createdAt,_that.updatedAt,_that.lastError,_that.lastStatusCode,_that.externalId,_that.remoteId,_that.transactionJournalId,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String entityType,  String entityLocalId,  String operation,  String status,  int attempts,  DateTime createdAt,  DateTime updatedAt,  String? lastError,  int? lastStatusCode,  String? externalId,  String? remoteId,  String? transactionJournalId,  String? summary)  $default,) {final _that = this;
switch (_that) {
case _SyncQueueItemEntity():
return $default(_that.id,_that.entityType,_that.entityLocalId,_that.operation,_that.status,_that.attempts,_that.createdAt,_that.updatedAt,_that.lastError,_that.lastStatusCode,_that.externalId,_that.remoteId,_that.transactionJournalId,_that.summary);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String entityType,  String entityLocalId,  String operation,  String status,  int attempts,  DateTime createdAt,  DateTime updatedAt,  String? lastError,  int? lastStatusCode,  String? externalId,  String? remoteId,  String? transactionJournalId,  String? summary)?  $default,) {final _that = this;
switch (_that) {
case _SyncQueueItemEntity() when $default != null:
return $default(_that.id,_that.entityType,_that.entityLocalId,_that.operation,_that.status,_that.attempts,_that.createdAt,_that.updatedAt,_that.lastError,_that.lastStatusCode,_that.externalId,_that.remoteId,_that.transactionJournalId,_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class _SyncQueueItemEntity implements SyncQueueItemEntity {
  const _SyncQueueItemEntity({required this.id, required this.entityType, required this.entityLocalId, required this.operation, required this.status, required this.attempts, required this.createdAt, required this.updatedAt, this.lastError, this.lastStatusCode, this.externalId, this.remoteId, this.transactionJournalId, this.summary});
  

@override final  String id;
@override final  String entityType;
@override final  String entityLocalId;
@override final  String operation;
@override final  String status;
@override final  int attempts;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? lastError;
@override final  int? lastStatusCode;
@override final  String? externalId;
@override final  String? remoteId;
@override final  String? transactionJournalId;
@override final  String? summary;

/// Create a copy of SyncQueueItemEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncQueueItemEntityCopyWith<_SyncQueueItemEntity> get copyWith => __$SyncQueueItemEntityCopyWithImpl<_SyncQueueItemEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncQueueItemEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityLocalId, entityLocalId) || other.entityLocalId == entityLocalId)&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.status, status) || other.status == status)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.lastStatusCode, lastStatusCode) || other.lastStatusCode == lastStatusCode)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&(identical(other.transactionJournalId, transactionJournalId) || other.transactionJournalId == transactionJournalId)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,entityType,entityLocalId,operation,status,attempts,createdAt,updatedAt,lastError,lastStatusCode,externalId,remoteId,transactionJournalId,summary);
}

@override
String toString() {
    return 'SyncQueueItemEntity(id: $id, entityType: $entityType, entityLocalId: $entityLocalId, operation: $operation, status: $status, attempts: $attempts, createdAt: $createdAt, updatedAt: $updatedAt, lastError: $lastError, lastStatusCode: $lastStatusCode, externalId: $externalId, remoteId: $remoteId, transactionJournalId: $transactionJournalId, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$SyncQueueItemEntityCopyWith<$Res> implements $SyncQueueItemEntityCopyWith<$Res> {
  factory _$SyncQueueItemEntityCopyWith(_SyncQueueItemEntity value, $Res Function(_SyncQueueItemEntity) _then) = __$SyncQueueItemEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String entityType, String entityLocalId, String operation, String status, int attempts, DateTime createdAt, DateTime updatedAt, String? lastError, int? lastStatusCode, String? externalId, String? remoteId, String? transactionJournalId, String? summary
});




}
/// @nodoc
class __$SyncQueueItemEntityCopyWithImpl<$Res>
    implements _$SyncQueueItemEntityCopyWith<$Res> {
  __$SyncQueueItemEntityCopyWithImpl(this._self, this._then);

  final _SyncQueueItemEntity _self;
  final $Res Function(_SyncQueueItemEntity) _then;

/// Create a copy of SyncQueueItemEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entityType = null,Object? entityLocalId = null,Object? operation = null,Object? status = null,Object? attempts = null,Object? createdAt = null,Object? updatedAt = null,Object? lastError = freezed,Object? lastStatusCode = freezed,Object? externalId = freezed,Object? remoteId = freezed,Object? transactionJournalId = freezed,Object? summary = freezed,}) {
  return _then(_SyncQueueItemEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityLocalId: null == entityLocalId ? _self.entityLocalId : entityLocalId // ignore: cast_nullable_to_non_nullable
as String,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,lastStatusCode: freezed == lastStatusCode ? _self.lastStatusCode : lastStatusCode // ignore: cast_nullable_to_non_nullable
as int?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,transactionJournalId: freezed == transactionJournalId ? _self.transactionJournalId : transactionJournalId // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
