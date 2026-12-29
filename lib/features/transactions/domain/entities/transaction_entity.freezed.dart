// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionEntity {

 String get localId; String? get externalId; String? get remoteId; String? get transactionJournalId; String get type; DateTime get date; int get amountMinor; int? get pcAmountMinor; int? get foreignAmountMinor; String? get currencyId; String get currencyCode; String get currencySymbol; int get currencyDecimalPlaces; String? get foreignCurrencyCode; String? get foreignCurrencySymbol; int? get foreignCurrencyDecimalPlaces; String? get primaryCurrencyCode; String? get primaryCurrencySymbol; int? get primaryCurrencyDecimalPlaces; String? get sourceId; String? get sourceName; String? get sourceType; String? get destinationId; String? get destinationName; String? get destinationType; String? get categoryId; String? get categoryName; String? get budgetId; String? get budgetName; String? get piggyBankId; String? get piggyBankName; String get description; String? get notes; List<String> get tags; bool get reconciled; bool get isDeleted; int get splitCount; String get syncState; String? get lastError; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<TransactionEntity> get copyWith => _$TransactionEntityCopyWithImpl<TransactionEntity>(this as TransactionEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionEntity&&(identical(other.localId, _this.localId) || other.localId == _this.localId)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.remoteId, _this.remoteId) || other.remoteId == _this.remoteId)&&(identical(other.transactionJournalId, _this.transactionJournalId) || other.transactionJournalId == _this.transactionJournalId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.pcAmountMinor, _this.pcAmountMinor) || other.pcAmountMinor == _this.pcAmountMinor)&&(identical(other.foreignAmountMinor, _this.foreignAmountMinor) || other.foreignAmountMinor == _this.foreignAmountMinor)&&(identical(other.currencyId, _this.currencyId) || other.currencyId == _this.currencyId)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.currencyDecimalPlaces, _this.currencyDecimalPlaces) || other.currencyDecimalPlaces == _this.currencyDecimalPlaces)&&(identical(other.foreignCurrencyCode, _this.foreignCurrencyCode) || other.foreignCurrencyCode == _this.foreignCurrencyCode)&&(identical(other.foreignCurrencySymbol, _this.foreignCurrencySymbol) || other.foreignCurrencySymbol == _this.foreignCurrencySymbol)&&(identical(other.foreignCurrencyDecimalPlaces, _this.foreignCurrencyDecimalPlaces) || other.foreignCurrencyDecimalPlaces == _this.foreignCurrencyDecimalPlaces)&&(identical(other.primaryCurrencyCode, _this.primaryCurrencyCode) || other.primaryCurrencyCode == _this.primaryCurrencyCode)&&(identical(other.primaryCurrencySymbol, _this.primaryCurrencySymbol) || other.primaryCurrencySymbol == _this.primaryCurrencySymbol)&&(identical(other.primaryCurrencyDecimalPlaces, _this.primaryCurrencyDecimalPlaces) || other.primaryCurrencyDecimalPlaces == _this.primaryCurrencyDecimalPlaces)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.destinationId, _this.destinationId) || other.destinationId == _this.destinationId)&&(identical(other.destinationName, _this.destinationName) || other.destinationName == _this.destinationName)&&(identical(other.destinationType, _this.destinationType) || other.destinationType == _this.destinationType)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.budgetId, _this.budgetId) || other.budgetId == _this.budgetId)&&(identical(other.budgetName, _this.budgetName) || other.budgetName == _this.budgetName)&&(identical(other.piggyBankId, _this.piggyBankId) || other.piggyBankId == _this.piggyBankId)&&(identical(other.piggyBankName, _this.piggyBankName) || other.piggyBankName == _this.piggyBankName)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.reconciled, _this.reconciled) || other.reconciled == _this.reconciled)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.splitCount, _this.splitCount) || other.splitCount == _this.splitCount)&&(identical(other.syncState, _this.syncState) || other.syncState == _this.syncState)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as TransactionEntity;
  return Object.hashAll([runtimeType,_this.localId,_this.externalId,_this.remoteId,_this.transactionJournalId,_this.type,_this.date,_this.amountMinor,_this.pcAmountMinor,_this.foreignAmountMinor,_this.currencyId,_this.currencyCode,_this.currencySymbol,_this.currencyDecimalPlaces,_this.foreignCurrencyCode,_this.foreignCurrencySymbol,_this.foreignCurrencyDecimalPlaces,_this.primaryCurrencyCode,_this.primaryCurrencySymbol,_this.primaryCurrencyDecimalPlaces,_this.sourceId,_this.sourceName,_this.sourceType,_this.destinationId,_this.destinationName,_this.destinationType,_this.categoryId,_this.categoryName,_this.budgetId,_this.budgetName,_this.piggyBankId,_this.piggyBankName,_this.description,_this.notes,const DeepCollectionEquality().hash(_this.tags),_this.reconciled,_this.isDeleted,_this.splitCount,_this.syncState,_this.lastError,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as TransactionEntity;
  return 'TransactionEntity(localId: ${_this.localId}, externalId: ${_this.externalId}, remoteId: ${_this.remoteId}, transactionJournalId: ${_this.transactionJournalId}, type: ${_this.type}, date: ${_this.date}, amountMinor: ${_this.amountMinor}, pcAmountMinor: ${_this.pcAmountMinor}, foreignAmountMinor: ${_this.foreignAmountMinor}, currencyId: ${_this.currencyId}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, currencyDecimalPlaces: ${_this.currencyDecimalPlaces}, foreignCurrencyCode: ${_this.foreignCurrencyCode}, foreignCurrencySymbol: ${_this.foreignCurrencySymbol}, foreignCurrencyDecimalPlaces: ${_this.foreignCurrencyDecimalPlaces}, primaryCurrencyCode: ${_this.primaryCurrencyCode}, primaryCurrencySymbol: ${_this.primaryCurrencySymbol}, primaryCurrencyDecimalPlaces: ${_this.primaryCurrencyDecimalPlaces}, sourceId: ${_this.sourceId}, sourceName: ${_this.sourceName}, sourceType: ${_this.sourceType}, destinationId: ${_this.destinationId}, destinationName: ${_this.destinationName}, destinationType: ${_this.destinationType}, categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, budgetId: ${_this.budgetId}, budgetName: ${_this.budgetName}, piggyBankId: ${_this.piggyBankId}, piggyBankName: ${_this.piggyBankName}, description: ${_this.description}, notes: ${_this.notes}, tags: ${_this.tags}, reconciled: ${_this.reconciled}, isDeleted: ${_this.isDeleted}, splitCount: ${_this.splitCount}, syncState: ${_this.syncState}, lastError: ${_this.lastError}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TransactionEntityCopyWith<$Res>  {
  factory $TransactionEntityCopyWith(TransactionEntity value, $Res Function(TransactionEntity) _then) = _$TransactionEntityCopyWithImpl;
@useResult
$Res call({
 String localId, String? externalId, String? remoteId, String? transactionJournalId, String type, DateTime date, int amountMinor, int? pcAmountMinor, int? foreignAmountMinor, String? currencyId, String currencyCode, String currencySymbol, int currencyDecimalPlaces, String? foreignCurrencyCode, String? foreignCurrencySymbol, int? foreignCurrencyDecimalPlaces, String? primaryCurrencyCode, String? primaryCurrencySymbol, int? primaryCurrencyDecimalPlaces, String? sourceId, String? sourceName, String? sourceType, String? destinationId, String? destinationName, String? destinationType, String? categoryId, String? categoryName, String? budgetId, String? budgetName, String? piggyBankId, String? piggyBankName, String description, String? notes, List<String> tags, bool reconciled, bool isDeleted, int splitCount, String syncState, String? lastError, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$TransactionEntityCopyWithImpl<$Res>
    implements $TransactionEntityCopyWith<$Res> {
  _$TransactionEntityCopyWithImpl(this._self, this._then);

  final TransactionEntity _self;
  final $Res Function(TransactionEntity) _then;

/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localId = null,Object? externalId = freezed,Object? remoteId = freezed,Object? transactionJournalId = freezed,Object? type = null,Object? date = null,Object? amountMinor = null,Object? pcAmountMinor = freezed,Object? foreignAmountMinor = freezed,Object? currencyId = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? foreignCurrencyCode = freezed,Object? foreignCurrencySymbol = freezed,Object? foreignCurrencyDecimalPlaces = freezed,Object? primaryCurrencyCode = freezed,Object? primaryCurrencySymbol = freezed,Object? primaryCurrencyDecimalPlaces = freezed,Object? sourceId = freezed,Object? sourceName = freezed,Object? sourceType = freezed,Object? destinationId = freezed,Object? destinationName = freezed,Object? destinationType = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? budgetId = freezed,Object? budgetName = freezed,Object? piggyBankId = freezed,Object? piggyBankName = freezed,Object? description = null,Object? notes = freezed,Object? tags = null,Object? reconciled = null,Object? isDeleted = null,Object? splitCount = null,Object? syncState = null,Object? lastError = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(TransactionEntity(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,transactionJournalId: freezed == transactionJournalId ? _self.transactionJournalId : transactionJournalId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,pcAmountMinor: freezed == pcAmountMinor ? _self.pcAmountMinor : pcAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,foreignAmountMinor: freezed == foreignAmountMinor ? _self.foreignAmountMinor : foreignAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,currencyId: freezed == currencyId ? _self.currencyId : currencyId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,foreignCurrencyCode: freezed == foreignCurrencyCode ? _self.foreignCurrencyCode : foreignCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencySymbol: freezed == foreignCurrencySymbol ? _self.foreignCurrencySymbol : foreignCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencyDecimalPlaces: freezed == foreignCurrencyDecimalPlaces ? _self.foreignCurrencyDecimalPlaces : foreignCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,primaryCurrencyCode: freezed == primaryCurrencyCode ? _self.primaryCurrencyCode : primaryCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencySymbol: freezed == primaryCurrencySymbol ? _self.primaryCurrencySymbol : primaryCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencyDecimalPlaces: freezed == primaryCurrencyDecimalPlaces ? _self.primaryCurrencyDecimalPlaces : primaryCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceType: freezed == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String?,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String?,destinationName: freezed == destinationName ? _self.destinationName : destinationName // ignore: cast_nullable_to_non_nullable
as String?,destinationType: freezed == destinationType ? _self.destinationType : destinationType // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,budgetId: freezed == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String?,budgetName: freezed == budgetName ? _self.budgetName : budgetName // ignore: cast_nullable_to_non_nullable
as String?,piggyBankId: freezed == piggyBankId ? _self.piggyBankId : piggyBankId // ignore: cast_nullable_to_non_nullable
as String?,piggyBankName: freezed == piggyBankName ? _self.piggyBankName : piggyBankName // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,reconciled: null == reconciled ? _self.reconciled : reconciled // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,splitCount: null == splitCount ? _self.splitCount : splitCount // ignore: cast_nullable_to_non_nullable
as int,syncState: null == syncState ? _self.syncState : syncState // ignore: cast_nullable_to_non_nullable
as String,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionEntity].
extension TransactionEntityPatterns on TransactionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionEntity value)  $default,){
final _that = this;
switch (_that) {
case _TransactionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String localId,  String? externalId,  String? remoteId,  String? transactionJournalId,  String type,  DateTime date,  int amountMinor,  int? pcAmountMinor,  int? foreignAmountMinor,  String? currencyId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  String? foreignCurrencyCode,  String? foreignCurrencySymbol,  int? foreignCurrencyDecimalPlaces,  String? primaryCurrencyCode,  String? primaryCurrencySymbol,  int? primaryCurrencyDecimalPlaces,  String? sourceId,  String? sourceName,  String? sourceType,  String? destinationId,  String? destinationName,  String? destinationType,  String? categoryId,  String? categoryName,  String? budgetId,  String? budgetName,  String? piggyBankId,  String? piggyBankName,  String description,  String? notes,  List<String> tags,  bool reconciled,  bool isDeleted,  int splitCount,  String syncState,  String? lastError,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionEntity() when $default != null:
return $default(_that.localId,_that.externalId,_that.remoteId,_that.transactionJournalId,_that.type,_that.date,_that.amountMinor,_that.pcAmountMinor,_that.foreignAmountMinor,_that.currencyId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.foreignCurrencyCode,_that.foreignCurrencySymbol,_that.foreignCurrencyDecimalPlaces,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimalPlaces,_that.sourceId,_that.sourceName,_that.sourceType,_that.destinationId,_that.destinationName,_that.destinationType,_that.categoryId,_that.categoryName,_that.budgetId,_that.budgetName,_that.piggyBankId,_that.piggyBankName,_that.description,_that.notes,_that.tags,_that.reconciled,_that.isDeleted,_that.splitCount,_that.syncState,_that.lastError,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String localId,  String? externalId,  String? remoteId,  String? transactionJournalId,  String type,  DateTime date,  int amountMinor,  int? pcAmountMinor,  int? foreignAmountMinor,  String? currencyId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  String? foreignCurrencyCode,  String? foreignCurrencySymbol,  int? foreignCurrencyDecimalPlaces,  String? primaryCurrencyCode,  String? primaryCurrencySymbol,  int? primaryCurrencyDecimalPlaces,  String? sourceId,  String? sourceName,  String? sourceType,  String? destinationId,  String? destinationName,  String? destinationType,  String? categoryId,  String? categoryName,  String? budgetId,  String? budgetName,  String? piggyBankId,  String? piggyBankName,  String description,  String? notes,  List<String> tags,  bool reconciled,  bool isDeleted,  int splitCount,  String syncState,  String? lastError,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TransactionEntity():
return $default(_that.localId,_that.externalId,_that.remoteId,_that.transactionJournalId,_that.type,_that.date,_that.amountMinor,_that.pcAmountMinor,_that.foreignAmountMinor,_that.currencyId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.foreignCurrencyCode,_that.foreignCurrencySymbol,_that.foreignCurrencyDecimalPlaces,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimalPlaces,_that.sourceId,_that.sourceName,_that.sourceType,_that.destinationId,_that.destinationName,_that.destinationType,_that.categoryId,_that.categoryName,_that.budgetId,_that.budgetName,_that.piggyBankId,_that.piggyBankName,_that.description,_that.notes,_that.tags,_that.reconciled,_that.isDeleted,_that.splitCount,_that.syncState,_that.lastError,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String localId,  String? externalId,  String? remoteId,  String? transactionJournalId,  String type,  DateTime date,  int amountMinor,  int? pcAmountMinor,  int? foreignAmountMinor,  String? currencyId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  String? foreignCurrencyCode,  String? foreignCurrencySymbol,  int? foreignCurrencyDecimalPlaces,  String? primaryCurrencyCode,  String? primaryCurrencySymbol,  int? primaryCurrencyDecimalPlaces,  String? sourceId,  String? sourceName,  String? sourceType,  String? destinationId,  String? destinationName,  String? destinationType,  String? categoryId,  String? categoryName,  String? budgetId,  String? budgetName,  String? piggyBankId,  String? piggyBankName,  String description,  String? notes,  List<String> tags,  bool reconciled,  bool isDeleted,  int splitCount,  String syncState,  String? lastError,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TransactionEntity() when $default != null:
return $default(_that.localId,_that.externalId,_that.remoteId,_that.transactionJournalId,_that.type,_that.date,_that.amountMinor,_that.pcAmountMinor,_that.foreignAmountMinor,_that.currencyId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.foreignCurrencyCode,_that.foreignCurrencySymbol,_that.foreignCurrencyDecimalPlaces,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimalPlaces,_that.sourceId,_that.sourceName,_that.sourceType,_that.destinationId,_that.destinationName,_that.destinationType,_that.categoryId,_that.categoryName,_that.budgetId,_that.budgetName,_that.piggyBankId,_that.piggyBankName,_that.description,_that.notes,_that.tags,_that.reconciled,_that.isDeleted,_that.splitCount,_that.syncState,_that.lastError,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionEntity implements TransactionEntity {
  const _TransactionEntity({required this.localId, this.externalId, this.remoteId, this.transactionJournalId, required this.type, required this.date, required this.amountMinor, this.pcAmountMinor, this.foreignAmountMinor, this.currencyId, required this.currencyCode, required this.currencySymbol, this.currencyDecimalPlaces = 2, this.foreignCurrencyCode, this.foreignCurrencySymbol, this.foreignCurrencyDecimalPlaces, this.primaryCurrencyCode, this.primaryCurrencySymbol, this.primaryCurrencyDecimalPlaces, this.sourceId, this.sourceName, this.sourceType, this.destinationId, this.destinationName, this.destinationType, this.categoryId, this.categoryName, this.budgetId, this.budgetName, this.piggyBankId, this.piggyBankName, required this.description, this.notes,  List<String> tags = const <String>[], this.reconciled = false, this.isDeleted = false, this.splitCount = 1, required this.syncState, this.lastError, required this.createdAt, required this.updatedAt}): _tags = tags;
  

@override final  String localId;
@override final  String? externalId;
@override final  String? remoteId;
@override final  String? transactionJournalId;
@override final  String type;
@override final  DateTime date;
@override final  int amountMinor;
@override final  int? pcAmountMinor;
@override final  int? foreignAmountMinor;
@override final  String? currencyId;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int currencyDecimalPlaces;
@override final  String? foreignCurrencyCode;
@override final  String? foreignCurrencySymbol;
@override final  int? foreignCurrencyDecimalPlaces;
@override final  String? primaryCurrencyCode;
@override final  String? primaryCurrencySymbol;
@override final  int? primaryCurrencyDecimalPlaces;
@override final  String? sourceId;
@override final  String? sourceName;
@override final  String? sourceType;
@override final  String? destinationId;
@override final  String? destinationName;
@override final  String? destinationType;
@override final  String? categoryId;
@override final  String? categoryName;
@override final  String? budgetId;
@override final  String? budgetName;
@override final  String? piggyBankId;
@override final  String? piggyBankName;
@override final  String description;
@override final  String? notes;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool reconciled;
@override@JsonKey() final  bool isDeleted;
@override@JsonKey() final  int splitCount;
@override final  String syncState;
@override final  String? lastError;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionEntityCopyWith<_TransactionEntity> get copyWith => __$TransactionEntityCopyWithImpl<_TransactionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionEntity&&(identical(other.localId, localId) || other.localId == localId)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&(identical(other.transactionJournalId, transactionJournalId) || other.transactionJournalId == transactionJournalId)&&(identical(other.type, type) || other.type == type)&&(identical(other.date, date) || other.date == date)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.pcAmountMinor, pcAmountMinor) || other.pcAmountMinor == pcAmountMinor)&&(identical(other.foreignAmountMinor, foreignAmountMinor) || other.foreignAmountMinor == foreignAmountMinor)&&(identical(other.currencyId, currencyId) || other.currencyId == currencyId)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.currencyDecimalPlaces, currencyDecimalPlaces) || other.currencyDecimalPlaces == currencyDecimalPlaces)&&(identical(other.foreignCurrencyCode, foreignCurrencyCode) || other.foreignCurrencyCode == foreignCurrencyCode)&&(identical(other.foreignCurrencySymbol, foreignCurrencySymbol) || other.foreignCurrencySymbol == foreignCurrencySymbol)&&(identical(other.foreignCurrencyDecimalPlaces, foreignCurrencyDecimalPlaces) || other.foreignCurrencyDecimalPlaces == foreignCurrencyDecimalPlaces)&&(identical(other.primaryCurrencyCode, primaryCurrencyCode) || other.primaryCurrencyCode == primaryCurrencyCode)&&(identical(other.primaryCurrencySymbol, primaryCurrencySymbol) || other.primaryCurrencySymbol == primaryCurrencySymbol)&&(identical(other.primaryCurrencyDecimalPlaces, primaryCurrencyDecimalPlaces) || other.primaryCurrencyDecimalPlaces == primaryCurrencyDecimalPlaces)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.destinationName, destinationName) || other.destinationName == destinationName)&&(identical(other.destinationType, destinationType) || other.destinationType == destinationType)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.budgetId, budgetId) || other.budgetId == budgetId)&&(identical(other.budgetName, budgetName) || other.budgetName == budgetName)&&(identical(other.piggyBankId, piggyBankId) || other.piggyBankId == piggyBankId)&&(identical(other.piggyBankName, piggyBankName) || other.piggyBankName == piggyBankName)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.reconciled, reconciled) || other.reconciled == reconciled)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.splitCount, splitCount) || other.splitCount == splitCount)&&(identical(other.syncState, syncState) || other.syncState == syncState)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,localId,externalId,remoteId,transactionJournalId,type,date,amountMinor,pcAmountMinor,foreignAmountMinor,currencyId,currencyCode,currencySymbol,currencyDecimalPlaces,foreignCurrencyCode,foreignCurrencySymbol,foreignCurrencyDecimalPlaces,primaryCurrencyCode,primaryCurrencySymbol,primaryCurrencyDecimalPlaces,sourceId,sourceName,sourceType,destinationId,destinationName,destinationType,categoryId,categoryName,budgetId,budgetName,piggyBankId,piggyBankName,description,notes,const DeepCollectionEquality().hash(_tags),reconciled,isDeleted,splitCount,syncState,lastError,createdAt,updatedAt]);
}

