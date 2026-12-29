// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent()';
}


}

/// @nodoc
class $BackupEventCopyWith<$Res>  {
$BackupEventCopyWith(BackupEvent _, $Res Function(BackupEvent) __);
}


/// Adds pattern-matching-related methods to [BackupEvent].
extension BackupEventPatterns on BackupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupStarted value)?  started,TResult Function( BackupExportCsvPressed value)?  exportCsvPressed,TResult Function( BackupExportSnapshotPressed value)?  exportSnapshotPressed,TResult Function( BackupRestoreSnapshotSubmitted value)?  restoreSnapshotSubmitted,TResult Function( BackupCsvImportPreviewRequested value)?  csvImportPreviewRequested,TResult Function( BackupCsvImportConfirmed value)?  csvImportConfirmed,TResult Function( BackupCsvImportCancelled value)?  csvImportCancelled,TResult Function( BackupCsvConfigSaved value)?  csvConfigSaved,TResult Function( BackupCsvConfigReset value)?  csvConfigReset,TResult Function( BackupFeedbackCleared value)?  feedbackCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupStarted() when started != null:
return started(_that);case BackupExportCsvPressed() when exportCsvPressed != null:
return exportCsvPressed(_that);case BackupExportSnapshotPressed() when exportSnapshotPressed != null:
return exportSnapshotPressed(_that);case BackupRestoreSnapshotSubmitted() when restoreSnapshotSubmitted != null:
return restoreSnapshotSubmitted(_that);case BackupCsvImportPreviewRequested() when csvImportPreviewRequested != null:
return csvImportPreviewRequested(_that);case BackupCsvImportConfirmed() when csvImportConfirmed != null:
return csvImportConfirmed(_that);case BackupCsvImportCancelled() when csvImportCancelled != null:
return csvImportCancelled(_that);case BackupCsvConfigSaved() when csvConfigSaved != null:
return csvConfigSaved(_that);case BackupCsvConfigReset() when csvConfigReset != null:
return csvConfigReset(_that);case BackupFeedbackCleared() when feedbackCleared != null:
return feedbackCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupStarted value)  started,required TResult Function( BackupExportCsvPressed value)  exportCsvPressed,required TResult Function( BackupExportSnapshotPressed value)  exportSnapshotPressed,required TResult Function( BackupRestoreSnapshotSubmitted value)  restoreSnapshotSubmitted,required TResult Function( BackupCsvImportPreviewRequested value)  csvImportPreviewRequested,required TResult Function( BackupCsvImportConfirmed value)  csvImportConfirmed,required TResult Function( BackupCsvImportCancelled value)  csvImportCancelled,required TResult Function( BackupCsvConfigSaved value)  csvConfigSaved,required TResult Function( BackupCsvConfigReset value)  csvConfigReset,required TResult Function( BackupFeedbackCleared value)  feedbackCleared,}){
final _that = this;
switch (_that) {
case BackupStarted():
return started(_that);case BackupExportCsvPressed():
return exportCsvPressed(_that);case BackupExportSnapshotPressed():
return exportSnapshotPressed(_that);case BackupRestoreSnapshotSubmitted():
return restoreSnapshotSubmitted(_that);case BackupCsvImportPreviewRequested():
return csvImportPreviewRequested(_that);case BackupCsvImportConfirmed():
return csvImportConfirmed(_that);case BackupCsvImportCancelled():
return csvImportCancelled(_that);case BackupCsvConfigSaved():
return csvConfigSaved(_that);case BackupCsvConfigReset():
return csvConfigReset(_that);case BackupFeedbackCleared():
return feedbackCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupStarted value)?  started,TResult? Function( BackupExportCsvPressed value)?  exportCsvPressed,TResult? Function( BackupExportSnapshotPressed value)?  exportSnapshotPressed,TResult? Function( BackupRestoreSnapshotSubmitted value)?  restoreSnapshotSubmitted,TResult? Function( BackupCsvImportPreviewRequested value)?  csvImportPreviewRequested,TResult? Function( BackupCsvImportConfirmed value)?  csvImportConfirmed,TResult? Function( BackupCsvImportCancelled value)?  csvImportCancelled,TResult? Function( BackupCsvConfigSaved value)?  csvConfigSaved,TResult? Function( BackupCsvConfigReset value)?  csvConfigReset,TResult? Function( BackupFeedbackCleared value)?  feedbackCleared,}){
final _that = this;
switch (_that) {
case BackupStarted() when started != null:
return started(_that);case BackupExportCsvPressed() when exportCsvPressed != null:
return exportCsvPressed(_that);case BackupExportSnapshotPressed() when exportSnapshotPressed != null:
return exportSnapshotPressed(_that);case BackupRestoreSnapshotSubmitted() when restoreSnapshotSubmitted != null:
return restoreSnapshotSubmitted(_that);case BackupCsvImportPreviewRequested() when csvImportPreviewRequested != null:
return csvImportPreviewRequested(_that);case BackupCsvImportConfirmed() when csvImportConfirmed != null:
return csvImportConfirmed(_that);case BackupCsvImportCancelled() when csvImportCancelled != null:
return csvImportCancelled(_that);case BackupCsvConfigSaved() when csvConfigSaved != null:
return csvConfigSaved(_that);case BackupCsvConfigReset() when csvConfigReset != null:
return csvConfigReset(_that);case BackupFeedbackCleared() when feedbackCleared != null:
return feedbackCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  exportCsvPressed,TResult Function()?  exportSnapshotPressed,TResult Function( String rawJson)?  restoreSnapshotSubmitted,TResult Function( String rawCsv)?  csvImportPreviewRequested,TResult Function()?  csvImportConfirmed,TResult Function()?  csvImportCancelled,TResult Function( CsvImportConfig config)?  csvConfigSaved,TResult Function()?  csvConfigReset,TResult Function()?  feedbackCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupStarted() when started != null:
return started();case BackupExportCsvPressed() when exportCsvPressed != null:
return exportCsvPressed();case BackupExportSnapshotPressed() when exportSnapshotPressed != null:
return exportSnapshotPressed();case BackupRestoreSnapshotSubmitted() when restoreSnapshotSubmitted != null:
return restoreSnapshotSubmitted(_that.rawJson);case BackupCsvImportPreviewRequested() when csvImportPreviewRequested != null:
return csvImportPreviewRequested(_that.rawCsv);case BackupCsvImportConfirmed() when csvImportConfirmed != null:
return csvImportConfirmed();case BackupCsvImportCancelled() when csvImportCancelled != null:
return csvImportCancelled();case BackupCsvConfigSaved() when csvConfigSaved != null:
return csvConfigSaved(_that.config);case BackupCsvConfigReset() when csvConfigReset != null:
return csvConfigReset();case BackupFeedbackCleared() when feedbackCleared != null:
return feedbackCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  exportCsvPressed,required TResult Function()  exportSnapshotPressed,required TResult Function( String rawJson)  restoreSnapshotSubmitted,required TResult Function( String rawCsv)  csvImportPreviewRequested,required TResult Function()  csvImportConfirmed,required TResult Function()  csvImportCancelled,required TResult Function( CsvImportConfig config)  csvConfigSaved,required TResult Function()  csvConfigReset,required TResult Function()  feedbackCleared,}) {final _that = this;
switch (_that) {
case BackupStarted():
return started();case BackupExportCsvPressed():
return exportCsvPressed();case BackupExportSnapshotPressed():
return exportSnapshotPressed();case BackupRestoreSnapshotSubmitted():
return restoreSnapshotSubmitted(_that.rawJson);case BackupCsvImportPreviewRequested():
return csvImportPreviewRequested(_that.rawCsv);case BackupCsvImportConfirmed():
return csvImportConfirmed();case BackupCsvImportCancelled():
return csvImportCancelled();case BackupCsvConfigSaved():
return csvConfigSaved(_that.config);case BackupCsvConfigReset():
return csvConfigReset();case BackupFeedbackCleared():
return feedbackCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  exportCsvPressed,TResult? Function()?  exportSnapshotPressed,TResult? Function( String rawJson)?  restoreSnapshotSubmitted,TResult? Function( String rawCsv)?  csvImportPreviewRequested,TResult? Function()?  csvImportConfirmed,TResult? Function()?  csvImportCancelled,TResult? Function( CsvImportConfig config)?  csvConfigSaved,TResult? Function()?  csvConfigReset,TResult? Function()?  feedbackCleared,}) {final _that = this;
switch (_that) {
case BackupStarted() when started != null:
return started();case BackupExportCsvPressed() when exportCsvPressed != null:
return exportCsvPressed();case BackupExportSnapshotPressed() when exportSnapshotPressed != null:
return exportSnapshotPressed();case BackupRestoreSnapshotSubmitted() when restoreSnapshotSubmitted != null:
return restoreSnapshotSubmitted(_that.rawJson);case BackupCsvImportPreviewRequested() when csvImportPreviewRequested != null:
return csvImportPreviewRequested(_that.rawCsv);case BackupCsvImportConfirmed() when csvImportConfirmed != null:
return csvImportConfirmed();case BackupCsvImportCancelled() when csvImportCancelled != null:
return csvImportCancelled();case BackupCsvConfigSaved() when csvConfigSaved != null:
return csvConfigSaved(_that.config);case BackupCsvConfigReset() when csvConfigReset != null:
return csvConfigReset();case BackupFeedbackCleared() when feedbackCleared != null:
return feedbackCleared();case _:
  return null;

}
}

}

