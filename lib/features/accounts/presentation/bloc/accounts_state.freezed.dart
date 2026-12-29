// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accounts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsState()';
}


}

/// @nodoc
class $AccountsStateCopyWith<$Res>  {
$AccountsStateCopyWith(AccountsState _, $Res Function(AccountsState) __);
}


/// Adds pattern-matching-related methods to [AccountsState].
extension AccountsStatePatterns on AccountsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountsInitial value)?  initial,TResult Function( AccountsLoading value)?  loading,TResult Function( AccountsLoaded value)?  loaded,TResult Function( AccountsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountsInitial() when initial != null:
return initial(_that);case AccountsLoading() when loading != null:
return loading(_that);case AccountsLoaded() when loaded != null:
return loaded(_that);case AccountsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountsInitial value)  initial,required TResult Function( AccountsLoading value)  loading,required TResult Function( AccountsLoaded value)  loaded,required TResult Function( AccountsError value)  error,}){
final _that = this;
switch (_that) {
case AccountsInitial():
return initial(_that);case AccountsLoading():
return loading(_that);case AccountsLoaded():
return loaded(_that);case AccountsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountsInitial value)?  initial,TResult? Function( AccountsLoading value)?  loading,TResult? Function( AccountsLoaded value)?  loaded,TResult? Function( AccountsError value)?  error,}){
final _that = this;
switch (_that) {
case AccountsInitial() when initial != null:
return initial(_that);case AccountsLoading() when loading != null:
return loading(_that);case AccountsLoaded() when loaded != null:
return loaded(_that);case AccountsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( AccountsSummaryEntity summary,  AccountFilter filter,  bool isRefreshing,  bool isOffline,  String? errorMessage)?  loaded,TResult Function( AppError error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountsInitial() when initial != null:
return initial();case AccountsLoading() when loading != null:
return loading();case AccountsLoaded() when loaded != null:
return loaded(_that.summary,_that.filter,_that.isRefreshing,_that.isOffline,_that.errorMessage);case AccountsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( AccountsSummaryEntity summary,  AccountFilter filter,  bool isRefreshing,  bool isOffline,  String? errorMessage)  loaded,required TResult Function( AppError error)  error,}) {final _that = this;
switch (_that) {
case AccountsInitial():
return initial();case AccountsLoading():
return loading();case AccountsLoaded():
return loaded(_that.summary,_that.filter,_that.isRefreshing,_that.isOffline,_that.errorMessage);case AccountsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( AccountsSummaryEntity summary,  AccountFilter filter,  bool isRefreshing,  bool isOffline,  String? errorMessage)?  loaded,TResult? Function( AppError error)?  error,}) {final _that = this;
switch (_that) {
case AccountsInitial() when initial != null:
return initial();case AccountsLoading() when loading != null:
return loading();case AccountsLoaded() when loaded != null:
return loaded(_that.summary,_that.filter,_that.isRefreshing,_that.isOffline,_that.errorMessage);case AccountsError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class AccountsInitial implements AccountsState {
  const AccountsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsState.initial()';
}


}




/// @nodoc


class AccountsLoading implements AccountsState {
  const AccountsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsState.loading()';
}


}




/// @nodoc


class AccountsLoaded implements AccountsState {
  const AccountsLoaded({required this.summary, this.filter = AccountFilter.myAccounts, this.isRefreshing = false, this.isOffline = false, this.errorMessage});
  

 final  AccountsSummaryEntity summary;
@JsonKey() final  AccountFilter filter;
@JsonKey() final  bool isRefreshing;
@JsonKey() final  bool isOffline;
 final  String? errorMessage;

/// Create a copy of AccountsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountsLoadedCopyWith<AccountsLoaded> get copyWith => _$AccountsLoadedCopyWithImpl<AccountsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsLoaded&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,filter,isRefreshing,isOffline,errorMessage);
}

@override
String toString() {
    return 'AccountsState.loaded(summary: $summary, filter: $filter, isRefreshing: $isRefreshing, isOffline: $isOffline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $AccountsLoadedCopyWith<$Res> implements $AccountsStateCopyWith<$Res> {
  factory $AccountsLoadedCopyWith(AccountsLoaded value, $Res Function(AccountsLoaded) _then) = _$AccountsLoadedCopyWithImpl;
@useResult
$Res call({
 AccountsSummaryEntity summary, AccountFilter filter, bool isRefreshing, bool isOffline, String? errorMessage
});


$AccountsSummaryEntityCopyWith<$Res> get summary;

}
/// @nodoc
class _$AccountsLoadedCopyWithImpl<$Res>
    implements $AccountsLoadedCopyWith<$Res> {
  _$AccountsLoadedCopyWithImpl(this._self, this._then);

  final AccountsLoaded _self;
  final $Res Function(AccountsLoaded) _then;

/// Create a copy of AccountsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? filter = null,Object? isRefreshing = null,Object? isOffline = null,Object? errorMessage = freezed,}) {
  return _then(AccountsLoaded(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as AccountsSummaryEntity,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as AccountFilter,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AccountsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountsSummaryEntityCopyWith<$Res> get summary {
  
  return $AccountsSummaryEntityCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc


class AccountsError implements AccountsState {
  const AccountsError(this.error);
  

 final  AppError error;

/// Create a copy of AccountsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountsErrorCopyWith<AccountsError> get copyWith => _$AccountsErrorCopyWithImpl<AccountsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'AccountsState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $AccountsErrorCopyWith<$Res> implements $AccountsStateCopyWith<$Res> {
  factory $AccountsErrorCopyWith(AccountsError value, $Res Function(AccountsError) _then) = _$AccountsErrorCopyWithImpl;
@useResult
$Res call({
 AppError error
});


$AppErrorCopyWith<$Res> get error;

}
/// @nodoc
class _$AccountsErrorCopyWithImpl<$Res>
    implements $AccountsErrorCopyWith<$Res> {
  _$AccountsErrorCopyWithImpl(this._self, this._then);

  final AccountsError _self;
  final $Res Function(AccountsError) _then;

/// Create a copy of AccountsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(AccountsError(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,
  ));
}

/// Create a copy of AccountsState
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
