// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent()';
}


}

/// @nodoc
class $SettingsEventCopyWith<$Res>  {
$SettingsEventCopyWith(SettingsEvent _, $Res Function(SettingsEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsEvent].
extension SettingsEventPatterns on SettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsStarted value)?  started,TResult Function( SettingsRefreshed value)?  refreshed,TResult Function( SettingsHideBalancesToggled value)?  hideBalancesToggled,TResult Function( SettingsThemeModeChanged value)?  themeModeChanged,TResult Function( SettingsThemePresetChanged value)?  themePresetChanged,TResult Function( SettingsCustomPaletteApplied value)?  customPaletteApplied,TResult Function( SettingsInsecureHttpToggled value)?  insecureHttpToggled,TResult Function( SettingsCheckForUpdateRequested value)?  checkForUpdateRequested,TResult Function( SettingsOpenExternalUrlRequested value)?  openExternalUrlRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsRefreshed() when refreshed != null:
return refreshed(_that);case SettingsHideBalancesToggled() when hideBalancesToggled != null:
return hideBalancesToggled(_that);case SettingsThemeModeChanged() when themeModeChanged != null:
return themeModeChanged(_that);case SettingsThemePresetChanged() when themePresetChanged != null:
return themePresetChanged(_that);case SettingsCustomPaletteApplied() when customPaletteApplied != null:
return customPaletteApplied(_that);case SettingsInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that);case SettingsCheckForUpdateRequested() when checkForUpdateRequested != null:
return checkForUpdateRequested(_that);case SettingsOpenExternalUrlRequested() when openExternalUrlRequested != null:
return openExternalUrlRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsStarted value)  started,required TResult Function( SettingsRefreshed value)  refreshed,required TResult Function( SettingsHideBalancesToggled value)  hideBalancesToggled,required TResult Function( SettingsThemeModeChanged value)  themeModeChanged,required TResult Function( SettingsThemePresetChanged value)  themePresetChanged,required TResult Function( SettingsCustomPaletteApplied value)  customPaletteApplied,required TResult Function( SettingsInsecureHttpToggled value)  insecureHttpToggled,required TResult Function( SettingsCheckForUpdateRequested value)  checkForUpdateRequested,required TResult Function( SettingsOpenExternalUrlRequested value)  openExternalUrlRequested,}){
final _that = this;
switch (_that) {
case SettingsStarted():
return started(_that);case SettingsRefreshed():
return refreshed(_that);case SettingsHideBalancesToggled():
return hideBalancesToggled(_that);case SettingsThemeModeChanged():
return themeModeChanged(_that);case SettingsThemePresetChanged():
return themePresetChanged(_that);case SettingsCustomPaletteApplied():
return customPaletteApplied(_that);case SettingsInsecureHttpToggled():
return insecureHttpToggled(_that);case SettingsCheckForUpdateRequested():
return checkForUpdateRequested(_that);case SettingsOpenExternalUrlRequested():
return openExternalUrlRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsStarted value)?  started,TResult? Function( SettingsRefreshed value)?  refreshed,TResult? Function( SettingsHideBalancesToggled value)?  hideBalancesToggled,TResult? Function( SettingsThemeModeChanged value)?  themeModeChanged,TResult? Function( SettingsThemePresetChanged value)?  themePresetChanged,TResult? Function( SettingsCustomPaletteApplied value)?  customPaletteApplied,TResult? Function( SettingsInsecureHttpToggled value)?  insecureHttpToggled,TResult? Function( SettingsCheckForUpdateRequested value)?  checkForUpdateRequested,TResult? Function( SettingsOpenExternalUrlRequested value)?  openExternalUrlRequested,}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsRefreshed() when refreshed != null:
return refreshed(_that);case SettingsHideBalancesToggled() when hideBalancesToggled != null:
return hideBalancesToggled(_that);case SettingsThemeModeChanged() when themeModeChanged != null:
return themeModeChanged(_that);case SettingsThemePresetChanged() when themePresetChanged != null:
return themePresetChanged(_that);case SettingsCustomPaletteApplied() when customPaletteApplied != null:
return customPaletteApplied(_that);case SettingsInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that);case SettingsCheckForUpdateRequested() when checkForUpdateRequested != null:
return checkForUpdateRequested(_that);case SettingsOpenExternalUrlRequested() when openExternalUrlRequested != null:
return openExternalUrlRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( bool hide)?  hideBalancesToggled,TResult Function( String mode)?  themeModeChanged,TResult Function( String presetId)?  themePresetChanged,TResult Function( String json)?  customPaletteApplied,TResult Function( bool allow)?  insecureHttpToggled,TResult Function()?  checkForUpdateRequested,TResult Function( String url)?  openExternalUrlRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsRefreshed() when refreshed != null:
return refreshed();case SettingsHideBalancesToggled() when hideBalancesToggled != null:
return hideBalancesToggled(_that.hide);case SettingsThemeModeChanged() when themeModeChanged != null:
return themeModeChanged(_that.mode);case SettingsThemePresetChanged() when themePresetChanged != null:
return themePresetChanged(_that.presetId);case SettingsCustomPaletteApplied() when customPaletteApplied != null:
return customPaletteApplied(_that.json);case SettingsInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that.allow);case SettingsCheckForUpdateRequested() when checkForUpdateRequested != null:
return checkForUpdateRequested();case SettingsOpenExternalUrlRequested() when openExternalUrlRequested != null:
return openExternalUrlRequested(_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( bool hide)  hideBalancesToggled,required TResult Function( String mode)  themeModeChanged,required TResult Function( String presetId)  themePresetChanged,required TResult Function( String json)  customPaletteApplied,required TResult Function( bool allow)  insecureHttpToggled,required TResult Function()  checkForUpdateRequested,required TResult Function( String url)  openExternalUrlRequested,}) {final _that = this;
switch (_that) {
case SettingsStarted():
return started();case SettingsRefreshed():
return refreshed();case SettingsHideBalancesToggled():
return hideBalancesToggled(_that.hide);case SettingsThemeModeChanged():
return themeModeChanged(_that.mode);case SettingsThemePresetChanged():
return themePresetChanged(_that.presetId);case SettingsCustomPaletteApplied():
return customPaletteApplied(_that.json);case SettingsInsecureHttpToggled():
return insecureHttpToggled(_that.allow);case SettingsCheckForUpdateRequested():
return checkForUpdateRequested();case SettingsOpenExternalUrlRequested():
return openExternalUrlRequested(_that.url);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( bool hide)?  hideBalancesToggled,TResult? Function( String mode)?  themeModeChanged,TResult? Function( String presetId)?  themePresetChanged,TResult? Function( String json)?  customPaletteApplied,TResult? Function( bool allow)?  insecureHttpToggled,TResult? Function()?  checkForUpdateRequested,TResult? Function( String url)?  openExternalUrlRequested,}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsRefreshed() when refreshed != null:
return refreshed();case SettingsHideBalancesToggled() when hideBalancesToggled != null:
return hideBalancesToggled(_that.hide);case SettingsThemeModeChanged() when themeModeChanged != null:
return themeModeChanged(_that.mode);case SettingsThemePresetChanged() when themePresetChanged != null:
return themePresetChanged(_that.presetId);case SettingsCustomPaletteApplied() when customPaletteApplied != null:
return customPaletteApplied(_that.json);case SettingsInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that.allow);case SettingsCheckForUpdateRequested() when checkForUpdateRequested != null:
return checkForUpdateRequested();case SettingsOpenExternalUrlRequested() when openExternalUrlRequested != null:
return openExternalUrlRequested(_that.url);case _:
  return null;

}
}

}

