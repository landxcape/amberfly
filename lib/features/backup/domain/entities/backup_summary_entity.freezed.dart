// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_summary_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupSummaryEntity {

 int get transactionCount; int get accountCount; int get categoryCount; int get pendingSyncCount; String? get lastExportedPath;
/// Create a copy of BackupSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryEntityCopyWith<BackupSummaryEntity> get copyWith => _$BackupSummaryEntityCopyWithImpl<BackupSummaryEntity>(this as BackupSummaryEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupSummaryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryEntity&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount)&&(identical(other.accountCount, _this.accountCount) || other.accountCount == _this.accountCount)&&(identical(other.categoryCount, _this.categoryCount) || other.categoryCount == _this.categoryCount)&&(identical(other.pendingSyncCount, _this.pendingSyncCount) || other.pendingSyncCount == _this.pendingSyncCount)&&(identical(other.lastExportedPath, _this.lastExportedPath) || other.lastExportedPath == _this.lastExportedPath));
}


@override
int get hashCode {
  final _this = this as BackupSummaryEntity;
  return Object.hash(runtimeType,_this.transactionCount,_this.accountCount,_this.categoryCount,_this.pendingSyncCount,_this.lastExportedPath);
}

@override
String toString() {
  final _this = this as BackupSummaryEntity;
  return 'BackupSummaryEntity(transactionCount: ${_this.transactionCount}, accountCount: ${_this.accountCount}, categoryCount: ${_this.categoryCount}, pendingSyncCount: ${_this.pendingSyncCount}, lastExportedPath: ${_this.lastExportedPath})';
}


}

/// @nodoc
abstract mixin class $BackupSummaryEntityCopyWith<$Res>  {
  factory $BackupSummaryEntityCopyWith(BackupSummaryEntity value, $Res Function(BackupSummaryEntity) _then) = _$BackupSummaryEntityCopyWithImpl;
@useResult
$Res call({
 int transactionCount, int accountCount, int categoryCount, int pendingSyncCount, String? lastExportedPath
});




}
/// @nodoc
class _$BackupSummaryEntityCopyWithImpl<$Res>
    implements $BackupSummaryEntityCopyWith<$Res> {
  _$BackupSummaryEntityCopyWithImpl(this._self, this._then);

  final BackupSummaryEntity _self;
  final $Res Function(BackupSummaryEntity) _then;

/// Create a copy of BackupSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionCount = null,Object? accountCount = null,Object? categoryCount = null,Object? pendingSyncCount = null,Object? lastExportedPath = freezed,}) {
  return _then(BackupSummaryEntity(
transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,accountCount: null == accountCount ? _self.accountCount : accountCount // ignore: cast_nullable_to_non_nullable
as int,categoryCount: null == categoryCount ? _self.categoryCount : categoryCount // ignore: cast_nullable_to_non_nullable
as int,pendingSyncCount: null == pendingSyncCount ? _self.pendingSyncCount : pendingSyncCount // ignore: cast_nullable_to_non_nullable
as int,lastExportedPath: freezed == lastExportedPath ? _self.lastExportedPath : lastExportedPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupSummaryEntity].
extension BackupSummaryEntityPatterns on BackupSummaryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSummaryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSummaryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSummaryEntity value)  $default,){
final _that = this;
switch (_that) {
case _BackupSummaryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSummaryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSummaryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int transactionCount,  int accountCount,  int categoryCount,  int pendingSyncCount,  String? lastExportedPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSummaryEntity() when $default != null:
return $default(_that.transactionCount,_that.accountCount,_that.categoryCount,_that.pendingSyncCount,_that.lastExportedPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int transactionCount,  int accountCount,  int categoryCount,  int pendingSyncCount,  String? lastExportedPath)  $default,) {final _that = this;
switch (_that) {
case _BackupSummaryEntity():
return $default(_that.transactionCount,_that.accountCount,_that.categoryCount,_that.pendingSyncCount,_that.lastExportedPath);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int transactionCount,  int accountCount,  int categoryCount,  int pendingSyncCount,  String? lastExportedPath)?  $default,) {final _that = this;
switch (_that) {
case _BackupSummaryEntity() when $default != null:
return $default(_that.transactionCount,_that.accountCount,_that.categoryCount,_that.pendingSyncCount,_that.lastExportedPath);case _:
  return null;

}
}

}

/// @nodoc


class _BackupSummaryEntity implements BackupSummaryEntity {
  const _BackupSummaryEntity({required this.transactionCount, required this.accountCount, required this.categoryCount, required this.pendingSyncCount, this.lastExportedPath});
  

@override final  int transactionCount;
@override final  int accountCount;
@override final  int categoryCount;
@override final  int pendingSyncCount;
@override final  String? lastExportedPath;

/// Create a copy of BackupSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupSummaryEntityCopyWith<_BackupSummaryEntity> get copyWith => __$BackupSummaryEntityCopyWithImpl<_BackupSummaryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSummaryEntity&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.accountCount, accountCount) || other.accountCount == accountCount)&&(identical(other.categoryCount, categoryCount) || other.categoryCount == categoryCount)&&(identical(other.pendingSyncCount, pendingSyncCount) || other.pendingSyncCount == pendingSyncCount)&&(identical(other.lastExportedPath, lastExportedPath) || other.lastExportedPath == lastExportedPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transactionCount,accountCount,categoryCount,pendingSyncCount,lastExportedPath);
}

@override
String toString() {
    return 'BackupSummaryEntity(transactionCount: $transactionCount, accountCount: $accountCount, categoryCount: $categoryCount, pendingSyncCount: $pendingSyncCount, lastExportedPath: $lastExportedPath)';
}


}

/// @nodoc
abstract mixin class _$BackupSummaryEntityCopyWith<$Res> implements $BackupSummaryEntityCopyWith<$Res> {
  factory _$BackupSummaryEntityCopyWith(_BackupSummaryEntity value, $Res Function(_BackupSummaryEntity) _then) = __$BackupSummaryEntityCopyWithImpl;
@override @useResult
$Res call({
 int transactionCount, int accountCount, int categoryCount, int pendingSyncCount, String? lastExportedPath
});




}
/// @nodoc
class __$BackupSummaryEntityCopyWithImpl<$Res>
    implements _$BackupSummaryEntityCopyWith<$Res> {
  __$BackupSummaryEntityCopyWithImpl(this._self, this._then);

  final _BackupSummaryEntity _self;
  final $Res Function(_BackupSummaryEntity) _then;

/// Create a copy of BackupSummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionCount = null,Object? accountCount = null,Object? categoryCount = null,Object? pendingSyncCount = null,Object? lastExportedPath = freezed,}) {
  return _then(_BackupSummaryEntity(
transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,accountCount: null == accountCount ? _self.accountCount : accountCount // ignore: cast_nullable_to_non_nullable
as int,categoryCount: null == categoryCount ? _self.categoryCount : categoryCount // ignore: cast_nullable_to_non_nullable
as int,pendingSyncCount: null == pendingSyncCount ? _self.pendingSyncCount : pendingSyncCount // ignore: cast_nullable_to_non_nullable
as int,lastExportedPath: freezed == lastExportedPath ? _self.lastExportedPath : lastExportedPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
