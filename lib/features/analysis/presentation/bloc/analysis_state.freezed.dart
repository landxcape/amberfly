// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalysisState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalysisState()';
}


}

/// @nodoc
class $AnalysisStateCopyWith<$Res>  {
$AnalysisStateCopyWith(AnalysisState _, $Res Function(AnalysisState) __);
}


/// Adds pattern-matching-related methods to [AnalysisState].
extension AnalysisStatePatterns on AnalysisState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AnalysisInitial value)?  initial,TResult Function( AnalysisLoading value)?  loading,TResult Function( AnalysisLoaded value)?  loaded,TResult Function( AnalysisError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AnalysisInitial() when initial != null:
return initial(_that);case AnalysisLoading() when loading != null:
return loading(_that);case AnalysisLoaded() when loaded != null:
return loaded(_that);case AnalysisError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AnalysisInitial value)  initial,required TResult Function( AnalysisLoading value)  loading,required TResult Function( AnalysisLoaded value)  loaded,required TResult Function( AnalysisError value)  error,}){
final _that = this;
switch (_that) {
case AnalysisInitial():
return initial(_that);case AnalysisLoading():
return loading(_that);case AnalysisLoaded():
return loaded(_that);case AnalysisError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AnalysisInitial value)?  initial,TResult? Function( AnalysisLoading value)?  loading,TResult? Function( AnalysisLoaded value)?  loaded,TResult? Function( AnalysisError value)?  error,}){
final _that = this;
switch (_that) {
case AnalysisInitial() when initial != null:
return initial(_that);case AnalysisLoading() when loading != null:
return loading(_that);case AnalysisLoaded() when loaded != null:
return loaded(_that);case AnalysisError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( AnalysisSnapshot snapshot,  PeriodRange range,  AnalysisViewMode viewMode,  bool isRefreshing,  String? errorMessage)?  loaded,TResult Function( AppError error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AnalysisInitial() when initial != null:
return initial();case AnalysisLoading() when loading != null:
return loading();case AnalysisLoaded() when loaded != null:
return loaded(_that.snapshot,_that.range,_that.viewMode,_that.isRefreshing,_that.errorMessage);case AnalysisError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( AnalysisSnapshot snapshot,  PeriodRange range,  AnalysisViewMode viewMode,  bool isRefreshing,  String? errorMessage)  loaded,required TResult Function( AppError error)  error,}) {final _that = this;
switch (_that) {
case AnalysisInitial():
return initial();case AnalysisLoading():
return loading();case AnalysisLoaded():
return loaded(_that.snapshot,_that.range,_that.viewMode,_that.isRefreshing,_that.errorMessage);case AnalysisError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( AnalysisSnapshot snapshot,  PeriodRange range,  AnalysisViewMode viewMode,  bool isRefreshing,  String? errorMessage)?  loaded,TResult? Function( AppError error)?  error,}) {final _that = this;
switch (_that) {
case AnalysisInitial() when initial != null:
return initial();case AnalysisLoading() when loading != null:
return loading();case AnalysisLoaded() when loaded != null:
return loaded(_that.snapshot,_that.range,_that.viewMode,_that.isRefreshing,_that.errorMessage);case AnalysisError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class AnalysisInitial implements AnalysisState {
  const AnalysisInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalysisState.initial()';
}


}




/// @nodoc


class AnalysisLoading implements AnalysisState {
  const AnalysisLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalysisState.loading()';
}


}




/// @nodoc


class AnalysisLoaded implements AnalysisState {
  const AnalysisLoaded({required this.snapshot, required this.range, this.viewMode = AnalysisViewMode.expenseOverview, this.isRefreshing = false, this.errorMessage});
  

 final  AnalysisSnapshot snapshot;
 final  PeriodRange range;
@JsonKey() final  AnalysisViewMode viewMode;
@JsonKey() final  bool isRefreshing;
 final  String? errorMessage;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisLoadedCopyWith<AnalysisLoaded> get copyWith => _$AnalysisLoadedCopyWithImpl<AnalysisLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisLoaded&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.range, range) || other.range == range)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,snapshot,range,viewMode,isRefreshing,errorMessage);
}

@override
String toString() {
    return 'AnalysisState.loaded(snapshot: $snapshot, range: $range, viewMode: $viewMode, isRefreshing: $isRefreshing, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $AnalysisLoadedCopyWith<$Res> implements $AnalysisStateCopyWith<$Res> {
  factory $AnalysisLoadedCopyWith(AnalysisLoaded value, $Res Function(AnalysisLoaded) _then) = _$AnalysisLoadedCopyWithImpl;
@useResult
$Res call({
 AnalysisSnapshot snapshot, PeriodRange range, AnalysisViewMode viewMode, bool isRefreshing, String? errorMessage
});


$AnalysisSnapshotCopyWith<$Res> get snapshot;

}
/// @nodoc
class _$AnalysisLoadedCopyWithImpl<$Res>
    implements $AnalysisLoadedCopyWith<$Res> {
  _$AnalysisLoadedCopyWithImpl(this._self, this._then);

  final AnalysisLoaded _self;
  final $Res Function(AnalysisLoaded) _then;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? snapshot = null,Object? range = null,Object? viewMode = null,Object? isRefreshing = null,Object? errorMessage = freezed,}) {
  return _then(AnalysisLoaded(
snapshot: null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as AnalysisSnapshot,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as PeriodRange,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as AnalysisViewMode,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnalysisSnapshotCopyWith<$Res> get snapshot {
  
  return $AnalysisSnapshotCopyWith<$Res>(_self.snapshot, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

/// @nodoc


class AnalysisError implements AnalysisState {
  const AnalysisError(this.error);
  

 final  AppError error;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisErrorCopyWith<AnalysisError> get copyWith => _$AnalysisErrorCopyWithImpl<AnalysisError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'AnalysisState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $AnalysisErrorCopyWith<$Res> implements $AnalysisStateCopyWith<$Res> {
  factory $AnalysisErrorCopyWith(AnalysisError value, $Res Function(AnalysisError) _then) = _$AnalysisErrorCopyWithImpl;
@useResult
$Res call({
 AppError error
});


$AppErrorCopyWith<$Res> get error;

}
/// @nodoc
class _$AnalysisErrorCopyWithImpl<$Res>
    implements $AnalysisErrorCopyWith<$Res> {
  _$AnalysisErrorCopyWithImpl(this._self, this._then);

  final AnalysisError _self;
  final $Res Function(AnalysisError) _then;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(AnalysisError(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,
  ));
}

/// Create a copy of AnalysisState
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
