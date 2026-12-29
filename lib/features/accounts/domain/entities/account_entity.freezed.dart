// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountEntity {

 String get id; String get name; String get type; String? get accountRole; bool get active; bool get includeNetWorth; bool get objectHasCurrencySetting; String? get currencyId; String get currencyCode; String get currencyName; String get currencySymbol; int get currencyDecimalPlaces; String? get primaryCurrencyCode; String? get primaryCurrencySymbol; int? get primaryCurrencyDecimalPlaces; int get currentBalanceMinor; int? get pcCurrentBalanceMinor; int get pendingDeltaMinor; int get liveBalanceMinor; String? get creditCardType; String? get liabilityType; String? get notes; String? get lastActivity;
/// Create a copy of AccountEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountEntityCopyWith<AccountEntity> get copyWith => _$AccountEntityCopyWithImpl<AccountEntity>(this as AccountEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.accountRole, _this.accountRole) || other.accountRole == _this.accountRole)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.includeNetWorth, _this.includeNetWorth) || other.includeNetWorth == _this.includeNetWorth)&&(identical(other.objectHasCurrencySetting, _this.objectHasCurrencySetting) || other.objectHasCurrencySetting == _this.objectHasCurrencySetting)&&(identical(other.currencyId, _this.currencyId) || other.currencyId == _this.currencyId)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencyName, _this.currencyName) || other.currencyName == _this.currencyName)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.currencyDecimalPlaces, _this.currencyDecimalPlaces) || other.currencyDecimalPlaces == _this.currencyDecimalPlaces)&&(identical(other.primaryCurrencyCode, _this.primaryCurrencyCode) || other.primaryCurrencyCode == _this.primaryCurrencyCode)&&(identical(other.primaryCurrencySymbol, _this.primaryCurrencySymbol) || other.primaryCurrencySymbol == _this.primaryCurrencySymbol)&&(identical(other.primaryCurrencyDecimalPlaces, _this.primaryCurrencyDecimalPlaces) || other.primaryCurrencyDecimalPlaces == _this.primaryCurrencyDecimalPlaces)&&(identical(other.currentBalanceMinor, _this.currentBalanceMinor) || other.currentBalanceMinor == _this.currentBalanceMinor)&&(identical(other.pcCurrentBalanceMinor, _this.pcCurrentBalanceMinor) || other.pcCurrentBalanceMinor == _this.pcCurrentBalanceMinor)&&(identical(other.pendingDeltaMinor, _this.pendingDeltaMinor) || other.pendingDeltaMinor == _this.pendingDeltaMinor)&&(identical(other.liveBalanceMinor, _this.liveBalanceMinor) || other.liveBalanceMinor == _this.liveBalanceMinor)&&(identical(other.creditCardType, _this.creditCardType) || other.creditCardType == _this.creditCardType)&&(identical(other.liabilityType, _this.liabilityType) || other.liabilityType == _this.liabilityType)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.lastActivity, _this.lastActivity) || other.lastActivity == _this.lastActivity));
}


@override
int get hashCode {
  final _this = this as AccountEntity;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.type,_this.accountRole,_this.active,_this.includeNetWorth,_this.objectHasCurrencySetting,_this.currencyId,_this.currencyCode,_this.currencyName,_this.currencySymbol,_this.currencyDecimalPlaces,_this.primaryCurrencyCode,_this.primaryCurrencySymbol,_this.primaryCurrencyDecimalPlaces,_this.currentBalanceMinor,_this.pcCurrentBalanceMinor,_this.pendingDeltaMinor,_this.liveBalanceMinor,_this.creditCardType,_this.liabilityType,_this.notes,_this.lastActivity]);
}

