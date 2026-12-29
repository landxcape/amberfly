// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transactions_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsEvent()';
}


}

/// @nodoc
class $TransactionsEventCopyWith<$Res>  {
$TransactionsEventCopyWith(TransactionsEvent _, $Res Function(TransactionsEvent) __);
}


/// Adds pattern-matching-related methods to [TransactionsEvent].
extension TransactionsEventPatterns on TransactionsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadLedgerEvent value)?  loadLedger,TResult Function( RefreshLedgerEvent value)?  refreshLedger,TResult Function( SearchChangedEvent value)?  searchChanged,TResult Function( TypeFilterChangedEvent value)?  typeFilterChanged,TResult Function( AccountFilterChangedEvent value)?  accountFilterChanged,TResult Function( CategoryFilterChangedEvent value)?  categoryFilterChanged,TResult Function( MonthFilterChangedEvent value)?  monthFilterChanged,TResult Function( PendingOnlyFilterChangedEvent value)?  pendingOnlyFilterChanged,TResult Function( ClearFiltersEvent value)?  clearFilters,TResult Function( ToggleHideBalancesEvent value)?  toggleHideBalances,TResult Function( LoadEditorEvent value)?  loadEditor,TResult Function( SaveTransactionEvent value)?  saveTransaction,TResult Function( DeleteTransactionEvent value)?  deleteTransaction,TResult Function( RestoreTransactionEvent value)?  restoreTransaction,TResult Function( TransactionsEffectClearedEvent value)?  effectCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadLedgerEvent() when loadLedger != null:
return loadLedger(_that);case RefreshLedgerEvent() when refreshLedger != null:
return refreshLedger(_that);case SearchChangedEvent() when searchChanged != null:
return searchChanged(_that);case TypeFilterChangedEvent() when typeFilterChanged != null:
return typeFilterChanged(_that);case AccountFilterChangedEvent() when accountFilterChanged != null:
return accountFilterChanged(_that);case CategoryFilterChangedEvent() when categoryFilterChanged != null:
return categoryFilterChanged(_that);case MonthFilterChangedEvent() when monthFilterChanged != null:
return monthFilterChanged(_that);case PendingOnlyFilterChangedEvent() when pendingOnlyFilterChanged != null:
return pendingOnlyFilterChanged(_that);case ClearFiltersEvent() when clearFilters != null:
return clearFilters(_that);case ToggleHideBalancesEvent() when toggleHideBalances != null:
return toggleHideBalances(_that);case LoadEditorEvent() when loadEditor != null:
return loadEditor(_that);case SaveTransactionEvent() when saveTransaction != null:
return saveTransaction(_that);case DeleteTransactionEvent() when deleteTransaction != null:
return deleteTransaction(_that);case RestoreTransactionEvent() when restoreTransaction != null:
return restoreTransaction(_that);case TransactionsEffectClearedEvent() when effectCleared != null:
return effectCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadLedgerEvent value)  loadLedger,required TResult Function( RefreshLedgerEvent value)  refreshLedger,required TResult Function( SearchChangedEvent value)  searchChanged,required TResult Function( TypeFilterChangedEvent value)  typeFilterChanged,required TResult Function( AccountFilterChangedEvent value)  accountFilterChanged,required TResult Function( CategoryFilterChangedEvent value)  categoryFilterChanged,required TResult Function( MonthFilterChangedEvent value)  monthFilterChanged,required TResult Function( PendingOnlyFilterChangedEvent value)  pendingOnlyFilterChanged,required TResult Function( ClearFiltersEvent value)  clearFilters,required TResult Function( ToggleHideBalancesEvent value)  toggleHideBalances,required TResult Function( LoadEditorEvent value)  loadEditor,required TResult Function( SaveTransactionEvent value)  saveTransaction,required TResult Function( DeleteTransactionEvent value)  deleteTransaction,required TResult Function( RestoreTransactionEvent value)  restoreTransaction,required TResult Function( TransactionsEffectClearedEvent value)  effectCleared,}){
final _that = this;
switch (_that) {
case LoadLedgerEvent():
return loadLedger(_that);case RefreshLedgerEvent():
return refreshLedger(_that);case SearchChangedEvent():
return searchChanged(_that);case TypeFilterChangedEvent():
return typeFilterChanged(_that);case AccountFilterChangedEvent():
return accountFilterChanged(_that);case CategoryFilterChangedEvent():
return categoryFilterChanged(_that);case MonthFilterChangedEvent():
return monthFilterChanged(_that);case PendingOnlyFilterChangedEvent():
return pendingOnlyFilterChanged(_that);case ClearFiltersEvent():
return clearFilters(_that);case ToggleHideBalancesEvent():
return toggleHideBalances(_that);case LoadEditorEvent():
return loadEditor(_that);case SaveTransactionEvent():
return saveTransaction(_that);case DeleteTransactionEvent():
return deleteTransaction(_that);case RestoreTransactionEvent():
return restoreTransaction(_that);case TransactionsEffectClearedEvent():
return effectCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadLedgerEvent value)?  loadLedger,TResult? Function( RefreshLedgerEvent value)?  refreshLedger,TResult? Function( SearchChangedEvent value)?  searchChanged,TResult? Function( TypeFilterChangedEvent value)?  typeFilterChanged,TResult? Function( AccountFilterChangedEvent value)?  accountFilterChanged,TResult? Function( CategoryFilterChangedEvent value)?  categoryFilterChanged,TResult? Function( MonthFilterChangedEvent value)?  monthFilterChanged,TResult? Function( PendingOnlyFilterChangedEvent value)?  pendingOnlyFilterChanged,TResult? Function( ClearFiltersEvent value)?  clearFilters,TResult? Function( ToggleHideBalancesEvent value)?  toggleHideBalances,TResult? Function( LoadEditorEvent value)?  loadEditor,TResult? Function( SaveTransactionEvent value)?  saveTransaction,TResult? Function( DeleteTransactionEvent value)?  deleteTransaction,TResult? Function( RestoreTransactionEvent value)?  restoreTransaction,TResult? Function( TransactionsEffectClearedEvent value)?  effectCleared,}){
final _that = this;
switch (_that) {
case LoadLedgerEvent() when loadLedger != null:
return loadLedger(_that);case RefreshLedgerEvent() when refreshLedger != null:
return refreshLedger(_that);case SearchChangedEvent() when searchChanged != null:
return searchChanged(_that);case TypeFilterChangedEvent() when typeFilterChanged != null:
return typeFilterChanged(_that);case AccountFilterChangedEvent() when accountFilterChanged != null:
return accountFilterChanged(_that);case CategoryFilterChangedEvent() when categoryFilterChanged != null:
return categoryFilterChanged(_that);case MonthFilterChangedEvent() when monthFilterChanged != null:
return monthFilterChanged(_that);case PendingOnlyFilterChangedEvent() when pendingOnlyFilterChanged != null:
return pendingOnlyFilterChanged(_that);case ClearFiltersEvent() when clearFilters != null:
return clearFilters(_that);case ToggleHideBalancesEvent() when toggleHideBalances != null:
return toggleHideBalances(_that);case LoadEditorEvent() when loadEditor != null:
return loadEditor(_that);case SaveTransactionEvent() when saveTransaction != null:
return saveTransaction(_that);case DeleteTransactionEvent() when deleteTransaction != null:
return deleteTransaction(_that);case RestoreTransactionEvent() when restoreTransaction != null:
return restoreTransaction(_that);case TransactionsEffectClearedEvent() when effectCleared != null:
return effectCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool initialHideBalances)?  loadLedger,TResult Function()?  refreshLedger,TResult Function( String query)?  searchChanged,TResult Function( String? type)?  typeFilterChanged,TResult Function( String? accountId)?  accountFilterChanged,TResult Function( String? categoryId)?  categoryFilterChanged,TResult Function( DateTime? month)?  monthFilterChanged,TResult Function( bool pendingOnly)?  pendingOnlyFilterChanged,TResult Function()?  clearFilters,TResult Function()?  toggleHideBalances,TResult Function( String? transactionId,  String? duplicateFromId)?  loadEditor,TResult Function( String? transactionId,  TransactionDraft draft)?  saveTransaction,TResult Function( String localId)?  deleteTransaction,TResult Function( String localId)?  restoreTransaction,TResult Function()?  effectCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadLedgerEvent() when loadLedger != null:
return loadLedger(_that.initialHideBalances);case RefreshLedgerEvent() when refreshLedger != null:
return refreshLedger();case SearchChangedEvent() when searchChanged != null:
return searchChanged(_that.query);case TypeFilterChangedEvent() when typeFilterChanged != null:
return typeFilterChanged(_that.type);case AccountFilterChangedEvent() when accountFilterChanged != null:
return accountFilterChanged(_that.accountId);case CategoryFilterChangedEvent() when categoryFilterChanged != null:
return categoryFilterChanged(_that.categoryId);case MonthFilterChangedEvent() when monthFilterChanged != null:
return monthFilterChanged(_that.month);case PendingOnlyFilterChangedEvent() when pendingOnlyFilterChanged != null:
return pendingOnlyFilterChanged(_that.pendingOnly);case ClearFiltersEvent() when clearFilters != null:
return clearFilters();case ToggleHideBalancesEvent() when toggleHideBalances != null:
return toggleHideBalances();case LoadEditorEvent() when loadEditor != null:
return loadEditor(_that.transactionId,_that.duplicateFromId);case SaveTransactionEvent() when saveTransaction != null:
return saveTransaction(_that.transactionId,_that.draft);case DeleteTransactionEvent() when deleteTransaction != null:
return deleteTransaction(_that.localId);case RestoreTransactionEvent() when restoreTransaction != null:
return restoreTransaction(_that.localId);case TransactionsEffectClearedEvent() when effectCleared != null:
return effectCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool initialHideBalances)  loadLedger,required TResult Function()  refreshLedger,required TResult Function( String query)  searchChanged,required TResult Function( String? type)  typeFilterChanged,required TResult Function( String? accountId)  accountFilterChanged,required TResult Function( String? categoryId)  categoryFilterChanged,required TResult Function( DateTime? month)  monthFilterChanged,required TResult Function( bool pendingOnly)  pendingOnlyFilterChanged,required TResult Function()  clearFilters,required TResult Function()  toggleHideBalances,required TResult Function( String? transactionId,  String? duplicateFromId)  loadEditor,required TResult Function( String? transactionId,  TransactionDraft draft)  saveTransaction,required TResult Function( String localId)  deleteTransaction,required TResult Function( String localId)  restoreTransaction,required TResult Function()  effectCleared,}) {final _that = this;
switch (_that) {
case LoadLedgerEvent():
return loadLedger(_that.initialHideBalances);case RefreshLedgerEvent():
return refreshLedger();case SearchChangedEvent():
return searchChanged(_that.query);case TypeFilterChangedEvent():
return typeFilterChanged(_that.type);case AccountFilterChangedEvent():
return accountFilterChanged(_that.accountId);case CategoryFilterChangedEvent():
return categoryFilterChanged(_that.categoryId);case MonthFilterChangedEvent():
return monthFilterChanged(_that.month);case PendingOnlyFilterChangedEvent():
return pendingOnlyFilterChanged(_that.pendingOnly);case ClearFiltersEvent():
return clearFilters();case ToggleHideBalancesEvent():
return toggleHideBalances();case LoadEditorEvent():
return loadEditor(_that.transactionId,_that.duplicateFromId);case SaveTransactionEvent():
return saveTransaction(_that.transactionId,_that.draft);case DeleteTransactionEvent():
return deleteTransaction(_that.localId);case RestoreTransactionEvent():
return restoreTransaction(_that.localId);case TransactionsEffectClearedEvent():
return effectCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool initialHideBalances)?  loadLedger,TResult? Function()?  refreshLedger,TResult? Function( String query)?  searchChanged,TResult? Function( String? type)?  typeFilterChanged,TResult? Function( String? accountId)?  accountFilterChanged,TResult? Function( String? categoryId)?  categoryFilterChanged,TResult? Function( DateTime? month)?  monthFilterChanged,TResult? Function( bool pendingOnly)?  pendingOnlyFilterChanged,TResult? Function()?  clearFilters,TResult? Function()?  toggleHideBalances,TResult? Function( String? transactionId,  String? duplicateFromId)?  loadEditor,TResult? Function( String? transactionId,  TransactionDraft draft)?  saveTransaction,TResult? Function( String localId)?  deleteTransaction,TResult? Function( String localId)?  restoreTransaction,TResult? Function()?  effectCleared,}) {final _that = this;
switch (_that) {
case LoadLedgerEvent() when loadLedger != null:
return loadLedger(_that.initialHideBalances);case RefreshLedgerEvent() when refreshLedger != null:
return refreshLedger();case SearchChangedEvent() when searchChanged != null:
return searchChanged(_that.query);case TypeFilterChangedEvent() when typeFilterChanged != null:
return typeFilterChanged(_that.type);case AccountFilterChangedEvent() when accountFilterChanged != null:
return accountFilterChanged(_that.accountId);case CategoryFilterChangedEvent() when categoryFilterChanged != null:
return categoryFilterChanged(_that.categoryId);case MonthFilterChangedEvent() when monthFilterChanged != null:
return monthFilterChanged(_that.month);case PendingOnlyFilterChangedEvent() when pendingOnlyFilterChanged != null:
return pendingOnlyFilterChanged(_that.pendingOnly);case ClearFiltersEvent() when clearFilters != null:
return clearFilters();case ToggleHideBalancesEvent() when toggleHideBalances != null:
return toggleHideBalances();case LoadEditorEvent() when loadEditor != null:
return loadEditor(_that.transactionId,_that.duplicateFromId);case SaveTransactionEvent() when saveTransaction != null:
return saveTransaction(_that.transactionId,_that.draft);case DeleteTransactionEvent() when deleteTransaction != null:
return deleteTransaction(_that.localId);case RestoreTransactionEvent() when restoreTransaction != null:
return restoreTransaction(_that.localId);case TransactionsEffectClearedEvent() when effectCleared != null:
return effectCleared();case _:
  return null;

}
}

}