@override
String toString() {
    return 'TransactionEntity(localId: $localId, externalId: $externalId, remoteId: $remoteId, transactionJournalId: $transactionJournalId, type: $type, date: $date, amountMinor: $amountMinor, pcAmountMinor: $pcAmountMinor, foreignAmountMinor: $foreignAmountMinor, currencyId: $currencyId, currencyCode: $currencyCode, currencySymbol: $currencySymbol, currencyDecimalPlaces: $currencyDecimalPlaces, foreignCurrencyCode: $foreignCurrencyCode, foreignCurrencySymbol: $foreignCurrencySymbol, foreignCurrencyDecimalPlaces: $foreignCurrencyDecimalPlaces, primaryCurrencyCode: $primaryCurrencyCode, primaryCurrencySymbol: $primaryCurrencySymbol, primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, sourceId: $sourceId, sourceName: $sourceName, sourceType: $sourceType, destinationId: $destinationId, destinationName: $destinationName, destinationType: $destinationType, categoryId: $categoryId, categoryName: $categoryName, budgetId: $budgetId, budgetName: $budgetName, piggyBankId: $piggyBankId, piggyBankName: $piggyBankName, description: $description, notes: $notes, tags: $tags, reconciled: $reconciled, isDeleted: $isDeleted, splitCount: $splitCount, syncState: $syncState, lastError: $lastError, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TransactionEntityCopyWith<$Res> implements $TransactionEntityCopyWith<$Res> {
  factory _$TransactionEntityCopyWith(_TransactionEntity value, $Res Function(_TransactionEntity) _then) = __$TransactionEntityCopyWithImpl;
@override @useResult
$Res call({
 String localId, String? externalId, String? remoteId, String? transactionJournalId, String type, DateTime date, int amountMinor, int? pcAmountMinor, int? foreignAmountMinor, String? currencyId, String currencyCode, String currencySymbol, int currencyDecimalPlaces, String? foreignCurrencyCode, String? foreignCurrencySymbol, int? foreignCurrencyDecimalPlaces, String? primaryCurrencyCode, String? primaryCurrencySymbol, int? primaryCurrencyDecimalPlaces, String? sourceId, String? sourceName, String? sourceType, String? destinationId, String? destinationName, String? destinationType, String? categoryId, String? categoryName, String? budgetId, String? budgetName, String? piggyBankId, String? piggyBankName, String description, String? notes, List<String> tags, bool reconciled, bool isDeleted, int splitCount, String syncState, String? lastError, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$TransactionEntityCopyWithImpl<$Res>
    implements _$TransactionEntityCopyWith<$Res> {
  __$TransactionEntityCopyWithImpl(this._self, this._then);

  final _TransactionEntity _self;
  final $Res Function(_TransactionEntity) _then;

/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localId = null,Object? externalId = freezed,Object? remoteId = freezed,Object? transactionJournalId = freezed,Object? type = null,Object? date = null,Object? amountMinor = null,Object? pcAmountMinor = freezed,Object? foreignAmountMinor = freezed,Object? currencyId = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? foreignCurrencyCode = freezed,Object? foreignCurrencySymbol = freezed,Object? foreignCurrencyDecimalPlaces = freezed,Object? primaryCurrencyCode = freezed,Object? primaryCurrencySymbol = freezed,Object? primaryCurrencyDecimalPlaces = freezed,Object? sourceId = freezed,Object? sourceName = freezed,Object? sourceType = freezed,Object? destinationId = freezed,Object? destinationName = freezed,Object? destinationType = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? budgetId = freezed,Object? budgetName = freezed,Object? piggyBankId = freezed,Object? piggyBankName = freezed,Object? description = null,Object? notes = freezed,Object? tags = null,Object? reconciled = null,Object? isDeleted = null,Object? splitCount = null,Object? syncState = null,Object? lastError = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_TransactionEntity(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,transactionJournalId: freezed == transactionJournalId ? _self.transactionJournalId : transactionJournalId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,pcAmountMinor: freezed == pcAmountMinor ? _self.pcAmountMinor : pcAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,foreignAmountMinor: freezed == foreignAmountMinor ? _self.foreignAmountMinor : foreignAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,currencyId: freezed == currencyId ? _self.currencyId : currencyId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,foreignCurrencyCode: freezed == foreignCurrencyCode ? _self.foreignCurrencyCode : foreignCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencySymbol: freezed == foreignCurrencySymbol ? _self.foreignCurrencySymbol : foreignCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencyDecimalPlaces: freezed == foreignCurrencyDecimalPlaces ? _self.foreignCurrencyDecimalPlaces : foreignCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,primaryCurrencyCode: freezed == primaryCurrencyCode ? _self.primaryCurrencyCode : primaryCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencySymbol: freezed == primaryCurrencySymbol ? _self.primaryCurrencySymbol : primaryCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencyDecimalPlaces: freezed == primaryCurrencyDecimalPlaces ? _self.primaryCurrencyDecimalPlaces : primaryCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceType: freezed == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String?,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String?,destinationName: freezed == destinationName ? _self.destinationName : destinationName // ignore: cast_nullable_to_non_nullable
as String?,destinationType: freezed == destinationType ? _self.destinationType : destinationType // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,budgetId: freezed == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String?,budgetName: freezed == budgetName ? _self.budgetName : budgetName // ignore: cast_nullable_to_non_nullable
as String?,piggyBankId: freezed == piggyBankId ? _self.piggyBankId : piggyBankId // ignore: cast_nullable_to_non_nullable
as String?,piggyBankName: freezed == piggyBankName ? _self.piggyBankName : piggyBankName // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,reconciled: null == reconciled ? _self.reconciled : reconciled // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,splitCount: null == splitCount ? _self.splitCount : splitCount // ignore: cast_nullable_to_non_nullable
as int,syncState: null == syncState ? _self.syncState : syncState // ignore: cast_nullable_to_non_nullable
as String,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$TransactionCursor {

 DateTime get date; DateTime get createdAt; String get localId;
/// Create a copy of TransactionCursor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCursorCopyWith<TransactionCursor> get copyWith => _$TransactionCursorCopyWithImpl<TransactionCursor>(this as TransactionCursor, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionCursor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionCursor&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.localId, _this.localId) || other.localId == _this.localId));
}


@override
int get hashCode {
  final _this = this as TransactionCursor;
  return Object.hash(runtimeType,_this.date,_this.createdAt,_this.localId);
}

@override
String toString() {
  final _this = this as TransactionCursor;
  return 'TransactionCursor(date: ${_this.date}, createdAt: ${_this.createdAt}, localId: ${_this.localId})';
}


}

/// @nodoc
abstract mixin class $TransactionCursorCopyWith<$Res>  {
  factory $TransactionCursorCopyWith(TransactionCursor value, $Res Function(TransactionCursor) _then) = _$TransactionCursorCopyWithImpl;
@useResult
$Res call({
 DateTime date, DateTime createdAt, String localId
});




}
/// @nodoc
class _$TransactionCursorCopyWithImpl<$Res>
    implements $TransactionCursorCopyWith<$Res> {
  _$TransactionCursorCopyWithImpl(this._self, this._then);

  final TransactionCursor _self;
  final $Res Function(TransactionCursor) _then;

/// Create a copy of TransactionCursor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? createdAt = null,Object? localId = null,}) {
  return _then(TransactionCursor(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionCursor].
extension TransactionCursorPatterns on TransactionCursor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionCursor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionCursor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionCursor value)  $default,){
final _that = this;
switch (_that) {
case _TransactionCursor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionCursor value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionCursor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  DateTime createdAt,  String localId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionCursor() when $default != null:
return $default(_that.date,_that.createdAt,_that.localId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  DateTime createdAt,  String localId)  $default,) {final _that = this;
switch (_that) {
case _TransactionCursor():
return $default(_that.date,_that.createdAt,_that.localId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  DateTime createdAt,  String localId)?  $default,) {final _that = this;
switch (_that) {
case _TransactionCursor() when $default != null:
return $default(_that.date,_that.createdAt,_that.localId);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionCursor implements TransactionCursor {
  const _TransactionCursor({required this.date, required this.createdAt, required this.localId});
  

@override final  DateTime date;
@override final  DateTime createdAt;
@override final  String localId;

/// Create a copy of TransactionCursor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCursorCopyWith<_TransactionCursor> get copyWith => __$TransactionCursorCopyWithImpl<_TransactionCursor>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionCursor&&(identical(other.date, date) || other.date == date)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.localId, localId) || other.localId == localId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,createdAt,localId);
}

@override
String toString() {
    return 'TransactionCursor(date: $date, createdAt: $createdAt, localId: $localId)';
}


}

/// @nodoc
abstract mixin class _$TransactionCursorCopyWith<$Res> implements $TransactionCursorCopyWith<$Res> {
  factory _$TransactionCursorCopyWith(_TransactionCursor value, $Res Function(_TransactionCursor) _then) = __$TransactionCursorCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, DateTime createdAt, String localId
});




}
/// @nodoc
class __$TransactionCursorCopyWithImpl<$Res>
    implements _$TransactionCursorCopyWith<$Res> {
  __$TransactionCursorCopyWithImpl(this._self, this._then);

  final _TransactionCursor _self;
  final $Res Function(_TransactionCursor) _then;

/// Create a copy of TransactionCursor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? createdAt = null,Object? localId = null,}) {
  return _then(_TransactionCursor(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TransactionFilter {

 String? get query; DateTime? get month; DateTime? get startDate; DateTime? get endDate; String? get accountId; String? get categoryId; String? get budgetId; String? get tag; String? get type; bool get unbudgetedOnly; bool get pendingOnly; bool get sortAscending; int? get limit; TransactionCursor? get cursor;
/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<TransactionFilter> get copyWith => _$TransactionFilterCopyWithImpl<TransactionFilter>(this as TransactionFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFilter&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.budgetId, _this.budgetId) || other.budgetId == _this.budgetId)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.unbudgetedOnly, _this.unbudgetedOnly) || other.unbudgetedOnly == _this.unbudgetedOnly)&&(identical(other.pendingOnly, _this.pendingOnly) || other.pendingOnly == _this.pendingOnly)&&(identical(other.sortAscending, _this.sortAscending) || other.sortAscending == _this.sortAscending)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor));
}


@override
int get hashCode {
  final _this = this as TransactionFilter;
  return Object.hash(runtimeType,_this.query,_this.month,_this.startDate,_this.endDate,_this.accountId,_this.categoryId,_this.budgetId,_this.tag,_this.type,_this.unbudgetedOnly,_this.pendingOnly,_this.sortAscending,_this.limit,_this.cursor);
}

@override
String toString() {
  final _this = this as TransactionFilter;
  return 'TransactionFilter(query: ${_this.query}, month: ${_this.month}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, accountId: ${_this.accountId}, categoryId: ${_this.categoryId}, budgetId: ${_this.budgetId}, tag: ${_this.tag}, type: ${_this.type}, unbudgetedOnly: ${_this.unbudgetedOnly}, pendingOnly: ${_this.pendingOnly}, sortAscending: ${_this.sortAscending}, limit: ${_this.limit}, cursor: ${_this.cursor})';
}


}

/// @nodoc
abstract mixin class $TransactionFilterCopyWith<$Res>  {
  factory $TransactionFilterCopyWith(TransactionFilter value, $Res Function(TransactionFilter) _then) = _$TransactionFilterCopyWithImpl;
@useResult
$Res call({
 String? query, DateTime? month, DateTime? startDate, DateTime? endDate, String? accountId, String? categoryId, String? budgetId, String? tag, String? type, bool unbudgetedOnly, bool pendingOnly, bool sortAscending, int? limit, TransactionCursor? cursor
});


$TransactionCursorCopyWith<$Res>? get cursor;

}
/// @nodoc
class _$TransactionFilterCopyWithImpl<$Res>
    implements $TransactionFilterCopyWith<$Res> {
  _$TransactionFilterCopyWithImpl(this._self, this._then);

  final TransactionFilter _self;
  final $Res Function(TransactionFilter) _then;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = freezed,Object? month = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? accountId = freezed,Object? categoryId = freezed,Object? budgetId = freezed,Object? tag = freezed,Object? type = freezed,Object? unbudgetedOnly = null,Object? pendingOnly = null,Object? sortAscending = null,Object? limit = freezed,Object? cursor = freezed,}) {
  return _then(TransactionFilter(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,budgetId: freezed == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,unbudgetedOnly: null == unbudgetedOnly ? _self.unbudgetedOnly : unbudgetedOnly // ignore: cast_nullable_to_non_nullable
as bool,pendingOnly: null == pendingOnly ? _self.pendingOnly : pendingOnly // ignore: cast_nullable_to_non_nullable
as bool,sortAscending: null == sortAscending ? _self.sortAscending : sortAscending // ignore: cast_nullable_to_non_nullable
as bool,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as TransactionCursor?,
  ));
}
/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionCursorCopyWith<$Res>? get cursor {
    if (_self.cursor == null) {
    return null;
  }

  return $TransactionCursorCopyWith<$Res>(_self.cursor!, (value) {
    return _then(_self.copyWith(cursor: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? query,  DateTime? month,  DateTime? startDate,  DateTime? endDate,  String? accountId,  String? categoryId,  String? budgetId,  String? tag,  String? type,  bool unbudgetedOnly,  bool pendingOnly,  bool sortAscending,  int? limit,  TransactionCursor? cursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
return $default(_that.query,_that.month,_that.startDate,_that.endDate,_that.accountId,_that.categoryId,_that.budgetId,_that.tag,_that.type,_that.unbudgetedOnly,_that.pendingOnly,_that.sortAscending,_that.limit,_that.cursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? query,  DateTime? month,  DateTime? startDate,  DateTime? endDate,  String? accountId,  String? categoryId,  String? budgetId,  String? tag,  String? type,  bool unbudgetedOnly,  bool pendingOnly,  bool sortAscending,  int? limit,  TransactionCursor? cursor)  $default,) {final _that = this;
switch (_that) {
case _TransactionFilter():
return $default(_that.query,_that.month,_that.startDate,_that.endDate,_that.accountId,_that.categoryId,_that.budgetId,_that.tag,_that.type,_that.unbudgetedOnly,_that.pendingOnly,_that.sortAscending,_that.limit,_that.cursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? query,  DateTime? month,  DateTime? startDate,  DateTime? endDate,  String? accountId,  String? categoryId,  String? budgetId,  String? tag,  String? type,  bool unbudgetedOnly,  bool pendingOnly,  bool sortAscending,  int? limit,  TransactionCursor? cursor)?  $default,) {final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
return $default(_that.query,_that.month,_that.startDate,_that.endDate,_that.accountId,_that.categoryId,_that.budgetId,_that.tag,_that.type,_that.unbudgetedOnly,_that.pendingOnly,_that.sortAscending,_that.limit,_that.cursor);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionFilter extends TransactionFilter {
  const _TransactionFilter({this.query, this.month, this.startDate, this.endDate, this.accountId, this.categoryId, this.budgetId, this.tag, this.type, this.unbudgetedOnly = false, this.pendingOnly = false, this.sortAscending = false, this.limit, this.cursor}): super._();
  

@override final  String? query;
@override final  DateTime? month;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override final  String? accountId;
@override final  String? categoryId;
@override final  String? budgetId;
@override final  String? tag;
@override final  String? type;
@override@JsonKey() final  bool unbudgetedOnly;
@override@JsonKey() final  bool pendingOnly;
@override@JsonKey() final  bool sortAscending;
@override final  int? limit;
@override final  TransactionCursor? cursor;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionFilterCopyWith<_TransactionFilter> get copyWith => __$TransactionFilterCopyWithImpl<_TransactionFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.month, month) || other.month == month)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.budgetId, budgetId) || other.budgetId == budgetId)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.type, type) || other.type == type)&&(identical(other.unbudgetedOnly, unbudgetedOnly) || other.unbudgetedOnly == unbudgetedOnly)&&(identical(other.pendingOnly, pendingOnly) || other.pendingOnly == pendingOnly)&&(identical(other.sortAscending, sortAscending) || other.sortAscending == sortAscending)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.cursor, cursor) || other.cursor == cursor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,month,startDate,endDate,accountId,categoryId,budgetId,tag,type,unbudgetedOnly,pendingOnly,sortAscending,limit,cursor);
}

