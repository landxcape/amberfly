// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_run_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncRunResultEntity {

 int get pushed; int get pulled; int get failed; bool get wasOffline; ServerReachability? get reachability; int? get statusCode; String? get errorMessage;
/// Create a copy of SyncRunResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncRunResultEntityCopyWith<SyncRunResultEntity> get copyWith => _$SyncRunResultEntityCopyWithImpl<SyncRunResultEntity>(this as SyncRunResultEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncRunResultEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncRunResultEntity&&(identical(other.pushed, _this.pushed) || other.pushed == _this.pushed)&&(identical(other.pulled, _this.pulled) || other.pulled == _this.pulled)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.wasOffline, _this.wasOffline) || other.wasOffline == _this.wasOffline)&&(identical(other.reachability, _this.reachability) || other.reachability == _this.reachability)&&(identical(other.statusCode, _this.statusCode) || other.statusCode == _this.statusCode)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as SyncRunResultEntity;
  return Object.hash(runtimeType,_this.pushed,_this.pulled,_this.failed,_this.wasOffline,_this.reachability,_this.statusCode,_this.errorMessage);
}

@override
String toString() {
  final _this = this as SyncRunResultEntity;
  return 'SyncRunResultEntity(pushed: ${_this.pushed}, pulled: ${_this.pulled}, failed: ${_this.failed}, wasOffline: ${_this.wasOffline}, reachability: ${_this.reachability}, statusCode: ${_this.statusCode}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $SyncRunResultEntityCopyWith<$Res>  {
  factory $SyncRunResultEntityCopyWith(SyncRunResultEntity value, $Res Function(SyncRunResultEntity) _then) = _$SyncRunResultEntityCopyWithImpl;
@useResult
$Res call({
 int pushed, int pulled, int failed, bool wasOffline, ServerReachability? reachability, int? statusCode, String? errorMessage
});




}
/// @nodoc
class _$SyncRunResultEntityCopyWithImpl<$Res>
    implements $SyncRunResultEntityCopyWith<$Res> {
  _$SyncRunResultEntityCopyWithImpl(this._self, this._then);

  final SyncRunResultEntity _self;
  final $Res Function(SyncRunResultEntity) _then;

/// Create a copy of SyncRunResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pushed = null,Object? pulled = null,Object? failed = null,Object? wasOffline = null,Object? reachability = freezed,Object? statusCode = freezed,Object? errorMessage = freezed,}) {
  return _then(SyncRunResultEntity(
pushed: null == pushed ? _self.pushed : pushed // ignore: cast_nullable_to_non_nullable
as int,pulled: null == pulled ? _self.pulled : pulled // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,wasOffline: null == wasOffline ? _self.wasOffline : wasOffline // ignore: cast_nullable_to_non_nullable
as bool,reachability: freezed == reachability ? _self.reachability : reachability // ignore: cast_nullable_to_non_nullable
as ServerReachability?,statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncRunResultEntity].
extension SyncRunResultEntityPatterns on SyncRunResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncRunResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncRunResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncRunResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _SyncRunResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncRunResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SyncRunResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pushed,  int pulled,  int failed,  bool wasOffline,  ServerReachability? reachability,  int? statusCode,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncRunResultEntity() when $default != null:
return $default(_that.pushed,_that.pulled,_that.failed,_that.wasOffline,_that.reachability,_that.statusCode,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pushed,  int pulled,  int failed,  bool wasOffline,  ServerReachability? reachability,  int? statusCode,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _SyncRunResultEntity():
return $default(_that.pushed,_that.pulled,_that.failed,_that.wasOffline,_that.reachability,_that.statusCode,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pushed,  int pulled,  int failed,  bool wasOffline,  ServerReachability? reachability,  int? statusCode,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _SyncRunResultEntity() when $default != null:
return $default(_that.pushed,_that.pulled,_that.failed,_that.wasOffline,_that.reachability,_that.statusCode,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SyncRunResultEntity implements SyncRunResultEntity {
  const _SyncRunResultEntity({required this.pushed, required this.pulled, required this.failed, required this.wasOffline, this.reachability, this.statusCode, this.errorMessage});
  

@override final  int pushed;
@override final  int pulled;
@override final  int failed;
@override final  bool wasOffline;
@override final  ServerReachability? reachability;
@override final  int? statusCode;
@override final  String? errorMessage;

/// Create a copy of SyncRunResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncRunResultEntityCopyWith<_SyncRunResultEntity> get copyWith => __$SyncRunResultEntityCopyWithImpl<_SyncRunResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncRunResultEntity&&(identical(other.pushed, pushed) || other.pushed == pushed)&&(identical(other.pulled, pulled) || other.pulled == pulled)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.wasOffline, wasOffline) || other.wasOffline == wasOffline)&&(identical(other.reachability, reachability) || other.reachability == reachability)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pushed,pulled,failed,wasOffline,reachability,statusCode,errorMessage);
}

@override
String toString() {
    return 'SyncRunResultEntity(pushed: $pushed, pulled: $pulled, failed: $failed, wasOffline: $wasOffline, reachability: $reachability, statusCode: $statusCode, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$SyncRunResultEntityCopyWith<$Res> implements $SyncRunResultEntityCopyWith<$Res> {
  factory _$SyncRunResultEntityCopyWith(_SyncRunResultEntity value, $Res Function(_SyncRunResultEntity) _then) = __$SyncRunResultEntityCopyWithImpl;
@override @useResult
$Res call({
 int pushed, int pulled, int failed, bool wasOffline, ServerReachability? reachability, int? statusCode, String? errorMessage
});




}
/// @nodoc
class __$SyncRunResultEntityCopyWithImpl<$Res>
    implements _$SyncRunResultEntityCopyWith<$Res> {
  __$SyncRunResultEntityCopyWithImpl(this._self, this._then);

  final _SyncRunResultEntity _self;
  final $Res Function(_SyncRunResultEntity) _then;

/// Create a copy of SyncRunResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pushed = null,Object? pulled = null,Object? failed = null,Object? wasOffline = null,Object? reachability = freezed,Object? statusCode = freezed,Object? errorMessage = freezed,}) {
  return _then(_SyncRunResultEntity(
pushed: null == pushed ? _self.pushed : pushed // ignore: cast_nullable_to_non_nullable
as int,pulled: null == pulled ? _self.pulled : pulled // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,wasOffline: null == wasOffline ? _self.wasOffline : wasOffline // ignore: cast_nullable_to_non_nullable
as bool,reachability: freezed == reachability ? _self.reachability : reachability // ignore: cast_nullable_to_non_nullable
as ServerReachability?,statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