/// @nodoc


class BackupStarted implements BackupEvent {
  const BackupStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.started()';
}


}




/// @nodoc


class BackupExportCsvPressed implements BackupEvent {
  const BackupExportCsvPressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupExportCsvPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.exportCsvPressed()';
}


}




/// @nodoc


class BackupExportSnapshotPressed implements BackupEvent {
  const BackupExportSnapshotPressed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupExportSnapshotPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.exportSnapshotPressed()';
}


}




/// @nodoc


class BackupRestoreSnapshotSubmitted implements BackupEvent {
  const BackupRestoreSnapshotSubmitted(this.rawJson);
  

 final  String rawJson;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupRestoreSnapshotSubmittedCopyWith<BackupRestoreSnapshotSubmitted> get copyWith => _$BackupRestoreSnapshotSubmittedCopyWithImpl<BackupRestoreSnapshotSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupRestoreSnapshotSubmitted&&(identical(other.rawJson, rawJson) || other.rawJson == rawJson));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rawJson);
}

@override
String toString() {
    return 'BackupEvent.restoreSnapshotSubmitted(rawJson: $rawJson)';
}


}

/// @nodoc
abstract mixin class $BackupRestoreSnapshotSubmittedCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $BackupRestoreSnapshotSubmittedCopyWith(BackupRestoreSnapshotSubmitted value, $Res Function(BackupRestoreSnapshotSubmitted) _then) = _$BackupRestoreSnapshotSubmittedCopyWithImpl;
@useResult
$Res call({
 String rawJson
});




}
/// @nodoc
class _$BackupRestoreSnapshotSubmittedCopyWithImpl<$Res>
    implements $BackupRestoreSnapshotSubmittedCopyWith<$Res> {
  _$BackupRestoreSnapshotSubmittedCopyWithImpl(this._self, this._then);

  final BackupRestoreSnapshotSubmitted _self;
  final $Res Function(BackupRestoreSnapshotSubmitted) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rawJson = null,}) {
  return _then(BackupRestoreSnapshotSubmitted(
null == rawJson ? _self.rawJson : rawJson // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BackupCsvImportPreviewRequested implements BackupEvent {
  const BackupCsvImportPreviewRequested(this.rawCsv);
  

 final  String rawCsv;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupCsvImportPreviewRequestedCopyWith<BackupCsvImportPreviewRequested> get copyWith => _$BackupCsvImportPreviewRequestedCopyWithImpl<BackupCsvImportPreviewRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvImportPreviewRequested&&(identical(other.rawCsv, rawCsv) || other.rawCsv == rawCsv));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rawCsv);
}