/// @nodoc


class LoadLedgerEvent implements TransactionsEvent {
  const LoadLedgerEvent({this.initialHideBalances = false});
  

@JsonKey() final  bool initialHideBalances;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadLedgerEventCopyWith<LoadLedgerEvent> get copyWith => _$LoadLedgerEventCopyWithImpl<LoadLedgerEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadLedgerEvent&&(identical(other.initialHideBalances, initialHideBalances) || other.initialHideBalances == initialHideBalances));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialHideBalances);
}

@override
String toString() {
    return 'TransactionsEvent.loadLedger(initialHideBalances: $initialHideBalances)';
}


}

/// @nodoc
abstract mixin class $LoadLedgerEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $LoadLedgerEventCopyWith(LoadLedgerEvent value, $Res Function(LoadLedgerEvent) _then) = _$LoadLedgerEventCopyWithImpl;
@useResult
$Res call({
 bool initialHideBalances
});




}
/// @nodoc
class _$LoadLedgerEventCopyWithImpl<$Res>
    implements $LoadLedgerEventCopyWith<$Res> {
  _$LoadLedgerEventCopyWithImpl(this._self, this._then);

  final LoadLedgerEvent _self;
  final $Res Function(LoadLedgerEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? initialHideBalances = null,}) {
  return _then(LoadLedgerEvent(
initialHideBalances: null == initialHideBalances ? _self.initialHideBalances : initialHideBalances // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class RefreshLedgerEvent implements TransactionsEvent {
  const RefreshLedgerEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshLedgerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsEvent.refreshLedger()';
}


}




/// @nodoc


class SearchChangedEvent implements TransactionsEvent {
  const SearchChangedEvent(this.query);
  

 final  String query;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchChangedEventCopyWith<SearchChangedEvent> get copyWith => _$SearchChangedEventCopyWithImpl<SearchChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchChangedEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'TransactionsEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchChangedEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $SearchChangedEventCopyWith(SearchChangedEvent value, $Res Function(SearchChangedEvent) _then) = _$SearchChangedEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchChangedEventCopyWithImpl<$Res>
    implements $SearchChangedEventCopyWith<$Res> {
  _$SearchChangedEventCopyWithImpl(this._self, this._then);

  final SearchChangedEvent _self;
  final $Res Function(SearchChangedEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchChangedEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TypeFilterChangedEvent implements TransactionsEvent {
  const TypeFilterChangedEvent(this.type);
  

 final  String? type;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypeFilterChangedEventCopyWith<TypeFilterChangedEvent> get copyWith => _$TypeFilterChangedEventCopyWithImpl<TypeFilterChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TypeFilterChangedEvent&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString() {
    return 'TransactionsEvent.typeFilterChanged(type: $type)';
}


}

/// @nodoc
abstract mixin class $TypeFilterChangedEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $TypeFilterChangedEventCopyWith(TypeFilterChangedEvent value, $Res Function(TypeFilterChangedEvent) _then) = _$TypeFilterChangedEventCopyWithImpl;
@useResult
$Res call({
 String? type
});




}
/// @nodoc
class _$TypeFilterChangedEventCopyWithImpl<$Res>
    implements $TypeFilterChangedEventCopyWith<$Res> {
  _$TypeFilterChangedEventCopyWithImpl(this._self, this._then);

  final TypeFilterChangedEvent _self;
  final $Res Function(TypeFilterChangedEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = freezed,}) {
  return _then(TypeFilterChangedEvent(
freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class AccountFilterChangedEvent implements TransactionsEvent {
  const AccountFilterChangedEvent(this.accountId);
  

 final  String? accountId;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountFilterChangedEventCopyWith<AccountFilterChangedEvent> get copyWith => _$AccountFilterChangedEventCopyWithImpl<AccountFilterChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFilterChangedEvent&&(identical(other.accountId, accountId) || other.accountId == accountId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,accountId);
}

@override
String toString() {
    return 'TransactionsEvent.accountFilterChanged(accountId: $accountId)';
}


}

/// @nodoc
abstract mixin class $AccountFilterChangedEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $AccountFilterChangedEventCopyWith(AccountFilterChangedEvent value, $Res Function(AccountFilterChangedEvent) _then) = _$AccountFilterChangedEventCopyWithImpl;
@useResult
$Res call({
 String? accountId
});




}
/// @nodoc
class _$AccountFilterChangedEventCopyWithImpl<$Res>
    implements $AccountFilterChangedEventCopyWith<$Res> {
  _$AccountFilterChangedEventCopyWithImpl(this._self, this._then);

  final AccountFilterChangedEvent _self;
  final $Res Function(AccountFilterChangedEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountId = freezed,}) {
  return _then(AccountFilterChangedEvent(
freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class CategoryFilterChangedEvent implements TransactionsEvent {
  const CategoryFilterChangedEvent(this.categoryId);
  

 final  String? categoryId;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryFilterChangedEventCopyWith<CategoryFilterChangedEvent> get copyWith => _$CategoryFilterChangedEventCopyWithImpl<CategoryFilterChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFilterChangedEvent&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId);
}

@override
String toString() {
    return 'TransactionsEvent.categoryFilterChanged(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $CategoryFilterChangedEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $CategoryFilterChangedEventCopyWith(CategoryFilterChangedEvent value, $Res Function(CategoryFilterChangedEvent) _then) = _$CategoryFilterChangedEventCopyWithImpl;
@useResult
$Res call({
 String? categoryId
});




}
/// @nodoc
class _$CategoryFilterChangedEventCopyWithImpl<$Res>
    implements $CategoryFilterChangedEventCopyWith<$Res> {
  _$CategoryFilterChangedEventCopyWithImpl(this._self, this._then);

  final CategoryFilterChangedEvent _self;
  final $Res Function(CategoryFilterChangedEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,}) {
  return _then(CategoryFilterChangedEvent(
freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class MonthFilterChangedEvent implements TransactionsEvent {
  const MonthFilterChangedEvent(this.month);
  

 final  DateTime? month;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthFilterChangedEventCopyWith<MonthFilterChangedEvent> get copyWith => _$MonthFilterChangedEventCopyWithImpl<MonthFilterChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthFilterChangedEvent&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month);
}

@override
String toString() {
    return 'TransactionsEvent.monthFilterChanged(month: $month)';
}


}

/// @nodoc
abstract mixin class $MonthFilterChangedEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $MonthFilterChangedEventCopyWith(MonthFilterChangedEvent value, $Res Function(MonthFilterChangedEvent) _then) = _$MonthFilterChangedEventCopyWithImpl;
@useResult
$Res call({
 DateTime? month
});




}
/// @nodoc
class _$MonthFilterChangedEventCopyWithImpl<$Res>
    implements $MonthFilterChangedEventCopyWith<$Res> {
  _$MonthFilterChangedEventCopyWithImpl(this._self, this._then);

  final MonthFilterChangedEvent _self;
  final $Res Function(MonthFilterChangedEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? month = freezed,}) {
  return _then(MonthFilterChangedEvent(
freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class PendingOnlyFilterChangedEvent implements TransactionsEvent {
  const PendingOnlyFilterChangedEvent(this.pendingOnly);
  

 final  bool pendingOnly;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingOnlyFilterChangedEventCopyWith<PendingOnlyFilterChangedEvent> get copyWith => _$PendingOnlyFilterChangedEventCopyWithImpl<PendingOnlyFilterChangedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingOnlyFilterChangedEvent&&(identical(other.pendingOnly, pendingOnly) || other.pendingOnly == pendingOnly));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pendingOnly);
}

@override
String toString() {
    return 'TransactionsEvent.pendingOnlyFilterChanged(pendingOnly: $pendingOnly)';
}


}

/// @nodoc
abstract mixin class $PendingOnlyFilterChangedEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $PendingOnlyFilterChangedEventCopyWith(PendingOnlyFilterChangedEvent value, $Res Function(PendingOnlyFilterChangedEvent) _then) = _$PendingOnlyFilterChangedEventCopyWithImpl;
@useResult
$Res call({
 bool pendingOnly
});




}
/// @nodoc
class _$PendingOnlyFilterChangedEventCopyWithImpl<$Res>
    implements $PendingOnlyFilterChangedEventCopyWith<$Res> {
  _$PendingOnlyFilterChangedEventCopyWithImpl(this._self, this._then);

  final PendingOnlyFilterChangedEvent _self;
  final $Res Function(PendingOnlyFilterChangedEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pendingOnly = null,}) {
  return _then(PendingOnlyFilterChangedEvent(
null == pendingOnly ? _self.pendingOnly : pendingOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ClearFiltersEvent implements TransactionsEvent {
  const ClearFiltersEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearFiltersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsEvent.clearFilters()';
}


}




/// @nodoc


class ToggleHideBalancesEvent implements TransactionsEvent {
  const ToggleHideBalancesEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleHideBalancesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsEvent.toggleHideBalances()';
}


}




/// @nodoc


class LoadEditorEvent implements TransactionsEvent {
  const LoadEditorEvent({this.transactionId, this.duplicateFromId});
  

 final  String? transactionId;
 final  String? duplicateFromId;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadEditorEventCopyWith<LoadEditorEvent> get copyWith => _$LoadEditorEventCopyWithImpl<LoadEditorEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadEditorEvent&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.duplicateFromId, duplicateFromId) || other.duplicateFromId == duplicateFromId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transactionId,duplicateFromId);
}

@override
String toString() {
    return 'TransactionsEvent.loadEditor(transactionId: $transactionId, duplicateFromId: $duplicateFromId)';
}


}

/// @nodoc
abstract mixin class $LoadEditorEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $LoadEditorEventCopyWith(LoadEditorEvent value, $Res Function(LoadEditorEvent) _then) = _$LoadEditorEventCopyWithImpl;
@useResult
$Res call({
 String? transactionId, String? duplicateFromId
});




}
/// @nodoc
class _$LoadEditorEventCopyWithImpl<$Res>
    implements $LoadEditorEventCopyWith<$Res> {
  _$LoadEditorEventCopyWithImpl(this._self, this._then);

  final LoadEditorEvent _self;
  final $Res Function(LoadEditorEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactionId = freezed,Object? duplicateFromId = freezed,}) {
  return _then(LoadEditorEvent(
transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,duplicateFromId: freezed == duplicateFromId ? _self.duplicateFromId : duplicateFromId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SaveTransactionEvent implements TransactionsEvent {
  const SaveTransactionEvent({this.transactionId, required this.draft});
  

 final  String? transactionId;
 final  TransactionDraft draft;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveTransactionEventCopyWith<SaveTransactionEvent> get copyWith => _$SaveTransactionEventCopyWithImpl<SaveTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveTransactionEvent&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transactionId,draft);
}

@override
String toString() {
    return 'TransactionsEvent.saveTransaction(transactionId: $transactionId, draft: $draft)';
}


}

/// @nodoc
abstract mixin class $SaveTransactionEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $SaveTransactionEventCopyWith(SaveTransactionEvent value, $Res Function(SaveTransactionEvent) _then) = _$SaveTransactionEventCopyWithImpl;
@useResult
$Res call({
 String? transactionId, TransactionDraft draft
});


$TransactionDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$SaveTransactionEventCopyWithImpl<$Res>
    implements $SaveTransactionEventCopyWith<$Res> {
  _$SaveTransactionEventCopyWithImpl(this._self, this._then);

  final SaveTransactionEvent _self;
  final $Res Function(SaveTransactionEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactionId = freezed,Object? draft = null,}) {
  return _then(SaveTransactionEvent(
transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as TransactionDraft,
  ));
}

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionDraftCopyWith<$Res> get draft {
  
  return $TransactionDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class DeleteTransactionEvent implements TransactionsEvent {
  const DeleteTransactionEvent(this.localId);
  

 final  String localId;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteTransactionEventCopyWith<DeleteTransactionEvent> get copyWith => _$DeleteTransactionEventCopyWithImpl<DeleteTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteTransactionEvent&&(identical(other.localId, localId) || other.localId == localId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,localId);
}

@override
String toString() {
    return 'TransactionsEvent.deleteTransaction(localId: $localId)';
}


}

/// @nodoc
abstract mixin class $DeleteTransactionEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $DeleteTransactionEventCopyWith(DeleteTransactionEvent value, $Res Function(DeleteTransactionEvent) _then) = _$DeleteTransactionEventCopyWithImpl;
@useResult
$Res call({
 String localId
});




}
/// @nodoc
class _$DeleteTransactionEventCopyWithImpl<$Res>
    implements $DeleteTransactionEventCopyWith<$Res> {
  _$DeleteTransactionEventCopyWithImpl(this._self, this._then);

  final DeleteTransactionEvent _self;
  final $Res Function(DeleteTransactionEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? localId = null,}) {
  return _then(DeleteTransactionEvent(
null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RestoreTransactionEvent implements TransactionsEvent {
  const RestoreTransactionEvent(this.localId);
  

 final  String localId;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestoreTransactionEventCopyWith<RestoreTransactionEvent> get copyWith => _$RestoreTransactionEventCopyWithImpl<RestoreTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RestoreTransactionEvent&&(identical(other.localId, localId) || other.localId == localId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,localId);
}

@override
String toString() {
    return 'TransactionsEvent.restoreTransaction(localId: $localId)';
}


}

/// @nodoc
abstract mixin class $RestoreTransactionEventCopyWith<$Res> implements $TransactionsEventCopyWith<$Res> {
  factory $RestoreTransactionEventCopyWith(RestoreTransactionEvent value, $Res Function(RestoreTransactionEvent) _then) = _$RestoreTransactionEventCopyWithImpl;
@useResult
$Res call({
 String localId
});




}
/// @nodoc
class _$RestoreTransactionEventCopyWithImpl<$Res>
    implements $RestoreTransactionEventCopyWith<$Res> {
  _$RestoreTransactionEventCopyWithImpl(this._self, this._then);

  final RestoreTransactionEvent _self;
  final $Res Function(RestoreTransactionEvent) _then;

/// Create a copy of TransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? localId = null,}) {
  return _then(RestoreTransactionEvent(
null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TransactionsEffectClearedEvent implements TransactionsEvent {
  const TransactionsEffectClearedEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsEffectClearedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionsEvent.effectCleared()';
}


}




// dart format on