/// @nodoc


class SettingsStarted implements SettingsEvent {
  const SettingsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent.started()';
}


}




/// @nodoc


class SettingsRefreshed implements SettingsEvent {
  const SettingsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent.refreshed()';
}


}




/// @nodoc


class SettingsHideBalancesToggled implements SettingsEvent {
  const SettingsHideBalancesToggled(this.hide);
  

 final  bool hide;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsHideBalancesToggledCopyWith<SettingsHideBalancesToggled> get copyWith => _$SettingsHideBalancesToggledCopyWithImpl<SettingsHideBalancesToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsHideBalancesToggled&&(identical(other.hide, hide) || other.hide == hide));
}


@override
int get hashCode {
    return Object.hash(runtimeType,hide);
}

@override
String toString() {
    return 'SettingsEvent.hideBalancesToggled(hide: $hide)';
}


}

/// @nodoc
abstract mixin class $SettingsHideBalancesToggledCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsHideBalancesToggledCopyWith(SettingsHideBalancesToggled value, $Res Function(SettingsHideBalancesToggled) _then) = _$SettingsHideBalancesToggledCopyWithImpl;
@useResult
$Res call({
 bool hide
});




}
/// @nodoc
class _$SettingsHideBalancesToggledCopyWithImpl<$Res>
    implements $SettingsHideBalancesToggledCopyWith<$Res> {
  _$SettingsHideBalancesToggledCopyWithImpl(this._self, this._then);

  final SettingsHideBalancesToggled _self;
  final $Res Function(SettingsHideBalancesToggled) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hide = null,}) {
  return _then(SettingsHideBalancesToggled(
null == hide ? _self.hide : hide // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SettingsThemeModeChanged implements SettingsEvent {
  const SettingsThemeModeChanged(this.mode);
  

 final  String mode;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsThemeModeChangedCopyWith<SettingsThemeModeChanged> get copyWith => _$SettingsThemeModeChangedCopyWithImpl<SettingsThemeModeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsThemeModeChanged&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'SettingsEvent.themeModeChanged(mode: $mode)';
}


}

/// @nodoc
abstract mixin class $SettingsThemeModeChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsThemeModeChangedCopyWith(SettingsThemeModeChanged value, $Res Function(SettingsThemeModeChanged) _then) = _$SettingsThemeModeChangedCopyWithImpl;
@useResult
$Res call({
 String mode
});




}
/// @nodoc
class _$SettingsThemeModeChangedCopyWithImpl<$Res>
    implements $SettingsThemeModeChangedCopyWith<$Res> {
  _$SettingsThemeModeChangedCopyWithImpl(this._self, this._then);

  final SettingsThemeModeChanged _self;
  final $Res Function(SettingsThemeModeChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(SettingsThemeModeChanged(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SettingsThemePresetChanged implements SettingsEvent {
  const SettingsThemePresetChanged(this.presetId);
  

 final  String presetId;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsThemePresetChangedCopyWith<SettingsThemePresetChanged> get copyWith => _$SettingsThemePresetChangedCopyWithImpl<SettingsThemePresetChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsThemePresetChanged&&(identical(other.presetId, presetId) || other.presetId == presetId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,presetId);
}

@override
String toString() {
    return 'SettingsEvent.themePresetChanged(presetId: $presetId)';
}


}

/// @nodoc
abstract mixin class $SettingsThemePresetChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsThemePresetChangedCopyWith(SettingsThemePresetChanged value, $Res Function(SettingsThemePresetChanged) _then) = _$SettingsThemePresetChangedCopyWithImpl;
@useResult
$Res call({
 String presetId
});




}
/// @nodoc
class _$SettingsThemePresetChangedCopyWithImpl<$Res>
    implements $SettingsThemePresetChangedCopyWith<$Res> {
  _$SettingsThemePresetChangedCopyWithImpl(this._self, this._then);

  final SettingsThemePresetChanged _self;
  final $Res Function(SettingsThemePresetChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? presetId = null,}) {
  return _then(SettingsThemePresetChanged(
null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SettingsCustomPaletteApplied implements SettingsEvent {
  const SettingsCustomPaletteApplied(this.json);
  

 final  String json;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsCustomPaletteAppliedCopyWith<SettingsCustomPaletteApplied> get copyWith => _$SettingsCustomPaletteAppliedCopyWithImpl<SettingsCustomPaletteApplied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsCustomPaletteApplied&&(identical(other.json, json) || other.json == json));
}


@override
int get hashCode {
    return Object.hash(runtimeType,json);
}

@override
String toString() {
    return 'SettingsEvent.customPaletteApplied(json: $json)';
}


}

/// @nodoc
abstract mixin class $SettingsCustomPaletteAppliedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsCustomPaletteAppliedCopyWith(SettingsCustomPaletteApplied value, $Res Function(SettingsCustomPaletteApplied) _then) = _$SettingsCustomPaletteAppliedCopyWithImpl;
@useResult
$Res call({
 String json
});




}
/// @nodoc
class _$SettingsCustomPaletteAppliedCopyWithImpl<$Res>
    implements $SettingsCustomPaletteAppliedCopyWith<$Res> {
  _$SettingsCustomPaletteAppliedCopyWithImpl(this._self, this._then);

  final SettingsCustomPaletteApplied _self;
  final $Res Function(SettingsCustomPaletteApplied) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? json = null,}) {
  return _then(SettingsCustomPaletteApplied(
null == json ? _self.json : json // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SettingsInsecureHttpToggled implements SettingsEvent {
  const SettingsInsecureHttpToggled(this.allow);
  

 final  bool allow;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsInsecureHttpToggledCopyWith<SettingsInsecureHttpToggled> get copyWith => _$SettingsInsecureHttpToggledCopyWithImpl<SettingsInsecureHttpToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsInsecureHttpToggled&&(identical(other.allow, allow) || other.allow == allow));
}


@override
int get hashCode {
    return Object.hash(runtimeType,allow);
}

@override
String toString() {
    return 'SettingsEvent.insecureHttpToggled(allow: $allow)';
}


}

/// @nodoc
abstract mixin class $SettingsInsecureHttpToggledCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsInsecureHttpToggledCopyWith(SettingsInsecureHttpToggled value, $Res Function(SettingsInsecureHttpToggled) _then) = _$SettingsInsecureHttpToggledCopyWithImpl;
@useResult
$Res call({
 bool allow
});




}
/// @nodoc
class _$SettingsInsecureHttpToggledCopyWithImpl<$Res>
    implements $SettingsInsecureHttpToggledCopyWith<$Res> {
  _$SettingsInsecureHttpToggledCopyWithImpl(this._self, this._then);

  final SettingsInsecureHttpToggled _self;
  final $Res Function(SettingsInsecureHttpToggled) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? allow = null,}) {
  return _then(SettingsInsecureHttpToggled(
null == allow ? _self.allow : allow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SettingsCheckForUpdateRequested implements SettingsEvent {
  const SettingsCheckForUpdateRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsCheckForUpdateRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent.checkForUpdateRequested()';
}


}




/// @nodoc


class SettingsOpenExternalUrlRequested implements SettingsEvent {
  const SettingsOpenExternalUrlRequested(this.url);
  

 final  String url;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsOpenExternalUrlRequestedCopyWith<SettingsOpenExternalUrlRequested> get copyWith => _$SettingsOpenExternalUrlRequestedCopyWithImpl<SettingsOpenExternalUrlRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsOpenExternalUrlRequested&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url);
}

@override
String toString() {
    return 'SettingsEvent.openExternalUrlRequested(url: $url)';
}


}

