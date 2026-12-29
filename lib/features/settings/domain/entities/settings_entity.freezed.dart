// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsEntity {

 String? get serverUrl; bool get allowInsecureHttp; bool get isConfigured; String? get serverVersion; String get primaryCurrencyCode; String get primaryCurrencySymbol; int get primaryCurrencyDecimals; DateTime? get lastSyncedAt; DateTime? get lastBackupAt; int get pendingSyncCount; int get failedSyncCount; bool get hideBalances; String get themeMode; String get themePreset; String? get customPaletteJson; String get appVersion;
/// Create a copy of SettingsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsEntityCopyWith<SettingsEntity> get copyWith => _$SettingsEntityCopyWithImpl<SettingsEntity>(this as SettingsEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SettingsEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsEntity&&(identical(other.serverUrl, _this.serverUrl) || other.serverUrl == _this.serverUrl)&&(identical(other.allowInsecureHttp, _this.allowInsecureHttp) || other.allowInsecureHttp == _this.allowInsecureHttp)&&(identical(other.isConfigured, _this.isConfigured) || other.isConfigured == _this.isConfigured)&&(identical(other.serverVersion, _this.serverVersion) || other.serverVersion == _this.serverVersion)&&(identical(other.primaryCurrencyCode, _this.primaryCurrencyCode) || other.primaryCurrencyCode == _this.primaryCurrencyCode)&&(identical(other.primaryCurrencySymbol, _this.primaryCurrencySymbol) || other.primaryCurrencySymbol == _this.primaryCurrencySymbol)&&(identical(other.primaryCurrencyDecimals, _this.primaryCurrencyDecimals) || other.primaryCurrencyDecimals == _this.primaryCurrencyDecimals)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt)&&(identical(other.lastBackupAt, _this.lastBackupAt) || other.lastBackupAt == _this.lastBackupAt)&&(identical(other.pendingSyncCount, _this.pendingSyncCount) || other.pendingSyncCount == _this.pendingSyncCount)&&(identical(other.failedSyncCount, _this.failedSyncCount) || other.failedSyncCount == _this.failedSyncCount)&&(identical(other.hideBalances, _this.hideBalances) || other.hideBalances == _this.hideBalances)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.themePreset, _this.themePreset) || other.themePreset == _this.themePreset)&&(identical(other.customPaletteJson, _this.customPaletteJson) || other.customPaletteJson == _this.customPaletteJson)&&(identical(other.appVersion, _this.appVersion) || other.appVersion == _this.appVersion));
}


@override
int get hashCode {
  final _this = this as SettingsEntity;
  return Object.hash(runtimeType,_this.serverUrl,_this.allowInsecureHttp,_this.isConfigured,_this.serverVersion,_this.primaryCurrencyCode,_this.primaryCurrencySymbol,_this.primaryCurrencyDecimals,_this.lastSyncedAt,_this.lastBackupAt,_this.pendingSyncCount,_this.failedSyncCount,_this.hideBalances,_this.themeMode,_this.themePreset,_this.customPaletteJson,_this.appVersion);
}

@override
String toString() {
  final _this = this as SettingsEntity;
  return 'SettingsEntity(serverUrl: ${_this.serverUrl}, allowInsecureHttp: ${_this.allowInsecureHttp}, isConfigured: ${_this.isConfigured}, serverVersion: ${_this.serverVersion}, primaryCurrencyCode: ${_this.primaryCurrencyCode}, primaryCurrencySymbol: ${_this.primaryCurrencySymbol}, primaryCurrencyDecimals: ${_this.primaryCurrencyDecimals}, lastSyncedAt: ${_this.lastSyncedAt}, lastBackupAt: ${_this.lastBackupAt}, pendingSyncCount: ${_this.pendingSyncCount}, failedSyncCount: ${_this.failedSyncCount}, hideBalances: ${_this.hideBalances}, themeMode: ${_this.themeMode}, themePreset: ${_this.themePreset}, customPaletteJson: ${_this.customPaletteJson}, appVersion: ${_this.appVersion})';
}


}

