// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transactions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsState()';
}


}

/// @nodoc
class $TransactionsStateCopyWith<$Res>  {
$TransactionsStateCopyWith(TransactionsState _, $Res Function(TransactionsState) __);
}


/// Adds pattern-matching-related methods to [TransactionsState].
extension TransactionsStatePatterns on TransactionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionsInitial value)?  initial,TResult Function( TransactionsLoading value)?  loading,TResult Function( TransactionsLoaded value)?  loaded,TResult Function( TransactionsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionsInitial() when initial != null:
return initial(_that);case TransactionsLoading() when loading != null:
return loading(_that);case TransactionsLoaded() when loaded != null:
return loaded(_that);case TransactionsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionsInitial value)  initial,required TResult Function( TransactionsLoading value)  loading,required TResult Function( TransactionsLoaded value)  loaded,required TResult Function( TransactionsFailure value)  failure,}){
final _that = this;
switch (_that) {
case TransactionsInitial():
return initial(_that);case TransactionsLoading():
return loading(_that);case TransactionsLoaded():
return loaded(_that);case TransactionsFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionsInitial value)?  initial,TResult? Function( TransactionsLoading value)?  loading,TResult? Function( TransactionsLoaded value)?  loaded,TResult? Function( TransactionsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case TransactionsInitial() when initial != null:
return initial(_that);case TransactionsLoading() when loading != null:
return loading(_that);case TransactionsLoaded() when loaded != null:
return loaded(_that);case TransactionsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<TransactionEntity> transactions,  LedgerSummary? summary,  TransactionFilter filter,  bool hideBalances,  EditorDefaults? editorDefaults,  TransactionEntity? editingTransaction,  bool isSubmitting,  TransactionsEffect? effect)?  loaded,TResult Function( AppError error)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionsInitial() when initial != null:
return initial();case TransactionsLoading() when loading != null:
return loading();case TransactionsLoaded() when loaded != null:
return loaded(_that.transactions,_that.summary,_that.filter,_that.hideBalances,_that.editorDefaults,_that.editingTransaction,_that.isSubmitting,_that.effect);case TransactionsFailure() when failure != null:
return failure(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<TransactionEntity> transactions,  LedgerSummary? summary,  TransactionFilter filter,  bool hideBalances,  EditorDefaults? editorDefaults,  TransactionEntity? editingTransaction,  bool isSubmitting,  TransactionsEffect? effect)  loaded,required TResult Function( AppError error)  failure,}) {final _that = this;
switch (_that) {
case TransactionsInitial():
return initial();case TransactionsLoading():
return loading();case TransactionsLoaded():
return loaded(_that.transactions,_that.summary,_that.filter,_that.hideBalances,_that.editorDefaults,_that.editingTransaction,_that.isSubmitting,_that.effect);case TransactionsFailure():
return failure(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<TransactionEntity> transactions,  LedgerSummary? summary,  TransactionFilter filter,  bool hideBalances,  EditorDefaults? editorDefaults,  TransactionEntity? editingTransaction,  bool isSubmitting,  TransactionsEffect? effect)?  loaded,TResult? Function( AppError error)?  failure,}) {final _that = this;
switch (_that) {
case TransactionsInitial() when initial != null:
return initial();case TransactionsLoading() when loading != null:
return loading();case TransactionsLoaded() when loaded != null:
return loaded(_that.transactions,_that.summary,_that.filter,_that.hideBalances,_that.editorDefaults,_that.editingTransaction,_that.isSubmitting,_that.effect);case TransactionsFailure() when failure != null:
return failure(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class TransactionsInitial implements TransactionsState {
  const TransactionsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsState.initial()';
}


}




/// @nodoc


class TransactionsLoading implements TransactionsState {
  const TransactionsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsState.loading()';
}


}




/// @nodoc


class TransactionsLoaded implements TransactionsState {
  const TransactionsLoaded({ List<TransactionEntity> transactions = const <TransactionEntity>[], this.summary, this.filter = const TransactionFilter(), this.hideBalances = false, this.editorDefaults, this.editingTransaction, this.isSubmitting = false, this.effect}): _transactions = transactions;
  

 final  List<TransactionEntity> _transactions;
@JsonKey() List<TransactionEntity> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

 final  LedgerSummary? summary;
@JsonKey() final  TransactionFilter filter;
@JsonKey() final  bool hideBalances;
 final  EditorDefaults? editorDefaults;
 final  TransactionEntity? editingTransaction;
@JsonKey() final  bool isSubmitting;
 final  TransactionsEffect? effect;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionsLoadedCopyWith<TransactionsLoaded> get copyWith => _$TransactionsLoadedCopyWithImpl<TransactionsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsLoaded&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.hideBalances, hideBalances) || other.hideBalances == hideBalances)&&(identical(other.editorDefaults, editorDefaults) || other.editorDefaults == editorDefaults)&&(identical(other.editingTransaction, editingTransaction) || other.editingTransaction == editingTransaction)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.effect, effect) || other.effect == effect));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_transactions),summary,filter,hideBalances,editorDefaults,editingTransaction,isSubmitting,effect);
}