/// @nodoc
abstract mixin class $SettingsOpenExternalUrlRequestedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsOpenExternalUrlRequestedCopyWith(SettingsOpenExternalUrlRequested value, $Res Function(SettingsOpenExternalUrlRequested) _then) = _$SettingsOpenExternalUrlRequestedCopyWithImpl;
@useResult
$Res call({
 String url
});




}
/// @nodoc
class _$SettingsOpenExternalUrlRequestedCopyWithImpl<$Res>
    implements $SettingsOpenExternalUrlRequestedCopyWith<$Res> {
  _$SettingsOpenExternalUrlRequestedCopyWithImpl(this._self, this._then);

  final SettingsOpenExternalUrlRequested _self;
  final $Res Function(SettingsOpenExternalUrlRequested) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(SettingsOpenExternalUrlRequested(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SettingsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState()';
}


}

/// @nodoc
class $SettingsStateCopyWith<$Res>  {
$SettingsStateCopyWith(SettingsState _, $Res Function(SettingsState) __);
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsInitial value)?  initial,TResult Function( SettingsLoading value)?  loading,TResult Function( SettingsLoaded value)?  loaded,TResult Function( SettingsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial(_that);case SettingsLoading() when loading != null:
return loading(_that);case SettingsLoaded() when loaded != null:
return loaded(_that);case SettingsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsInitial value)  initial,required TResult Function( SettingsLoading value)  loading,required TResult Function( SettingsLoaded value)  loaded,required TResult Function( SettingsError value)  error,}){
final _that = this;
switch (_that) {
case SettingsInitial():
return initial(_that);case SettingsLoading():
return loading(_that);case SettingsLoaded():
return loaded(_that);case SettingsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsInitial value)?  initial,TResult? Function( SettingsLoading value)?  loading,TResult? Function( SettingsLoaded value)?  loaded,TResult? Function( SettingsError value)?  error,}){
final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial(_that);case SettingsLoading() when loading != null:
return loading(_that);case SettingsLoaded() when loaded != null:
return loaded(_that);case SettingsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( SettingsEntity settings,  bool isSaving,  bool isCheckingUpdate,  AppUpdateInfo? updateInfo,  int updateCheckSeq,  String? feedbackKey,  String? errorMessage)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial();case SettingsLoading() when loading != null:
return loading();case SettingsLoaded() when loaded != null:
return loaded(_that.settings,_that.isSaving,_that.isCheckingUpdate,_that.updateInfo,_that.updateCheckSeq,_that.feedbackKey,_that.errorMessage);case SettingsError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( SettingsEntity settings,  bool isSaving,  bool isCheckingUpdate,  AppUpdateInfo? updateInfo,  int updateCheckSeq,  String? feedbackKey,  String? errorMessage)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case SettingsInitial():
return initial();case SettingsLoading():
return loading();case SettingsLoaded():
return loaded(_that.settings,_that.isSaving,_that.isCheckingUpdate,_that.updateInfo,_that.updateCheckSeq,_that.feedbackKey,_that.errorMessage);case SettingsError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( SettingsEntity settings,  bool isSaving,  bool isCheckingUpdate,  AppUpdateInfo? updateInfo,  int updateCheckSeq,  String? feedbackKey,  String? errorMessage)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial();case SettingsLoading() when loading != null:
return loading();case SettingsLoaded() when loaded != null:
return loaded(_that.settings,_that.isSaving,_that.isCheckingUpdate,_that.updateInfo,_that.updateCheckSeq,_that.feedbackKey,_that.errorMessage);case SettingsError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SettingsInitial implements SettingsState {
  const SettingsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState.initial()';
}


}