@override
String toString() {
  final _this = this as AccountEntity;
  return 'AccountEntity(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, accountRole: ${_this.accountRole}, active: ${_this.active}, includeNetWorth: ${_this.includeNetWorth}, objectHasCurrencySetting: ${_this.objectHasCurrencySetting}, currencyId: ${_this.currencyId}, currencyCode: ${_this.currencyCode}, currencyName: ${_this.currencyName}, currencySymbol: ${_this.currencySymbol}, currencyDecimalPlaces: ${_this.currencyDecimalPlaces}, primaryCurrencyCode: ${_this.primaryCurrencyCode}, primaryCurrencySymbol: ${_this.primaryCurrencySymbol}, primaryCurrencyDecimalPlaces: ${_this.primaryCurrencyDecimalPlaces}, currentBalanceMinor: ${_this.currentBalanceMinor}, pcCurrentBalanceMinor: ${_this.pcCurrentBalanceMinor}, pendingDeltaMinor: ${_this.pendingDeltaMinor}, liveBalanceMinor: ${_this.liveBalanceMinor}, creditCardType: ${_this.creditCardType}, liabilityType: ${_this.liabilityType}, notes: ${_this.notes}, lastActivity: ${_this.lastActivity})';
}


}

/// @nodoc
abstract mixin class $AccountEntityCopyWith<$Res>  {
  factory $AccountEntityCopyWith(AccountEntity value, $Res Function(AccountEntity) _then) = _$AccountEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, String? accountRole, bool active, bool includeNetWorth, bool objectHasCurrencySetting, String? currencyId, String currencyCode, String currencyName, String currencySymbol, int currencyDecimalPlaces, String? primaryCurrencyCode, String? primaryCurrencySymbol, int? primaryCurrencyDecimalPlaces, int currentBalanceMinor, int? pcCurrentBalanceMinor, int pendingDeltaMinor, int liveBalanceMinor, String? creditCardType, String? liabilityType, String? notes, String? lastActivity
});




}
/// @nodoc
class _$AccountEntityCopyWithImpl<$Res>
    implements $AccountEntityCopyWith<$Res> {
  _$AccountEntityCopyWithImpl(this._self, this._then);

  final AccountEntity _self;
  final $Res Function(AccountEntity) _then;

/// Create a copy of AccountEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? accountRole = freezed,Object? active = null,Object? includeNetWorth = null,Object? objectHasCurrencySetting = null,Object? currencyId = freezed,Object? currencyCode = null,Object? currencyName = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? primaryCurrencyCode = freezed,Object? primaryCurrencySymbol = freezed,Object? primaryCurrencyDecimalPlaces = freezed,Object? currentBalanceMinor = null,Object? pcCurrentBalanceMinor = freezed,Object? pendingDeltaMinor = null,Object? liveBalanceMinor = null,Object? creditCardType = freezed,Object? liabilityType = freezed,Object? notes = freezed,Object? lastActivity = freezed,}) {
  return _then(AccountEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,accountRole: freezed == accountRole ? _self.accountRole : accountRole // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,includeNetWorth: null == includeNetWorth ? _self.includeNetWorth : includeNetWorth // ignore: cast_nullable_to_non_nullable
as bool,objectHasCurrencySetting: null == objectHasCurrencySetting ? _self.objectHasCurrencySetting : objectHasCurrencySetting // ignore: cast_nullable_to_non_nullable
as bool,currencyId: freezed == currencyId ? _self.currencyId : currencyId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencyName: null == currencyName ? _self.currencyName : currencyName // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,primaryCurrencyCode: freezed == primaryCurrencyCode ? _self.primaryCurrencyCode : primaryCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencySymbol: freezed == primaryCurrencySymbol ? _self.primaryCurrencySymbol : primaryCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencyDecimalPlaces: freezed == primaryCurrencyDecimalPlaces ? _self.primaryCurrencyDecimalPlaces : primaryCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,currentBalanceMinor: null == currentBalanceMinor ? _self.currentBalanceMinor : currentBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,pcCurrentBalanceMinor: freezed == pcCurrentBalanceMinor ? _self.pcCurrentBalanceMinor : pcCurrentBalanceMinor // ignore: cast_nullable_to_non_nullable
as int?,pendingDeltaMinor: null == pendingDeltaMinor ? _self.pendingDeltaMinor : pendingDeltaMinor // ignore: cast_nullable_to_non_nullable
as int,liveBalanceMinor: null == liveBalanceMinor ? _self.liveBalanceMinor : liveBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,creditCardType: freezed == creditCardType ? _self.creditCardType : creditCardType // ignore: cast_nullable_to_non_nullable
as String?,liabilityType: freezed == liabilityType ? _self.liabilityType : liabilityType // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,lastActivity: freezed == lastActivity ? _self.lastActivity : lastActivity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountEntity].
extension AccountEntityPatterns on AccountEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountEntity value)  $default,){
final _that = this;
switch (_that) {
case _AccountEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AccountEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String? accountRole,  bool active,  bool includeNetWorth,  bool objectHasCurrencySetting,  String? currencyId,  String currencyCode,  String currencyName,  String currencySymbol,  int currencyDecimalPlaces,  String? primaryCurrencyCode,  String? primaryCurrencySymbol,  int? primaryCurrencyDecimalPlaces,  int currentBalanceMinor,  int? pcCurrentBalanceMinor,  int pendingDeltaMinor,  int liveBalanceMinor,  String? creditCardType,  String? liabilityType,  String? notes,  String? lastActivity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountEntity() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.accountRole,_that.active,_that.includeNetWorth,_that.objectHasCurrencySetting,_that.currencyId,_that.currencyCode,_that.currencyName,_that.currencySymbol,_that.currencyDecimalPlaces,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimalPlaces,_that.currentBalanceMinor,_that.pcCurrentBalanceMinor,_that.pendingDeltaMinor,_that.liveBalanceMinor,_that.creditCardType,_that.liabilityType,_that.notes,_that.lastActivity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String? accountRole,  bool active,  bool includeNetWorth,  bool objectHasCurrencySetting,  String? currencyId,  String currencyCode,  String currencyName,  String currencySymbol,  int currencyDecimalPlaces,  String? primaryCurrencyCode,  String? primaryCurrencySymbol,  int? primaryCurrencyDecimalPlaces,  int currentBalanceMinor,  int? pcCurrentBalanceMinor,  int pendingDeltaMinor,  int liveBalanceMinor,  String? creditCardType,  String? liabilityType,  String? notes,  String? lastActivity)  $default,) {final _that = this;
switch (_that) {
case _AccountEntity():
return $default(_that.id,_that.name,_that.type,_that.accountRole,_that.active,_that.includeNetWorth,_that.objectHasCurrencySetting,_that.currencyId,_that.currencyCode,_that.currencyName,_that.currencySymbol,_that.currencyDecimalPlaces,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimalPlaces,_that.currentBalanceMinor,_that.pcCurrentBalanceMinor,_that.pendingDeltaMinor,_that.liveBalanceMinor,_that.creditCardType,_that.liabilityType,_that.notes,_that.lastActivity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String type,  String? accountRole,  bool active,  bool includeNetWorth,  bool objectHasCurrencySetting,  String? currencyId,  String currencyCode,  String currencyName,  String currencySymbol,  int currencyDecimalPlaces,  String? primaryCurrencyCode,  String? primaryCurrencySymbol,  int? primaryCurrencyDecimalPlaces,  int currentBalanceMinor,  int? pcCurrentBalanceMinor,  int pendingDeltaMinor,  int liveBalanceMinor,  String? creditCardType,  String? liabilityType,  String? notes,  String? lastActivity)?  $default,) {final _that = this;
switch (_that) {
case _AccountEntity() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.accountRole,_that.active,_that.includeNetWorth,_that.objectHasCurrencySetting,_that.currencyId,_that.currencyCode,_that.currencyName,_that.currencySymbol,_that.currencyDecimalPlaces,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimalPlaces,_that.currentBalanceMinor,_that.pcCurrentBalanceMinor,_that.pendingDeltaMinor,_that.liveBalanceMinor,_that.creditCardType,_that.liabilityType,_that.notes,_that.lastActivity);case _:
  return null;

}
}

}