@override
String toString() {
    return 'BackupEvent.csvImportPreviewRequested(rawCsv: $rawCsv)';
}


}

/// @nodoc
abstract mixin class $BackupCsvImportPreviewRequestedCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $BackupCsvImportPreviewRequestedCopyWith(BackupCsvImportPreviewRequested value, $Res Function(BackupCsvImportPreviewRequested) _then) = _$BackupCsvImportPreviewRequestedCopyWithImpl;
@useResult
$Res call({
 String rawCsv
});




}
/// @nodoc
class _$BackupCsvImportPreviewRequestedCopyWithImpl<$Res>
    implements $BackupCsvImportPreviewRequestedCopyWith<$Res> {
  _$BackupCsvImportPreviewRequestedCopyWithImpl(this._self, this._then);

  final BackupCsvImportPreviewRequested _self;
  final $Res Function(BackupCsvImportPreviewRequested) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rawCsv = null,}) {
  return _then(BackupCsvImportPreviewRequested(
null == rawCsv ? _self.rawCsv : rawCsv // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BackupCsvImportConfirmed implements BackupEvent {
  const BackupCsvImportConfirmed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvImportConfirmed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.csvImportConfirmed()';
}


}




/// @nodoc


class BackupCsvImportCancelled implements BackupEvent {
  const BackupCsvImportCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvImportCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.csvImportCancelled()';
}


}




