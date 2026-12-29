// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accounts_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsEvent()';
}


}

/// @nodoc
class $AccountsEventCopyWith<$Res>  {
$AccountsEventCopyWith(AccountsEvent _, $Res Function(AccountsEvent) __);
}


/// Adds pattern-matching-related methods to [AccountsEvent].
extension AccountsEventPatterns on AccountsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountsStarted value)?  started,TResult Function( AccountsLocalReloaded value)?  localReloaded,TResult Function( AccountsRefreshed value)?  refreshed,TResult Function( AccountsFilterChanged value)?  filterChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountsStarted() when started != null:
return started(_that);case AccountsLocalReloaded() when localReloaded != null:
return localReloaded(_that);case AccountsRefreshed() when refreshed != null:
return refreshed(_that);case AccountsFilterChanged() when filterChanged != null:
return filterChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountsStarted value)  started,required TResult Function( AccountsLocalReloaded value)  localReloaded,required TResult Function( AccountsRefreshed value)  refreshed,required TResult Function( AccountsFilterChanged value)  filterChanged,}){
final _that = this;
switch (_that) {
case AccountsStarted():
return started(_that);case AccountsLocalReloaded():
return localReloaded(_that);case AccountsRefreshed():
return refreshed(_that);case AccountsFilterChanged():
return filterChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountsStarted value)?  started,TResult? Function( AccountsLocalReloaded value)?  localReloaded,TResult? Function( AccountsRefreshed value)?  refreshed,TResult? Function( AccountsFilterChanged value)?  filterChanged,}){
final _that = this;
switch (_that) {
case AccountsStarted() when started != null:
return started(_that);case AccountsLocalReloaded() when localReloaded != null:
return localReloaded(_that);case AccountsRefreshed() when refreshed != null:
return refreshed(_that);case AccountsFilterChanged() when filterChanged != null:
return filterChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  localReloaded,TResult Function()?  refreshed,TResult Function( AccountFilter filter)?  filterChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountsStarted() when started != null:
return started();case AccountsLocalReloaded() when localReloaded != null:
return localReloaded();case AccountsRefreshed() when refreshed != null:
return refreshed();case AccountsFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  localReloaded,required TResult Function()  refreshed,required TResult Function( AccountFilter filter)  filterChanged,}) {final _that = this;
switch (_that) {
case AccountsStarted():
return started();case AccountsLocalReloaded():
return localReloaded();case AccountsRefreshed():
return refreshed();case AccountsFilterChanged():
return filterChanged(_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  localReloaded,TResult? Function()?  refreshed,TResult? Function( AccountFilter filter)?  filterChanged,}) {final _that = this;
switch (_that) {
case AccountsStarted() when started != null:
return started();case AccountsLocalReloaded() when localReloaded != null:
return localReloaded();case AccountsRefreshed() when refreshed != null:
return refreshed();case AccountsFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class AccountsStarted implements AccountsEvent {
  const AccountsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsEvent.started()';
}


}




/// @nodoc


class AccountsLocalReloaded implements AccountsEvent {
  const AccountsLocalReloaded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsLocalReloaded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsEvent.localReloaded()';
}


}




/// @nodoc


class AccountsRefreshed implements AccountsEvent {
  const AccountsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountsEvent.refreshed()';
}


}




/// @nodoc


class AccountsFilterChanged implements AccountsEvent {
  const AccountsFilterChanged(this.filter);
  

 final  AccountFilter filter;

/// Create a copy of AccountsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountsFilterChangedCopyWith<AccountsFilterChanged> get copyWith => _$AccountsFilterChangedCopyWithImpl<AccountsFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountsFilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'AccountsEvent.filterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $AccountsFilterChangedCopyWith<$Res> implements $AccountsEventCopyWith<$Res> {
  factory $AccountsFilterChangedCopyWith(AccountsFilterChanged value, $Res Function(AccountsFilterChanged) _then) = _$AccountsFilterChangedCopyWithImpl;
@useResult
$Res call({
 AccountFilter filter
});




}
/// @nodoc
class _$AccountsFilterChangedCopyWithImpl<$Res>
    implements $AccountsFilterChangedCopyWith<$Res> {
  _$AccountsFilterChangedCopyWithImpl(this._self, this._then);

  final AccountsFilterChanged _self;
  final $Res Function(AccountsFilterChanged) _then;

/// Create a copy of AccountsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(AccountsFilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as AccountFilter,
  ));
}


}

// dart format on