/// @nodoc


class _AccountEntity implements AccountEntity {
  const _AccountEntity({required this.id, required this.name, required this.type, this.accountRole, this.active = true, this.includeNetWorth = true, this.objectHasCurrencySetting = true, this.currencyId, required this.currencyCode, this.currencyName = '', required this.currencySymbol, this.currencyDecimalPlaces = 2, this.primaryCurrencyCode, this.primaryCurrencySymbol, this.primaryCurrencyDecimalPlaces, this.currentBalanceMinor = 0, this.pcCurrentBalanceMinor, this.pendingDeltaMinor = 0, this.liveBalanceMinor = 0, this.creditCardType, this.liabilityType, this.notes, this.lastActivity});
  

@override final  String id;
@override final  String name;
@override final  String type;
@override final  String? accountRole;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool includeNetWorth;
@override@JsonKey() final  bool objectHasCurrencySetting;
@override final  String? currencyId;
@override final  String currencyCode;
@override@JsonKey() final  String currencyName;
@override final  String currencySymbol;
@override@JsonKey() final  int currencyDecimalPlaces;
@override final  String? primaryCurrencyCode;
@override final  String? primaryCurrencySymbol;
@override final  int? primaryCurrencyDecimalPlaces;
@override@JsonKey() final  int currentBalanceMinor;
@override final  int? pcCurrentBalanceMinor;
@override@JsonKey() final  int pendingDeltaMinor;
@override@JsonKey() final  int liveBalanceMinor;
@override final  String? creditCardType;
@override final  String? liabilityType;
@override final  String? notes;
@override final  String? lastActivity;

/// Create a copy of AccountEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountEntityCopyWith<_AccountEntity> get copyWith => __$AccountEntityCopyWithImpl<_AccountEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.accountRole, accountRole) || other.accountRole == accountRole)&&(identical(other.active, active) || other.active == active)&&(identical(other.includeNetWorth, includeNetWorth) || other.includeNetWorth == includeNetWorth)&&(identical(other.objectHasCurrencySetting, objectHasCurrencySetting) || other.objectHasCurrencySetting == objectHasCurrencySetting)&&(identical(other.currencyId, currencyId) || other.currencyId == currencyId)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencyName, currencyName) || other.currencyName == currencyName)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.currencyDecimalPlaces, currencyDecimalPlaces) || other.currencyDecimalPlaces == currencyDecimalPlaces)&&(identical(other.primaryCurrencyCode, primaryCurrencyCode) || other.primaryCurrencyCode == primaryCurrencyCode)&&(identical(other.primaryCurrencySymbol, primaryCurrencySymbol) || other.primaryCurrencySymbol == primaryCurrencySymbol)&&(identical(other.primaryCurrencyDecimalPlaces, primaryCurrencyDecimalPlaces) || other.primaryCurrencyDecimalPlaces == primaryCurrencyDecimalPlaces)&&(identical(other.currentBalanceMinor, currentBalanceMinor) || other.currentBalanceMinor == currentBalanceMinor)&&(identical(other.pcCurrentBalanceMinor, pcCurrentBalanceMinor) || other.pcCurrentBalanceMinor == pcCurrentBalanceMinor)&&(identical(other.pendingDeltaMinor, pendingDeltaMinor) || other.pendingDeltaMinor == pendingDeltaMinor)&&(identical(other.liveBalanceMinor, liveBalanceMinor) || other.liveBalanceMinor == liveBalanceMinor)&&(identical(other.creditCardType, creditCardType) || other.creditCardType == creditCardType)&&(identical(other.liabilityType, liabilityType) || other.liabilityType == liabilityType)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.lastActivity, lastActivity) || other.lastActivity == lastActivity));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,type,accountRole,active,includeNetWorth,objectHasCurrencySetting,currencyId,currencyCode,currencyName,currencySymbol,currencyDecimalPlaces,primaryCurrencyCode,primaryCurrencySymbol,primaryCurrencyDecimalPlaces,currentBalanceMinor,pcCurrentBalanceMinor,pendingDeltaMinor,liveBalanceMinor,creditCardType,liabilityType,notes,lastActivity]);
}