/// @nodoc


class BackupCsvConfigSaved implements BackupEvent {
  const BackupCsvConfigSaved(this.config);
  

 final  CsvImportConfig config;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupCsvConfigSavedCopyWith<BackupCsvConfigSaved> get copyWith => _$BackupCsvConfigSavedCopyWithImpl<BackupCsvConfigSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvConfigSaved&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode {
    return Object.hash(runtimeType,config);
}

@override
String toString() {
    return 'BackupEvent.csvConfigSaved(config: $config)';
}


}

/// @nodoc
abstract mixin class $BackupCsvConfigSavedCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $BackupCsvConfigSavedCopyWith(BackupCsvConfigSaved value, $Res Function(BackupCsvConfigSaved) _then) = _$BackupCsvConfigSavedCopyWithImpl;
@useResult
$Res call({
 CsvImportConfig config
});




}
/// @nodoc
class _$BackupCsvConfigSavedCopyWithImpl<$Res>
    implements $BackupCsvConfigSavedCopyWith<$Res> {
  _$BackupCsvConfigSavedCopyWithImpl(this._self, this._then);

  final BackupCsvConfigSaved _self;
  final $Res Function(BackupCsvConfigSaved) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(BackupCsvConfigSaved(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as CsvImportConfig,
  ));
}


}

/// @nodoc


class BackupCsvConfigReset implements BackupEvent {
  const BackupCsvConfigReset();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvConfigReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.csvConfigReset()';
}


}




/// @nodoc


class BackupFeedbackCleared implements BackupEvent {
  const BackupFeedbackCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupFeedbackCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.feedbackCleared()';
}


}




/// @nodoc
mixin _$BackupEffect {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupEffect);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEffect()';
}


}

/// @nodoc
class $BackupEffectCopyWith<$Res>  {
$BackupEffectCopyWith(BackupEffect _, $Res Function(BackupEffect) __);
}