@override
String toString() {
    return 'TransactionFilter(query: $query, month: $month, startDate: $startDate, endDate: $endDate, accountId: $accountId, categoryId: $categoryId, budgetId: $budgetId, tag: $tag, type: $type, unbudgetedOnly: $unbudgetedOnly, pendingOnly: $pendingOnly, sortAscending: $sortAscending, limit: $limit, cursor: $cursor)';
}


}

/// @nodoc
abstract mixin class _$TransactionFilterCopyWith<$Res> implements $TransactionFilterCopyWith<$Res> {
  factory _$TransactionFilterCopyWith(_TransactionFilter value, $Res Function(_TransactionFilter) _then) = __$TransactionFilterCopyWithImpl;
@override @useResult
$Res call({
 String? query, DateTime? month, DateTime? startDate, DateTime? endDate, String? accountId, String? categoryId, String? budgetId, String? tag, String? type, bool unbudgetedOnly, bool pendingOnly, bool sortAscending, int? limit, TransactionCursor? cursor
});


@override $TransactionCursorCopyWith<$Res>? get cursor;

}
/// @nodoc
class __$TransactionFilterCopyWithImpl<$Res>
    implements _$TransactionFilterCopyWith<$Res> {
  __$TransactionFilterCopyWithImpl(this._self, this._then);

  final _TransactionFilter _self;
  final $Res Function(_TransactionFilter) _then;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = freezed,Object? month = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? accountId = freezed,Object? categoryId = freezed,Object? budgetId = freezed,Object? tag = freezed,Object? type = freezed,Object? unbudgetedOnly = null,Object? pendingOnly = null,Object? sortAscending = null,Object? limit = freezed,Object? cursor = freezed,}) {
  return _then(_TransactionFilter(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,budgetId: freezed == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,unbudgetedOnly: null == unbudgetedOnly ? _self.unbudgetedOnly : unbudgetedOnly // ignore: cast_nullable_to_non_nullable
as bool,pendingOnly: null == pendingOnly ? _self.pendingOnly : pendingOnly // ignore: cast_nullable_to_non_nullable
as bool,sortAscending: null == sortAscending ? _self.sortAscending : sortAscending // ignore: cast_nullable_to_non_nullable
as bool,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as TransactionCursor?,
  ));
}

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionCursorCopyWith<$Res>? get cursor {
    if (_self.cursor == null) {
    return null;
  }

  return $TransactionCursorCopyWith<$Res>(_self.cursor!, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}
}