@override
String toString() {
    return 'AccountEntity(id: $id, name: $name, type: $type, accountRole: $accountRole, active: $active, includeNetWorth: $includeNetWorth, objectHasCurrencySetting: $objectHasCurrencySetting, currencyId: $currencyId, currencyCode: $currencyCode, currencyName: $currencyName, currencySymbol: $currencySymbol, currencyDecimalPlaces: $currencyDecimalPlaces, primaryCurrencyCode: $primaryCurrencyCode, primaryCurrencySymbol: $primaryCurrencySymbol, primaryCurrencyDecimalPlaces: $primaryCurrencyDecimalPlaces, currentBalanceMinor: $currentBalanceMinor, pcCurrentBalanceMinor: $pcCurrentBalanceMinor, pendingDeltaMinor: $pendingDeltaMinor, liveBalanceMinor: $liveBalanceMinor, creditCardType: $creditCardType, liabilityType: $liabilityType, notes: $notes, lastActivity: $lastActivity)';
}


}

/// @nodoc
abstract mixin class _$AccountEntityCopyWith<$Res> implements $AccountEntityCopyWith<$Res> {
  factory _$AccountEntityCopyWith(_AccountEntity value, $Res Function(_AccountEntity) _then) = __$AccountEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, String? accountRole, bool active, bool includeNetWorth, bool objectHasCurrencySetting, String? currencyId, String currencyCode, String currencyName, String currencySymbol, int currencyDecimalPlaces, String? primaryCurrencyCode, String? primaryCurrencySymbol, int? primaryCurrencyDecimalPlaces, int currentBalanceMinor, int? pcCurrentBalanceMinor, int pendingDeltaMinor, int liveBalanceMinor, String? creditCardType, String? liabilityType, String? notes, String? lastActivity
});




}
/// @nodoc
class __$AccountEntityCopyWithImpl<$Res>
    implements _$AccountEntityCopyWith<$Res> {
  __$AccountEntityCopyWithImpl(this._self, this._then);

  final _AccountEntity _self;
  final $Res Function(_AccountEntity) _then;

/// Create a copy of AccountEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? accountRole = freezed,Object? active = null,Object? includeNetWorth = null,Object? objectHasCurrencySetting = null,Object? currencyId = freezed,Object? currencyCode = null,Object? currencyName = null,Object? currencySymbol = null,Object? currencyDecimalPlaces = null,Object? primaryCurrencyCode = freezed,Object? primaryCurrencySymbol = freezed,Object? primaryCurrencyDecimalPlaces = freezed,Object? currentBalanceMinor = null,Object? pcCurrentBalanceMinor = freezed,Object? pendingDeltaMinor = null,Object? liveBalanceMinor = null,Object? creditCardType = freezed,Object? liabilityType = freezed,Object? notes = freezed,Object? lastActivity = freezed,}) {
  return _then(_AccountEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,accountRole: freezed == accountRole ? _self.accountRole : accountRole // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,includeNetWorth: null == includeNetWorth ? _self.includeNetWorth : includeNetWorth // ignore: cast_nullable_to_non_nullable
as bool,objectHasCurrencySetting: null == objectHasCurrencySetting ? _self.objectHasCurrencySetting : objectHasCurrencySetting // ignore: cast_nullable_to_non_nullable
as bool,currencyId: freezed == currencyId ? _self.currencyId : currencyId // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencyName: null == currencyName ? _self.currencyName : currencyName // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,currencyDecimalPlaces: null == currencyDecimalPlaces ? _self.currencyDecimalPlaces : currencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int,primaryCurrencyCode: freezed == primaryCurrencyCode ? _self.primaryCurrencyCode : primaryCurrencyCode // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencySymbol: freezed == primaryCurrencySymbol ? _self.primaryCurrencySymbol : primaryCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencyDecimalPlaces: freezed == primaryCurrencyDecimalPlaces ? _self.primaryCurrencyDecimalPlaces : primaryCurrencyDecimalPlaces // ignore: cast_nullable_to_non_nullable
as int?,currentBalanceMinor: null == currentBalanceMinor ? _self.currentBalanceMinor : currentBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,pcCurrentBalanceMinor: freezed == pcCurrentBalanceMinor ? _self.pcCurrentBalanceMinor : pcCurrentBalanceMinor // ignore: cast_nullable_to_non_nullable
as int?,pendingDeltaMinor: null == pendingDeltaMinor ? _self.pendingDeltaMinor : pendingDeltaMinor // ignore: cast_nullable_to_non_nullable
as int,liveBalanceMinor: null == liveBalanceMinor ? _self.liveBalanceMinor : liveBalanceMinor // ignore: cast_nullable_to_non_nullable
as int,creditCardType: freezed == creditCardType ? _self.creditCardType : creditCardType // ignore: cast_nullable_to_non_nullable
as String?,liabilityType: freezed == liabilityType ? _self.liabilityType : liabilityType // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,lastActivity: freezed == lastActivity ? _self.lastActivity : lastActivity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AccountsSummaryEntity {

 int get netWorthMinor; int get allTimeExpenseMinor; int get allTimeIncomeMinor; String get currencyCode; String get currencySymbol; int get decimalPlaces; List<AccountEntity> get accounts; DateTime? get nextLoanDueDate; List<PiggyBankSummaryItem> get piggyBanks;
/// Create a copy of AccountsSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountsSummaryEntityCopyWith<AccountsSummaryEntity> get copyWith => _$AccountsSummaryEntityCopyWithImpl<AccountsSummaryEntity>(this as AccountsSummaryEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountsSummaryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsSummaryEntity&&(identical(other.netWorthMinor, _this.netWorthMinor) || other.netWorthMinor == _this.netWorthMinor)&&(identical(other.allTimeExpenseMinor, _this.allTimeExpenseMinor) || other.allTimeExpenseMinor == _this.allTimeExpenseMinor)&&(identical(other.allTimeIncomeMinor, _this.allTimeIncomeMinor) || other.allTimeIncomeMinor == _this.allTimeIncomeMinor)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.decimalPlaces, _this.decimalPlaces) || other.decimalPlaces == _this.decimalPlaces)&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&(identical(other.nextLoanDueDate, _this.nextLoanDueDate) || other.nextLoanDueDate == _this.nextLoanDueDate)&&const DeepCollectionEquality().equals(other.piggyBanks, _this.piggyBanks));
}


@override
int get hashCode {
  final _this = this as AccountsSummaryEntity;
  return Object.hash(runtimeType,_this.netWorthMinor,_this.allTimeExpenseMinor,_this.allTimeIncomeMinor,_this.currencyCode,_this.currencySymbol,_this.decimalPlaces,const DeepCollectionEquality().hash(_this.accounts),_this.nextLoanDueDate,const DeepCollectionEquality().hash(_this.piggyBanks));
}

@override
String toString() {
  final _this = this as AccountsSummaryEntity;
  return 'AccountsSummaryEntity(netWorthMinor: ${_this.netWorthMinor}, allTimeExpenseMinor: ${_this.allTimeExpenseMinor}, allTimeIncomeMinor: ${_this.allTimeIncomeMinor}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, decimalPlaces: ${_this.decimalPlaces}, accounts: ${_this.accounts}, nextLoanDueDate: ${_this.nextLoanDueDate}, piggyBanks: ${_this.piggyBanks})';
}


}