/// Adds pattern-matching-related methods to [BackupEffect].
extension BackupEffectPatterns on BackupEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupExportSucceeded value)?  exportSucceeded,TResult Function( BackupRestoreSucceeded value)?  restoreSucceeded,TResult Function( BackupCsvPreviewReady value)?  csvPreviewReady,TResult Function( BackupCsvImported value)?  csvImported,TResult Function( BackupCsvConfigSavedEffect value)?  csvConfigSaved,TResult Function( BackupFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupExportSucceeded() when exportSucceeded != null:
return exportSucceeded(_that);case BackupRestoreSucceeded() when restoreSucceeded != null:
return restoreSucceeded(_that);case BackupCsvPreviewReady() when csvPreviewReady != null:
return csvPreviewReady(_that);case BackupCsvImported() when csvImported != null:
return csvImported(_that);case BackupCsvConfigSavedEffect() when csvConfigSaved != null:
return csvConfigSaved(_that);case BackupFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupExportSucceeded value)  exportSucceeded,required TResult Function( BackupRestoreSucceeded value)  restoreSucceeded,required TResult Function( BackupCsvPreviewReady value)  csvPreviewReady,required TResult Function( BackupCsvImported value)  csvImported,required TResult Function( BackupCsvConfigSavedEffect value)  csvConfigSaved,required TResult Function( BackupFailed value)  failed,}){
final _that = this;
switch (_that) {
case BackupExportSucceeded():
return exportSucceeded(_that);case BackupRestoreSucceeded():
return restoreSucceeded(_that);case BackupCsvPreviewReady():
return csvPreviewReady(_that);case BackupCsvImported():
return csvImported(_that);case BackupCsvConfigSavedEffect():
return csvConfigSaved(_that);case BackupFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupExportSucceeded value)?  exportSucceeded,TResult? Function( BackupRestoreSucceeded value)?  restoreSucceeded,TResult? Function( BackupCsvPreviewReady value)?  csvPreviewReady,TResult? Function( BackupCsvImported value)?  csvImported,TResult? Function( BackupCsvConfigSavedEffect value)?  csvConfigSaved,TResult? Function( BackupFailed value)?  failed,}){
final _that = this;
switch (_that) {
case BackupExportSucceeded() when exportSucceeded != null:
return exportSucceeded(_that);case BackupRestoreSucceeded() when restoreSucceeded != null:
return restoreSucceeded(_that);case BackupCsvPreviewReady() when csvPreviewReady != null:
return csvPreviewReady(_that);case BackupCsvImported() when csvImported != null:
return csvImported(_that);case BackupCsvConfigSavedEffect() when csvConfigSaved != null:
return csvConfigSaved(_that);case BackupFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  exportSucceeded,TResult Function( int count)?  restoreSucceeded,TResult Function( CsvImportPreviewEntity preview)?  csvPreviewReady,TResult Function( CsvImportResultEntity result)?  csvImported,TResult Function()?  csvConfigSaved,TResult Function( String message)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupExportSucceeded() when exportSucceeded != null:
return exportSucceeded();case BackupRestoreSucceeded() when restoreSucceeded != null:
return restoreSucceeded(_that.count);case BackupCsvPreviewReady() when csvPreviewReady != null:
return csvPreviewReady(_that.preview);case BackupCsvImported() when csvImported != null:
return csvImported(_that.result);case BackupCsvConfigSavedEffect() when csvConfigSaved != null:
return csvConfigSaved();case BackupFailed() when failed != null:
return failed(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  exportSucceeded,required TResult Function( int count)  restoreSucceeded,required TResult Function( CsvImportPreviewEntity preview)  csvPreviewReady,required TResult Function( CsvImportResultEntity result)  csvImported,required TResult Function()  csvConfigSaved,required TResult Function( String message)  failed,}) {final _that = this;
switch (_that) {
case BackupExportSucceeded():
return exportSucceeded();case BackupRestoreSucceeded():
return restoreSucceeded(_that.count);case BackupCsvPreviewReady():
return csvPreviewReady(_that.preview);case BackupCsvImported():
return csvImported(_that.result);case BackupCsvConfigSavedEffect():
return csvConfigSaved();case BackupFailed():
return failed(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  exportSucceeded,TResult? Function( int count)?  restoreSucceeded,TResult? Function( CsvImportPreviewEntity preview)?  csvPreviewReady,TResult? Function( CsvImportResultEntity result)?  csvImported,TResult? Function()?  csvConfigSaved,TResult? Function( String message)?  failed,}) {final _that = this;
switch (_that) {
case BackupExportSucceeded() when exportSucceeded != null:
return exportSucceeded();case BackupRestoreSucceeded() when restoreSucceeded != null:
return restoreSucceeded(_that.count);case BackupCsvPreviewReady() when csvPreviewReady != null:
return csvPreviewReady(_that.preview);case BackupCsvImported() when csvImported != null:
return csvImported(_that.result);case BackupCsvConfigSavedEffect() when csvConfigSaved != null:
return csvConfigSaved();case BackupFailed() when failed != null:
return failed(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class BackupExportSucceeded implements BackupEffect {
  const BackupExportSucceeded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupExportSucceeded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEffect.exportSucceeded()';
}


}




/// @nodoc


class BackupRestoreSucceeded implements BackupEffect {
  const BackupRestoreSucceeded(this.count);
  

 final  int count;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupRestoreSucceededCopyWith<BackupRestoreSucceeded> get copyWith => _$BackupRestoreSucceededCopyWithImpl<BackupRestoreSucceeded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupRestoreSucceeded&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'BackupEffect.restoreSucceeded(count: $count)';
}


}

/// @nodoc
abstract mixin class $BackupRestoreSucceededCopyWith<$Res> implements $BackupEffectCopyWith<$Res> {
  factory $BackupRestoreSucceededCopyWith(BackupRestoreSucceeded value, $Res Function(BackupRestoreSucceeded) _then) = _$BackupRestoreSucceededCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$BackupRestoreSucceededCopyWithImpl<$Res>
    implements $BackupRestoreSucceededCopyWith<$Res> {
  _$BackupRestoreSucceededCopyWithImpl(this._self, this._then);

  final BackupRestoreSucceeded _self;
  final $Res Function(BackupRestoreSucceeded) _then;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(BackupRestoreSucceeded(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupCsvPreviewReady implements BackupEffect {
  const BackupCsvPreviewReady(this.preview);
  

 final  CsvImportPreviewEntity preview;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupCsvPreviewReadyCopyWith<BackupCsvPreviewReady> get copyWith => _$BackupCsvPreviewReadyCopyWithImpl<BackupCsvPreviewReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvPreviewReady&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'BackupEffect.csvPreviewReady(preview: $preview)';
}


}

/// @nodoc
abstract mixin class $BackupCsvPreviewReadyCopyWith<$Res> implements $BackupEffectCopyWith<$Res> {
  factory $BackupCsvPreviewReadyCopyWith(BackupCsvPreviewReady value, $Res Function(BackupCsvPreviewReady) _then) = _$BackupCsvPreviewReadyCopyWithImpl;
@useResult
$Res call({
 CsvImportPreviewEntity preview
});




}
/// @nodoc
class _$BackupCsvPreviewReadyCopyWithImpl<$Res>
    implements $BackupCsvPreviewReadyCopyWith<$Res> {
  _$BackupCsvPreviewReadyCopyWithImpl(this._self, this._then);

  final BackupCsvPreviewReady _self;
  final $Res Function(BackupCsvPreviewReady) _then;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? preview = null,}) {
  return _then(BackupCsvPreviewReady(
null == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as CsvImportPreviewEntity,
  ));
}


}

/// @nodoc


class BackupCsvImported implements BackupEffect {
  const BackupCsvImported(this.result);
  

 final  CsvImportResultEntity result;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupCsvImportedCopyWith<BackupCsvImported> get copyWith => _$BackupCsvImportedCopyWithImpl<BackupCsvImported>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvImported&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,result);
}

@override
String toString() {
    return 'BackupEffect.csvImported(result: $result)';
}


}

/// @nodoc
abstract mixin class $BackupCsvImportedCopyWith<$Res> implements $BackupEffectCopyWith<$Res> {
  factory $BackupCsvImportedCopyWith(BackupCsvImported value, $Res Function(BackupCsvImported) _then) = _$BackupCsvImportedCopyWithImpl;
@useResult
$Res call({
 CsvImportResultEntity result
});




}
/// @nodoc
class _$BackupCsvImportedCopyWithImpl<$Res>
    implements $BackupCsvImportedCopyWith<$Res> {
  _$BackupCsvImportedCopyWithImpl(this._self, this._then);

  final BackupCsvImported _self;
  final $Res Function(BackupCsvImported) _then;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,}) {
  return _then(BackupCsvImported(
null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as CsvImportResultEntity,
  ));
}


}