/// @nodoc
mixin _$EditorAccountOption {

 String get id; String get name; String get type; String get currencyCode; String get currencySymbol; int get currencyDecimalPlaces; int get currentBalanceMinor;
/// Create a copy of EditorAccountOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorAccountOptionCopyWith<EditorAccountOption> get copyWith => _$EditorAccountOptionCopyWithImpl<EditorAccountOption>(this as EditorAccountOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditorAccountOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorAccountOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.currencyDecimalPlaces, _this.currencyDecimalPlaces) || other.currencyDecimalPlaces == _this.currencyDecimalPlaces)&&(identical(other.currentBalanceMinor, _this.currentBalanceMinor) || other.currentBalanceMinor == _this.currentBalanceMinor));
}


@override
int get hashCode {
  final _this = this as EditorAccountOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.currencyCode,_this.currencySymbol,_this.currencyDecimalPlaces,_this.currentBalanceMinor);
}

@override
String toString() {
  final _this = this as EditorAccountOption;
  return 'EditorAccountOption(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, currencyDecimalPlaces: ${_this.currencyDecimalPlaces}, currentBalanceMinor: ${_this.currentBalanceMinor})';
}


}

/// @nodoc
abstract mixin class $EditorAccountOptionCopyWith<$Res>  {
  factory $EditorAccountOptionCopyWith(EditorAccountOption value, $Res Function(EditorAccountOption) _then) = _$EditorAccountOptionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, String currencyCode, String currencySymbol, int currencyDecimalPlaces, int currentBalanceMinor
});




}
/// @nodoc
class _$EditorAccountOptionCopyWithImpl<$Res>
    implements $EditorAccountOptionCopyWith<$Res> {
  _$EditorAccountOptionCopyWithImpl(this._self, this._then);

  final EditorAccountOption _self;
  final $Res Function(EditorAccountOption) _then;

/// Create a copy of EditorAccountOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? currentBalanceMinor = null,}) {
  return _then(EditorAccountOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,currentBalanceMinor: null == currentBalanceMinor ? _self.currentBalanceMinor : currentBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorAccountOption].
extension EditorAccountOptionPatterns on EditorAccountOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorAccountOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorAccountOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorAccountOption value)  $default,){
final _that = this;
switch (_that) {
case _EditorAccountOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorAccountOption value)?  $default,){
final _that = this;
switch (_that) {
case _EditorAccountOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  int currentBalanceMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorAccountOption() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.currentBalanceMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  int currentBalanceMinor)  $default,) {final _that = this;
switch (_that) {
case _EditorAccountOption():
return $default(_that.id,_that.name,_that.type,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.currentBalanceMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String type,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  int currentBalanceMinor)?  $default,) {final _that = this;
switch (_that) {
case _EditorAccountOption() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.currentBalanceMinor);case _:
  return null;

}
}

}

/// @nodoc


class _EditorAccountOption implements EditorAccountOption {
  const _EditorAccountOption({required this.id, required this.name, required this.type, required this.currencyCode, required this.currencySymbol, this.currencyDecimalPlaces = 2, this.currentBalanceMinor = 0});
  

@override final  String id;
@override final  String name;
@override final  String type;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int currencyDecimalPlaces;
@override@JsonKey() final  int currentBalanceMinor;

/// Create a copy of EditorAccountOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorAccountOptionCopyWith<_EditorAccountOption> get copyWith => __$EditorAccountOptionCopyWithImpl<_EditorAccountOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorAccountOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.currencyDecimalPlaces, currencyDecimalPlaces) || other.currencyDecimalPlaces == currencyDecimalPlaces)&&(identical(other.currentBalanceMinor, currentBalanceMinor) || other.currentBalanceMinor == currentBalanceMinor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,currencyCode,currencySymbol,currencyDecimalPlaces,currentBalanceMinor);
}

@override
String toString() {
    return 'EditorAccountOption(id: $id, name: $name, type: $type, currencyCode: $currencyCode, currencySymbol: $currencySymbol, currencyDecimalPlaces: $currencyDecimalPlaces, currentBalanceMinor: $currentBalanceMinor)';
}


}

/// @nodoc
abstract mixin class _$EditorAccountOptionCopyWith<$Res> implements $EditorAccountOptionCopyWith<$Res> {
  factory _$EditorAccountOptionCopyWith(_EditorAccountOption value, $Res Function(_EditorAccountOption) _then) = __$EditorAccountOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, String currencyCode, String currencySymbol, int currencyDecimalPlaces, int currentBalanceMinor
});




}
/// @nodoc
class __$EditorAccountOptionCopyWithImpl<$Res>
    implements _$EditorAccountOptionCopyWith<$Res> {
  __$EditorAccountOptionCopyWithImpl(this._self, this._then);

  final _EditorAccountOption _self;
  final $Res Function(_EditorAccountOption) _then;

/// Create a copy of EditorAccountOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? currentBalanceMinor = null,}) {
  return _then(_EditorAccountOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,currentBalanceMinor: null == currentBalanceMinor ? _self.currentBalanceMinor : currentBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EditorCategoryOption {

 String get id; String get name; String? get iconKey; bool get usedForExpense; bool get usedForIncome; bool get usedForTransfer;
/// Create a copy of EditorCategoryOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorCategoryOptionCopyWith<EditorCategoryOption> get copyWith => _$EditorCategoryOptionCopyWithImpl<EditorCategoryOption>(this as EditorCategoryOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditorCategoryOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorCategoryOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.usedForExpense, _this.usedForExpense) || other.usedForExpense == _this.usedForExpense)&&(identical(other.usedForIncome, _this.usedForIncome) || other.usedForIncome == _this.usedForIncome)&&(identical(other.usedForTransfer, _this.usedForTransfer) || other.usedForTransfer == _this.usedForTransfer));
}


@override
int get hashCode {
  final _this = this as EditorCategoryOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.iconKey,_this.usedForExpense,_this.usedForIncome,_this.usedForTransfer);
}

@override
String toString() {
  final _this = this as EditorCategoryOption;
  return 'EditorCategoryOption(id: ${_this.id}, name: ${_this.name}, iconKey: ${_this.iconKey}, usedForExpense: ${_this.usedForExpense}, usedForIncome: ${_this.usedForIncome}, usedForTransfer: ${_this.usedForTransfer})';
}


}

/// @nodoc
abstract mixin class $EditorCategoryOptionCopyWith<$Res>  {
  factory $EditorCategoryOptionCopyWith(EditorCategoryOption value, $Res Function(EditorCategoryOption) _then) = _$EditorCategoryOptionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? iconKey, bool usedForExpense, bool usedForIncome, bool usedForTransfer
});




}
/// @nodoc
class _$EditorCategoryOptionCopyWithImpl<$Res>
    implements $EditorCategoryOptionCopyWith<$Res> {
  _$EditorCategoryOptionCopyWithImpl(this._self, this._then);

  final EditorCategoryOption _self;
  final $Res Function(EditorCategoryOption) _then;

/// Create a copy of EditorCategoryOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? iconKey = freezed,Object? usedForExpense = null,Object? usedForIncome = null,Object? usedForTransfer = null,}) {
  return _then(EditorCategoryOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,usedForExpense: null == usedForExpense ? _self.usedForExpense : usedForExpense // ignore: cast_nullable_to_non_nullable
as bool,usedForIncome: null == usedForIncome ? _self.usedForIncome : usedForIncome // ignore: cast_nullable_to_non_nullable
as bool,usedForTransfer: null == usedForTransfer ? _self.usedForTransfer : usedForTransfer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorCategoryOption].
extension EditorCategoryOptionPatterns on EditorCategoryOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorCategoryOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorCategoryOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorCategoryOption value)  $default,){
final _that = this;
switch (_that) {
case _EditorCategoryOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorCategoryOption value)?  $default,){
final _that = this;
switch (_that) {
case _EditorCategoryOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? iconKey,  bool usedForExpense,  bool usedForIncome,  bool usedForTransfer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorCategoryOption() when $default != null:
return $default(_that.id,_that.name,_that.iconKey,_that.usedForExpense,_that.usedForIncome,_that.usedForTransfer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? iconKey,  bool usedForExpense,  bool usedForIncome,  bool usedForTransfer)  $default,) {final _that = this;
switch (_that) {
case _EditorCategoryOption():
return $default(_that.id,_that.name,_that.iconKey,_that.usedForExpense,_that.usedForIncome,_that.usedForTransfer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? iconKey,  bool usedForExpense,  bool usedForIncome,  bool usedForTransfer)?  $default,) {final _that = this;
switch (_that) {
case _EditorCategoryOption() when $default != null:
return $default(_that.id,_that.name,_that.iconKey,_that.usedForExpense,_that.usedForIncome,_that.usedForTransfer);case _:
  return null;

}
}

}

/// @nodoc


class _EditorCategoryOption implements EditorCategoryOption {
  const _EditorCategoryOption({required this.id, required this.name, this.iconKey, this.usedForExpense = false, this.usedForIncome = false, this.usedForTransfer = false});
  

@override final  String id;
@override final  String name;
@override final  String? iconKey;
@override@JsonKey() final  bool usedForExpense;
@override@JsonKey() final  bool usedForIncome;
@override@JsonKey() final  bool usedForTransfer;

/// Create a copy of EditorCategoryOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorCategoryOptionCopyWith<_EditorCategoryOption> get copyWith => __$EditorCategoryOptionCopyWithImpl<_EditorCategoryOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorCategoryOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.usedForExpense, usedForExpense) || other.usedForExpense == usedForExpense)&&(identical(other.usedForIncome, usedForIncome) || other.usedForIncome == usedForIncome)&&(identical(other.usedForTransfer, usedForTransfer) || other.usedForTransfer == usedForTransfer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,iconKey,usedForExpense,usedForIncome,usedForTransfer);
}

@override
String toString() {
    return 'EditorCategoryOption(id: $id, name: $name, iconKey: $iconKey, usedForExpense: $usedForExpense, usedForIncome: $usedForIncome, usedForTransfer: $usedForTransfer)';
}


}

/// @nodoc
abstract mixin class _$EditorCategoryOptionCopyWith<$Res> implements $EditorCategoryOptionCopyWith<$Res> {
  factory _$EditorCategoryOptionCopyWith(_EditorCategoryOption value, $Res Function(_EditorCategoryOption) _then) = __$EditorCategoryOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? iconKey, bool usedForExpense, bool usedForIncome, bool usedForTransfer
});




}
/// @nodoc
class __$EditorCategoryOptionCopyWithImpl<$Res>
    implements _$EditorCategoryOptionCopyWith<$Res> {
  __$EditorCategoryOptionCopyWithImpl(this._self, this._then);

  final _EditorCategoryOption _self;
  final $Res Function(_EditorCategoryOption) _then;

/// Create a copy of EditorCategoryOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? iconKey = freezed,Object? usedForExpense = null,Object? usedForIncome = null,Object? usedForTransfer = null,}) {
  return _then(_EditorCategoryOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,usedForExpense: null == usedForExpense ? _self.usedForExpense : usedForExpense // ignore: cast_nullable_to_non_nullable
as bool,usedForIncome: null == usedForIncome ? _self.usedForIncome : usedForIncome // ignore: cast_nullable_to_non_nullable
as bool,usedForTransfer: null == usedForTransfer ? _self.usedForTransfer : usedForTransfer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EditorPiggyBankOption {

 String get id; String get name; int get currentAmountMinor; int? get targetAmountMinor; String get currencySymbol; int get currencyDecimalPlaces;
/// Create a copy of EditorPiggyBankOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorPiggyBankOptionCopyWith<EditorPiggyBankOption> get copyWith => _$EditorPiggyBankOptionCopyWithImpl<EditorPiggyBankOption>(this as EditorPiggyBankOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditorPiggyBankOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorPiggyBankOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.currentAmountMinor, _this.currentAmountMinor) || other.currentAmountMinor == _this.currentAmountMinor)&&(identical(other.targetAmountMinor, _this.targetAmountMinor) || other.targetAmountMinor == _this.targetAmountMinor)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.currencyDecimalPlaces, _this.currencyDecimalPlaces) || other.currencyDecimalPlaces == _this.currencyDecimalPlaces));
}


@override
int get hashCode {
  final _this = this as EditorPiggyBankOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.currentAmountMinor,_this.targetAmountMinor,_this.currencySymbol,_this.currencyDecimalPlaces);
}

@override
String toString() {
  final _this = this as EditorPiggyBankOption;
  return 'EditorPiggyBankOption(id: ${_this.id}, name: ${_this.name}, currentAmountMinor: ${_this.currentAmountMinor}, targetAmountMinor: ${_this.targetAmountMinor}, currencySymbol: ${_this.currencySymbol}, currencyDecimalPlaces: ${_this.currencyDecimalPlaces})';
}


}

