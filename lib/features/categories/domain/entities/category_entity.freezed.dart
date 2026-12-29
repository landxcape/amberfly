// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryEntity {

 String get id; String get name; String? get color; String? get notes; String? get iconKey; String? get updatedAt; bool get isPendingSync; bool get usedForExpense; bool get usedForIncome; bool get usedForTransfer;
/// Create a copy of CategoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<CategoryEntity> get copyWith => _$CategoryEntityCopyWithImpl<CategoryEntity>(this as CategoryEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.isPendingSync, _this.isPendingSync) || other.isPendingSync == _this.isPendingSync)&&(identical(other.usedForExpense, _this.usedForExpense) || other.usedForExpense == _this.usedForExpense)&&(identical(other.usedForIncome, _this.usedForIncome) || other.usedForIncome == _this.usedForIncome)&&(identical(other.usedForTransfer, _this.usedForTransfer) || other.usedForTransfer == _this.usedForTransfer));
}


@override
int get hashCode {
  final _this = this as CategoryEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.color,_this.notes,_this.iconKey,_this.updatedAt,_this.isPendingSync,_this.usedForExpense,_this.usedForIncome,_this.usedForTransfer);
}

@override
String toString() {
  final _this = this as CategoryEntity;
  return 'CategoryEntity(id: ${_this.id}, name: ${_this.name}, color: ${_this.color}, notes: ${_this.notes}, iconKey: ${_this.iconKey}, updatedAt: ${_this.updatedAt}, isPendingSync: ${_this.isPendingSync}, usedForExpense: ${_this.usedForExpense}, usedForIncome: ${_this.usedForIncome}, usedForTransfer: ${_this.usedForTransfer})';
}


}

/// @nodoc
abstract mixin class $CategoryEntityCopyWith<$Res>  {
  factory $CategoryEntityCopyWith(CategoryEntity value, $Res Function(CategoryEntity) _then) = _$CategoryEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? color, String? notes, String? iconKey, String? updatedAt, bool isPendingSync, bool usedForExpense, bool usedForIncome, bool usedForTransfer
});




}
/// @nodoc
class _$CategoryEntityCopyWithImpl<$Res>
    implements $CategoryEntityCopyWith<$Res> {
  _$CategoryEntityCopyWithImpl(this._self, this._then);

  final CategoryEntity _self;
  final $Res Function(CategoryEntity) _then;

/// Create a copy of CategoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = freezed,Object? notes = freezed,Object? iconKey = freezed,Object? updatedAt = freezed,Object? isPendingSync = null,Object? usedForExpense = null,Object? usedForIncome = null,Object? usedForTransfer = null,}) {
  return _then(CategoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,isPendingSync: null == isPendingSync ? _self.isPendingSync : isPendingSync // ignore: cast_nullable_to_non_nullable
as bool,usedForExpense: null == usedForExpense ? _self.usedForExpense : usedForExpense // ignore: cast_nullable_to_non_nullable
as bool,usedForIncome: null == usedForIncome ? _self.usedForIncome : usedForIncome // ignore: cast_nullable_to_non_nullable
as bool,usedForTransfer: null == usedForTransfer ? _self.usedForTransfer : usedForTransfer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryEntity].
extension CategoryEntityPatterns on CategoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _CategoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? color,  String? notes,  String? iconKey,  String? updatedAt,  bool isPendingSync,  bool usedForExpense,  bool usedForIncome,  bool usedForTransfer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryEntity() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.notes,_that.iconKey,_that.updatedAt,_that.isPendingSync,_that.usedForExpense,_that.usedForIncome,_that.usedForTransfer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? color,  String? notes,  String? iconKey,  String? updatedAt,  bool isPendingSync,  bool usedForExpense,  bool usedForIncome,  bool usedForTransfer)  $default,) {final _that = this;
switch (_that) {
case _CategoryEntity():
return $default(_that.id,_that.name,_that.color,_that.notes,_that.iconKey,_that.updatedAt,_that.isPendingSync,_that.usedForExpense,_that.usedForIncome,_that.usedForTransfer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? color,  String? notes,  String? iconKey,  String? updatedAt,  bool isPendingSync,  bool usedForExpense,  bool usedForIncome,  bool usedForTransfer)?  $default,) {final _that = this;
switch (_that) {
case _CategoryEntity() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.notes,_that.iconKey,_that.updatedAt,_that.isPendingSync,_that.usedForExpense,_that.usedForIncome,_that.usedForTransfer);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryEntity implements CategoryEntity {
  const _CategoryEntity({required this.id, required this.name, this.color, this.notes, this.iconKey, this.updatedAt, this.isPendingSync = false, this.usedForExpense = false, this.usedForIncome = false, this.usedForTransfer = false});
  

@override final  String id;
@override final  String name;
@override final  String? color;
@override final  String? notes;
@override final  String? iconKey;
@override final  String? updatedAt;
@override@JsonKey() final  bool isPendingSync;
@override@JsonKey() final  bool usedForExpense;
@override@JsonKey() final  bool usedForIncome;
@override@JsonKey() final  bool usedForTransfer;

/// Create a copy of CategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryEntityCopyWith<_CategoryEntity> get copyWith => __$CategoryEntityCopyWithImpl<_CategoryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isPendingSync, isPendingSync) || other.isPendingSync == isPendingSync)&&(identical(other.usedForExpense, usedForExpense) || other.usedForExpense == usedForExpense)&&(identical(other.usedForIncome, usedForIncome) || other.usedForIncome == usedForIncome)&&(identical(other.usedForTransfer, usedForTransfer) || other.usedForTransfer == usedForTransfer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color,notes,iconKey,updatedAt,isPendingSync,usedForExpense,usedForIncome,usedForTransfer);
}

@override
String toString() {
    return 'CategoryEntity(id: $id, name: $name, color: $color, notes: $notes, iconKey: $iconKey, updatedAt: $updatedAt, isPendingSync: $isPendingSync, usedForExpense: $usedForExpense, usedForIncome: $usedForIncome, usedForTransfer: $usedForTransfer)';
}


}

/// @nodoc
abstract mixin class _$CategoryEntityCopyWith<$Res> implements $CategoryEntityCopyWith<$Res> {
  factory _$CategoryEntityCopyWith(_CategoryEntity value, $Res Function(_CategoryEntity) _then) = __$CategoryEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? color, String? notes, String? iconKey, String? updatedAt, bool isPendingSync, bool usedForExpense, bool usedForIncome, bool usedForTransfer
});




}
/// @nodoc
class __$CategoryEntityCopyWithImpl<$Res>
    implements _$CategoryEntityCopyWith<$Res> {
  __$CategoryEntityCopyWithImpl(this._self, this._then);

  final _CategoryEntity _self;
  final $Res Function(_CategoryEntity) _then;

/// Create a copy of CategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = freezed,Object? notes = freezed,Object? iconKey = freezed,Object? updatedAt = freezed,Object? isPendingSync = null,Object? usedForExpense = null,Object? usedForIncome = null,Object? usedForTransfer = null,}) {
  return _then(_CategoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,isPendingSync: null == isPendingSync ? _self.isPendingSync : isPendingSync // ignore: cast_nullable_to_non_nullable
as bool,usedForExpense: null == usedForExpense ? _self.usedForExpense : usedForExpense // ignore: cast_nullable_to_non_nullable
as bool,usedForIncome: null == usedForIncome ? _self.usedForIncome : usedForIncome // ignore: cast_nullable_to_non_nullable
as bool,usedForTransfer: null == usedForTransfer ? _self.usedForTransfer : usedForTransfer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
