// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'categories_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoriesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesEvent()';
}


}

/// @nodoc
class $CategoriesEventCopyWith<$Res>  {
$CategoriesEventCopyWith(CategoriesEvent _, $Res Function(CategoriesEvent) __);
}


/// Adds pattern-matching-related methods to [CategoriesEvent].
extension CategoriesEventPatterns on CategoriesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoriesStarted value)?  started,TResult Function( CategoriesRefreshed value)?  refreshed,TResult Function( CategoriesCreated value)?  created,TResult Function( CategoriesUpdated value)?  updated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoriesStarted() when started != null:
return started(_that);case CategoriesRefreshed() when refreshed != null:
return refreshed(_that);case CategoriesCreated() when created != null:
return created(_that);case CategoriesUpdated() when updated != null:
return updated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoriesStarted value)  started,required TResult Function( CategoriesRefreshed value)  refreshed,required TResult Function( CategoriesCreated value)  created,required TResult Function( CategoriesUpdated value)  updated,}){
final _that = this;
switch (_that) {
case CategoriesStarted():
return started(_that);case CategoriesRefreshed():
return refreshed(_that);case CategoriesCreated():
return created(_that);case CategoriesUpdated():
return updated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoriesStarted value)?  started,TResult? Function( CategoriesRefreshed value)?  refreshed,TResult? Function( CategoriesCreated value)?  created,TResult? Function( CategoriesUpdated value)?  updated,}){
final _that = this;
switch (_that) {
case CategoriesStarted() when started != null:
return started(_that);case CategoriesRefreshed() when refreshed != null:
return refreshed(_that);case CategoriesCreated() when created != null:
return created(_that);case CategoriesUpdated() when updated != null:
return updated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String name,  String? color,  String? notes,  String? iconKey)?  created,TResult Function( String id,  String name,  String? color,  String? notes,  String? iconKey,  bool syncRemote)?  updated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoriesStarted() when started != null:
return started();case CategoriesRefreshed() when refreshed != null:
return refreshed();case CategoriesCreated() when created != null:
return created(_that.name,_that.color,_that.notes,_that.iconKey);case CategoriesUpdated() when updated != null:
return updated(_that.id,_that.name,_that.color,_that.notes,_that.iconKey,_that.syncRemote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String name,  String? color,  String? notes,  String? iconKey)  created,required TResult Function( String id,  String name,  String? color,  String? notes,  String? iconKey,  bool syncRemote)  updated,}) {final _that = this;
switch (_that) {
case CategoriesStarted():
return started();case CategoriesRefreshed():
return refreshed();case CategoriesCreated():
return created(_that.name,_that.color,_that.notes,_that.iconKey);case CategoriesUpdated():
return updated(_that.id,_that.name,_that.color,_that.notes,_that.iconKey,_that.syncRemote);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String name,  String? color,  String? notes,  String? iconKey)?  created,TResult? Function( String id,  String name,  String? color,  String? notes,  String? iconKey,  bool syncRemote)?  updated,}) {final _that = this;
switch (_that) {
case CategoriesStarted() when started != null:
return started();case CategoriesRefreshed() when refreshed != null:
return refreshed();case CategoriesCreated() when created != null:
return created(_that.name,_that.color,_that.notes,_that.iconKey);case CategoriesUpdated() when updated != null:
return updated(_that.id,_that.name,_that.color,_that.notes,_that.iconKey,_that.syncRemote);case _:
  return null;

}
}

}

/// @nodoc


class CategoriesStarted implements CategoriesEvent {
  const CategoriesStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesEvent.started()';
}


}




/// @nodoc


class CategoriesRefreshed implements CategoriesEvent {
  const CategoriesRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesEvent.refreshed()';
}


}




/// @nodoc


class CategoriesCreated implements CategoriesEvent {
  const CategoriesCreated({required this.name, this.color, this.notes, this.iconKey});
  

 final  String name;
 final  String? color;
 final  String? notes;
 final  String? iconKey;

/// Create a copy of CategoriesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesCreatedCopyWith<CategoriesCreated> get copyWith => _$CategoriesCreatedCopyWithImpl<CategoriesCreated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesCreated&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,color,notes,iconKey);
}

@override
String toString() {
    return 'CategoriesEvent.created(name: $name, color: $color, notes: $notes, iconKey: $iconKey)';
}


}

/// @nodoc
abstract mixin class $CategoriesCreatedCopyWith<$Res> implements $CategoriesEventCopyWith<$Res> {
  factory $CategoriesCreatedCopyWith(CategoriesCreated value, $Res Function(CategoriesCreated) _then) = _$CategoriesCreatedCopyWithImpl;
@useResult
$Res call({
 String name, String? color, String? notes, String? iconKey
});




}
/// @nodoc
class _$CategoriesCreatedCopyWithImpl<$Res>
    implements $CategoriesCreatedCopyWith<$Res> {
  _$CategoriesCreatedCopyWithImpl(this._self, this._then);

  final CategoriesCreated _self;
  final $Res Function(CategoriesCreated) _then;

/// Create a copy of CategoriesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? color = freezed,Object? notes = freezed,Object? iconKey = freezed,}) {
  return _then(CategoriesCreated(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class CategoriesUpdated implements CategoriesEvent {
  const CategoriesUpdated({required this.id, required this.name, this.color, this.notes, this.iconKey, this.syncRemote = true});
  

 final  String id;
 final  String name;
 final  String? color;
 final  String? notes;
 final  String? iconKey;
@JsonKey() final  bool syncRemote;

/// Create a copy of CategoriesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesUpdatedCopyWith<CategoriesUpdated> get copyWith => _$CategoriesUpdatedCopyWithImpl<CategoriesUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesUpdated&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.syncRemote, syncRemote) || other.syncRemote == syncRemote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color,notes,iconKey,syncRemote);
}

@override
String toString() {
    return 'CategoriesEvent.updated(id: $id, name: $name, color: $color, notes: $notes, iconKey: $iconKey, syncRemote: $syncRemote)';
}


}

/// @nodoc
abstract mixin class $CategoriesUpdatedCopyWith<$Res> implements $CategoriesEventCopyWith<$Res> {
  factory $CategoriesUpdatedCopyWith(CategoriesUpdated value, $Res Function(CategoriesUpdated) _then) = _$CategoriesUpdatedCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? color, String? notes, String? iconKey, bool syncRemote
});




}
/// @nodoc
class _$CategoriesUpdatedCopyWithImpl<$Res>
    implements $CategoriesUpdatedCopyWith<$Res> {
  _$CategoriesUpdatedCopyWithImpl(this._self, this._then);

  final CategoriesUpdated _self;
  final $Res Function(CategoriesUpdated) _then;

/// Create a copy of CategoriesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = freezed,Object? notes = freezed,Object? iconKey = freezed,Object? syncRemote = null,}) {
  return _then(CategoriesUpdated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,syncRemote: null == syncRemote ? _self.syncRemote : syncRemote // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