/// @nodoc
abstract mixin class $EditorPiggyBankOptionCopyWith<$Res>  {
  factory $EditorPiggyBankOptionCopyWith(EditorPiggyBankOption value, $Res Function(EditorPiggyBankOption) _then) = _$EditorPiggyBankOptionCopyWithImpl;
@useResult
$Res call({
 String id, String name, int currentAmountMinor, int? targetAmountMinor, String currencySymbol, int currencyDecimalPlaces
});




}
/// @nodoc
class _$EditorPiggyBankOptionCopyWithImpl<$Res>
    implements $EditorPiggyBankOptionCopyWith<$Res> {
  _$EditorPiggyBankOptionCopyWithImpl(this._self, this._then);

  final EditorPiggyBankOption _self;
  final $Res Function(EditorPiggyBankOption) _then;

/// Create a copy of EditorPiggyBankOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? currentAmountMinor = null,Object? targetAmountMinor = freezed,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,}) {
  return _then(EditorPiggyBankOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,currentAmountMinor: null == currentAmountMinor ? _self.currentAmountMinor : currentAmountMinor // ignore: cast_nullable_to_non_nullable
as int,targetAmountMinor: freezed == targetAmountMinor ? _self.targetAmountMinor : targetAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorPiggyBankOption].
extension EditorPiggyBankOptionPatterns on EditorPiggyBankOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorPiggyBankOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorPiggyBankOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorPiggyBankOption value)  $default,){
final _that = this;
switch (_that) {
case _EditorPiggyBankOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorPiggyBankOption value)?  $default,){
final _that = this;
switch (_that) {
case _EditorPiggyBankOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int currentAmountMinor,  int? targetAmountMinor,  String currencySymbol,  int currencyDecimalPlaces)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorPiggyBankOption() when $default != null:
return $default(_that.id,_that.name,_that.currentAmountMinor,_that.targetAmountMinor,_that.currencySymbol,_that.currencyDecimalPlaces);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int currentAmountMinor,  int? targetAmountMinor,  String currencySymbol,  int currencyDecimalPlaces)  $default,) {final _that = this;
switch (_that) {
case _EditorPiggyBankOption():
return $default(_that.id,_that.name,_that.currentAmountMinor,_that.targetAmountMinor,_that.currencySymbol,_that.currencyDecimalPlaces);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int currentAmountMinor,  int? targetAmountMinor,  String currencySymbol,  int currencyDecimalPlaces)?  $default,) {final _that = this;
switch (_that) {
case _EditorPiggyBankOption() when $default != null:
return $default(_that.id,_that.name,_that.currentAmountMinor,_that.targetAmountMinor,_that.currencySymbol,_that.currencyDecimalPlaces);case _:
  return null;

}
}

}

/// @nodoc


class _EditorPiggyBankOption implements EditorPiggyBankOption {
  const _EditorPiggyBankOption({required this.id, required this.name, this.currentAmountMinor = 0, this.targetAmountMinor, this.currencySymbol = '', this.currencyDecimalPlaces = 2});
  

@override final  String id;
@override final  String name;
@override@JsonKey() final  int currentAmountMinor;
@override final  int? targetAmountMinor;
@override@JsonKey() final  String currencySymbol;
@override@JsonKey() final  int currencyDecimalPlaces;

/// Create a copy of EditorPiggyBankOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorPiggyBankOptionCopyWith<_EditorPiggyBankOption> get copyWith => __$EditorPiggyBankOptionCopyWithImpl<_EditorPiggyBankOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorPiggyBankOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.currentAmountMinor, currentAmountMinor) || other.currentAmountMinor == currentAmountMinor)&&(identical(other.targetAmountMinor, targetAmountMinor) || other.targetAmountMinor == targetAmountMinor)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.currencyDecimalPlaces, currencyDecimalPlaces) || other.currencyDecimalPlaces == currencyDecimalPlaces));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,currentAmountMinor,targetAmountMinor,currencySymbol,currencyDecimalPlaces);
}

@override
String toString() {
    return 'EditorPiggyBankOption(id: $id, name: $name, currentAmountMinor: $currentAmountMinor, targetAmountMinor: $targetAmountMinor, currencySymbol: $currencySymbol, currencyDecimalPlaces: $currencyDecimalPlaces)';
}


}

/// @nodoc
abstract mixin class _$EditorPiggyBankOptionCopyWith<$Res> implements $EditorPiggyBankOptionCopyWith<$Res> {
  factory _$EditorPiggyBankOptionCopyWith(_EditorPiggyBankOption value, $Res Function(_EditorPiggyBankOption) _then) = __$EditorPiggyBankOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int currentAmountMinor, int? targetAmountMinor, String currencySymbol, int currencyDecimalPlaces
});




}
/// @nodoc
class __$EditorPiggyBankOptionCopyWithImpl<$Res>
    implements _$EditorPiggyBankOptionCopyWith<$Res> {
  __$EditorPiggyBankOptionCopyWithImpl(this._self, this._then);

  final _EditorPiggyBankOption _self;
  final $Res Function(_EditorPiggyBankOption) _then;

/// Create a copy of EditorPiggyBankOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? currentAmountMinor = null,Object? targetAmountMinor = freezed,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,}) {
  return _then(_EditorPiggyBankOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,currentAmountMinor: null == currentAmountMinor ? _self.currentAmountMinor : currentAmountMinor // ignore: cast_nullable_to_non_nullable
as int,targetAmountMinor: freezed == targetAmountMinor ? _self.targetAmountMinor : targetAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EditorCurrencyOption {

 String get id; String get code; String get symbol; int get decimalPlaces;
/// Create a copy of EditorCurrencyOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorCurrencyOptionCopyWith<EditorCurrencyOption> get copyWith => _$EditorCurrencyOptionCopyWithImpl<EditorCurrencyOption>(this as EditorCurrencyOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditorCurrencyOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorCurrencyOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.decimalPlaces, _this.decimalPlaces) || other.decimalPlaces == _this.decimalPlaces));
}


@override
int get hashCode {
  final _this = this as EditorCurrencyOption;
  return Object.hash(runtimeType,_this.id,_this.code,_this.symbol,_this.decimalPlaces);
}

@override
String toString() {
  final _this = this as EditorCurrencyOption;
  return 'EditorCurrencyOption(id: ${_this.id}, code: ${_this.code}, symbol: ${_this.symbol}, decimalPlaces: ${_this.decimalPlaces})';
}


}

/// @nodoc
abstract mixin class $EditorCurrencyOptionCopyWith<$Res>  {
  factory $EditorCurrencyOptionCopyWith(EditorCurrencyOption value, $Res Function(EditorCurrencyOption) _then) = _$EditorCurrencyOptionCopyWithImpl;
@useResult
$Res call({
 String id, String code, String symbol, int decimalPlaces
});




}
/// @nodoc
class _$EditorCurrencyOptionCopyWithImpl<$Res>
    implements $EditorCurrencyOptionCopyWith<$Res> {
  _$EditorCurrencyOptionCopyWithImpl(this._self, this._then);

  final EditorCurrencyOption _self;
  final $Res Function(EditorCurrencyOption) _then;

/// Create a copy of EditorCurrencyOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? symbol = null,Object? decimalPlaces = null,}) {
  return _then(EditorCurrencyOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorCurrencyOption].
extension EditorCurrencyOptionPatterns on EditorCurrencyOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorCurrencyOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorCurrencyOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorCurrencyOption value)  $default,){
final _that = this;
switch (_that) {
case _EditorCurrencyOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorCurrencyOption value)?  $default,){
final _that = this;
switch (_that) {
case _EditorCurrencyOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String symbol,  int decimalPlaces)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorCurrencyOption() when $default != null:
return $default(_that.id,_that.code,_that.symbol,_that.decimalPlaces);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String symbol,  int decimalPlaces)  $default,) {final _that = this;
switch (_that) {
case _EditorCurrencyOption():
return $default(_that.id,_that.code,_that.symbol,_that.decimalPlaces);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String symbol,  int decimalPlaces)?  $default,) {final _that = this;
switch (_that) {
case _EditorCurrencyOption() when $default != null:
return $default(_that.id,_that.code,_that.symbol,_that.decimalPlaces);case _:
  return null;

}
}

}

/// @nodoc


class _EditorCurrencyOption implements EditorCurrencyOption {
  const _EditorCurrencyOption({required this.id, required this.code, required this.symbol, this.decimalPlaces = 2});
  

@override final  String id;
@override final  String code;
@override final  String symbol;
@override@JsonKey() final  int decimalPlaces;

/// Create a copy of EditorCurrencyOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorCurrencyOptionCopyWith<_EditorCurrencyOption> get copyWith => __$EditorCurrencyOptionCopyWithImpl<_EditorCurrencyOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorCurrencyOption&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.decimalPlaces, decimalPlaces) || other.decimalPlaces == decimalPlaces));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,code,symbol,decimalPlaces);
}

@override
String toString() {
    return 'EditorCurrencyOption(id: $id, code: $code, symbol: $symbol, decimalPlaces: $decimalPlaces)';
}


}

/// @nodoc
abstract mixin class _$EditorCurrencyOptionCopyWith<$Res> implements $EditorCurrencyOptionCopyWith<$Res> {
  factory _$EditorCurrencyOptionCopyWith(_EditorCurrencyOption value, $Res Function(_EditorCurrencyOption) _then) = __$EditorCurrencyOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String symbol, int decimalPlaces
});




}
/// @nodoc
class __$EditorCurrencyOptionCopyWithImpl<$Res>
    implements _$EditorCurrencyOptionCopyWith<$Res> {
  __$EditorCurrencyOptionCopyWithImpl(this._self, this._then);

  final _EditorCurrencyOption _self;
  final $Res Function(_EditorCurrencyOption) _then;

/// Create a copy of EditorCurrencyOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? symbol = null,Object? decimalPlaces = null,}) {
  return _then(_EditorCurrencyOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EditorDefaults {

 String get lastType; String? get lastSourceId; String? get lastDestinationId; String? get lastCategoryId; String get currencyCode; String get currencySymbol; int get currencyDecimalPlaces; List<EditorAccountOption> get accounts; List<EditorCategoryOption> get categories; List<EditorCategoryOption> get mruCategories; List<EditorPiggyBankOption> get piggyBanks; List<EditorCurrencyOption> get currencies; List<String> get expenseCounterparties; List<String> get revenueCounterparties;
/// Create a copy of EditorDefaults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorDefaultsCopyWith<EditorDefaults> get copyWith => _$EditorDefaultsCopyWithImpl<EditorDefaults>(this as EditorDefaults, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditorDefaults;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorDefaults&&(identical(other.lastType, _this.lastType) || other.lastType == _this.lastType)&&(identical(other.lastSourceId, _this.lastSourceId) || other.lastSourceId == _this.lastSourceId)&&(identical(other.lastDestinationId, _this.lastDestinationId) || other.lastDestinationId == _this.lastDestinationId)&&(identical(other.lastCategoryId, _this.lastCategoryId) || other.lastCategoryId == _this.lastCategoryId)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.currencyDecimalPlaces, _this.currencyDecimalPlaces) || other.currencyDecimalPlaces == _this.currencyDecimalPlaces)&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.mruCategories, _this.mruCategories)&&const DeepCollectionEquality().equals(other.piggyBanks, _this.piggyBanks)&&const DeepCollectionEquality().equals(other.currencies, _this.currencies)&&const DeepCollectionEquality().equals(other.expenseCounterparties, _this.expenseCounterparties)&&const DeepCollectionEquality().equals(other.revenueCounterparties, _this.revenueCounterparties));
}


@override
int get hashCode {
  final _this = this as EditorDefaults;
  return Object.hash(runtimeType,_this.lastType,_this.lastSourceId,_this.lastDestinationId,_this.lastCategoryId,_this.currencyCode,_this.currencySymbol,_this.currencyDecimalPlaces,const DeepCollectionEquality().hash(_this.accounts),const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.mruCategories),const DeepCollectionEquality().hash(_this.piggyBanks),const DeepCollectionEquality().hash(_this.currencies),const DeepCollectionEquality().hash(_this.expenseCounterparties),const DeepCollectionEquality().hash(_this.revenueCounterparties));
}

@override
String toString() {
  final _this = this as EditorDefaults;
  return 'EditorDefaults(lastType: ${_this.lastType}, lastSourceId: ${_this.lastSourceId}, lastDestinationId: ${_this.lastDestinationId}, lastCategoryId: ${_this.lastCategoryId}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, currencyDecimalPlaces: ${_this.currencyDecimalPlaces}, accounts: ${_this.accounts}, categories: ${_this.categories}, mruCategories: ${_this.mruCategories}, piggyBanks: ${_this.piggyBanks}, currencies: ${_this.currencies}, expenseCounterparties: ${_this.expenseCounterparties}, revenueCounterparties: ${_this.revenueCounterparties})';
}


}