/// @nodoc
abstract mixin class $SettingsEntityCopyWith<$Res>  {
  factory $SettingsEntityCopyWith(SettingsEntity value, $Res Function(SettingsEntity) _then) = _$SettingsEntityCopyWithImpl;
@useResult
$Res call({
 String? serverUrl, bool allowInsecureHttp, bool isConfigured, String? serverVersion, String primaryCurrencyCode, String primaryCurrencySymbol, int primaryCurrencyDecimals, DateTime? lastSyncedAt, DateTime? lastBackupAt, int pendingSyncCount, int failedSyncCount, bool hideBalances, String themeMode, String themePreset, String? customPaletteJson, String appVersion
});




}
/// @nodoc
class _$SettingsEntityCopyWithImpl<$Res>
    implements $SettingsEntityCopyWith<$Res> {
  _$SettingsEntityCopyWithImpl(this._self, this._then);

  final SettingsEntity _self;
  final $Res Function(SettingsEntity) _then;

/// Create a copy of SettingsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverUrl = freezed,Object? allowInsecureHttp = null,Object? isConfigured = null,Object? serverVersion = freezed,Object? primaryCurrencyCode = null,Object? primaryCurrencySymbol = null,Object? primaryCurrencyDecimals = null,Object? lastSyncedAt = freezed,Object? lastBackupAt = freezed,Object? pendingSyncCount = null,Object? failedSyncCount = null,Object? hideBalances = null,Object? themeMode = null,Object? themePreset = null,Object? customPaletteJson = freezed,Object? appVersion = null,}) {
  return _then(SettingsEntity(
serverUrl: freezed == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String?,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,isConfigured: null == isConfigured ? _self.isConfigured : isConfigured // ignore: cast_nullable_to_non_nullable
as bool,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencyCode: null == primaryCurrencyCode ? _self.primaryCurrencyCode : primaryCurrencyCode // ignore: cast_nullable_to_non_nullable
as String,primaryCurrencySymbol: null == primaryCurrencySymbol ? _self.primaryCurrencySymbol : primaryCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String,primaryCurrencyDecimals: null == primaryCurrencyDecimals ? _self.primaryCurrencyDecimals : primaryCurrencyDecimals // ignore: cast_nullable_to_non_nullable
as int,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastBackupAt: freezed == lastBackupAt ? _self.lastBackupAt : lastBackupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pendingSyncCount: null == pendingSyncCount ? _self.pendingSyncCount : pendingSyncCount // ignore: cast_nullable_to_non_nullable
as int,failedSyncCount: null == failedSyncCount ? _self.failedSyncCount : failedSyncCount // ignore: cast_nullable_to_non_nullable
as int,hideBalances: null == hideBalances ? _self.hideBalances : hideBalances // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,themePreset: null == themePreset ? _self.themePreset : themePreset // ignore: cast_nullable_to_non_nullable
as String,customPaletteJson: freezed == customPaletteJson ? _self.customPaletteJson : customPaletteJson // ignore: cast_nullable_to_non_nullable
as String?,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsEntity].
extension SettingsEntityPatterns on SettingsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsEntity value)  $default,){
final _that = this;
switch (_that) {
case _SettingsEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? serverUrl,  bool allowInsecureHttp,  bool isConfigured,  String? serverVersion,  String primaryCurrencyCode,  String primaryCurrencySymbol,  int primaryCurrencyDecimals,  DateTime? lastSyncedAt,  DateTime? lastBackupAt,  int pendingSyncCount,  int failedSyncCount,  bool hideBalances,  String themeMode,  String themePreset,  String? customPaletteJson,  String appVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsEntity() when $default != null:
return $default(_that.serverUrl,_that.allowInsecureHttp,_that.isConfigured,_that.serverVersion,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimals,_that.lastSyncedAt,_that.lastBackupAt,_that.pendingSyncCount,_that.failedSyncCount,_that.hideBalances,_that.themeMode,_that.themePreset,_that.customPaletteJson,_that.appVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? serverUrl,  bool allowInsecureHttp,  bool isConfigured,  String? serverVersion,  String primaryCurrencyCode,  String primaryCurrencySymbol,  int primaryCurrencyDecimals,  DateTime? lastSyncedAt,  DateTime? lastBackupAt,  int pendingSyncCount,  int failedSyncCount,  bool hideBalances,  String themeMode,  String themePreset,  String? customPaletteJson,  String appVersion)  $default,) {final _that = this;
switch (_that) {
case _SettingsEntity():
return $default(_that.serverUrl,_that.allowInsecureHttp,_that.isConfigured,_that.serverVersion,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimals,_that.lastSyncedAt,_that.lastBackupAt,_that.pendingSyncCount,_that.failedSyncCount,_that.hideBalances,_that.themeMode,_that.themePreset,_that.customPaletteJson,_that.appVersion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? serverUrl,  bool allowInsecureHttp,  bool isConfigured,  String? serverVersion,  String primaryCurrencyCode,  String primaryCurrencySymbol,  int primaryCurrencyDecimals,  DateTime? lastSyncedAt,  DateTime? lastBackupAt,  int pendingSyncCount,  int failedSyncCount,  bool hideBalances,  String themeMode,  String themePreset,  String? customPaletteJson,  String appVersion)?  $default,) {final _that = this;
switch (_that) {
case _SettingsEntity() when $default != null:
return $default(_that.serverUrl,_that.allowInsecureHttp,_that.isConfigured,_that.serverVersion,_that.primaryCurrencyCode,_that.primaryCurrencySymbol,_that.primaryCurrencyDecimals,_that.lastSyncedAt,_that.lastBackupAt,_that.pendingSyncCount,_that.failedSyncCount,_that.hideBalances,_that.themeMode,_that.themePreset,_that.customPaletteJson,_that.appVersion);case _:
  return null;

}
}

}

/// @nodoc


class _SettingsEntity implements SettingsEntity {
  const _SettingsEntity({this.serverUrl, this.allowInsecureHttp = false, this.isConfigured = false, this.serverVersion, this.primaryCurrencyCode = AppConstants.fallbackCurrencyCode, this.primaryCurrencySymbol = AppConstants.fallbackCurrencySymbol, this.primaryCurrencyDecimals = AppConstants.defaultDecimalPlaces, this.lastSyncedAt, this.lastBackupAt, this.pendingSyncCount = 0, this.failedSyncCount = 0, this.hideBalances = false, this.themeMode = 'system', this.themePreset = AppColors.defaultPresetId, this.customPaletteJson, this.appVersion = AppConstants.appVersion});
  

@override final  String? serverUrl;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool isConfigured;
@override final  String? serverVersion;
@override@JsonKey() final  String primaryCurrencyCode;
@override@JsonKey() final  String primaryCurrencySymbol;
@override@JsonKey() final  int primaryCurrencyDecimals;
@override final  DateTime? lastSyncedAt;
@override final  DateTime? lastBackupAt;
@override@JsonKey() final  int pendingSyncCount;
@override@JsonKey() final  int failedSyncCount;
@override@JsonKey() final  bool hideBalances;
@override@JsonKey() final  String themeMode;
@override@JsonKey() final  String themePreset;
@override final  String? customPaletteJson;
@override@JsonKey() final  String appVersion;

/// Create a copy of SettingsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsEntityCopyWith<_SettingsEntity> get copyWith => __$SettingsEntityCopyWithImpl<_SettingsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsEntity&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.isConfigured, isConfigured) || other.isConfigured == isConfigured)&&(identical(other.serverVersion, serverVersion) || other.serverVersion == serverVersion)&&(identical(other.primaryCurrencyCode, primaryCurrencyCode) || other.primaryCurrencyCode == primaryCurrencyCode)&&(identical(other.primaryCurrencySymbol, primaryCurrencySymbol) || other.primaryCurrencySymbol == primaryCurrencySymbol)&&(identical(other.primaryCurrencyDecimals, primaryCurrencyDecimals) || other.primaryCurrencyDecimals == primaryCurrencyDecimals)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&(identical(other.lastBackupAt, lastBackupAt) || other.lastBackupAt == lastBackupAt)&&(identical(other.pendingSyncCount, pendingSyncCount) || other.pendingSyncCount == pendingSyncCount)&&(identical(other.failedSyncCount, failedSyncCount) || other.failedSyncCount == failedSyncCount)&&(identical(other.hideBalances, hideBalances) || other.hideBalances == hideBalances)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.themePreset, themePreset) || other.themePreset == themePreset)&&(identical(other.customPaletteJson, customPaletteJson) || other.customPaletteJson == customPaletteJson)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverUrl,allowInsecureHttp,isConfigured,serverVersion,primaryCurrencyCode,primaryCurrencySymbol,primaryCurrencyDecimals,lastSyncedAt,lastBackupAt,pendingSyncCount,failedSyncCount,hideBalances,themeMode,themePreset,customPaletteJson,appVersion);
}

@override
String toString() {
    return 'SettingsEntity(serverUrl: $serverUrl, allowInsecureHttp: $allowInsecureHttp, isConfigured: $isConfigured, serverVersion: $serverVersion, primaryCurrencyCode: $primaryCurrencyCode, primaryCurrencySymbol: $primaryCurrencySymbol, primaryCurrencyDecimals: $primaryCurrencyDecimals, lastSyncedAt: $lastSyncedAt, lastBackupAt: $lastBackupAt, pendingSyncCount: $pendingSyncCount, failedSyncCount: $failedSyncCount, hideBalances: $hideBalances, themeMode: $themeMode, themePreset: $themePreset, customPaletteJson: $customPaletteJson, appVersion: $appVersion)';
}


}