/// @nodoc


class BackupCsvConfigSavedEffect implements BackupEffect {
  const BackupCsvConfigSavedEffect();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCsvConfigSavedEffect);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEffect.csvConfigSaved()';
}


}




/// @nodoc


class BackupFailed implements BackupEffect {
  const BackupFailed(this.message);
  

 final  String message;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupFailedCopyWith<BackupFailed> get copyWith => _$BackupFailedCopyWithImpl<BackupFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'BackupEffect.failed(message: $message)';
}


}

/// @nodoc
abstract mixin class $BackupFailedCopyWith<$Res> implements $BackupEffectCopyWith<$Res> {
  factory $BackupFailedCopyWith(BackupFailed value, $Res Function(BackupFailed) _then) = _$BackupFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$BackupFailedCopyWithImpl<$Res>
    implements $BackupFailedCopyWith<$Res> {
  _$BackupFailedCopyWithImpl(this._self, this._then);

  final BackupFailed _self;
  final $Res Function(BackupFailed) _then;

/// Create a copy of BackupEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(BackupFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BackupState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupState()';
}


}

/// @nodoc
class $BackupStateCopyWith<$Res>  {
$BackupStateCopyWith(BackupState _, $Res Function(BackupState) __);
}


/// Adds pattern-matching-related methods to [BackupState].
extension BackupStatePatterns on BackupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupInitial value)?  initial,TResult Function( BackupLoading value)?  loading,TResult Function( BackupLoaded value)?  loaded,TResult Function( BackupError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial(_that);case BackupLoading() when loading != null:
return loading(_that);case BackupLoaded() when loaded != null:
return loaded(_that);case BackupError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupInitial value)  initial,required TResult Function( BackupLoading value)  loading,required TResult Function( BackupLoaded value)  loaded,required TResult Function( BackupError value)  error,}){
final _that = this;
switch (_that) {
case BackupInitial():
return initial(_that);case BackupLoading():
return loading(_that);case BackupLoaded():
return loaded(_that);case BackupError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupInitial value)?  initial,TResult? Function( BackupLoading value)?  loading,TResult? Function( BackupLoaded value)?  loaded,TResult? Function( BackupError value)?  error,}){
final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial(_that);case BackupLoading() when loading != null:
return loading(_that);case BackupLoaded() when loaded != null:
return loaded(_that);case BackupError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( BackupSummaryEntity summary,  CsvImportConfig? csvConfig,  BackupActivity activity,  String? pendingCsvRaw,  BackupEffect? effect)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial();case BackupLoading() when loading != null:
return loading();case BackupLoaded() when loaded != null:
return loaded(_that.summary,_that.csvConfig,_that.activity,_that.pendingCsvRaw,_that.effect);case BackupError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( BackupSummaryEntity summary,  CsvImportConfig? csvConfig,  BackupActivity activity,  String? pendingCsvRaw,  BackupEffect? effect)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case BackupInitial():
return initial();case BackupLoading():
return loading();case BackupLoaded():
return loaded(_that.summary,_that.csvConfig,_that.activity,_that.pendingCsvRaw,_that.effect);case BackupError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( BackupSummaryEntity summary,  CsvImportConfig? csvConfig,  BackupActivity activity,  String? pendingCsvRaw,  BackupEffect? effect)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial();case BackupLoading() when loading != null:
return loading();case BackupLoaded() when loaded != null:
return loaded(_that.summary,_that.csvConfig,_that.activity,_that.pendingCsvRaw,_that.effect);case BackupError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class BackupInitial implements BackupState {
  const BackupInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupState.initial()';
}


}