@override
String toString() {
    return 'TransactionsState.loaded(transactions: $transactions, summary: $summary, filter: $filter, hideBalances: $hideBalances, editorDefaults: $editorDefaults, editingTransaction: $editingTransaction, isSubmitting: $isSubmitting, effect: $effect)';
}


}

/// @nodoc
abstract mixin class $TransactionsLoadedCopyWith<$Res> implements $TransactionsStateCopyWith<$Res> {
  factory $TransactionsLoadedCopyWith(TransactionsLoaded value, $Res Function(TransactionsLoaded) _then) = _$TransactionsLoadedCopyWithImpl;
@useResult
$Res call({
 List<TransactionEntity> transactions, LedgerSummary? summary, TransactionFilter filter, bool hideBalances, EditorDefaults? editorDefaults, TransactionEntity? editingTransaction, bool isSubmitting, TransactionsEffect? effect
});


$LedgerSummaryCopyWith<$Res>? get summary;$TransactionFilterCopyWith<$Res> get filter;$EditorDefaultsCopyWith<$Res>? get editorDefaults;$TransactionEntityCopyWith<$Res>? get editingTransaction;

}
/// @nodoc
class _$TransactionsLoadedCopyWithImpl<$Res>
    implements $TransactionsLoadedCopyWith<$Res> {
  _$TransactionsLoadedCopyWithImpl(this._self, this._then);

  final TransactionsLoaded _self;
  final $Res Function(TransactionsLoaded) _then;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactions = null,Object? summary = freezed,Object? filter = null,Object? hideBalances = null,Object? editorDefaults = freezed,Object? editingTransaction = freezed,Object? isSubmitting = null,Object? effect = freezed,}) {
  return _then(TransactionsLoaded(
transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as LedgerSummary?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,hideBalances: null == hideBalances ? _self.hideBalances : hideBalances // ignore: cast_nullable_to_non_nullable
as bool,editorDefaults: freezed == editorDefaults ? _self.editorDefaults : editorDefaults // ignore: cast_nullable_to_non_nullable
as EditorDefaults?,editingTransaction: freezed == editingTransaction ? _self.editingTransaction : editingTransaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,effect: freezed == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as TransactionsEffect?,
  ));
}

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LedgerSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $LedgerSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EditorDefaultsCopyWith<$Res>? get editorDefaults {
    if (_self.editorDefaults == null) {
    return null;
  }

  return $EditorDefaultsCopyWith<$Res>(_self.editorDefaults!, (value) {
    return _then(_self.copyWith(editorDefaults: value));
  });
}/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<$Res>? get editingTransaction {
    if (_self.editingTransaction == null) {
    return null;
  }

  return $TransactionEntityCopyWith<$Res>(_self.editingTransaction!, (value) {
    return _then(_self.copyWith(editingTransaction: value));
  });
}
}

/// @nodoc


class TransactionsFailure implements TransactionsState {
  const TransactionsFailure(this.error);
  

 final  AppError error;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionsFailureCopyWith<TransactionsFailure> get copyWith => _$TransactionsFailureCopyWithImpl<TransactionsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsFailure&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'TransactionsState.failure(error: $error)';
}


}

/// @nodoc
abstract mixin class $TransactionsFailureCopyWith<$Res> implements $TransactionsStateCopyWith<$Res> {
  factory $TransactionsFailureCopyWith(TransactionsFailure value, $Res Function(TransactionsFailure) _then) = _$TransactionsFailureCopyWithImpl;
@useResult
$Res call({
 AppError error
});


$AppErrorCopyWith<$Res> get error;

}
/// @nodoc
class _$TransactionsFailureCopyWithImpl<$Res>
    implements $TransactionsFailureCopyWith<$Res> {
  _$TransactionsFailureCopyWithImpl(this._self, this._then);

  final TransactionsFailure _self;
  final $Res Function(TransactionsFailure) _then;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(TransactionsFailure(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,
  ));
}

/// Create a copy of TransactionsState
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