/// @nodoc
abstract mixin class $AccountsSummaryEntityCopyWith<$Res>  {
  factory $AccountsSummaryEntityCopyWith(AccountsSummaryEntity value, $Res Function(AccountsSummaryEntity) _then) = _$AccountsSummaryEntityCopyWithImpl;
@useResult
$Res call({
 int netWorthMinor, int allTimeExpenseMinor, int allTimeIncomeMinor, String currencyCode, String currencySymbol, int decimalPlaces, List<AccountEntity> accounts, DateTime? nextLoanDueDate, List<PiggyBankSummaryItem> piggyBanks
});




}
/// @nodoc
class _$AccountsSummaryEntityCopyWithImpl<$Res>
    implements $AccountsSummaryEntityCopyWith<$Res> {
  _$AccountsSummaryEntityCopyWithImpl(this._self, this._then);

  final AccountsSummaryEntity _self;
  final $Res Function(AccountsSummaryEntity) _then;

/// Create a copy of AccountsSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? netWorthMinor = null,Object? allTimeExpenseMinor = null,Object? allTimeIncomeMinor = null,Object? currencyCode = null,Object? currencySymbol = null,Object? decimalPlaces = null,Object? accounts = null,Object? nextLoanDueDate = freezed,Object? piggyBanks = null,}) {
  return _then(AccountsSummaryEntity(
netWorthMinor: null == netWorthMinor ? _self.netWorthMinor : netWorthMinor // ignore: cast_nullable_to_non_nullable
as int,allTimeExpenseMinor: null == allTimeExpenseMinor ? _self.allTimeExpenseMinor : allTimeExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,allTimeIncomeMinor: null == allTimeIncomeMinor ? _self.allTimeIncomeMinor : allTimeIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountEntity>,nextLoanDueDate: freezed == nextLoanDueDate ? _self.nextLoanDueDate : nextLoanDueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,piggyBanks: null == piggyBanks ? _self.piggyBanks : piggyBanks // ignore: cast_nullable_to_non_nullable
as List<PiggyBankSummaryItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountsSummaryEntity].
extension AccountsSummaryEntityPatterns on AccountsSummaryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountsSummaryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountsSummaryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountsSummaryEntity value)  $default,){
final _that = this;
switch (_that) {
case _AccountsSummaryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountsSummaryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AccountsSummaryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int netWorthMinor,  int allTimeExpenseMinor,  int allTimeIncomeMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  List<AccountEntity> accounts,  DateTime? nextLoanDueDate,  List<PiggyBankSummaryItem> piggyBanks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountsSummaryEntity() when $default != null:
return $default(_that.netWorthMinor,_that.allTimeExpenseMinor,_that.allTimeIncomeMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.accounts,_that.nextLoanDueDate,_that.piggyBanks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int netWorthMinor,  int allTimeExpenseMinor,  int allTimeIncomeMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  List<AccountEntity> accounts,  DateTime? nextLoanDueDate,  List<PiggyBankSummaryItem> piggyBanks)  $default,) {final _that = this;
switch (_that) {
case _AccountsSummaryEntity():
return $default(_that.netWorthMinor,_that.allTimeExpenseMinor,_that.allTimeIncomeMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.accounts,_that.nextLoanDueDate,_that.piggyBanks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int netWorthMinor,  int allTimeExpenseMinor,  int allTimeIncomeMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  List<AccountEntity> accounts,  DateTime? nextLoanDueDate,  List<PiggyBankSummaryItem> piggyBanks)?  $default,) {final _that = this;
switch (_that) {
case _AccountsSummaryEntity() when $default != null:
return $default(_that.netWorthMinor,_that.allTimeExpenseMinor,_that.allTimeIncomeMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.accounts,_that.nextLoanDueDate,_that.piggyBanks);case _:
  return null;

}
}

}

/// @nodoc


class _AccountsSummaryEntity implements AccountsSummaryEntity {
  const _AccountsSummaryEntity({required this.netWorthMinor, this.allTimeExpenseMinor = 0, this.allTimeIncomeMinor = 0, required this.currencyCode, required this.currencySymbol, this.decimalPlaces = 2,  List<AccountEntity> accounts = const <AccountEntity>[], this.nextLoanDueDate,  List<PiggyBankSummaryItem> piggyBanks = const <PiggyBankSummaryItem>[]}): _accounts = accounts,_piggyBanks = piggyBanks;
  

@override final  int netWorthMinor;
@override@JsonKey() final  int allTimeExpenseMinor;
@override@JsonKey() final  int allTimeIncomeMinor;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int decimalPlaces;
 final  List<AccountEntity> _accounts;
@override@JsonKey() List<AccountEntity> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

@override final  DateTime? nextLoanDueDate;
 final  List<PiggyBankSummaryItem> _piggyBanks;
@override@JsonKey() List<PiggyBankSummaryItem> get piggyBanks {
  if (_piggyBanks is EqualUnmodifiableListView) return _piggyBanks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_piggyBanks);
}


/// Create a copy of AccountsSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountsSummaryEntityCopyWith<_AccountsSummaryEntity> get copyWith => __$AccountsSummaryEntityCopyWithImpl<_AccountsSummaryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountsSummaryEntity&&(identical(other.netWorthMinor, netWorthMinor) || other.netWorthMinor == netWorthMinor)&&(identical(other.allTimeExpenseMinor, allTimeExpenseMinor) || other.allTimeExpenseMinor == allTimeExpenseMinor)&&(identical(other.allTimeIncomeMinor, allTimeIncomeMinor) || other.allTimeIncomeMinor == allTimeIncomeMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.decimalPlaces, decimalPlaces) || other.decimalPlaces == decimalPlaces)&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&(identical(other.nextLoanDueDate, nextLoanDueDate) || other.nextLoanDueDate == nextLoanDueDate)&&const DeepCollectionEquality().equals(other.piggyBanks, _piggyBanks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,netWorthMinor,allTimeExpenseMinor,allTimeIncomeMinor,currencyCode,currencySymbol,decimalPlaces,const DeepCollectionEquality().hash(_accounts),nextLoanDueDate,const DeepCollectionEquality().hash(_piggyBanks));
}