/// @nodoc
abstract mixin class $EditorDefaultsCopyWith<$Res>  {
  factory $EditorDefaultsCopyWith(EditorDefaults value, $Res Function(EditorDefaults) _then) = _$EditorDefaultsCopyWithImpl;
@useResult
$Res call({
 String lastType, String? lastSourceId, String? lastDestinationId, String? lastCategoryId, String currencyCode, String currencySymbol, int currencyDecimalPlaces, List<EditorAccountOption> accounts, List<EditorCategoryOption> categories, List<EditorCategoryOption> mruCategories, List<EditorPiggyBankOption> piggyBanks, List<EditorCurrencyOption> currencies, List<String> expenseCounterparties, List<String> revenueCounterparties
});




}
/// @nodoc
class _$EditorDefaultsCopyWithImpl<$Res>
    implements $EditorDefaultsCopyWith<$Res> {
  _$EditorDefaultsCopyWithImpl(this._self, this._then);

  final EditorDefaults _self;
  final $Res Function(EditorDefaults) _then;

/// Create a copy of EditorDefaults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastType = null,Object? lastSourceId = freezed,Object? lastDestinationId = freezed,Object? lastCategoryId = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? accounts = null,Object? categories = null,Object? mruCategories = null,Object? piggyBanks = null,Object? currencies = null,Object? expenseCounterparties = null,Object? revenueCounterparties = null,}) {
  return _then(EditorDefaults(
lastType: null == lastType ? _self.lastType : lastType // ignore: cast_nullable_to_non_nullable
as String,lastSourceId: freezed == lastSourceId ? _self.lastSourceId : lastSourceId // ignore: cast_nullable_to_non_nullable
as String?,lastDestinationId: freezed == lastDestinationId ? _self.lastDestinationId : lastDestinationId // ignore: cast_nullable_to_non_nullable
as String?,lastCategoryId: freezed == lastCategoryId ? _self.lastCategoryId : lastCategoryId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<EditorAccountOption>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<EditorCategoryOption>,mruCategories: null == mruCategories ? _self.mruCategories : mruCategories // ignore: cast_nullable_to_non_nullable
as List<EditorCategoryOption>,piggyBanks: null == piggyBanks ? _self.piggyBanks : piggyBanks // ignore: cast_nullable_to_non_nullable
as List<EditorPiggyBankOption>,currencies: null == currencies ? _self.currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<EditorCurrencyOption>,expenseCounterparties: null == expenseCounterparties ? _self.expenseCounterparties : expenseCounterparties // ignore: cast_nullable_to_non_nullable
as List<String>,revenueCounterparties: null == revenueCounterparties ? _self.revenueCounterparties : revenueCounterparties // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorDefaults].
extension EditorDefaultsPatterns on EditorDefaults {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorDefaults value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorDefaults() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorDefaults value)  $default,){
final _that = this;
switch (_that) {
case _EditorDefaults():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorDefaults value)?  $default,){
final _that = this;
switch (_that) {
case _EditorDefaults() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lastType,  String? lastSourceId,  String? lastDestinationId,  String? lastCategoryId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  List<EditorAccountOption> accounts,  List<EditorCategoryOption> categories,  List<EditorCategoryOption> mruCategories,  List<EditorPiggyBankOption> piggyBanks,  List<EditorCurrencyOption> currencies,  List<String> expenseCounterparties,  List<String> revenueCounterparties)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorDefaults() when $default != null:
return $default(_that.lastType,_that.lastSourceId,_that.lastDestinationId,_that.lastCategoryId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.accounts,_that.categories,_that.mruCategories,_that.piggyBanks,_that.currencies,_that.expenseCounterparties,_that.revenueCounterparties);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lastType,  String? lastSourceId,  String? lastDestinationId,  String? lastCategoryId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  List<EditorAccountOption> accounts,  List<EditorCategoryOption> categories,  List<EditorCategoryOption> mruCategories,  List<EditorPiggyBankOption> piggyBanks,  List<EditorCurrencyOption> currencies,  List<String> expenseCounterparties,  List<String> revenueCounterparties)  $default,) {final _that = this;
switch (_that) {
case _EditorDefaults():
return $default(_that.lastType,_that.lastSourceId,_that.lastDestinationId,_that.lastCategoryId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.accounts,_that.categories,_that.mruCategories,_that.piggyBanks,_that.currencies,_that.expenseCounterparties,_that.revenueCounterparties);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lastType,  String? lastSourceId,  String? lastDestinationId,  String? lastCategoryId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  List<EditorAccountOption> accounts,  List<EditorCategoryOption> categories,  List<EditorCategoryOption> mruCategories,  List<EditorPiggyBankOption> piggyBanks,  List<EditorCurrencyOption> currencies,  List<String> expenseCounterparties,  List<String> revenueCounterparties)?  $default,) {final _that = this;
switch (_that) {
case _EditorDefaults() when $default != null:
return $default(_that.lastType,_that.lastSourceId,_that.lastDestinationId,_that.lastCategoryId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.accounts,_that.categories,_that.mruCategories,_that.piggyBanks,_that.currencies,_that.expenseCounterparties,_that.revenueCounterparties);case _:
  return null;

}
}

}

/// @nodoc


class _EditorDefaults implements EditorDefaults {
  const _EditorDefaults({required this.lastType, this.lastSourceId, this.lastDestinationId, this.lastCategoryId, required this.currencyCode, required this.currencySymbol, this.currencyDecimalPlaces = 2,  List<EditorAccountOption> accounts = const <EditorAccountOption>[],  List<EditorCategoryOption> categories = const <EditorCategoryOption>[],  List<EditorCategoryOption> mruCategories = const <EditorCategoryOption>[],  List<EditorPiggyBankOption> piggyBanks = const <EditorPiggyBankOption>[],  List<EditorCurrencyOption> currencies = const <EditorCurrencyOption>[],  List<String> expenseCounterparties = const <String>[],  List<String> revenueCounterparties = const <String>[]}): _accounts = accounts,_categories = categories,_mruCategories = mruCategories,_piggyBanks = piggyBanks,_currencies = currencies,_expenseCounterparties = expenseCounterparties,_revenueCounterparties = revenueCounterparties;
  

@override final  String lastType;
@override final  String? lastSourceId;
@override final  String? lastDestinationId;
@override final  String? lastCategoryId;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int currencyDecimalPlaces;
 final  List<EditorAccountOption> _accounts;
@override@JsonKey() List<EditorAccountOption> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<EditorCategoryOption> _categories;
@override@JsonKey() List<EditorCategoryOption> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<EditorCategoryOption> _mruCategories;
@override@JsonKey() List<EditorCategoryOption> get mruCategories {
  if (_mruCategories is EqualUnmodifiableListView) return _mruCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mruCategories);
}

 final  List<EditorPiggyBankOption> _piggyBanks;
@override@JsonKey() List<EditorPiggyBankOption> get piggyBanks {
  if (_piggyBanks is EqualUnmodifiableListView) return _piggyBanks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_piggyBanks);
}

 final  List<EditorCurrencyOption> _currencies;
@override@JsonKey() List<EditorCurrencyOption> get currencies {
  if (_currencies is EqualUnmodifiableListView) return _currencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currencies);
}

 final  List<String> _expenseCounterparties;
@override@JsonKey() List<String> get expenseCounterparties {
  if (_expenseCounterparties is EqualUnmodifiableListView) return _expenseCounterparties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenseCounterparties);
}

 final  List<String> _revenueCounterparties;
@override@JsonKey() List<String> get revenueCounterparties {
  if (_revenueCounterparties is EqualUnmodifiableListView) return _revenueCounterparties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_revenueCounterparties);
}


/// Create a copy of EditorDefaults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorDefaultsCopyWith<_EditorDefaults> get copyWith => __$EditorDefaultsCopyWithImpl<_EditorDefaults>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorDefaults&&(identical(other.lastType, lastType) || other.lastType == lastType)&&(identical(other.lastSourceId, lastSourceId) || other.lastSourceId == lastSourceId)&&(identical(other.lastDestinationId, lastDestinationId) || other.lastDestinationId == lastDestinationId)&&(identical(other.lastCategoryId, lastCategoryId) || other.lastCategoryId == lastCategoryId)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.currencyDecimalPlaces, currencyDecimalPlaces) || other.currencyDecimalPlaces == currencyDecimalPlaces)&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.mruCategories, _mruCategories)&&const DeepCollectionEquality().equals(other.piggyBanks, _piggyBanks)&&const DeepCollectionEquality().equals(other.currencies, _currencies)&&const DeepCollectionEquality().equals(other.expenseCounterparties, _expenseCounterparties)&&const DeepCollectionEquality().equals(other.revenueCounterparties, _revenueCounterparties));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lastType,lastSourceId,lastDestinationId,lastCategoryId,currencyCode,currencySymbol,currencyDecimalPlaces,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_mruCategories),const DeepCollectionEquality().hash(_piggyBanks),const DeepCollectionEquality().hash(_currencies),const DeepCollectionEquality().hash(_expenseCounterparties),const DeepCollectionEquality().hash(_revenueCounterparties));
}

@override
String toString() {
    return 'EditorDefaults(lastType: $lastType, lastSourceId: $lastSourceId, lastDestinationId: $lastDestinationId, lastCategoryId: $lastCategoryId, currencyCode: $currencyCode, currencySymbol: $currencySymbol, currencyDecimalPlaces: $currencyDecimalPlaces, accounts: $accounts, categories: $categories, mruCategories: $mruCategories, piggyBanks: $piggyBanks, currencies: $currencies, expenseCounterparties: $expenseCounterparties, revenueCounterparties: $revenueCounterparties)';
}


}