/// @nodoc


class BackupLoading implements BackupState {
  const BackupLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupState.loading()';
}


}




/// @nodoc


class BackupLoaded implements BackupState {
  const BackupLoaded({required this.summary, this.csvConfig, this.activity = BackupActivity.idle, this.pendingCsvRaw, this.effect});
  

 final  BackupSummaryEntity summary;
 final  CsvImportConfig? csvConfig;
@JsonKey() final  BackupActivity activity;
 final  String? pendingCsvRaw;
 final  BackupEffect? effect;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupLoadedCopyWith<BackupLoaded> get copyWith => _$BackupLoadedCopyWithImpl<BackupLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupLoaded&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.csvConfig, csvConfig) || other.csvConfig == csvConfig)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.pendingCsvRaw, pendingCsvRaw) || other.pendingCsvRaw == pendingCsvRaw)&&(identical(other.effect, effect) || other.effect == effect));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,csvConfig,activity,pendingCsvRaw,effect);
}

@override
String toString() {
    return 'BackupState.loaded(summary: $summary, csvConfig: $csvConfig, activity: $activity, pendingCsvRaw: $pendingCsvRaw, effect: $effect)';
}


}

/// @nodoc
abstract mixin class $BackupLoadedCopyWith<$Res> implements $BackupStateCopyWith<$Res> {
  factory $BackupLoadedCopyWith(BackupLoaded value, $Res Function(BackupLoaded) _then) = _$BackupLoadedCopyWithImpl;
@useResult
$Res call({
 BackupSummaryEntity summary, CsvImportConfig? csvConfig, BackupActivity activity, String? pendingCsvRaw, BackupEffect? effect
});


$BackupSummaryEntityCopyWith<$Res> get summary;$BackupEffectCopyWith<$Res>? get effect;

}
/// @nodoc
class _$BackupLoadedCopyWithImpl<$Res>
    implements $BackupLoadedCopyWith<$Res> {
  _$BackupLoadedCopyWithImpl(this._self, this._then);

  final BackupLoaded _self;
  final $Res Function(BackupLoaded) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? csvConfig = freezed,Object? activity = null,Object? pendingCsvRaw = freezed,Object? effect = freezed,}) {
  return _then(BackupLoaded(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BackupSummaryEntity,csvConfig: freezed == csvConfig ? _self.csvConfig : csvConfig // ignore: cast_nullable_to_non_nullable
as CsvImportConfig?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as BackupActivity,pendingCsvRaw: freezed == pendingCsvRaw ? _self.pendingCsvRaw : pendingCsvRaw // ignore: cast_nullable_to_non_nullable
as String?,effect: freezed == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as BackupEffect?,
  ));
}

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupSummaryEntityCopyWith<$Res> get summary {
  
  return $BackupSummaryEntityCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupEffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
    return null;
  }

  return $BackupEffectCopyWith<$Res>(_self.effect!, (value) {
    return _then(_self.copyWith(effect: value));
  });
}
}

/// @nodoc


class BackupError implements BackupState {
  const BackupError(this.message);
  

 final  String message;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupErrorCopyWith<BackupError> get copyWith => _$BackupErrorCopyWithImpl<BackupError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'BackupState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $BackupErrorCopyWith<$Res> implements $BackupStateCopyWith<$Res> {
  factory $BackupErrorCopyWith(BackupError value, $Res Function(BackupError) _then) = _$BackupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$BackupErrorCopyWithImpl<$Res>
    implements $BackupErrorCopyWith<$Res> {
  _$BackupErrorCopyWithImpl(this._self, this._then);

  final BackupError _self;
  final $Res Function(BackupError) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(BackupError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