@override
String toString() {
    return 'AccountsSummaryEntity(netWorthMinor: $netWorthMinor, allTimeExpenseMinor: $allTimeExpenseMinor, allTimeIncomeMinor: $allTimeIncomeMinor, currencyCode: $currencyCode, currencySymbol: $currencySymbol, decimalPlaces: $decimalPlaces, accounts: $accounts, nextLoanDueDate: $nextLoanDueDate, piggyBanks: $piggyBanks)';
}


}

/// @nodoc
abstract mixin class _$AccountsSummaryEntityCopyWith<$Res> implements $AccountsSummaryEntityCopyWith<$Res> {
  factory _$AccountsSummaryEntityCopyWith(_AccountsSummaryEntity value, $Res Function(_AccountsSummaryEntity) _then) = __$AccountsSummaryEntityCopyWithImpl;
@override @useResult
$Res call({
 int netWorthMinor, int allTimeExpenseMinor, int allTimeIncomeMinor, String currencyCode, String currencySymbol, int decimalPlaces, List<AccountEntity> accounts, DateTime? nextLoanDueDate, List<PiggyBankSummaryItem> piggyBanks
});




}
/// @nodoc
class __$AccountsSummaryEntityCopyWithImpl<$Res>
    implements _$AccountsSummaryEntityCopyWith<$Res> {
  __$AccountsSummaryEntityCopyWithImpl(this._self, this._then);

  final _AccountsSummaryEntity _self;
  final $Res Function(_AccountsSummaryEntity) _then;

/// Create a copy of AccountsSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? netWorthMinor = null,Object? allTimeExpenseMinor = null,Object? allTimeIncomeMinor = null,Object? currencyCode = null,Object? currencySymbol = null,Object? decimalPlaces = null,Object? accounts = null,Object? nextLoanDueDate = freezed,Object? piggyBanks = null,}) {
  return _then(_AccountsSummaryEntity(
netWorthMinor: null == netWorthMinor ? _self.netWorthMinor : netWorthMinor // ignore: cast_nullable_to_non_nullable
as int,allTimeExpenseMinor: null == allTimeExpenseMinor ? _self.allTimeExpenseMinor : allTimeExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,allTimeIncomeMinor: null == allTimeIncomeMinor ? _self.allTimeIncomeMinor : allTimeIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountEntity>,nextLoanDueDate: freezed == nextLoanDueDate ? _self.nextLoanDueDate : nextLoanDueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,piggyBanks: null == piggyBanks ? _self._piggyBanks : piggyBanks // ignore: cast_nullable_to_non_nullable
as List<PiggyBankSummaryItem>,
  ));
}


}

// dart format on