/// @nodoc
abstract mixin class _$EditorDefaultsCopyWith<$Res> implements $EditorDefaultsCopyWith<$Res> {
  factory _$EditorDefaultsCopyWith(_EditorDefaults value, $Res Function(_EditorDefaults) _then) = __$EditorDefaultsCopyWithImpl;
@override @useResult
$Res call({
 String lastType, String? lastSourceId, String? lastDestinationId, String? lastCategoryId, String currencyCode, String currencySymbol, int currencyDecimalPlaces, List<EditorAccountOption> accounts, List<EditorCategoryOption> categories, List<EditorCategoryOption> mruCategories, List<EditorPiggyBankOption> piggyBanks, List<EditorCurrencyOption> currencies, List<String> expenseCounterparties, List<String> revenueCounterparties
});




}
/// @nodoc
class __$EditorDefaultsCopyWithImpl<$Res>
    implements _$EditorDefaultsCopyWith<$Res> {
  __$EditorDefaultsCopyWithImpl(this._self, this._then);

  final _EditorDefaults _self;
  final $Res Function(_EditorDefaults) _then;

/// Create a copy of EditorDefaults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastType = null,Object? lastSourceId = freezed,Object? lastDestinationId = freezed,Object? lastCategoryId = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? accounts = null,Object? categories = null,Object? mruCategories = null,Object? piggyBanks = null,Object? currencies = null,Object? expenseCounterparties = null,Object? revenueCounterparties = null,}) {
  return _then(_EditorDefaults(
lastType: null == lastType ? _self.lastType : lastType // ignore: cast_nullable_to_non_nullable
as String,lastSourceId: freezed == lastSourceId ? _self.lastSourceId : lastSourceId // ignore: cast_nullable_to_non_nullable
as String?,lastDestinationId: freezed == lastDestinationId ? _self.lastDestinationId : lastDestinationId // ignore: cast_nullable_to_non_nullable
as String?,lastCategoryId: freezed == lastCategoryId ? _self.lastCategoryId : lastCategoryId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<EditorAccountOption>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<EditorCategoryOption>,mruCategories: null == mruCategories ? _self._mruCategories : mruCategories // ignore: cast_nullable_to_non_nullable
as List<EditorCategoryOption>,piggyBanks: null == piggyBanks ? _self._piggyBanks : piggyBanks // ignore: cast_nullable_to_non_nullable
as List<EditorPiggyBankOption>,currencies: null == currencies ? _self._currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<EditorCurrencyOption>,expenseCounterparties: null == expenseCounterparties ? _self._expenseCounterparties : expenseCounterparties // ignore: cast_nullable_to_non_nullable
as List<String>,revenueCounterparties: null == revenueCounterparties ? _self._revenueCounterparties : revenueCounterparties // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$LedgerSummary {

 int get totalNetWorthMinor; int get monthIncomeMinor; int get monthExpenseMinor; String get currencyCode; String get currencySymbol; int get decimalPlaces; DateTime? get lastSyncedAt; int get pendingCount; int get failedCount;
/// Create a copy of LedgerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerSummaryCopyWith<LedgerSummary> get copyWith => _$LedgerSummaryCopyWithImpl<LedgerSummary>(this as LedgerSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LedgerSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerSummary&&(identical(other.totalNetWorthMinor, _this.totalNetWorthMinor) || other.totalNetWorthMinor == _this.totalNetWorthMinor)&&(identical(other.monthIncomeMinor, _this.monthIncomeMinor) || other.monthIncomeMinor == _this.monthIncomeMinor)&&(identical(other.monthExpenseMinor, _this.monthExpenseMinor) || other.monthExpenseMinor == _this.monthExpenseMinor)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.decimalPlaces, _this.decimalPlaces) || other.decimalPlaces == _this.decimalPlaces)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount)&&(identical(other.failedCount, _this.failedCount) || other.failedCount == _this.failedCount));
}


@override
int get hashCode {
  final _this = this as LedgerSummary;
  return Object.hash(runtimeType,_this.totalNetWorthMinor,_this.monthIncomeMinor,_this.monthExpenseMinor,_this.currencyCode,_this.currencySymbol,_this.decimalPlaces,_this.lastSyncedAt,_this.pendingCount,_this.failedCount);
}

@override
String toString() {
  final _this = this as LedgerSummary;
  return 'LedgerSummary(totalNetWorthMinor: ${_this.totalNetWorthMinor}, monthIncomeMinor: ${_this.monthIncomeMinor}, monthExpenseMinor: ${_this.monthExpenseMinor}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, decimalPlaces: ${_this.decimalPlaces}, lastSyncedAt: ${_this.lastSyncedAt}, pendingCount: ${_this.pendingCount}, failedCount: ${_this.failedCount})';
}


}

/// @nodoc
abstract mixin class $LedgerSummaryCopyWith<$Res>  {
  factory $LedgerSummaryCopyWith(LedgerSummary value, $Res Function(LedgerSummary) _then) = _$LedgerSummaryCopyWithImpl;
@useResult
$Res call({
 int totalNetWorthMinor, int monthIncomeMinor, int monthExpenseMinor, String currencyCode, String currencySymbol, int decimalPlaces, DateTime? lastSyncedAt, int pendingCount, int failedCount
});




}
/// @nodoc
class _$LedgerSummaryCopyWithImpl<$Res>
    implements $LedgerSummaryCopyWith<$Res> {
  _$LedgerSummaryCopyWithImpl(this._self, this._then);

  final LedgerSummary _self;
  final $Res Function(LedgerSummary) _then;

/// Create a copy of LedgerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalNetWorthMinor = null,Object? monthIncomeMinor = null,Object? monthExpenseMinor = null,Object? currencyCode = null,Object? currencySymbol = null,Object? decimalPlaces = null,Object? lastSyncedAt = freezed,Object? pendingCount = null,Object? failedCount = null,}) {
  return _then(LedgerSummary(
totalNetWorthMinor: null == totalNetWorthMinor ? _self.totalNetWorthMinor : totalNetWorthMinor // ignore: cast_nullable_to_non_nullable
as int,monthIncomeMinor: null == monthIncomeMinor ? _self.monthIncomeMinor : monthIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,monthExpenseMinor: null == monthExpenseMinor ? _self.monthExpenseMinor : monthExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerSummary].
extension LedgerSummaryPatterns on LedgerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerSummary value)  $default,){
final _that = this;
switch (_that) {
case _LedgerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalNetWorthMinor,  int monthIncomeMinor,  int monthExpenseMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  DateTime? lastSyncedAt,  int pendingCount,  int failedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerSummary() when $default != null:
return $default(_that.totalNetWorthMinor,_that.monthIncomeMinor,_that.monthExpenseMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.lastSyncedAt,_that.pendingCount,_that.failedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalNetWorthMinor,  int monthIncomeMinor,  int monthExpenseMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  DateTime? lastSyncedAt,  int pendingCount,  int failedCount)  $default,) {final _that = this;
switch (_that) {
case _LedgerSummary():
return $default(_that.totalNetWorthMinor,_that.monthIncomeMinor,_that.monthExpenseMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.lastSyncedAt,_that.pendingCount,_that.failedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalNetWorthMinor,  int monthIncomeMinor,  int monthExpenseMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  DateTime? lastSyncedAt,  int pendingCount,  int failedCount)?  $default,) {final _that = this;
switch (_that) {
case _LedgerSummary() when $default != null:
return $default(_that.totalNetWorthMinor,_that.monthIncomeMinor,_that.monthExpenseMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.lastSyncedAt,_that.pendingCount,_that.failedCount);case _:
  return null;

}
}

}

/// @nodoc


class _LedgerSummary implements LedgerSummary {
  const _LedgerSummary({this.totalNetWorthMinor = 0, this.monthIncomeMinor = 0, this.monthExpenseMinor = 0, required this.currencyCode, required this.currencySymbol, this.decimalPlaces = 2, this.lastSyncedAt, this.pendingCount = 0, this.failedCount = 0});
  

@override@JsonKey() final  int totalNetWorthMinor;
@override@JsonKey() final  int monthIncomeMinor;
@override@JsonKey() final  int monthExpenseMinor;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int decimalPlaces;
@override final  DateTime? lastSyncedAt;
@override@JsonKey() final  int pendingCount;
@override@JsonKey() final  int failedCount;

/// Create a copy of LedgerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerSummaryCopyWith<_LedgerSummary> get copyWith => __$LedgerSummaryCopyWithImpl<_LedgerSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerSummary&&(identical(other.totalNetWorthMinor, totalNetWorthMinor) || other.totalNetWorthMinor == totalNetWorthMinor)&&(identical(other.monthIncomeMinor, monthIncomeMinor) || other.monthIncomeMinor == monthIncomeMinor)&&(identical(other.monthExpenseMinor, monthExpenseMinor) || other.monthExpenseMinor == monthExpenseMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.decimalPlaces, decimalPlaces) || other.decimalPlaces == decimalPlaces)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalNetWorthMinor,monthIncomeMinor,monthExpenseMinor,currencyCode,currencySymbol,decimalPlaces,lastSyncedAt,pendingCount,failedCount);
}

@override
String toString() {
    return 'LedgerSummary(totalNetWorthMinor: $totalNetWorthMinor, monthIncomeMinor: $monthIncomeMinor, monthExpenseMinor: $monthExpenseMinor, currencyCode: $currencyCode, currencySymbol: $currencySymbol, decimalPlaces: $decimalPlaces, lastSyncedAt: $lastSyncedAt, pendingCount: $pendingCount, failedCount: $failedCount)';
}


}

/// @nodoc
abstract mixin class _$LedgerSummaryCopyWith<$Res> implements $LedgerSummaryCopyWith<$Res> {
  factory _$LedgerSummaryCopyWith(_LedgerSummary value, $Res Function(_LedgerSummary) _then) = __$LedgerSummaryCopyWithImpl;
@override @useResult
$Res call({
 int totalNetWorthMinor, int monthIncomeMinor, int monthExpenseMinor, String currencyCode, String currencySymbol, int decimalPlaces, DateTime? lastSyncedAt, int pendingCount, int failedCount
});




}
/// @nodoc
class __$LedgerSummaryCopyWithImpl<$Res>
    implements _$LedgerSummaryCopyWith<$Res> {
  __$LedgerSummaryCopyWithImpl(this._self, this._then);

  final _LedgerSummary _self;
  final $Res Function(_LedgerSummary) _then;

/// Create a copy of LedgerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalNetWorthMinor = null,Object? monthIncomeMinor = null,Object? monthExpenseMinor = null,Object? currencyCode = null,Object? currencySymbol = null,Object? decimalPlaces = null,Object? lastSyncedAt = freezed,Object? pendingCount = null,Object? failedCount = null,}) {
  return _then(_LedgerSummary(
totalNetWorthMinor: null == totalNetWorthMinor ? _self.totalNetWorthMinor : totalNetWorthMinor // ignore: cast_nullable_to_non_nullable
as int,monthIncomeMinor: null == monthIncomeMinor ? _self.monthIncomeMinor : monthIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,monthExpenseMinor: null == monthExpenseMinor ? _self.monthExpenseMinor : monthExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TransactionDraft {

 String get type; DateTime get date; int get amountMinor; int? get foreignAmountMinor; String? get currencyId; String get currencyCode; String get currencySymbol; int get currencyDecimalPlaces; String? get foreignCurrencyCode; String? get foreignCurrencySymbol; int? get foreignCurrencyDecimalPlaces; String? get sourceId; String? get sourceName; String? get sourceType; String? get destinationId; String? get destinationName; String? get destinationType; String? get categoryId; String? get categoryName; String? get budgetId; String? get budgetName; String? get piggyBankId; String? get piggyBankName; String get description; String? get notes; List<String> get tags; bool get reconciled;
/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDraftCopyWith<TransactionDraft> get copyWith => _$TransactionDraftCopyWithImpl<TransactionDraft>(this as TransactionDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDraft&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.foreignAmountMinor, _this.foreignAmountMinor) || other.foreignAmountMinor == _this.foreignAmountMinor)&&(identical(other.currencyId, _this.currencyId) || other.currencyId == _this.currencyId)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.currencyDecimalPlaces, _this.currencyDecimalPlaces) || other.currencyDecimalPlaces == _this.currencyDecimalPlaces)&&(identical(other.foreignCurrencyCode, _this.foreignCurrencyCode) || other.foreignCurrencyCode == _this.foreignCurrencyCode)&&(identical(other.foreignCurrencySymbol, _this.foreignCurrencySymbol) || other.foreignCurrencySymbol == _this.foreignCurrencySymbol)&&(identical(other.foreignCurrencyDecimalPlaces, _this.foreignCurrencyDecimalPlaces) || other.foreignCurrencyDecimalPlaces == _this.foreignCurrencyDecimalPlaces)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.destinationId, _this.destinationId) || other.destinationId == _this.destinationId)&&(identical(other.destinationName, _this.destinationName) || other.destinationName == _this.destinationName)&&(identical(other.destinationType, _this.destinationType) || other.destinationType == _this.destinationType)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.budgetId, _this.budgetId) || other.budgetId == _this.budgetId)&&(identical(other.budgetName, _this.budgetName) || other.budgetName == _this.budgetName)&&(identical(other.piggyBankId, _this.piggyBankId) || other.piggyBankId == _this.piggyBankId)&&(identical(other.piggyBankName, _this.piggyBankName) || other.piggyBankName == _this.piggyBankName)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.reconciled, _this.reconciled) || other.reconciled == _this.reconciled));
}


@override
int get hashCode {
  final _this = this as TransactionDraft;
  return Object.hashAll([runtimeType,_this.type,_this.date,_this.amountMinor,_this.foreignAmountMinor,_this.currencyId,_this.currencyCode,_this.currencySymbol,_this.currencyDecimalPlaces,_this.foreignCurrencyCode,_this.foreignCurrencySymbol,_this.foreignCurrencyDecimalPlaces,_this.sourceId,_this.sourceName,_this.sourceType,_this.destinationId,_this.destinationName,_this.destinationType,_this.categoryId,_this.categoryName,_this.budgetId,_this.budgetName,_this.piggyBankId,_this.piggyBankName,_this.description,_this.notes,const DeepCollectionEquality().hash(_this.tags),_this.reconciled]);
}

@override
String toString() {
  final _this = this as TransactionDraft;
  return 'TransactionDraft(type: ${_this.type}, date: ${_this.date}, amountMinor: ${_this.amountMinor}, foreignAmountMinor: ${_this.foreignAmountMinor}, currencyId: ${_this.currencyId}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, currencyDecimalPlaces: ${_this.currencyDecimalPlaces}, foreignCurrencyCode: ${_this.foreignCurrencyCode}, foreignCurrencySymbol: ${_this.foreignCurrencySymbol}, foreignCurrencyDecimalPlaces: ${_this.foreignCurrencyDecimalPlaces}, sourceId: ${_this.sourceId}, sourceName: ${_this.sourceName}, sourceType: ${_this.sourceType}, destinationId: ${_this.destinationId}, destinationName: ${_this.destinationName}, destinationType: ${_this.destinationType}, categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, budgetId: ${_this.budgetId}, budgetName: ${_this.budgetName}, piggyBankId: ${_this.piggyBankId}, piggyBankName: ${_this.piggyBankName}, description: ${_this.description}, notes: ${_this.notes}, tags: ${_this.tags}, reconciled: ${_this.reconciled})';
}


}

