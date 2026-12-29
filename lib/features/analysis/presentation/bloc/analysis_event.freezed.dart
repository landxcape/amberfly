// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalysisEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalysisEvent()';
}


}

/// @nodoc
class $AnalysisEventCopyWith<$Res>  {
$AnalysisEventCopyWith(AnalysisEvent _, $Res Function(AnalysisEvent) __);
}


/// Adds pattern-matching-related methods to [AnalysisEvent].
extension AnalysisEventPatterns on AnalysisEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AnalysisStarted value)?  started,TResult Function( AnalysisPeriodShifted value)?  periodShifted,TResult Function( AnalysisPeriodSelected value)?  periodSelected,TResult Function( AnalysisModeChanged value)?  modeChanged,TResult Function( AnalysisViewChanged value)?  viewChanged,TResult Function( AnalysisRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AnalysisStarted() when started != null:
return started(_that);case AnalysisPeriodShifted() when periodShifted != null:
return periodShifted(_that);case AnalysisPeriodSelected() when periodSelected != null:
return periodSelected(_that);case AnalysisModeChanged() when modeChanged != null:
return modeChanged(_that);case AnalysisViewChanged() when viewChanged != null:
return viewChanged(_that);case AnalysisRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AnalysisStarted value)  started,required TResult Function( AnalysisPeriodShifted value)  periodShifted,required TResult Function( AnalysisPeriodSelected value)  periodSelected,required TResult Function( AnalysisModeChanged value)  modeChanged,required TResult Function( AnalysisViewChanged value)  viewChanged,required TResult Function( AnalysisRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case AnalysisStarted():
return started(_that);case AnalysisPeriodShifted():
return periodShifted(_that);case AnalysisPeriodSelected():
return periodSelected(_that);case AnalysisModeChanged():
return modeChanged(_that);case AnalysisViewChanged():
return viewChanged(_that);case AnalysisRefreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AnalysisStarted value)?  started,TResult? Function( AnalysisPeriodShifted value)?  periodShifted,TResult? Function( AnalysisPeriodSelected value)?  periodSelected,TResult? Function( AnalysisModeChanged value)?  modeChanged,TResult? Function( AnalysisViewChanged value)?  viewChanged,TResult? Function( AnalysisRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case AnalysisStarted() when started != null:
return started(_that);case AnalysisPeriodShifted() when periodShifted != null:
return periodShifted(_that);case AnalysisPeriodSelected() when periodSelected != null:
return periodSelected(_that);case AnalysisModeChanged() when modeChanged != null:
return modeChanged(_that);case AnalysisViewChanged() when viewChanged != null:
return viewChanged(_that);case AnalysisRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int delta)?  periodShifted,TResult Function( DateTime date)?  periodSelected,TResult Function( PeriodMode mode)?  modeChanged,TResult Function( AnalysisViewMode view)?  viewChanged,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AnalysisStarted() when started != null:
return started();case AnalysisPeriodShifted() when periodShifted != null:
return periodShifted(_that.delta);case AnalysisPeriodSelected() when periodSelected != null:
return periodSelected(_that.date);case AnalysisModeChanged() when modeChanged != null:
return modeChanged(_that.mode);case AnalysisViewChanged() when viewChanged != null:
return viewChanged(_that.view);case AnalysisRefreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int delta)  periodShifted,required TResult Function( DateTime date)  periodSelected,required TResult Function( PeriodMode mode)  modeChanged,required TResult Function( AnalysisViewMode view)  viewChanged,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case AnalysisStarted():
return started();case AnalysisPeriodShifted():
return periodShifted(_that.delta);case AnalysisPeriodSelected():
return periodSelected(_that.date);case AnalysisModeChanged():
return modeChanged(_that.mode);case AnalysisViewChanged():
return viewChanged(_that.view);case AnalysisRefreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int delta)?  periodShifted,TResult? Function( DateTime date)?  periodSelected,TResult? Function( PeriodMode mode)?  modeChanged,TResult? Function( AnalysisViewMode view)?  viewChanged,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case AnalysisStarted() when started != null:
return started();case AnalysisPeriodShifted() when periodShifted != null:
return periodShifted(_that.delta);case AnalysisPeriodSelected() when periodSelected != null:
return periodSelected(_that.date);case AnalysisModeChanged() when modeChanged != null:
return modeChanged(_that.mode);case AnalysisViewChanged() when viewChanged != null:
return viewChanged(_that.view);case AnalysisRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class AnalysisStarted implements AnalysisEvent {
  const AnalysisStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalysisEvent.started()';
}


}




/// @nodoc


class AnalysisPeriodShifted implements AnalysisEvent {
  const AnalysisPeriodShifted(this.delta);
  

 final  int delta;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisPeriodShiftedCopyWith<AnalysisPeriodShifted> get copyWith => _$AnalysisPeriodShiftedCopyWithImpl<AnalysisPeriodShifted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisPeriodShifted&&(identical(other.delta, delta) || other.delta == delta));
}