/// @nodoc
abstract mixin class _$SettingsEntityCopyWith<$Res> implements $SettingsEntityCopyWith<$Res> {
  factory _$SettingsEntityCopyWith(_SettingsEntity value, $Res Function(_SettingsEntity) _then) = __$SettingsEntityCopyWithImpl;
@override @useResult
$Res call({
 String? serverUrl, bool allowInsecureHttp, bool isConfigured, String? serverVersion, String primaryCurrencyCode, String primaryCurrencySymbol, int primaryCurrencyDecimals, DateTime? lastSyncedAt, DateTime? lastBackupAt, int pendingSyncCount, int failedSyncCount, bool hideBalances, String themeMode, String themePreset, String? customPaletteJson, String appVersion
});




}
/// @nodoc
class __$SettingsEntityCopyWithImpl<$Res>
    implements _$SettingsEntityCopyWith<$Res> {
  __$SettingsEntityCopyWithImpl(this._self, this._then);

  final _SettingsEntity _self;
  final $Res Function(_SettingsEntity) _then;

/// Create a copy of SettingsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverUrl = freezed,Object? allowInsecureHttp = null,Object? isConfigured = null,Object? serverVersion = freezed,Object? primaryCurrencyCode = null,Object? primaryCurrencySymbol = null,Object? primaryCurrencyDecimals = null,Object? lastSyncedAt = freezed,Object? lastBackupAt = freezed,Object? pendingSyncCount = null,Object? failedSyncCount = null,Object? hideBalances = null,Object? themeMode = null,Object? themePreset = null,Object? customPaletteJson = freezed,Object? appVersion = null,}) {
  return _then(_SettingsEntity(
serverUrl: freezed == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String?,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,isConfigured: null == isConfigured ? _self.isConfigured : isConfigured // ignore: cast_nullable_to_non_nullable
as bool,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,primaryCurrencyCode: null == primaryCurrencyCode ? _self.primaryCurrencyCode : primaryCurrencyCode // ignore: cast_nullable_to_non_nullable
as String,primaryCurrencySymbol: null == primaryCurrencySymbol ? _self.primaryCurrencySymbol : primaryCurrencySymbol // ignore: cast_nullable_to_non_nullable
as String,primaryCurrencyDecimals: null == primaryCurrencyDecimals ? _self.primaryCurrencyDecimals : primaryCurrencyDecimals // ignore: cast_nullable_to_non_nullable
as int,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastBackupAt: freezed == lastBackupAt ? _self.lastBackupAt : lastBackupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pendingSyncCount: null == pendingSyncCount ? _self.pendingSyncCount : pendingSyncCount // ignore: cast_nullable_to_non_nullable
as int,failedSyncCount: null == failedSyncCount ? _self.failedSyncCount : failedSyncCount // ignore: cast_nullable_to_non_nullable
as int,hideBalances: null == hideBalances ? _self.hideBalances : hideBalances // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,themePreset: null == themePreset ? _self.themePreset : themePreset // ignore: cast_nullable_to_non_nullable
as String,customPaletteJson: freezed == customPaletteJson ? _self.customPaletteJson : customPaletteJson // ignore: cast_nullable_to_non_nullable
as String?,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