/// @nodoc
abstract mixin class $TransactionDraftCopyWith<$Res>  {
  factory $TransactionDraftCopyWith(TransactionDraft value, $Res Function(TransactionDraft) _then) = _$TransactionDraftCopyWithImpl;
@useResult
$Res call({
 String type, DateTime date, int amountMinor, int? foreignAmountMinor, String? currencyId, String currencyCode, String currencySymbol, int currencyDecimalPlaces, String? foreignCurrencyCode, String? foreignCurrencySymbol, int? foreignCurrencyDecimalPlaces, String? sourceId, String? sourceName, String? sourceType, String? destinationId, String? destinationName, String? destinationType, String? categoryId, String? categoryName, String? budgetId, String? budgetName, String? piggyBankId, String? piggyBankName, String description, String? notes, List<String> tags, bool reconciled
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
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? date = null,Object? amountMinor = null,Object? foreignAmountMinor = freezed,Object? currencyId = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? foreignCurrencyCode = freezed,Object? foreignCurrencySymbol = freezed,Object? foreignCurrencyDecimalPlaces = freezed,Object? sourceId = freezed,Object? sourceName = freezed,Object? sourceType = freezed,Object? destinationId = freezed,Object? destinationName = freezed,Object? destinationType = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? budgetId = freezed,Object? budgetName = freezed,Object? piggyBankId = freezed,Object? piggyBankName = freezed,Object? description = null,Object? notes = freezed,Object? tags = null,Object? reconciled = null,}) {
  return _then(TransactionDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,foreignAmountMinor: freezed == foreignAmountMinor ? _self.foreignAmountMinor : foreignAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,currencyId: freezed == currencyId ? _self.currencyId : currencyId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,foreignCurrencyCode: freezed == foreignCurrencyCode ? _self.foreignCurrencyCode : foreignCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencySymbol: freezed == foreignCurrencySymbol ? _self.foreignCurrencySymbol : foreignCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencyDecimalPlaces: freezed == foreignCurrencyDecimalPlaces ? _self.foreignCurrencyDecimalPlaces : foreignCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceType: freezed == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String?,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String?,destinationName: freezed == destinationName ? _self.destinationName : destinationName // ignore: cast_nullable_to_non_nullable
as String?,destinationType: freezed == destinationType ? _self.destinationType : destinationType // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,budgetId: freezed == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String?,budgetName: freezed == budgetName ? _self.budgetName : budgetName // ignore: cast_nullable_to_non_nullable
as String?,piggyBankId: freezed == piggyBankId ? _self.piggyBankId : piggyBankId // ignore: cast_nullable_to_non_nullable
as String?,piggyBankName: freezed == piggyBankName ? _self.piggyBankName : piggyBankName // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,reconciled: null == reconciled ? _self.reconciled : reconciled // ignore: cast_nullable_to_non_nullable
as bool,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  DateTime date,  int amountMinor,  int? foreignAmountMinor,  String? currencyId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  String? foreignCurrencyCode,  String? foreignCurrencySymbol,  int? foreignCurrencyDecimalPlaces,  String? sourceId,  String? sourceName,  String? sourceType,  String? destinationId,  String? destinationName,  String? destinationType,  String? categoryId,  String? categoryName,  String? budgetId,  String? budgetName,  String? piggyBankId,  String? piggyBankName,  String description,  String? notes,  List<String> tags,  bool reconciled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
return $default(_that.type,_that.date,_that.amountMinor,_that.foreignAmountMinor,_that.currencyId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.foreignCurrencyCode,_that.foreignCurrencySymbol,_that.foreignCurrencyDecimalPlaces,_that.sourceId,_that.sourceName,_that.sourceType,_that.destinationId,_that.destinationName,_that.destinationType,_that.categoryId,_that.categoryName,_that.budgetId,_that.budgetName,_that.piggyBankId,_that.piggyBankName,_that.description,_that.notes,_that.tags,_that.reconciled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  DateTime date,  int amountMinor,  int? foreignAmountMinor,  String? currencyId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  String? foreignCurrencyCode,  String? foreignCurrencySymbol,  int? foreignCurrencyDecimalPlaces,  String? sourceId,  String? sourceName,  String? sourceType,  String? destinationId,  String? destinationName,  String? destinationType,  String? categoryId,  String? categoryName,  String? budgetId,  String? budgetName,  String? piggyBankId,  String? piggyBankName,  String description,  String? notes,  List<String> tags,  bool reconciled)  $default,) {final _that = this;
switch (_that) {
case _TransactionDraft():
return $default(_that.type,_that.date,_that.amountMinor,_that.foreignAmountMinor,_that.currencyId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.foreignCurrencyCode,_that.foreignCurrencySymbol,_that.foreignCurrencyDecimalPlaces,_that.sourceId,_that.sourceName,_that.sourceType,_that.destinationId,_that.destinationName,_that.destinationType,_that.categoryId,_that.categoryName,_that.budgetId,_that.budgetName,_that.piggyBankId,_that.piggyBankName,_that.description,_that.notes,_that.tags,_that.reconciled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  DateTime date,  int amountMinor,  int? foreignAmountMinor,  String? currencyId,  String currencyCode,  String currencySymbol,  int currencyDecimalPlaces,  String? foreignCurrencyCode,  String? foreignCurrencySymbol,  int? foreignCurrencyDecimalPlaces,  String? sourceId,  String? sourceName,  String? sourceType,  String? destinationId,  String? destinationName,  String? destinationType,  String? categoryId,  String? categoryName,  String? budgetId,  String? budgetName,  String? piggyBankId,  String? piggyBankName,  String description,  String? notes,  List<String> tags,  bool reconciled)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
return $default(_that.type,_that.date,_that.amountMinor,_that.foreignAmountMinor,_that.currencyId,_that.currencyCode,_that.currencySymbol,_that.currencyDecimalPlaces,_that.foreignCurrencyCode,_that.foreignCurrencySymbol,_that.foreignCurrencyDecimalPlaces,_that.sourceId,_that.sourceName,_that.sourceType,_that.destinationId,_that.destinationName,_that.destinationType,_that.categoryId,_that.categoryName,_that.budgetId,_that.budgetName,_that.piggyBankId,_that.piggyBankName,_that.description,_that.notes,_that.tags,_that.reconciled);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDraft implements TransactionDraft {
  const _TransactionDraft({required this.type, required this.date, required this.amountMinor, this.foreignAmountMinor, this.currencyId, required this.currencyCode, required this.currencySymbol, this.currencyDecimalPlaces = 2, this.foreignCurrencyCode, this.foreignCurrencySymbol, this.foreignCurrencyDecimalPlaces, this.sourceId, this.sourceName, this.sourceType, this.destinationId, this.destinationName, this.destinationType, this.categoryId, this.categoryName, this.budgetId, this.budgetName, this.piggyBankId, this.piggyBankName, required this.description, this.notes,  List<String> tags = const <String>[], this.reconciled = false}): _tags = tags;
  

@override final  String type;
@override final  DateTime date;
@override final  int amountMinor;
@override final  int? foreignAmountMinor;
@override final  String? currencyId;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int currencyDecimalPlaces;
@override final  String? foreignCurrencyCode;
@override final  String? foreignCurrencySymbol;
@override final  int? foreignCurrencyDecimalPlaces;
@override final  String? sourceId;
@override final  String? sourceName;
@override final  String? sourceType;
@override final  String? destinationId;
@override final  String? destinationName;
@override final  String? destinationType;
@override final  String? categoryId;
@override final  String? categoryName;
@override final  String? budgetId;
@override final  String? budgetName;
@override final  String? piggyBankId;
@override final  String? piggyBankName;
@override final  String description;
@override final  String? notes;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool reconciled;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDraftCopyWith<_TransactionDraft> get copyWith => __$TransactionDraftCopyWithImpl<_TransactionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDraft&&(identical(other.type, type) || other.type == type)&&(identical(other.date, date) || other.date == date)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.foreignAmountMinor, foreignAmountMinor) || other.foreignAmountMinor == foreignAmountMinor)&&(identical(other.currencyId, currencyId) || other.currencyId == currencyId)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.currencyDecimalPlaces, currencyDecimalPlaces) || other.currencyDecimalPlaces == currencyDecimalPlaces)&&(identical(other.foreignCurrencyCode, foreignCurrencyCode) || other.foreignCurrencyCode == foreignCurrencyCode)&&(identical(other.foreignCurrencySymbol, foreignCurrencySymbol) || other.foreignCurrencySymbol == foreignCurrencySymbol)&&(identical(other.foreignCurrencyDecimalPlaces, foreignCurrencyDecimalPlaces) || other.foreignCurrencyDecimalPlaces == foreignCurrencyDecimalPlaces)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.destinationName, destinationName) || other.destinationName == destinationName)&&(identical(other.destinationType, destinationType) || other.destinationType == destinationType)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.budgetId, budgetId) || other.budgetId == budgetId)&&(identical(other.budgetName, budgetName) || other.budgetName == budgetName)&&(identical(other.piggyBankId, piggyBankId) || other.piggyBankId == piggyBankId)&&(identical(other.piggyBankName, piggyBankName) || other.piggyBankName == piggyBankName)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.reconciled, reconciled) || other.reconciled == reconciled));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,type,date,amountMinor,foreignAmountMinor,currencyId,currencyCode,currencySymbol,currencyDecimalPlaces,foreignCurrencyCode,foreignCurrencySymbol,foreignCurrencyDecimalPlaces,sourceId,sourceName,sourceType,destinationId,destinationName,destinationType,categoryId,categoryName,budgetId,budgetName,piggyBankId,piggyBankName,description,notes,const DeepCollectionEquality().hash(_tags),reconciled]);
}

@override
String toString() {
    return 'TransactionDraft(type: $type, date: $date, amountMinor: $amountMinor, foreignAmountMinor: $foreignAmountMinor, currencyId: $currencyId, currencyCode: $currencyCode, currencySymbol: $currencySymbol, currencyDecimalPlaces: $currencyDecimalPlaces, foreignCurrencyCode: $foreignCurrencyCode, foreignCurrencySymbol: $foreignCurrencySymbol, foreignCurrencyDecimalPlaces: $foreignCurrencyDecimalPlaces, sourceId: $sourceId, sourceName: $sourceName, sourceType: $sourceType, destinationId: $destinationId, destinationName: $destinationName, destinationType: $destinationType, categoryId: $categoryId, categoryName: $categoryName, budgetId: $budgetId, budgetName: $budgetName, piggyBankId: $piggyBankId, piggyBankName: $piggyBankName, description: $description, notes: $notes, tags: $tags, reconciled: $reconciled)';
}


}

/// @nodoc
abstract mixin class _$TransactionDraftCopyWith<$Res> implements $TransactionDraftCopyWith<$Res> {
  factory _$TransactionDraftCopyWith(_TransactionDraft value, $Res Function(_TransactionDraft) _then) = __$TransactionDraftCopyWithImpl;
@override @useResult
$Res call({
 String type, DateTime date, int amountMinor, int? foreignAmountMinor, String? currencyId, String currencyCode, String currencySymbol, int currencyDecimalPlaces, String? foreignCurrencyCode, String? foreignCurrencySymbol, int? foreignCurrencyDecimalPlaces, String? sourceId, String? sourceName, String? sourceType, String? destinationId, String? destinationName, String? destinationType, String? categoryId, String? categoryName, String? budgetId, String? budgetName, String? piggyBankId, String? piggyBankName, String description, String? notes, List<String> tags, bool reconciled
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
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? date = null,Object? amountMinor = null,Object? foreignAmountMinor = freezed,Object? currencyId = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? foreignCurrencyCode = freezed,Object? foreignCurrencySymbol = freezed,Object? foreignCurrencyDecimalPlaces = freezed,Object? sourceId = freezed,Object? sourceName = freezed,Object? sourceType = freezed,Object? destinationId = freezed,Object? destinationName = freezed,Object? destinationType = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? budgetId = freezed,Object? budgetName = freezed,Object? piggyBankId = freezed,Object? piggyBankName = freezed,Object? description = null,Object? notes = freezed,Object? tags = null,Object? reconciled = null,}) {
  return _then(_TransactionDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,foreignAmountMinor: freezed == foreignAmountMinor ? _self.foreignAmountMinor : foreignAmountMinor // ignore: cast_nullable_to_non_nullable
as int?,currencyId: freezed == currencyId ? _self.currencyId : currencyId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,foreignCurrencyCode: freezed == foreignCurrencyCode ? _self.foreignCurrencyCode : foreignCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencySymbol: freezed == foreignCurrencySymbol ? _self.foreignCurrencySymbol : foreignCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,foreignCurrencyDecimalPlaces: freezed == foreignCurrencyDecimalPlaces ? _self.foreignCurrencyDecimalPlaces : foreignCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceType: freezed == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String?,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String?,destinationName: freezed == destinationName ? _self.destinationName : destinationName // ignore: cast_nullable_to_non_nullable
as String?,destinationType: freezed == destinationType ? _self.destinationType : destinationType // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,budgetId: freezed == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String?,budgetName: freezed == budgetName ? _self.budgetName : budgetName // ignore: cast_nullable_to_non_nullable
as String?,piggyBankId: freezed == piggyBankId ? _self.piggyBankId : piggyBankId // ignore: cast_nullable_to_non_nullable
as String?,piggyBankName: freezed == piggyBankName ? _self.piggyBankName : piggyBankName // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,reconciled: null == reconciled ? _self.reconciled : reconciled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