/// @nodoc


class SettingsLoading implements SettingsState {
  const SettingsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState.loading()';
}


}




/// @nodoc


class SettingsLoaded implements SettingsState {
  const SettingsLoaded(this.settings, {this.isSaving = false, this.isCheckingUpdate = false, this.updateInfo, this.updateCheckSeq = 0, this.feedbackKey, this.errorMessage});
  

 final  SettingsEntity settings;
@JsonKey() final  bool isSaving;
@JsonKey() final  bool isCheckingUpdate;
 final  AppUpdateInfo? updateInfo;
@JsonKey() final  int updateCheckSeq;
 final  String? feedbackKey;
 final  String? errorMessage;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsLoadedCopyWith<SettingsLoaded> get copyWith => _$SettingsLoadedCopyWithImpl<SettingsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsLoaded&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isCheckingUpdate, isCheckingUpdate) || other.isCheckingUpdate == isCheckingUpdate)&&(identical(other.updateInfo, updateInfo) || other.updateInfo == updateInfo)&&(identical(other.updateCheckSeq, updateCheckSeq) || other.updateCheckSeq == updateCheckSeq)&&(identical(other.feedbackKey, feedbackKey) || other.feedbackKey == feedbackKey)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settings,isSaving,isCheckingUpdate,updateInfo,updateCheckSeq,feedbackKey,errorMessage);
}