@override
int get hashCode {
    return Object.hash(runtimeType,delta);
}

@override
String toString() {
    return 'AnalysisEvent.periodShifted(delta: $delta)';
}


}

/// @nodoc
abstract mixin class $AnalysisPeriodShiftedCopyWith<$Res> implements $AnalysisEventCopyWith<$Res> {
  factory $AnalysisPeriodShiftedCopyWith(AnalysisPeriodShifted value, $Res Function(AnalysisPeriodShifted) _then) = _$AnalysisPeriodShiftedCopyWithImpl;
@useResult
$Res call({
 int delta
});




}
/// @nodoc
class _$AnalysisPeriodShiftedCopyWithImpl<$Res>
    implements $AnalysisPeriodShiftedCopyWith<$Res> {
  _$AnalysisPeriodShiftedCopyWithImpl(this._self, this._then);

  final AnalysisPeriodShifted _self;
  final $Res Function(AnalysisPeriodShifted) _then;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? delta = null,}) {
  return _then(AnalysisPeriodShifted(
null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class AnalysisPeriodSelected implements AnalysisEvent {
  const AnalysisPeriodSelected(this.date);
  

 final  DateTime date;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisPeriodSelectedCopyWith<AnalysisPeriodSelected> get copyWith => _$AnalysisPeriodSelectedCopyWithImpl<AnalysisPeriodSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisPeriodSelected&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'AnalysisEvent.periodSelected(date: $date)';
}


}

/// @nodoc
abstract mixin class $AnalysisPeriodSelectedCopyWith<$Res> implements $AnalysisEventCopyWith<$Res> {
  factory $AnalysisPeriodSelectedCopyWith(AnalysisPeriodSelected value, $Res Function(AnalysisPeriodSelected) _then) = _$AnalysisPeriodSelectedCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class _$AnalysisPeriodSelectedCopyWithImpl<$Res>
    implements $AnalysisPeriodSelectedCopyWith<$Res> {
  _$AnalysisPeriodSelectedCopyWithImpl(this._self, this._then);

  final AnalysisPeriodSelected _self;
  final $Res Function(AnalysisPeriodSelected) _then;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(AnalysisPeriodSelected(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class AnalysisModeChanged implements AnalysisEvent {
  const AnalysisModeChanged(this.mode);
  

 final  PeriodMode mode;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisModeChangedCopyWith<AnalysisModeChanged> get copyWith => _$AnalysisModeChangedCopyWithImpl<AnalysisModeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisModeChanged&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'AnalysisEvent.modeChanged(mode: $mode)';
}


}

/// @nodoc
abstract mixin class $AnalysisModeChangedCopyWith<$Res> implements $AnalysisEventCopyWith<$Res> {
  factory $AnalysisModeChangedCopyWith(AnalysisModeChanged value, $Res Function(AnalysisModeChanged) _then) = _$AnalysisModeChangedCopyWithImpl;
@useResult
$Res call({
 PeriodMode mode
});




}
/// @nodoc
class _$AnalysisModeChangedCopyWithImpl<$Res>
    implements $AnalysisModeChangedCopyWith<$Res> {
  _$AnalysisModeChangedCopyWithImpl(this._self, this._then);

  final AnalysisModeChanged _self;
  final $Res Function(AnalysisModeChanged) _then;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(AnalysisModeChanged(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PeriodMode,
  ));
}


}

/// @nodoc


class AnalysisViewChanged implements AnalysisEvent {
  const AnalysisViewChanged(this.view);
  

 final  AnalysisViewMode view;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisViewChangedCopyWith<AnalysisViewChanged> get copyWith => _$AnalysisViewChangedCopyWithImpl<AnalysisViewChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisViewChanged&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view);
}

@override
String toString() {
    return 'AnalysisEvent.viewChanged(view: $view)';
}


}

/// @nodoc
abstract mixin class $AnalysisViewChangedCopyWith<$Res> implements $AnalysisEventCopyWith<$Res> {
  factory $AnalysisViewChangedCopyWith(AnalysisViewChanged value, $Res Function(AnalysisViewChanged) _then) = _$AnalysisViewChangedCopyWithImpl;
@useResult
$Res call({
 AnalysisViewMode view
});




}
/// @nodoc
class _$AnalysisViewChangedCopyWithImpl<$Res>
    implements $AnalysisViewChangedCopyWith<$Res> {
  _$AnalysisViewChangedCopyWithImpl(this._self, this._then);

  final AnalysisViewChanged _self;
  final $Res Function(AnalysisViewChanged) _then;

/// Create a copy of AnalysisEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(AnalysisViewChanged(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as AnalysisViewMode,
  ));
}


}

/// @nodoc


class AnalysisRefreshed implements AnalysisEvent {
  const AnalysisRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalysisEvent.refreshed()';
}


}




// dart format on
