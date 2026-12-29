// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectionEntity {

 String? get serverUrl; bool get allowInsecureHttp; bool get isConnected; bool get hasToken; String? get serverVersion; String? get apiVersion; DateTime? get lastProbedAt;
/// Create a copy of ConnectionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionEntityCopyWith<ConnectionEntity> get copyWith => _$ConnectionEntityCopyWithImpl<ConnectionEntity>(this as ConnectionEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConnectionEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionEntity&&(identical(other.serverUrl, _this.serverUrl) || other.serverUrl == _this.serverUrl)&&(identical(other.allowInsecureHttp, _this.allowInsecureHttp) || other.allowInsecureHttp == _this.allowInsecureHttp)&&(identical(other.isConnected, _this.isConnected) || other.isConnected == _this.isConnected)&&(identical(other.hasToken, _this.hasToken) || other.hasToken == _this.hasToken)&&(identical(other.serverVersion, _this.serverVersion) || other.serverVersion == _this.serverVersion)&&(identical(other.apiVersion, _this.apiVersion) || other.apiVersion == _this.apiVersion)&&(identical(other.lastProbedAt, _this.lastProbedAt) || other.lastProbedAt == _this.lastProbedAt));
}


@override
int get hashCode {
  final _this = this as ConnectionEntity;
  return Object.hash(runtimeType,_this.serverUrl,_this.allowInsecureHttp,_this.isConnected,_this.hasToken,_this.serverVersion,_this.apiVersion,_this.lastProbedAt);
}

@override
String toString() {
  final _this = this as ConnectionEntity;
  return 'ConnectionEntity(serverUrl: ${_this.serverUrl}, allowInsecureHttp: ${_this.allowInsecureHttp}, isConnected: ${_this.isConnected}, hasToken: ${_this.hasToken}, serverVersion: ${_this.serverVersion}, apiVersion: ${_this.apiVersion}, lastProbedAt: ${_this.lastProbedAt})';
}


}