@override
String toString() {
    return 'SettingsState.loaded(settings: $settings, isSaving: $isSaving, isCheckingUpdate: $isCheckingUpdate, updateInfo: $updateInfo, updateCheckSeq: $updateCheckSeq, feedbackKey: $feedbackKey, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SettingsLoadedCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $SettingsLoadedCopyWith(SettingsLoaded value, $Res Function(SettingsLoaded) _then) = _$SettingsLoadedCopyWithImpl;
@useResult
$Res call({
 SettingsEntity settings, bool isSaving, bool isCheckingUpdate, AppUpdateInfo? updateInfo, int updateCheckSeq, String? feedbackKey, String? errorMessage
});


$SettingsEntityCopyWith<$Res> get settings;

}
/// @nodoc
class _$SettingsLoadedCopyWithImpl<$Res>
    implements $SettingsLoadedCopyWith<$Res> {
  _$SettingsLoadedCopyWithImpl(this._self, this._then);

  final SettingsLoaded _self;
  final $Res Function(SettingsLoaded) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? isSaving = null,Object? isCheckingUpdate = null,Object? updateInfo = freezed,Object? updateCheckSeq = null,Object? feedbackKey = freezed,Object? errorMessage = freezed,}) {
  return _then(SettingsLoaded(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as SettingsEntity,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isCheckingUpdate: null == isCheckingUpdate ? _self.isCheckingUpdate : isCheckingUpdate // ignore: cast_nullable_to_non_nullable
as bool,updateInfo: freezed == updateInfo ? _self.updateInfo : updateInfo // ignore: cast_nullable_to_non_nullable
as AppUpdateInfo?,updateCheckSeq: null == updateCheckSeq ? _self.updateCheckSeq : updateCheckSeq // ignore: cast_nullable_to_non_nullable
as int,feedbackKey: freezed == feedbackKey ? _self.feedbackKey : feedbackKey // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettingsEntityCopyWith<$Res> get settings {
  
  return $SettingsEntityCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class SettingsError implements SettingsState {
  const SettingsError(this.message);
  

 final  String message;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsErrorCopyWith<SettingsError> get copyWith => _$SettingsErrorCopyWithImpl<SettingsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'SettingsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $SettingsErrorCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $SettingsErrorCopyWith(SettingsError value, $Res Function(SettingsError) _then) = _$SettingsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$SettingsErrorCopyWithImpl<$Res>
    implements $SettingsErrorCopyWith<$Res> {
  _$SettingsErrorCopyWithImpl(this._self, this._then);

  final SettingsError _self;
  final $Res Function(SettingsError) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(SettingsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
