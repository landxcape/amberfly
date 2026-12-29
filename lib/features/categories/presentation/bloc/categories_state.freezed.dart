// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'categories_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoriesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesState()';
}


}

/// @nodoc
class $CategoriesStateCopyWith<$Res>  {
$CategoriesStateCopyWith(CategoriesState _, $Res Function(CategoriesState) __);
}


/// Adds pattern-matching-related methods to [CategoriesState].
extension CategoriesStatePatterns on CategoriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoriesInitial value)?  initial,TResult Function( CategoriesLoading value)?  loading,TResult Function( CategoriesLoaded value)?  loaded,TResult Function( CategoriesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoriesInitial() when initial != null:
return initial(_that);case CategoriesLoading() when loading != null:
return loading(_that);case CategoriesLoaded() when loaded != null:
return loaded(_that);case CategoriesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoriesInitial value)  initial,required TResult Function( CategoriesLoading value)  loading,required TResult Function( CategoriesLoaded value)  loaded,required TResult Function( CategoriesError value)  error,}){
final _that = this;
switch (_that) {
case CategoriesInitial():
return initial(_that);case CategoriesLoading():
return loading(_that);case CategoriesLoaded():
return loaded(_that);case CategoriesError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoriesInitial value)?  initial,TResult? Function( CategoriesLoading value)?  loading,TResult? Function( CategoriesLoaded value)?  loaded,TResult? Function( CategoriesError value)?  error,}){
final _that = this;
switch (_that) {
case CategoriesInitial() when initial != null:
return initial(_that);case CategoriesLoading() when loading != null:
return loading(_that);case CategoriesLoaded() when loaded != null:
return loaded(_that);case CategoriesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<CategoryEntity> categories,  bool isRefreshing,  bool isCreating,  bool isOffline,  String? errorMessage,  String? feedbackKey,  int feedbackTick)?  loaded,TResult Function( AppError error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoriesInitial() when initial != null:
return initial();case CategoriesLoading() when loading != null:
return loading();case CategoriesLoaded() when loaded != null:
return loaded(_that.categories,_that.isRefreshing,_that.isCreating,_that.isOffline,_that.errorMessage,_that.feedbackKey,_that.feedbackTick);case CategoriesError() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<CategoryEntity> categories,  bool isRefreshing,  bool isCreating,  bool isOffline,  String? errorMessage,  String? feedbackKey,  int feedbackTick)  loaded,required TResult Function( AppError error)  error,}) {final _that = this;
switch (_that) {
case CategoriesInitial():
return initial();case CategoriesLoading():
return loading();case CategoriesLoaded():
return loaded(_that.categories,_that.isRefreshing,_that.isCreating,_that.isOffline,_that.errorMessage,_that.feedbackKey,_that.feedbackTick);case CategoriesError():
return error(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<CategoryEntity> categories,  bool isRefreshing,  bool isCreating,  bool isOffline,  String? errorMessage,  String? feedbackKey,  int feedbackTick)?  loaded,TResult? Function( AppError error)?  error,}) {final _that = this;
switch (_that) {
case CategoriesInitial() when initial != null:
return initial();case CategoriesLoading() when loading != null:
return loading();case CategoriesLoaded() when loaded != null:
return loaded(_that.categories,_that.isRefreshing,_that.isCreating,_that.isOffline,_that.errorMessage,_that.feedbackKey,_that.feedbackTick);case CategoriesError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class CategoriesInitial implements CategoriesState {
  const CategoriesInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesState.initial()';
}


}




/// @nodoc


class CategoriesLoading implements CategoriesState {
  const CategoriesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesState.loading()';
}


}




/// @nodoc


class CategoriesLoaded implements CategoriesState {
  const CategoriesLoaded({required  List<CategoryEntity> categories, this.isRefreshing = false, this.isCreating = false, this.isOffline = false, this.errorMessage, this.feedbackKey, this.feedbackTick = 0}): _categories = categories;
  

 final  List<CategoryEntity> _categories;
 List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@JsonKey() final  bool isRefreshing;
@JsonKey() final  bool isCreating;
@JsonKey() final  bool isOffline;
 final  String? errorMessage;
 final  String? feedbackKey;
@JsonKey() final  int feedbackTick;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesLoadedCopyWith<CategoriesLoaded> get copyWith => _$CategoriesLoadedCopyWithImpl<CategoriesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesLoaded&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isCreating, isCreating) || other.isCreating == isCreating)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.feedbackKey, feedbackKey) || other.feedbackKey == feedbackKey)&&(identical(other.feedbackTick, feedbackTick) || other.feedbackTick == feedbackTick));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),isRefreshing,isCreating,isOffline,errorMessage,feedbackKey,feedbackTick);
}

@override
String toString() {
    return 'CategoriesState.loaded(categories: $categories, isRefreshing: $isRefreshing, isCreating: $isCreating, isOffline: $isOffline, errorMessage: $errorMessage, feedbackKey: $feedbackKey, feedbackTick: $feedbackTick)';
}


}

/// @nodoc
abstract mixin class $CategoriesLoadedCopyWith<$Res> implements $CategoriesStateCopyWith<$Res> {
  factory $CategoriesLoadedCopyWith(CategoriesLoaded value, $Res Function(CategoriesLoaded) _then) = _$CategoriesLoadedCopyWithImpl;
@useResult
$Res call({
 List<CategoryEntity> categories, bool isRefreshing, bool isCreating, bool isOffline, String? errorMessage, String? feedbackKey, int feedbackTick
});




}
/// @nodoc
class _$CategoriesLoadedCopyWithImpl<$Res>
    implements $CategoriesLoadedCopyWith<$Res> {
  _$CategoriesLoadedCopyWithImpl(this._self, this._then);

  final CategoriesLoaded _self;
  final $Res Function(CategoriesLoaded) _then;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? isRefreshing = null,Object? isCreating = null,Object? isOffline = null,Object? errorMessage = freezed,Object? feedbackKey = freezed,Object? feedbackTick = null,}) {
  return _then(CategoriesLoaded(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isCreating: null == isCreating ? _self.isCreating : isCreating // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,feedbackKey: freezed == feedbackKey ? _self.feedbackKey : feedbackKey // ignore: cast_nullable_to_non_nullable
as String?,feedbackTick: null == feedbackTick ? _self.feedbackTick : feedbackTick // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CategoriesError implements CategoriesState {
  const CategoriesError(this.error);
  

 final  AppError error;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesErrorCopyWith<CategoriesError> get copyWith => _$CategoriesErrorCopyWithImpl<CategoriesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'CategoriesState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $CategoriesErrorCopyWith<$Res> implements $CategoriesStateCopyWith<$Res> {
  factory $CategoriesErrorCopyWith(CategoriesError value, $Res Function(CategoriesError) _then) = _$CategoriesErrorCopyWithImpl;
@useResult
$Res call({
 AppError error
});


$AppErrorCopyWith<$Res> get error;

}
/// @nodoc
class _$CategoriesErrorCopyWithImpl<$Res>
    implements $CategoriesErrorCopyWith<$Res> {
  _$CategoriesErrorCopyWithImpl(this._self, this._then);

  final CategoriesError _self;
  final $Res Function(CategoriesError) _then;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(CategoriesError(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,
  ));
}

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppErrorCopyWith<$Res> get error {
  
  return $AppErrorCopyWith<$Res>(_self.error, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