/// @nodoc
abstract mixin class $ConnectionEntityCopyWith<$Res>  {
  factory $ConnectionEntityCopyWith(ConnectionEntity value, $Res Function(ConnectionEntity) _then) = _$ConnectionEntityCopyWithImpl;
@useResult
$Res call({
 String? serverUrl, bool allowInsecureHttp, bool isConnected, bool hasToken, String? serverVersion, String? apiVersion, DateTime? lastProbedAt
});




}
/// @nodoc
class _$ConnectionEntityCopyWithImpl<$Res>
    implements $ConnectionEntityCopyWith<$Res> {
  _$ConnectionEntityCopyWithImpl(this._self, this._then);

  final ConnectionEntity _self;
  final $Res Function(ConnectionEntity) _then;

/// Create a copy of ConnectionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverUrl = freezed,Object? allowInsecureHttp = null,Object? isConnected = null,Object? hasToken = null,Object? serverVersion = freezed,Object? apiVersion = freezed,Object? lastProbedAt = freezed,}) {
  return _then(ConnectionEntity(
serverUrl: freezed == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String?,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,hasToken: null == hasToken ? _self.hasToken : hasToken // ignore: cast_nullable_to_non_nullable
as bool,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,apiVersion: freezed == apiVersion ? _self.apiVersion : apiVersion // ignore: cast_nullable_to_non_nullable
as String?,lastProbedAt: freezed == lastProbedAt ? _self.lastProbedAt : lastProbedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectionEntity].
extension ConnectionEntityPatterns on ConnectionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectionEntity value)  $default,){
final _that = this;
switch (_that) {
case _ConnectionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? serverUrl,  bool allowInsecureHttp,  bool isConnected,  bool hasToken,  String? serverVersion,  String? apiVersion,  DateTime? lastProbedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectionEntity() when $default != null:
return $default(_that.serverUrl,_that.allowInsecureHttp,_that.isConnected,_that.hasToken,_that.serverVersion,_that.apiVersion,_that.lastProbedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? serverUrl,  bool allowInsecureHttp,  bool isConnected,  bool hasToken,  String? serverVersion,  String? apiVersion,  DateTime? lastProbedAt)  $default,) {final _that = this;
switch (_that) {
case _ConnectionEntity():
return $default(_that.serverUrl,_that.allowInsecureHttp,_that.isConnected,_that.hasToken,_that.serverVersion,_that.apiVersion,_that.lastProbedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? serverUrl,  bool allowInsecureHttp,  bool isConnected,  bool hasToken,  String? serverVersion,  String? apiVersion,  DateTime? lastProbedAt)?  $default,) {final _that = this;
switch (_that) {
case _ConnectionEntity() when $default != null:
return $default(_that.serverUrl,_that.allowInsecureHttp,_that.isConnected,_that.hasToken,_that.serverVersion,_that.apiVersion,_that.lastProbedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ConnectionEntity implements ConnectionEntity {
  const _ConnectionEntity({this.serverUrl, this.allowInsecureHttp = false, this.isConnected = false, this.hasToken = false, this.serverVersion, this.apiVersion, this.lastProbedAt});
  

@override final  String? serverUrl;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool isConnected;
@override@JsonKey() final  bool hasToken;
@override final  String? serverVersion;
@override final  String? apiVersion;
@override final  DateTime? lastProbedAt;

/// Create a copy of ConnectionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectionEntityCopyWith<_ConnectionEntity> get copyWith => __$ConnectionEntityCopyWithImpl<_ConnectionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectionEntity&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&(identical(other.hasToken, hasToken) || other.hasToken == hasToken)&&(identical(other.serverVersion, serverVersion) || other.serverVersion == serverVersion)&&(identical(other.apiVersion, apiVersion) || other.apiVersion == apiVersion)&&(identical(other.lastProbedAt, lastProbedAt) || other.lastProbedAt == lastProbedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverUrl,allowInsecureHttp,isConnected,hasToken,serverVersion,apiVersion,lastProbedAt);
}

@override
String toString() {
    return 'ConnectionEntity(serverUrl: $serverUrl, allowInsecureHttp: $allowInsecureHttp, isConnected: $isConnected, hasToken: $hasToken, serverVersion: $serverVersion, apiVersion: $apiVersion, lastProbedAt: $lastProbedAt)';
}


}

/// @nodoc
abstract mixin class _$ConnectionEntityCopyWith<$Res> implements $ConnectionEntityCopyWith<$Res> {
  factory _$ConnectionEntityCopyWith(_ConnectionEntity value, $Res Function(_ConnectionEntity) _then) = __$ConnectionEntityCopyWithImpl;
@override @useResult
$Res call({
 String? serverUrl, bool allowInsecureHttp, bool isConnected, bool hasToken, String? serverVersion, String? apiVersion, DateTime? lastProbedAt
});




}
/// @nodoc
class __$ConnectionEntityCopyWithImpl<$Res>
    implements _$ConnectionEntityCopyWith<$Res> {
  __$ConnectionEntityCopyWithImpl(this._self, this._then);

  final _ConnectionEntity _self;
  final $Res Function(_ConnectionEntity) _then;

/// Create a copy of ConnectionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverUrl = freezed,Object? allowInsecureHttp = null,Object? isConnected = null,Object? hasToken = null,Object? serverVersion = freezed,Object? apiVersion = freezed,Object? lastProbedAt = freezed,}) {
  return _then(_ConnectionEntity(
serverUrl: freezed == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String?,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,hasToken: null == hasToken ? _self.hasToken : hasToken // ignore: cast_nullable_to_non_nullable
as bool,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,apiVersion: freezed == apiVersion ? _self.apiVersion : apiVersion // ignore: cast_nullable_to_non_nullable
as String?,lastProbedAt: freezed == lastProbedAt ? _self.lastProbedAt : lastProbedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
