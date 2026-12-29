// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TagBreakdownItem {

 String get tag; int get amountMinor; double get share; int get transactionCount;
/// Create a copy of TagBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagBreakdownItemCopyWith<TagBreakdownItem> get copyWith => _$TagBreakdownItemCopyWithImpl<TagBreakdownItem>(this as TagBreakdownItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TagBreakdownItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagBreakdownItem&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.share, _this.share) || other.share == _this.share)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount));
}


@override
int get hashCode {
  final _this = this as TagBreakdownItem;
  return Object.hash(runtimeType,_this.tag,_this.amountMinor,_this.share,_this.transactionCount);
}

@override
String toString() {
  final _this = this as TagBreakdownItem;
  return 'TagBreakdownItem(tag: ${_this.tag}, amountMinor: ${_this.amountMinor}, share: ${_this.share}, transactionCount: ${_this.transactionCount})';
}


}

/// @nodoc
abstract mixin class $TagBreakdownItemCopyWith<$Res>  {
  factory $TagBreakdownItemCopyWith(TagBreakdownItem value, $Res Function(TagBreakdownItem) _then) = _$TagBreakdownItemCopyWithImpl;
@useResult
$Res call({
 String tag, int amountMinor, double share, int transactionCount
});




}
/// @nodoc
class _$TagBreakdownItemCopyWithImpl<$Res>
    implements $TagBreakdownItemCopyWith<$Res> {
  _$TagBreakdownItemCopyWithImpl(this._self, this._then);

  final TagBreakdownItem _self;
  final $Res Function(TagBreakdownItem) _then;

/// Create a copy of TagBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tag = null,Object? amountMinor = null,Object? share = null,Object? transactionCount = null,}) {
  return _then(TagBreakdownItem(
tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TagBreakdownItem].
extension TagBreakdownItemPatterns on TagBreakdownItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagBreakdownItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagBreakdownItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagBreakdownItem value)  $default,){
final _that = this;
switch (_that) {
case _TagBreakdownItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagBreakdownItem value)?  $default,){
final _that = this;
switch (_that) {
case _TagBreakdownItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tag,  int amountMinor,  double share,  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagBreakdownItem() when $default != null:
return $default(_that.tag,_that.amountMinor,_that.share,_that.transactionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tag,  int amountMinor,  double share,  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _TagBreakdownItem():
return $default(_that.tag,_that.amountMinor,_that.share,_that.transactionCount);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tag,  int amountMinor,  double share,  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _TagBreakdownItem() when $default != null:
return $default(_that.tag,_that.amountMinor,_that.share,_that.transactionCount);case _:
  return null;

}
}

}

/// @nodoc


class _TagBreakdownItem implements TagBreakdownItem {
  const _TagBreakdownItem({required this.tag, required this.amountMinor, required this.share, required this.transactionCount});
  

@override final  String tag;
@override final  int amountMinor;
@override final  double share;
@override final  int transactionCount;

/// Create a copy of TagBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagBreakdownItemCopyWith<_TagBreakdownItem> get copyWith => __$TagBreakdownItemCopyWithImpl<_TagBreakdownItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagBreakdownItem&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.share, share) || other.share == share)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tag,amountMinor,share,transactionCount);
}

@override
String toString() {
    return 'TagBreakdownItem(tag: $tag, amountMinor: $amountMinor, share: $share, transactionCount: $transactionCount)';
}


}

/// @nodoc
abstract mixin class _$TagBreakdownItemCopyWith<$Res> implements $TagBreakdownItemCopyWith<$Res> {
  factory _$TagBreakdownItemCopyWith(_TagBreakdownItem value, $Res Function(_TagBreakdownItem) _then) = __$TagBreakdownItemCopyWithImpl;
@override @useResult
$Res call({
 String tag, int amountMinor, double share, int transactionCount
});




}
/// @nodoc
class __$TagBreakdownItemCopyWithImpl<$Res>
    implements _$TagBreakdownItemCopyWith<$Res> {
  __$TagBreakdownItemCopyWithImpl(this._self, this._then);

  final _TagBreakdownItem _self;
  final $Res Function(_TagBreakdownItem) _then;

/// Create a copy of TagBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tag = null,Object? amountMinor = null,Object? share = null,Object? transactionCount = null,}) {
  return _then(_TagBreakdownItem(
tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BillStatusItem {

 String get id; String get name; int get expectedMinMinor; int get expectedMaxMinor; int get expectedAvgMinor; String get repeatFreq; BillPeriodStatus get status; DateTime? get paidDate; DateTime? get nextExpectedMatch;
/// Create a copy of BillStatusItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillStatusItemCopyWith<BillStatusItem> get copyWith => _$BillStatusItemCopyWithImpl<BillStatusItem>(this as BillStatusItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BillStatusItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillStatusItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.expectedMinMinor, _this.expectedMinMinor) || other.expectedMinMinor == _this.expectedMinMinor)&&(identical(other.expectedMaxMinor, _this.expectedMaxMinor) || other.expectedMaxMinor == _this.expectedMaxMinor)&&(identical(other.expectedAvgMinor, _this.expectedAvgMinor) || other.expectedAvgMinor == _this.expectedAvgMinor)&&(identical(other.repeatFreq, _this.repeatFreq) || other.repeatFreq == _this.repeatFreq)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paidDate, _this.paidDate) || other.paidDate == _this.paidDate)&&(identical(other.nextExpectedMatch, _this.nextExpectedMatch) || other.nextExpectedMatch == _this.nextExpectedMatch));
}


@override
int get hashCode {
  final _this = this as BillStatusItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.expectedMinMinor,_this.expectedMaxMinor,_this.expectedAvgMinor,_this.repeatFreq,_this.status,_this.paidDate,_this.nextExpectedMatch);
}

@override
String toString() {
  final _this = this as BillStatusItem;
  return 'BillStatusItem(id: ${_this.id}, name: ${_this.name}, expectedMinMinor: ${_this.expectedMinMinor}, expectedMaxMinor: ${_this.expectedMaxMinor}, expectedAvgMinor: ${_this.expectedAvgMinor}, repeatFreq: ${_this.repeatFreq}, status: ${_this.status}, paidDate: ${_this.paidDate}, nextExpectedMatch: ${_this.nextExpectedMatch})';
}


}

/// @nodoc
abstract mixin class $BillStatusItemCopyWith<$Res>  {
  factory $BillStatusItemCopyWith(BillStatusItem value, $Res Function(BillStatusItem) _then) = _$BillStatusItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, int expectedMinMinor, int expectedMaxMinor, int expectedAvgMinor, String repeatFreq, BillPeriodStatus status, DateTime? paidDate, DateTime? nextExpectedMatch
});




}
/// @nodoc
class _$BillStatusItemCopyWithImpl<$Res>
    implements $BillStatusItemCopyWith<$Res> {
  _$BillStatusItemCopyWithImpl(this._self, this._then);

  final BillStatusItem _self;
  final $Res Function(BillStatusItem) _then;

/// Create a copy of BillStatusItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? expectedMinMinor = null,Object? expectedMaxMinor = null,Object? expectedAvgMinor = null,Object? repeatFreq = null,Object? status = null,Object? paidDate = freezed,Object? nextExpectedMatch = freezed,}) {
  return _then(BillStatusItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expectedMinMinor: null == expectedMinMinor ? _self.expectedMinMinor : expectedMinMinor // ignore: cast_nullable_to_non_nullable
as int,expectedMaxMinor: null == expectedMaxMinor ? _self.expectedMaxMinor : expectedMaxMinor // ignore: cast_nullable_to_non_nullable
as int,expectedAvgMinor: null == expectedAvgMinor ? _self.expectedAvgMinor : expectedAvgMinor // ignore: cast_nullable_to_non_nullable
as int,repeatFreq: null == repeatFreq ? _self.repeatFreq : repeatFreq // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BillPeriodStatus,paidDate: freezed == paidDate ? _self.paidDate : paidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextExpectedMatch: freezed == nextExpectedMatch ? _self.nextExpectedMatch : nextExpectedMatch // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BillStatusItem].
extension BillStatusItemPatterns on BillStatusItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillStatusItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillStatusItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillStatusItem value)  $default,){
final _that = this;
switch (_that) {
case _BillStatusItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillStatusItem value)?  $default,){
final _that = this;
switch (_that) {
case _BillStatusItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int expectedMinMinor,  int expectedMaxMinor,  int expectedAvgMinor,  String repeatFreq,  BillPeriodStatus status,  DateTime? paidDate,  DateTime? nextExpectedMatch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillStatusItem() when $default != null:
return $default(_that.id,_that.name,_that.expectedMinMinor,_that.expectedMaxMinor,_that.expectedAvgMinor,_that.repeatFreq,_that.status,_that.paidDate,_that.nextExpectedMatch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int expectedMinMinor,  int expectedMaxMinor,  int expectedAvgMinor,  String repeatFreq,  BillPeriodStatus status,  DateTime? paidDate,  DateTime? nextExpectedMatch)  $default,) {final _that = this;
switch (_that) {
case _BillStatusItem():
return $default(_that.id,_that.name,_that.expectedMinMinor,_that.expectedMaxMinor,_that.expectedAvgMinor,_that.repeatFreq,_that.status,_that.paidDate,_that.nextExpectedMatch);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int expectedMinMinor,  int expectedMaxMinor,  int expectedAvgMinor,  String repeatFreq,  BillPeriodStatus status,  DateTime? paidDate,  DateTime? nextExpectedMatch)?  $default,) {final _that = this;
switch (_that) {
case _BillStatusItem() when $default != null:
return $default(_that.id,_that.name,_that.expectedMinMinor,_that.expectedMaxMinor,_that.expectedAvgMinor,_that.repeatFreq,_that.status,_that.paidDate,_that.nextExpectedMatch);case _:
  return null;

}
}

}

/// @nodoc


class _BillStatusItem implements BillStatusItem {
  const _BillStatusItem({required this.id, required this.name, required this.expectedMinMinor, required this.expectedMaxMinor, required this.expectedAvgMinor, required this.repeatFreq, required this.status, this.paidDate, this.nextExpectedMatch});
  

@override final  String id;
@override final  String name;
@override final  int expectedMinMinor;
@override final  int expectedMaxMinor;
@override final  int expectedAvgMinor;
@override final  String repeatFreq;
@override final  BillPeriodStatus status;
@override final  DateTime? paidDate;
@override final  DateTime? nextExpectedMatch;

/// Create a copy of BillStatusItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillStatusItemCopyWith<_BillStatusItem> get copyWith => __$BillStatusItemCopyWithImpl<_BillStatusItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillStatusItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.expectedMinMinor, expectedMinMinor) || other.expectedMinMinor == expectedMinMinor)&&(identical(other.expectedMaxMinor, expectedMaxMinor) || other.expectedMaxMinor == expectedMaxMinor)&&(identical(other.expectedAvgMinor, expectedAvgMinor) || other.expectedAvgMinor == expectedAvgMinor)&&(identical(other.repeatFreq, repeatFreq) || other.repeatFreq == repeatFreq)&&(identical(other.status, status) || other.status == status)&&(identical(other.paidDate, paidDate) || other.paidDate == paidDate)&&(identical(other.nextExpectedMatch, nextExpectedMatch) || other.nextExpectedMatch == nextExpectedMatch));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,expectedMinMinor,expectedMaxMinor,expectedAvgMinor,repeatFreq,status,paidDate,nextExpectedMatch);
}

@override
String toString() {
    return 'BillStatusItem(id: $id, name: $name, expectedMinMinor: $expectedMinMinor, expectedMaxMinor: $expectedMaxMinor, expectedAvgMinor: $expectedAvgMinor, repeatFreq: $repeatFreq, status: $status, paidDate: $paidDate, nextExpectedMatch: $nextExpectedMatch)';
}


}

/// @nodoc
abstract mixin class _$BillStatusItemCopyWith<$Res> implements $BillStatusItemCopyWith<$Res> {
  factory _$BillStatusItemCopyWith(_BillStatusItem value, $Res Function(_BillStatusItem) _then) = __$BillStatusItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int expectedMinMinor, int expectedMaxMinor, int expectedAvgMinor, String repeatFreq, BillPeriodStatus status, DateTime? paidDate, DateTime? nextExpectedMatch
});




}
/// @nodoc
class __$BillStatusItemCopyWithImpl<$Res>
    implements _$BillStatusItemCopyWith<$Res> {
  __$BillStatusItemCopyWithImpl(this._self, this._then);

  final _BillStatusItem _self;
  final $Res Function(_BillStatusItem) _then;

/// Create a copy of BillStatusItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? expectedMinMinor = null,Object? expectedMaxMinor = null,Object? expectedAvgMinor = null,Object? repeatFreq = null,Object? status = null,Object? paidDate = freezed,Object? nextExpectedMatch = freezed,}) {
  return _then(_BillStatusItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expectedMinMinor: null == expectedMinMinor ? _self.expectedMinMinor : expectedMinMinor // ignore: cast_nullable_to_non_nullable
as int,expectedMaxMinor: null == expectedMaxMinor ? _self.expectedMaxMinor : expectedMaxMinor // ignore: cast_nullable_to_non_nullable
as int,expectedAvgMinor: null == expectedAvgMinor ? _self.expectedAvgMinor : expectedAvgMinor // ignore: cast_nullable_to_non_nullable
as int,repeatFreq: null == repeatFreq ? _self.repeatFreq : repeatFreq // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BillPeriodStatus,paidDate: freezed == paidDate ? _self.paidDate : paidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextExpectedMatch: freezed == nextExpectedMatch ? _self.nextExpectedMatch : nextExpectedMatch // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$BudgetProgressItem {

 String get budgetId; String get name; int? get limitMinor; int get spentMinor; int get transactionCount; double? get elapsedRatio; int? get remainingPerDayMinor; int? get projectedMinor; bool get isOver; bool get isAtRisk;
/// Create a copy of BudgetProgressItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetProgressItemCopyWith<BudgetProgressItem> get copyWith => _$BudgetProgressItemCopyWithImpl<BudgetProgressItem>(this as BudgetProgressItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BudgetProgressItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetProgressItem&&(identical(other.budgetId, _this.budgetId) || other.budgetId == _this.budgetId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.limitMinor, _this.limitMinor) || other.limitMinor == _this.limitMinor)&&(identical(other.spentMinor, _this.spentMinor) || other.spentMinor == _this.spentMinor)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount)&&(identical(other.elapsedRatio, _this.elapsedRatio) || other.elapsedRatio == _this.elapsedRatio)&&(identical(other.remainingPerDayMinor, _this.remainingPerDayMinor) || other.remainingPerDayMinor == _this.remainingPerDayMinor)&&(identical(other.projectedMinor, _this.projectedMinor) || other.projectedMinor == _this.projectedMinor)&&(identical(other.isOver, _this.isOver) || other.isOver == _this.isOver)&&(identical(other.isAtRisk, _this.isAtRisk) || other.isAtRisk == _this.isAtRisk));
}


@override
int get hashCode {
  final _this = this as BudgetProgressItem;
  return Object.hash(runtimeType,_this.budgetId,_this.name,_this.limitMinor,_this.spentMinor,_this.transactionCount,_this.elapsedRatio,_this.remainingPerDayMinor,_this.projectedMinor,_this.isOver,_this.isAtRisk);
}

@override
String toString() {
  final _this = this as BudgetProgressItem;
  return 'BudgetProgressItem(budgetId: ${_this.budgetId}, name: ${_this.name}, limitMinor: ${_this.limitMinor}, spentMinor: ${_this.spentMinor}, transactionCount: ${_this.transactionCount}, elapsedRatio: ${_this.elapsedRatio}, remainingPerDayMinor: ${_this.remainingPerDayMinor}, projectedMinor: ${_this.projectedMinor}, isOver: ${_this.isOver}, isAtRisk: ${_this.isAtRisk})';
}


}

/// @nodoc
abstract mixin class $BudgetProgressItemCopyWith<$Res>  {
  factory $BudgetProgressItemCopyWith(BudgetProgressItem value, $Res Function(BudgetProgressItem) _then) = _$BudgetProgressItemCopyWithImpl;
@useResult
$Res call({
 String budgetId, String name, int? limitMinor, int spentMinor, int transactionCount, double? elapsedRatio, int? remainingPerDayMinor, int? projectedMinor, bool isOver, bool isAtRisk
});




}
/// @nodoc
class _$BudgetProgressItemCopyWithImpl<$Res>
    implements $BudgetProgressItemCopyWith<$Res> {
  _$BudgetProgressItemCopyWithImpl(this._self, this._then);

  final BudgetProgressItem _self;
  final $Res Function(BudgetProgressItem) _then;

/// Create a copy of BudgetProgressItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? budgetId = null,Object? name = null,Object? limitMinor = freezed,Object? spentMinor = null,Object? transactionCount = null,Object? elapsedRatio = freezed,Object? remainingPerDayMinor = freezed,Object? projectedMinor = freezed,Object? isOver = null,Object? isAtRisk = null,}) {
  return _then(BudgetProgressItem(
budgetId: null == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,limitMinor: freezed == limitMinor ? _self.limitMinor : limitMinor // ignore: cast_nullable_to_non_nullable
as int?,spentMinor: null == spentMinor ? _self.spentMinor : spentMinor // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,elapsedRatio: freezed == elapsedRatio ? _self.elapsedRatio : elapsedRatio // ignore: cast_nullable_to_non_nullable
as double?,remainingPerDayMinor: freezed == remainingPerDayMinor ? _self.remainingPerDayMinor : remainingPerDayMinor // ignore: cast_nullable_to_non_nullable
as int?,projectedMinor: freezed == projectedMinor ? _self.projectedMinor : projectedMinor // ignore: cast_nullable_to_non_nullable
as int?,isOver: null == isOver ? _self.isOver : isOver // ignore: cast_nullable_to_non_nullable
as bool,isAtRisk: null == isAtRisk ? _self.isAtRisk : isAtRisk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetProgressItem].
extension BudgetProgressItemPatterns on BudgetProgressItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetProgressItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetProgressItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetProgressItem value)  $default,){
final _that = this;
switch (_that) {
case _BudgetProgressItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetProgressItem value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetProgressItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String budgetId,  String name,  int? limitMinor,  int spentMinor,  int transactionCount,  double? elapsedRatio,  int? remainingPerDayMinor,  int? projectedMinor,  bool isOver,  bool isAtRisk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetProgressItem() when $default != null:
return $default(_that.budgetId,_that.name,_that.limitMinor,_that.spentMinor,_that.transactionCount,_that.elapsedRatio,_that.remainingPerDayMinor,_that.projectedMinor,_that.isOver,_that.isAtRisk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String budgetId,  String name,  int? limitMinor,  int spentMinor,  int transactionCount,  double? elapsedRatio,  int? remainingPerDayMinor,  int? projectedMinor,  bool isOver,  bool isAtRisk)  $default,) {final _that = this;
switch (_that) {
case _BudgetProgressItem():
return $default(_that.budgetId,_that.name,_that.limitMinor,_that.spentMinor,_that.transactionCount,_that.elapsedRatio,_that.remainingPerDayMinor,_that.projectedMinor,_that.isOver,_that.isAtRisk);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String budgetId,  String name,  int? limitMinor,  int spentMinor,  int transactionCount,  double? elapsedRatio,  int? remainingPerDayMinor,  int? projectedMinor,  bool isOver,  bool isAtRisk)?  $default,) {final _that = this;
switch (_that) {
case _BudgetProgressItem() when $default != null:
return $default(_that.budgetId,_that.name,_that.limitMinor,_that.spentMinor,_that.transactionCount,_that.elapsedRatio,_that.remainingPerDayMinor,_that.projectedMinor,_that.isOver,_that.isAtRisk);case _:
  return null;

}
}

}

/// @nodoc


class _BudgetProgressItem implements BudgetProgressItem {
  const _BudgetProgressItem({required this.budgetId, required this.name, this.limitMinor, required this.spentMinor, required this.transactionCount, this.elapsedRatio, this.remainingPerDayMinor, this.projectedMinor, required this.isOver, required this.isAtRisk});
  

@override final  String budgetId;
@override final  String name;
@override final  int? limitMinor;
@override final  int spentMinor;
@override final  int transactionCount;
@override final  double? elapsedRatio;
@override final  int? remainingPerDayMinor;
@override final  int? projectedMinor;
@override final  bool isOver;
@override final  bool isAtRisk;

/// Create a copy of BudgetProgressItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetProgressItemCopyWith<_BudgetProgressItem> get copyWith => __$BudgetProgressItemCopyWithImpl<_BudgetProgressItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetProgressItem&&(identical(other.budgetId, budgetId) || other.budgetId == budgetId)&&(identical(other.name, name) || other.name == name)&&(identical(other.limitMinor, limitMinor) || other.limitMinor == limitMinor)&&(identical(other.spentMinor, spentMinor) || other.spentMinor == spentMinor)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.elapsedRatio, elapsedRatio) || other.elapsedRatio == elapsedRatio)&&(identical(other.remainingPerDayMinor, remainingPerDayMinor) || other.remainingPerDayMinor == remainingPerDayMinor)&&(identical(other.projectedMinor, projectedMinor) || other.projectedMinor == projectedMinor)&&(identical(other.isOver, isOver) || other.isOver == isOver)&&(identical(other.isAtRisk, isAtRisk) || other.isAtRisk == isAtRisk));
}


@override
int get hashCode {
    return Object.hash(runtimeType,budgetId,name,limitMinor,spentMinor,transactionCount,elapsedRatio,remainingPerDayMinor,projectedMinor,isOver,isAtRisk);
}

@override
String toString() {
    return 'BudgetProgressItem(budgetId: $budgetId, name: $name, limitMinor: $limitMinor, spentMinor: $spentMinor, transactionCount: $transactionCount, elapsedRatio: $elapsedRatio, remainingPerDayMinor: $remainingPerDayMinor, projectedMinor: $projectedMinor, isOver: $isOver, isAtRisk: $isAtRisk)';
}


}

/// @nodoc
abstract mixin class _$BudgetProgressItemCopyWith<$Res> implements $BudgetProgressItemCopyWith<$Res> {
  factory _$BudgetProgressItemCopyWith(_BudgetProgressItem value, $Res Function(_BudgetProgressItem) _then) = __$BudgetProgressItemCopyWithImpl;
@override @useResult
$Res call({
 String budgetId, String name, int? limitMinor, int spentMinor, int transactionCount, double? elapsedRatio, int? remainingPerDayMinor, int? projectedMinor, bool isOver, bool isAtRisk
});




}
/// @nodoc
class __$BudgetProgressItemCopyWithImpl<$Res>
    implements _$BudgetProgressItemCopyWith<$Res> {
  __$BudgetProgressItemCopyWithImpl(this._self, this._then);

  final _BudgetProgressItem _self;
  final $Res Function(_BudgetProgressItem) _then;

/// Create a copy of BudgetProgressItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? budgetId = null,Object? name = null,Object? limitMinor = freezed,Object? spentMinor = null,Object? transactionCount = null,Object? elapsedRatio = freezed,Object? remainingPerDayMinor = freezed,Object? projectedMinor = freezed,Object? isOver = null,Object? isAtRisk = null,}) {
  return _then(_BudgetProgressItem(
budgetId: null == budgetId ? _self.budgetId : budgetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,limitMinor: freezed == limitMinor ? _self.limitMinor : limitMinor // ignore: cast_nullable_to_non_nullable
as int?,spentMinor: null == spentMinor ? _self.spentMinor : spentMinor // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,elapsedRatio: freezed == elapsedRatio ? _self.elapsedRatio : elapsedRatio // ignore: cast_nullable_to_non_nullable
as double?,remainingPerDayMinor: freezed == remainingPerDayMinor ? _self.remainingPerDayMinor : remainingPerDayMinor // ignore: cast_nullable_to_non_nullable
as int?,projectedMinor: freezed == projectedMinor ? _self.projectedMinor : projectedMinor // ignore: cast_nullable_to_non_nullable
as int?,isOver: null == isOver ? _self.isOver : isOver // ignore: cast_nullable_to_non_nullable
as bool,isAtRisk: null == isAtRisk ? _self.isAtRisk : isAtRisk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CategoryBreakdownItem {

 String get id; String get name; int get amountMinor; int get prevAmountMinor; double get share; int get shareBasisPoints; int get transactionCount;
/// Create a copy of CategoryBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryBreakdownItemCopyWith<CategoryBreakdownItem> get copyWith => _$CategoryBreakdownItemCopyWithImpl<CategoryBreakdownItem>(this as CategoryBreakdownItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryBreakdownItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryBreakdownItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.prevAmountMinor, _this.prevAmountMinor) || other.prevAmountMinor == _this.prevAmountMinor)&&(identical(other.share, _this.share) || other.share == _this.share)&&(identical(other.shareBasisPoints, _this.shareBasisPoints) || other.shareBasisPoints == _this.shareBasisPoints)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount));
}


@override
int get hashCode {
  final _this = this as CategoryBreakdownItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.amountMinor,_this.prevAmountMinor,_this.share,_this.shareBasisPoints,_this.transactionCount);
}

@override
String toString() {
  final _this = this as CategoryBreakdownItem;
  return 'CategoryBreakdownItem(id: ${_this.id}, name: ${_this.name}, amountMinor: ${_this.amountMinor}, prevAmountMinor: ${_this.prevAmountMinor}, share: ${_this.share}, shareBasisPoints: ${_this.shareBasisPoints}, transactionCount: ${_this.transactionCount})';
}


}

/// @nodoc
abstract mixin class $CategoryBreakdownItemCopyWith<$Res>  {
  factory $CategoryBreakdownItemCopyWith(CategoryBreakdownItem value, $Res Function(CategoryBreakdownItem) _then) = _$CategoryBreakdownItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, int amountMinor, int prevAmountMinor, double share, int shareBasisPoints, int transactionCount
});




}
/// @nodoc
class _$CategoryBreakdownItemCopyWithImpl<$Res>
    implements $CategoryBreakdownItemCopyWith<$Res> {
  _$CategoryBreakdownItemCopyWithImpl(this._self, this._then);

  final CategoryBreakdownItem _self;
  final $Res Function(CategoryBreakdownItem) _then;

/// Create a copy of CategoryBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? amountMinor = null,Object? prevAmountMinor = null,Object? share = null,Object? shareBasisPoints = null,Object? transactionCount = null,}) {
  return _then(CategoryBreakdownItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,prevAmountMinor: null == prevAmountMinor ? _self.prevAmountMinor : prevAmountMinor // ignore: cast_nullable_to_non_nullable
as int,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,shareBasisPoints: null == shareBasisPoints ? _self.shareBasisPoints : shareBasisPoints // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryBreakdownItem].
extension CategoryBreakdownItemPatterns on CategoryBreakdownItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryBreakdownItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryBreakdownItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryBreakdownItem value)  $default,){
final _that = this;
switch (_that) {
case _CategoryBreakdownItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryBreakdownItem value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryBreakdownItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int amountMinor,  int prevAmountMinor,  double share,  int shareBasisPoints,  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryBreakdownItem() when $default != null:
return $default(_that.id,_that.name,_that.amountMinor,_that.prevAmountMinor,_that.share,_that.shareBasisPoints,_that.transactionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int amountMinor,  int prevAmountMinor,  double share,  int shareBasisPoints,  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _CategoryBreakdownItem():
return $default(_that.id,_that.name,_that.amountMinor,_that.prevAmountMinor,_that.share,_that.shareBasisPoints,_that.transactionCount);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int amountMinor,  int prevAmountMinor,  double share,  int shareBasisPoints,  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _CategoryBreakdownItem() when $default != null:
return $default(_that.id,_that.name,_that.amountMinor,_that.prevAmountMinor,_that.share,_that.shareBasisPoints,_that.transactionCount);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryBreakdownItem implements CategoryBreakdownItem {
  const _CategoryBreakdownItem({required this.id, required this.name, required this.amountMinor, this.prevAmountMinor = 0, required this.share, required this.shareBasisPoints, required this.transactionCount});
  

@override final  String id;
@override final  String name;
@override final  int amountMinor;
@override@JsonKey() final  int prevAmountMinor;
@override final  double share;
@override final  int shareBasisPoints;
@override final  int transactionCount;

/// Create a copy of CategoryBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryBreakdownItemCopyWith<_CategoryBreakdownItem> get copyWith => __$CategoryBreakdownItemCopyWithImpl<_CategoryBreakdownItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryBreakdownItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.prevAmountMinor, prevAmountMinor) || other.prevAmountMinor == prevAmountMinor)&&(identical(other.share, share) || other.share == share)&&(identical(other.shareBasisPoints, shareBasisPoints) || other.shareBasisPoints == shareBasisPoints)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,amountMinor,prevAmountMinor,share,shareBasisPoints,transactionCount);
}

@override
String toString() {
    return 'CategoryBreakdownItem(id: $id, name: $name, amountMinor: $amountMinor, prevAmountMinor: $prevAmountMinor, share: $share, shareBasisPoints: $shareBasisPoints, transactionCount: $transactionCount)';
}


}

/// @nodoc
abstract mixin class _$CategoryBreakdownItemCopyWith<$Res> implements $CategoryBreakdownItemCopyWith<$Res> {
  factory _$CategoryBreakdownItemCopyWith(_CategoryBreakdownItem value, $Res Function(_CategoryBreakdownItem) _then) = __$CategoryBreakdownItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int amountMinor, int prevAmountMinor, double share, int shareBasisPoints, int transactionCount
});




}
/// @nodoc
class __$CategoryBreakdownItemCopyWithImpl<$Res>
    implements _$CategoryBreakdownItemCopyWith<$Res> {
  __$CategoryBreakdownItemCopyWithImpl(this._self, this._then);

  final _CategoryBreakdownItem _self;
  final $Res Function(_CategoryBreakdownItem) _then;

/// Create a copy of CategoryBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? amountMinor = null,Object? prevAmountMinor = null,Object? share = null,Object? shareBasisPoints = null,Object? transactionCount = null,}) {
  return _then(_CategoryBreakdownItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,prevAmountMinor: null == prevAmountMinor ? _self.prevAmountMinor : prevAmountMinor // ignore: cast_nullable_to_non_nullable
as int,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,shareBasisPoints: null == shareBasisPoints ? _self.shareBasisPoints : shareBasisPoints // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$FlowBarItem {

 String get label; DateTime get start; int get amountMinor; bool get isCurrent;
/// Create a copy of FlowBarItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlowBarItemCopyWith<FlowBarItem> get copyWith => _$FlowBarItemCopyWithImpl<FlowBarItem>(this as FlowBarItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FlowBarItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlowBarItem&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.amountMinor, _this.amountMinor) || other.amountMinor == _this.amountMinor)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent));
}


@override
int get hashCode {
  final _this = this as FlowBarItem;
  return Object.hash(runtimeType,_this.label,_this.start,_this.amountMinor,_this.isCurrent);
}

@override
String toString() {
  final _this = this as FlowBarItem;
  return 'FlowBarItem(label: ${_this.label}, start: ${_this.start}, amountMinor: ${_this.amountMinor}, isCurrent: ${_this.isCurrent})';
}


}

/// @nodoc
abstract mixin class $FlowBarItemCopyWith<$Res>  {
  factory $FlowBarItemCopyWith(FlowBarItem value, $Res Function(FlowBarItem) _then) = _$FlowBarItemCopyWithImpl;
@useResult
$Res call({
 String label, DateTime start, int amountMinor, bool isCurrent
});




}
/// @nodoc
class _$FlowBarItemCopyWithImpl<$Res>
    implements $FlowBarItemCopyWith<$Res> {
  _$FlowBarItemCopyWithImpl(this._self, this._then);

  final FlowBarItem _self;
  final $Res Function(FlowBarItem) _then;

/// Create a copy of FlowBarItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? start = null,Object? amountMinor = null,Object? isCurrent = null,}) {
  return _then(FlowBarItem(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FlowBarItem].
extension FlowBarItemPatterns on FlowBarItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlowBarItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlowBarItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlowBarItem value)  $default,){
final _that = this;
switch (_that) {
case _FlowBarItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlowBarItem value)?  $default,){
final _that = this;
switch (_that) {
case _FlowBarItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  DateTime start,  int amountMinor,  bool isCurrent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlowBarItem() when $default != null:
return $default(_that.label,_that.start,_that.amountMinor,_that.isCurrent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  DateTime start,  int amountMinor,  bool isCurrent)  $default,) {final _that = this;
switch (_that) {
case _FlowBarItem():
return $default(_that.label,_that.start,_that.amountMinor,_that.isCurrent);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  DateTime start,  int amountMinor,  bool isCurrent)?  $default,) {final _that = this;
switch (_that) {
case _FlowBarItem() when $default != null:
return $default(_that.label,_that.start,_that.amountMinor,_that.isCurrent);case _:
  return null;

}
}

}

/// @nodoc


class _FlowBarItem implements FlowBarItem {
  const _FlowBarItem({required this.label, required this.start, required this.amountMinor, this.isCurrent = false});
  

@override final  String label;
@override final  DateTime start;
@override final  int amountMinor;
@override@JsonKey() final  bool isCurrent;

/// Create a copy of FlowBarItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlowBarItemCopyWith<_FlowBarItem> get copyWith => __$FlowBarItemCopyWithImpl<_FlowBarItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlowBarItem&&(identical(other.label, label) || other.label == label)&&(identical(other.start, start) || other.start == start)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,start,amountMinor,isCurrent);
}

@override
String toString() {
    return 'FlowBarItem(label: $label, start: $start, amountMinor: $amountMinor, isCurrent: $isCurrent)';
}


}

/// @nodoc
abstract mixin class _$FlowBarItemCopyWith<$Res> implements $FlowBarItemCopyWith<$Res> {
  factory _$FlowBarItemCopyWith(_FlowBarItem value, $Res Function(_FlowBarItem) _then) = __$FlowBarItemCopyWithImpl;
@override @useResult
$Res call({
 String label, DateTime start, int amountMinor, bool isCurrent
});




}
/// @nodoc
class __$FlowBarItemCopyWithImpl<$Res>
    implements _$FlowBarItemCopyWith<$Res> {
  __$FlowBarItemCopyWithImpl(this._self, this._then);

  final _FlowBarItem _self;
  final $Res Function(_FlowBarItem) _then;

/// Create a copy of FlowBarItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? start = null,Object? amountMinor = null,Object? isCurrent = null,}) {
  return _then(_FlowBarItem(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AccountFlowItem {

 String get accountId; String get accountName; String get accountType; int get expenseMinor; int get incomeMinor;
/// Create a copy of AccountFlowItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountFlowItemCopyWith<AccountFlowItem> get copyWith => _$AccountFlowItemCopyWithImpl<AccountFlowItem>(this as AccountFlowItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountFlowItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFlowItem&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.accountName, _this.accountName) || other.accountName == _this.accountName)&&(identical(other.accountType, _this.accountType) || other.accountType == _this.accountType)&&(identical(other.expenseMinor, _this.expenseMinor) || other.expenseMinor == _this.expenseMinor)&&(identical(other.incomeMinor, _this.incomeMinor) || other.incomeMinor == _this.incomeMinor));
}


@override
int get hashCode {
  final _this = this as AccountFlowItem;
  return Object.hash(runtimeType,_this.accountId,_this.accountName,_this.accountType,_this.expenseMinor,_this.incomeMinor);
}

@override
String toString() {
  final _this = this as AccountFlowItem;
  return 'AccountFlowItem(accountId: ${_this.accountId}, accountName: ${_this.accountName}, accountType: ${_this.accountType}, expenseMinor: ${_this.expenseMinor}, incomeMinor: ${_this.incomeMinor})';
}


}

/// @nodoc
abstract mixin class $AccountFlowItemCopyWith<$Res>  {
  factory $AccountFlowItemCopyWith(AccountFlowItem value, $Res Function(AccountFlowItem) _then) = _$AccountFlowItemCopyWithImpl;
@useResult
$Res call({
 String accountId, String accountName, String accountType, int expenseMinor, int incomeMinor
});




}
/// @nodoc
class _$AccountFlowItemCopyWithImpl<$Res>
    implements $AccountFlowItemCopyWith<$Res> {
  _$AccountFlowItemCopyWithImpl(this._self, this._then);

  final AccountFlowItem _self;
  final $Res Function(AccountFlowItem) _then;

/// Create a copy of AccountFlowItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? accountName = null,Object? accountType = null,Object? expenseMinor = null,Object? incomeMinor = null,}) {
  return _then(AccountFlowItem(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountFlowItem].
extension AccountFlowItemPatterns on AccountFlowItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountFlowItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountFlowItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountFlowItem value)  $default,){
final _that = this;
switch (_that) {
case _AccountFlowItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountFlowItem value)?  $default,){
final _that = this;
switch (_that) {
case _AccountFlowItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String accountName,  String accountType,  int expenseMinor,  int incomeMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountFlowItem() when $default != null:
return $default(_that.accountId,_that.accountName,_that.accountType,_that.expenseMinor,_that.incomeMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String accountName,  String accountType,  int expenseMinor,  int incomeMinor)  $default,) {final _that = this;
switch (_that) {
case _AccountFlowItem():
return $default(_that.accountId,_that.accountName,_that.accountType,_that.expenseMinor,_that.incomeMinor);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String accountName,  String accountType,  int expenseMinor,  int incomeMinor)?  $default,) {final _that = this;
switch (_that) {
case _AccountFlowItem() when $default != null:
return $default(_that.accountId,_that.accountName,_that.accountType,_that.expenseMinor,_that.incomeMinor);case _:
  return null;

}
}

}

/// @nodoc


class _AccountFlowItem implements AccountFlowItem {
  const _AccountFlowItem({required this.accountId, required this.accountName, required this.accountType, required this.expenseMinor, required this.incomeMinor});
  

@override final  String accountId;
@override final  String accountName;
@override final  String accountType;
@override final  int expenseMinor;
@override final  int incomeMinor;

/// Create a copy of AccountFlowItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountFlowItemCopyWith<_AccountFlowItem> get copyWith => __$AccountFlowItemCopyWithImpl<_AccountFlowItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountFlowItem&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,accountId,accountName,accountType,expenseMinor,incomeMinor);
}

@override
String toString() {
    return 'AccountFlowItem(accountId: $accountId, accountName: $accountName, accountType: $accountType, expenseMinor: $expenseMinor, incomeMinor: $incomeMinor)';
}


}

/// @nodoc
abstract mixin class _$AccountFlowItemCopyWith<$Res> implements $AccountFlowItemCopyWith<$Res> {
  factory _$AccountFlowItemCopyWith(_AccountFlowItem value, $Res Function(_AccountFlowItem) _then) = __$AccountFlowItemCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String accountName, String accountType, int expenseMinor, int incomeMinor
});




}
/// @nodoc
class __$AccountFlowItemCopyWithImpl<$Res>
    implements _$AccountFlowItemCopyWith<$Res> {
  __$AccountFlowItemCopyWithImpl(this._self, this._then);

  final _AccountFlowItem _self;
  final $Res Function(_AccountFlowItem) _then;

/// Create a copy of AccountFlowItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? accountName = null,Object? accountType = null,Object? expenseMinor = null,Object? incomeMinor = null,}) {
  return _then(_AccountFlowItem(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ProjectedExpenseBreakdown {

 int get totalProjectedMinor; int get spentSoFarMinor; int get fixedPaidMinor; int get fixedDueMinor; int get fixedDueCount; int get coreVariablePaidMinor; int get estimatedRemainingVariableMinor; int get outlierExcessMinor; int get coreDailyPaceMinor; int get priorCoreDailyMinor; int get blendedDailyPaceMinor; int get elapsedDays; int get remainingDays; int get baselineMonthsCount; String get baselineLabel; List<String> get fixedDueNames;
/// Create a copy of ProjectedExpenseBreakdown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectedExpenseBreakdownCopyWith<ProjectedExpenseBreakdown> get copyWith => _$ProjectedExpenseBreakdownCopyWithImpl<ProjectedExpenseBreakdown>(this as ProjectedExpenseBreakdown, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProjectedExpenseBreakdown;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectedExpenseBreakdown&&(identical(other.totalProjectedMinor, _this.totalProjectedMinor) || other.totalProjectedMinor == _this.totalProjectedMinor)&&(identical(other.spentSoFarMinor, _this.spentSoFarMinor) || other.spentSoFarMinor == _this.spentSoFarMinor)&&(identical(other.fixedPaidMinor, _this.fixedPaidMinor) || other.fixedPaidMinor == _this.fixedPaidMinor)&&(identical(other.fixedDueMinor, _this.fixedDueMinor) || other.fixedDueMinor == _this.fixedDueMinor)&&(identical(other.fixedDueCount, _this.fixedDueCount) || other.fixedDueCount == _this.fixedDueCount)&&(identical(other.coreVariablePaidMinor, _this.coreVariablePaidMinor) || other.coreVariablePaidMinor == _this.coreVariablePaidMinor)&&(identical(other.estimatedRemainingVariableMinor, _this.estimatedRemainingVariableMinor) || other.estimatedRemainingVariableMinor == _this.estimatedRemainingVariableMinor)&&(identical(other.outlierExcessMinor, _this.outlierExcessMinor) || other.outlierExcessMinor == _this.outlierExcessMinor)&&(identical(other.coreDailyPaceMinor, _this.coreDailyPaceMinor) || other.coreDailyPaceMinor == _this.coreDailyPaceMinor)&&(identical(other.priorCoreDailyMinor, _this.priorCoreDailyMinor) || other.priorCoreDailyMinor == _this.priorCoreDailyMinor)&&(identical(other.blendedDailyPaceMinor, _this.blendedDailyPaceMinor) || other.blendedDailyPaceMinor == _this.blendedDailyPaceMinor)&&(identical(other.elapsedDays, _this.elapsedDays) || other.elapsedDays == _this.elapsedDays)&&(identical(other.remainingDays, _this.remainingDays) || other.remainingDays == _this.remainingDays)&&(identical(other.baselineMonthsCount, _this.baselineMonthsCount) || other.baselineMonthsCount == _this.baselineMonthsCount)&&(identical(other.baselineLabel, _this.baselineLabel) || other.baselineLabel == _this.baselineLabel)&&const DeepCollectionEquality().equals(other.fixedDueNames, _this.fixedDueNames));
}


@override
int get hashCode {
  final _this = this as ProjectedExpenseBreakdown;
  return Object.hash(runtimeType,_this.totalProjectedMinor,_this.spentSoFarMinor,_this.fixedPaidMinor,_this.fixedDueMinor,_this.fixedDueCount,_this.coreVariablePaidMinor,_this.estimatedRemainingVariableMinor,_this.outlierExcessMinor,_this.coreDailyPaceMinor,_this.priorCoreDailyMinor,_this.blendedDailyPaceMinor,_this.elapsedDays,_this.remainingDays,_this.baselineMonthsCount,_this.baselineLabel,const DeepCollectionEquality().hash(_this.fixedDueNames));
}

@override
String toString() {
  final _this = this as ProjectedExpenseBreakdown;
  return 'ProjectedExpenseBreakdown(totalProjectedMinor: ${_this.totalProjectedMinor}, spentSoFarMinor: ${_this.spentSoFarMinor}, fixedPaidMinor: ${_this.fixedPaidMinor}, fixedDueMinor: ${_this.fixedDueMinor}, fixedDueCount: ${_this.fixedDueCount}, coreVariablePaidMinor: ${_this.coreVariablePaidMinor}, estimatedRemainingVariableMinor: ${_this.estimatedRemainingVariableMinor}, outlierExcessMinor: ${_this.outlierExcessMinor}, coreDailyPaceMinor: ${_this.coreDailyPaceMinor}, priorCoreDailyMinor: ${_this.priorCoreDailyMinor}, blendedDailyPaceMinor: ${_this.blendedDailyPaceMinor}, elapsedDays: ${_this.elapsedDays}, remainingDays: ${_this.remainingDays}, baselineMonthsCount: ${_this.baselineMonthsCount}, baselineLabel: ${_this.baselineLabel}, fixedDueNames: ${_this.fixedDueNames})';
}


}

/// @nodoc
abstract mixin class $ProjectedExpenseBreakdownCopyWith<$Res>  {
  factory $ProjectedExpenseBreakdownCopyWith(ProjectedExpenseBreakdown value, $Res Function(ProjectedExpenseBreakdown) _then) = _$ProjectedExpenseBreakdownCopyWithImpl;
@useResult
$Res call({
 int totalProjectedMinor, int spentSoFarMinor, int fixedPaidMinor, int fixedDueMinor, int fixedDueCount, int coreVariablePaidMinor, int estimatedRemainingVariableMinor, int outlierExcessMinor, int coreDailyPaceMinor, int priorCoreDailyMinor, int blendedDailyPaceMinor, int elapsedDays, int remainingDays, int baselineMonthsCount, String baselineLabel, List<String> fixedDueNames
});




}
/// @nodoc
class _$ProjectedExpenseBreakdownCopyWithImpl<$Res>
    implements $ProjectedExpenseBreakdownCopyWith<$Res> {
  _$ProjectedExpenseBreakdownCopyWithImpl(this._self, this._then);

  final ProjectedExpenseBreakdown _self;
  final $Res Function(ProjectedExpenseBreakdown) _then;

/// Create a copy of ProjectedExpenseBreakdown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalProjectedMinor = null,Object? spentSoFarMinor = null,Object? fixedPaidMinor = null,Object? fixedDueMinor = null,Object? fixedDueCount = null,Object? coreVariablePaidMinor = null,Object? estimatedRemainingVariableMinor = null,Object? outlierExcessMinor = null,Object? coreDailyPaceMinor = null,Object? priorCoreDailyMinor = null,Object? blendedDailyPaceMinor = null,Object? elapsedDays = null,Object? remainingDays = null,Object? baselineMonthsCount = null,Object? baselineLabel = null,Object? fixedDueNames = null,}) {
  return _then(ProjectedExpenseBreakdown(
totalProjectedMinor: null == totalProjectedMinor ? _self.totalProjectedMinor : totalProjectedMinor // ignore: cast_nullable_to_non_nullable
as int,spentSoFarMinor: null == spentSoFarMinor ? _self.spentSoFarMinor : spentSoFarMinor // ignore: cast_nullable_to_non_nullable
as int,fixedPaidMinor: null == fixedPaidMinor ? _self.fixedPaidMinor : fixedPaidMinor // ignore: cast_nullable_to_non_nullable
as int,fixedDueMinor: null == fixedDueMinor ? _self.fixedDueMinor : fixedDueMinor // ignore: cast_nullable_to_non_nullable
as int,fixedDueCount: null == fixedDueCount ? _self.fixedDueCount : fixedDueCount // ignore: cast_nullable_to_non_nullable
as int,coreVariablePaidMinor: null == coreVariablePaidMinor ? _self.coreVariablePaidMinor : coreVariablePaidMinor // ignore: cast_nullable_to_non_nullable
as int,estimatedRemainingVariableMinor: null == estimatedRemainingVariableMinor ? _self.estimatedRemainingVariableMinor : estimatedRemainingVariableMinor // ignore: cast_nullable_to_non_nullable
as int,outlierExcessMinor: null == outlierExcessMinor ? _self.outlierExcessMinor : outlierExcessMinor // ignore: cast_nullable_to_non_nullable
as int,coreDailyPaceMinor: null == coreDailyPaceMinor ? _self.coreDailyPaceMinor : coreDailyPaceMinor // ignore: cast_nullable_to_non_nullable
as int,priorCoreDailyMinor: null == priorCoreDailyMinor ? _self.priorCoreDailyMinor : priorCoreDailyMinor // ignore: cast_nullable_to_non_nullable
as int,blendedDailyPaceMinor: null == blendedDailyPaceMinor ? _self.blendedDailyPaceMinor : blendedDailyPaceMinor // ignore: cast_nullable_to_non_nullable
as int,elapsedDays: null == elapsedDays ? _self.elapsedDays : elapsedDays // ignore: cast_nullable_to_non_nullable
as int,remainingDays: null == remainingDays ? _self.remainingDays : remainingDays // ignore: cast_nullable_to_non_nullable
as int,baselineMonthsCount: null == baselineMonthsCount ? _self.baselineMonthsCount : baselineMonthsCount // ignore: cast_nullable_to_non_nullable
as int,baselineLabel: null == baselineLabel ? _self.baselineLabel : baselineLabel // ignore: cast_nullable_to_non_nullable
as String,fixedDueNames: null == fixedDueNames ? _self.fixedDueNames : fixedDueNames // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectedExpenseBreakdown].
extension ProjectedExpenseBreakdownPatterns on ProjectedExpenseBreakdown {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectedExpenseBreakdown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectedExpenseBreakdown() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectedExpenseBreakdown value)  $default,){
final _that = this;
switch (_that) {
case _ProjectedExpenseBreakdown():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectedExpenseBreakdown value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectedExpenseBreakdown() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalProjectedMinor,  int spentSoFarMinor,  int fixedPaidMinor,  int fixedDueMinor,  int fixedDueCount,  int coreVariablePaidMinor,  int estimatedRemainingVariableMinor,  int outlierExcessMinor,  int coreDailyPaceMinor,  int priorCoreDailyMinor,  int blendedDailyPaceMinor,  int elapsedDays,  int remainingDays,  int baselineMonthsCount,  String baselineLabel,  List<String> fixedDueNames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectedExpenseBreakdown() when $default != null:
return $default(_that.totalProjectedMinor,_that.spentSoFarMinor,_that.fixedPaidMinor,_that.fixedDueMinor,_that.fixedDueCount,_that.coreVariablePaidMinor,_that.estimatedRemainingVariableMinor,_that.outlierExcessMinor,_that.coreDailyPaceMinor,_that.priorCoreDailyMinor,_that.blendedDailyPaceMinor,_that.elapsedDays,_that.remainingDays,_that.baselineMonthsCount,_that.baselineLabel,_that.fixedDueNames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalProjectedMinor,  int spentSoFarMinor,  int fixedPaidMinor,  int fixedDueMinor,  int fixedDueCount,  int coreVariablePaidMinor,  int estimatedRemainingVariableMinor,  int outlierExcessMinor,  int coreDailyPaceMinor,  int priorCoreDailyMinor,  int blendedDailyPaceMinor,  int elapsedDays,  int remainingDays,  int baselineMonthsCount,  String baselineLabel,  List<String> fixedDueNames)  $default,) {final _that = this;
switch (_that) {
case _ProjectedExpenseBreakdown():
return $default(_that.totalProjectedMinor,_that.spentSoFarMinor,_that.fixedPaidMinor,_that.fixedDueMinor,_that.fixedDueCount,_that.coreVariablePaidMinor,_that.estimatedRemainingVariableMinor,_that.outlierExcessMinor,_that.coreDailyPaceMinor,_that.priorCoreDailyMinor,_that.blendedDailyPaceMinor,_that.elapsedDays,_that.remainingDays,_that.baselineMonthsCount,_that.baselineLabel,_that.fixedDueNames);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalProjectedMinor,  int spentSoFarMinor,  int fixedPaidMinor,  int fixedDueMinor,  int fixedDueCount,  int coreVariablePaidMinor,  int estimatedRemainingVariableMinor,  int outlierExcessMinor,  int coreDailyPaceMinor,  int priorCoreDailyMinor,  int blendedDailyPaceMinor,  int elapsedDays,  int remainingDays,  int baselineMonthsCount,  String baselineLabel,  List<String> fixedDueNames)?  $default,) {final _that = this;
switch (_that) {
case _ProjectedExpenseBreakdown() when $default != null:
return $default(_that.totalProjectedMinor,_that.spentSoFarMinor,_that.fixedPaidMinor,_that.fixedDueMinor,_that.fixedDueCount,_that.coreVariablePaidMinor,_that.estimatedRemainingVariableMinor,_that.outlierExcessMinor,_that.coreDailyPaceMinor,_that.priorCoreDailyMinor,_that.blendedDailyPaceMinor,_that.elapsedDays,_that.remainingDays,_that.baselineMonthsCount,_that.baselineLabel,_that.fixedDueNames);case _:
  return null;

}
}

}

/// @nodoc


class _ProjectedExpenseBreakdown implements ProjectedExpenseBreakdown {
  const _ProjectedExpenseBreakdown({required this.totalProjectedMinor, required this.spentSoFarMinor, required this.fixedPaidMinor, required this.fixedDueMinor, required this.fixedDueCount, required this.coreVariablePaidMinor, required this.estimatedRemainingVariableMinor, required this.outlierExcessMinor, required this.coreDailyPaceMinor, required this.priorCoreDailyMinor, required this.blendedDailyPaceMinor, required this.elapsedDays, required this.remainingDays, required this.baselineMonthsCount, required this.baselineLabel,  List<String> fixedDueNames = const <String>[]}): _fixedDueNames = fixedDueNames;
  

@override final  int totalProjectedMinor;
@override final  int spentSoFarMinor;
@override final  int fixedPaidMinor;
@override final  int fixedDueMinor;
@override final  int fixedDueCount;
@override final  int coreVariablePaidMinor;
@override final  int estimatedRemainingVariableMinor;
@override final  int outlierExcessMinor;
@override final  int coreDailyPaceMinor;
@override final  int priorCoreDailyMinor;
@override final  int blendedDailyPaceMinor;
@override final  int elapsedDays;
@override final  int remainingDays;
@override final  int baselineMonthsCount;
@override final  String baselineLabel;
 final  List<String> _fixedDueNames;
@override@JsonKey() List<String> get fixedDueNames {
  if (_fixedDueNames is EqualUnmodifiableListView) return _fixedDueNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fixedDueNames);
}


/// Create a copy of ProjectedExpenseBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectedExpenseBreakdownCopyWith<_ProjectedExpenseBreakdown> get copyWith => __$ProjectedExpenseBreakdownCopyWithImpl<_ProjectedExpenseBreakdown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectedExpenseBreakdown&&(identical(other.totalProjectedMinor, totalProjectedMinor) || other.totalProjectedMinor == totalProjectedMinor)&&(identical(other.spentSoFarMinor, spentSoFarMinor) || other.spentSoFarMinor == spentSoFarMinor)&&(identical(other.fixedPaidMinor, fixedPaidMinor) || other.fixedPaidMinor == fixedPaidMinor)&&(identical(other.fixedDueMinor, fixedDueMinor) || other.fixedDueMinor == fixedDueMinor)&&(identical(other.fixedDueCount, fixedDueCount) || other.fixedDueCount == fixedDueCount)&&(identical(other.coreVariablePaidMinor, coreVariablePaidMinor) || other.coreVariablePaidMinor == coreVariablePaidMinor)&&(identical(other.estimatedRemainingVariableMinor, estimatedRemainingVariableMinor) || other.estimatedRemainingVariableMinor == estimatedRemainingVariableMinor)&&(identical(other.outlierExcessMinor, outlierExcessMinor) || other.outlierExcessMinor == outlierExcessMinor)&&(identical(other.coreDailyPaceMinor, coreDailyPaceMinor) || other.coreDailyPaceMinor == coreDailyPaceMinor)&&(identical(other.priorCoreDailyMinor, priorCoreDailyMinor) || other.priorCoreDailyMinor == priorCoreDailyMinor)&&(identical(other.blendedDailyPaceMinor, blendedDailyPaceMinor) || other.blendedDailyPaceMinor == blendedDailyPaceMinor)&&(identical(other.elapsedDays, elapsedDays) || other.elapsedDays == elapsedDays)&&(identical(other.remainingDays, remainingDays) || other.remainingDays == remainingDays)&&(identical(other.baselineMonthsCount, baselineMonthsCount) || other.baselineMonthsCount == baselineMonthsCount)&&(identical(other.baselineLabel, baselineLabel) || other.baselineLabel == baselineLabel)&&const DeepCollectionEquality().equals(other.fixedDueNames, _fixedDueNames));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalProjectedMinor,spentSoFarMinor,fixedPaidMinor,fixedDueMinor,fixedDueCount,coreVariablePaidMinor,estimatedRemainingVariableMinor,outlierExcessMinor,coreDailyPaceMinor,priorCoreDailyMinor,blendedDailyPaceMinor,elapsedDays,remainingDays,baselineMonthsCount,baselineLabel,const DeepCollectionEquality().hash(_fixedDueNames));
}

@override
String toString() {
    return 'ProjectedExpenseBreakdown(totalProjectedMinor: $totalProjectedMinor, spentSoFarMinor: $spentSoFarMinor, fixedPaidMinor: $fixedPaidMinor, fixedDueMinor: $fixedDueMinor, fixedDueCount: $fixedDueCount, coreVariablePaidMinor: $coreVariablePaidMinor, estimatedRemainingVariableMinor: $estimatedRemainingVariableMinor, outlierExcessMinor: $outlierExcessMinor, coreDailyPaceMinor: $coreDailyPaceMinor, priorCoreDailyMinor: $priorCoreDailyMinor, blendedDailyPaceMinor: $blendedDailyPaceMinor, elapsedDays: $elapsedDays, remainingDays: $remainingDays, baselineMonthsCount: $baselineMonthsCount, baselineLabel: $baselineLabel, fixedDueNames: $fixedDueNames)';
}


}

/// @nodoc
abstract mixin class _$ProjectedExpenseBreakdownCopyWith<$Res> implements $ProjectedExpenseBreakdownCopyWith<$Res> {
  factory _$ProjectedExpenseBreakdownCopyWith(_ProjectedExpenseBreakdown value, $Res Function(_ProjectedExpenseBreakdown) _then) = __$ProjectedExpenseBreakdownCopyWithImpl;
@override @useResult
$Res call({
 int totalProjectedMinor, int spentSoFarMinor, int fixedPaidMinor, int fixedDueMinor, int fixedDueCount, int coreVariablePaidMinor, int estimatedRemainingVariableMinor, int outlierExcessMinor, int coreDailyPaceMinor, int priorCoreDailyMinor, int blendedDailyPaceMinor, int elapsedDays, int remainingDays, int baselineMonthsCount, String baselineLabel, List<String> fixedDueNames
});




}
/// @nodoc
class __$ProjectedExpenseBreakdownCopyWithImpl<$Res>
    implements _$ProjectedExpenseBreakdownCopyWith<$Res> {
  __$ProjectedExpenseBreakdownCopyWithImpl(this._self, this._then);

  final _ProjectedExpenseBreakdown _self;
  final $Res Function(_ProjectedExpenseBreakdown) _then;

/// Create a copy of ProjectedExpenseBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalProjectedMinor = null,Object? spentSoFarMinor = null,Object? fixedPaidMinor = null,Object? fixedDueMinor = null,Object? fixedDueCount = null,Object? coreVariablePaidMinor = null,Object? estimatedRemainingVariableMinor = null,Object? outlierExcessMinor = null,Object? coreDailyPaceMinor = null,Object? priorCoreDailyMinor = null,Object? blendedDailyPaceMinor = null,Object? elapsedDays = null,Object? remainingDays = null,Object? baselineMonthsCount = null,Object? baselineLabel = null,Object? fixedDueNames = null,}) {
  return _then(_ProjectedExpenseBreakdown(
totalProjectedMinor: null == totalProjectedMinor ? _self.totalProjectedMinor : totalProjectedMinor // ignore: cast_nullable_to_non_nullable
as int,spentSoFarMinor: null == spentSoFarMinor ? _self.spentSoFarMinor : spentSoFarMinor // ignore: cast_nullable_to_non_nullable
as int,fixedPaidMinor: null == fixedPaidMinor ? _self.fixedPaidMinor : fixedPaidMinor // ignore: cast_nullable_to_non_nullable
as int,fixedDueMinor: null == fixedDueMinor ? _self.fixedDueMinor : fixedDueMinor // ignore: cast_nullable_to_non_nullable
as int,fixedDueCount: null == fixedDueCount ? _self.fixedDueCount : fixedDueCount // ignore: cast_nullable_to_non_nullable
as int,coreVariablePaidMinor: null == coreVariablePaidMinor ? _self.coreVariablePaidMinor : coreVariablePaidMinor // ignore: cast_nullable_to_non_nullable
as int,estimatedRemainingVariableMinor: null == estimatedRemainingVariableMinor ? _self.estimatedRemainingVariableMinor : estimatedRemainingVariableMinor // ignore: cast_nullable_to_non_nullable
as int,outlierExcessMinor: null == outlierExcessMinor ? _self.outlierExcessMinor : outlierExcessMinor // ignore: cast_nullable_to_non_nullable
as int,coreDailyPaceMinor: null == coreDailyPaceMinor ? _self.coreDailyPaceMinor : coreDailyPaceMinor // ignore: cast_nullable_to_non_nullable
as int,priorCoreDailyMinor: null == priorCoreDailyMinor ? _self.priorCoreDailyMinor : priorCoreDailyMinor // ignore: cast_nullable_to_non_nullable
as int,blendedDailyPaceMinor: null == blendedDailyPaceMinor ? _self.blendedDailyPaceMinor : blendedDailyPaceMinor // ignore: cast_nullable_to_non_nullable
as int,elapsedDays: null == elapsedDays ? _self.elapsedDays : elapsedDays // ignore: cast_nullable_to_non_nullable
as int,remainingDays: null == remainingDays ? _self.remainingDays : remainingDays // ignore: cast_nullable_to_non_nullable
as int,baselineMonthsCount: null == baselineMonthsCount ? _self.baselineMonthsCount : baselineMonthsCount // ignore: cast_nullable_to_non_nullable
as int,baselineLabel: null == baselineLabel ? _self.baselineLabel : baselineLabel // ignore: cast_nullable_to_non_nullable
as String,fixedDueNames: null == fixedDueNames ? _self._fixedDueNames : fixedDueNames // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$AnalysisSnapshot {

 PeriodRange get range; int get periodExpenseMinor; int get periodIncomeMinor; int get periodNetMinor; int get prevExpenseMinor; int get prevIncomeMinor; int get prevNetMinor; int? get projectedMonthEndExpenseMinor; ProjectedExpenseBreakdown? get projection; int? get coreDailySpendMinor; String? get biggestExpenseDescription; int? get biggestExpenseMinor; String get currencyCode; String get currencySymbol; int get decimalPlaces; List<CategoryBreakdownItem> get expenseCategories; List<CategoryBreakdownItem> get incomeCategories; List<FlowBarItem> get expenseFlow; List<FlowBarItem> get incomeFlow; List<AccountFlowItem> get accountFlows; List<int> get netWorthSparklineMinor; List<BudgetProgressItem> get budgetProgress; List<TagBreakdownItem> get tagBreakdown; List<BillStatusItem> get bills; int get unbudgetedExpenseMinor; int get unbudgetedExpenseCount; bool get hasAnyBudgets; double? get savingsRatePercent; int get avgDailySpendMinor;
/// Create a copy of AnalysisSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisSnapshotCopyWith<AnalysisSnapshot> get copyWith => _$AnalysisSnapshotCopyWithImpl<AnalysisSnapshot>(this as AnalysisSnapshot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AnalysisSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisSnapshot&&(identical(other.range, _this.range) || other.range == _this.range)&&(identical(other.periodExpenseMinor, _this.periodExpenseMinor) || other.periodExpenseMinor == _this.periodExpenseMinor)&&(identical(other.periodIncomeMinor, _this.periodIncomeMinor) || other.periodIncomeMinor == _this.periodIncomeMinor)&&(identical(other.periodNetMinor, _this.periodNetMinor) || other.periodNetMinor == _this.periodNetMinor)&&(identical(other.prevExpenseMinor, _this.prevExpenseMinor) || other.prevExpenseMinor == _this.prevExpenseMinor)&&(identical(other.prevIncomeMinor, _this.prevIncomeMinor) || other.prevIncomeMinor == _this.prevIncomeMinor)&&(identical(other.prevNetMinor, _this.prevNetMinor) || other.prevNetMinor == _this.prevNetMinor)&&(identical(other.projectedMonthEndExpenseMinor, _this.projectedMonthEndExpenseMinor) || other.projectedMonthEndExpenseMinor == _this.projectedMonthEndExpenseMinor)&&(identical(other.projection, _this.projection) || other.projection == _this.projection)&&(identical(other.coreDailySpendMinor, _this.coreDailySpendMinor) || other.coreDailySpendMinor == _this.coreDailySpendMinor)&&(identical(other.biggestExpenseDescription, _this.biggestExpenseDescription) || other.biggestExpenseDescription == _this.biggestExpenseDescription)&&(identical(other.biggestExpenseMinor, _this.biggestExpenseMinor) || other.biggestExpenseMinor == _this.biggestExpenseMinor)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.currencySymbol, _this.currencySymbol) || other.currencySymbol == _this.currencySymbol)&&(identical(other.decimalPlaces, _this.decimalPlaces) || other.decimalPlaces == _this.decimalPlaces)&&const DeepCollectionEquality().equals(other.expenseCategories, _this.expenseCategories)&&const DeepCollectionEquality().equals(other.incomeCategories, _this.incomeCategories)&&const DeepCollectionEquality().equals(other.expenseFlow, _this.expenseFlow)&&const DeepCollectionEquality().equals(other.incomeFlow, _this.incomeFlow)&&const DeepCollectionEquality().equals(other.accountFlows, _this.accountFlows)&&const DeepCollectionEquality().equals(other.netWorthSparklineMinor, _this.netWorthSparklineMinor)&&const DeepCollectionEquality().equals(other.budgetProgress, _this.budgetProgress)&&const DeepCollectionEquality().equals(other.tagBreakdown, _this.tagBreakdown)&&const DeepCollectionEquality().equals(other.bills, _this.bills)&&(identical(other.unbudgetedExpenseMinor, _this.unbudgetedExpenseMinor) || other.unbudgetedExpenseMinor == _this.unbudgetedExpenseMinor)&&(identical(other.unbudgetedExpenseCount, _this.unbudgetedExpenseCount) || other.unbudgetedExpenseCount == _this.unbudgetedExpenseCount)&&(identical(other.hasAnyBudgets, _this.hasAnyBudgets) || other.hasAnyBudgets == _this.hasAnyBudgets)&&(identical(other.savingsRatePercent, _this.savingsRatePercent) || other.savingsRatePercent == _this.savingsRatePercent)&&(identical(other.avgDailySpendMinor, _this.avgDailySpendMinor) || other.avgDailySpendMinor == _this.avgDailySpendMinor));
}


@override
int get hashCode {
  final _this = this as AnalysisSnapshot;
  return Object.hashAll([runtimeType,_this.range,_this.periodExpenseMinor,_this.periodIncomeMinor,_this.periodNetMinor,_this.prevExpenseMinor,_this.prevIncomeMinor,_this.prevNetMinor,_this.projectedMonthEndExpenseMinor,_this.projection,_this.coreDailySpendMinor,_this.biggestExpenseDescription,_this.biggestExpenseMinor,_this.currencyCode,_this.currencySymbol,_this.decimalPlaces,const DeepCollectionEquality().hash(_this.expenseCategories),const DeepCollectionEquality().hash(_this.incomeCategories),const DeepCollectionEquality().hash(_this.expenseFlow),const DeepCollectionEquality().hash(_this.incomeFlow),const DeepCollectionEquality().hash(_this.accountFlows),const DeepCollectionEquality().hash(_this.netWorthSparklineMinor),const DeepCollectionEquality().hash(_this.budgetProgress),const DeepCollectionEquality().hash(_this.tagBreakdown),const DeepCollectionEquality().hash(_this.bills),_this.unbudgetedExpenseMinor,_this.unbudgetedExpenseCount,_this.hasAnyBudgets,_this.savingsRatePercent,_this.avgDailySpendMinor]);
}

@override
String toString() {
  final _this = this as AnalysisSnapshot;
  return 'AnalysisSnapshot(range: ${_this.range}, periodExpenseMinor: ${_this.periodExpenseMinor}, periodIncomeMinor: ${_this.periodIncomeMinor}, periodNetMinor: ${_this.periodNetMinor}, prevExpenseMinor: ${_this.prevExpenseMinor}, prevIncomeMinor: ${_this.prevIncomeMinor}, prevNetMinor: ${_this.prevNetMinor}, projectedMonthEndExpenseMinor: ${_this.projectedMonthEndExpenseMinor}, projection: ${_this.projection}, coreDailySpendMinor: ${_this.coreDailySpendMinor}, biggestExpenseDescription: ${_this.biggestExpenseDescription}, biggestExpenseMinor: ${_this.biggestExpenseMinor}, currencyCode: ${_this.currencyCode}, currencySymbol: ${_this.currencySymbol}, decimalPlaces: ${_this.decimalPlaces}, expenseCategories: ${_this.expenseCategories}, incomeCategories: ${_this.incomeCategories}, expenseFlow: ${_this.expenseFlow}, incomeFlow: ${_this.incomeFlow}, accountFlows: ${_this.accountFlows}, netWorthSparklineMinor: ${_this.netWorthSparklineMinor}, budgetProgress: ${_this.budgetProgress}, tagBreakdown: ${_this.tagBreakdown}, bills: ${_this.bills}, unbudgetedExpenseMinor: ${_this.unbudgetedExpenseMinor}, unbudgetedExpenseCount: ${_this.unbudgetedExpenseCount}, hasAnyBudgets: ${_this.hasAnyBudgets}, savingsRatePercent: ${_this.savingsRatePercent}, avgDailySpendMinor: ${_this.avgDailySpendMinor})';
}


}

/// @nodoc
abstract mixin class $AnalysisSnapshotCopyWith<$Res>  {
  factory $AnalysisSnapshotCopyWith(AnalysisSnapshot value, $Res Function(AnalysisSnapshot) _then) = _$AnalysisSnapshotCopyWithImpl;
@useResult
$Res call({
 PeriodRange range, int periodExpenseMinor, int periodIncomeMinor, int periodNetMinor, int prevExpenseMinor, int prevIncomeMinor, int prevNetMinor, int? projectedMonthEndExpenseMinor, ProjectedExpenseBreakdown? projection, int? coreDailySpendMinor, String? biggestExpenseDescription, int? biggestExpenseMinor, String currencyCode, String currencySymbol, int decimalPlaces, List<CategoryBreakdownItem> expenseCategories, List<CategoryBreakdownItem> incomeCategories, List<FlowBarItem> expenseFlow, List<FlowBarItem> incomeFlow, List<AccountFlowItem> accountFlows, List<int> netWorthSparklineMinor, List<BudgetProgressItem> budgetProgress, List<TagBreakdownItem> tagBreakdown, List<BillStatusItem> bills, int unbudgetedExpenseMinor, int unbudgetedExpenseCount, bool hasAnyBudgets, double? savingsRatePercent, int avgDailySpendMinor
});


$ProjectedExpenseBreakdownCopyWith<$Res>? get projection;

}
/// @nodoc
class _$AnalysisSnapshotCopyWithImpl<$Res>
    implements $AnalysisSnapshotCopyWith<$Res> {
  _$AnalysisSnapshotCopyWithImpl(this._self, this._then);

  final AnalysisSnapshot _self;
  final $Res Function(AnalysisSnapshot) _then;

/// Create a copy of AnalysisSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? range = null,Object? periodExpenseMinor = null,Object? periodIncomeMinor = null,Object? periodNetMinor = null,Object? prevExpenseMinor = null,Object? prevIncomeMinor = null,Object? prevNetMinor = null,Object? projectedMonthEndExpenseMinor = freezed,Object? projection = freezed,Object? coreDailySpendMinor = freezed,Object? biggestExpenseDescription = freezed,Object? biggestExpenseMinor = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? decimalPlaces = null,Object? expenseCategories = null,Object? incomeCategories = null,Object? expenseFlow = null,Object? incomeFlow = null,Object? accountFlows = null,Object? netWorthSparklineMinor = null,Object? budgetProgress = null,Object? tagBreakdown = null,Object? bills = null,Object? unbudgetedExpenseMinor = null,Object? unbudgetedExpenseCount = null,Object? hasAnyBudgets = null,Object? savingsRatePercent = freezed,Object? avgDailySpendMinor = null,}) {
  return _then(AnalysisSnapshot(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as PeriodRange,periodExpenseMinor: null == periodExpenseMinor ? _self.periodExpenseMinor : periodExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,periodIncomeMinor: null == periodIncomeMinor ? _self.periodIncomeMinor : periodIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,periodNetMinor: null == periodNetMinor ? _self.periodNetMinor : periodNetMinor // ignore: cast_nullable_to_non_nullable
as int,prevExpenseMinor: null == prevExpenseMinor ? _self.prevExpenseMinor : prevExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,prevIncomeMinor: null == prevIncomeMinor ? _self.prevIncomeMinor : prevIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,prevNetMinor: null == prevNetMinor ? _self.prevNetMinor : prevNetMinor // ignore: cast_nullable_to_non_nullable
as int,projectedMonthEndExpenseMinor: freezed == projectedMonthEndExpenseMinor ? _self.projectedMonthEndExpenseMinor : projectedMonthEndExpenseMinor // ignore: cast_nullable_to_non_nullable
as int?,projection: freezed == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as ProjectedExpenseBreakdown?,coreDailySpendMinor: freezed == coreDailySpendMinor ? _self.coreDailySpendMinor : coreDailySpendMinor // ignore: cast_nullable_to_non_nullable
as int?,biggestExpenseDescription: freezed == biggestExpenseDescription ? _self.biggestExpenseDescription : biggestExpenseDescription // ignore: cast_nullable_to_non_nullable
as String?,biggestExpenseMinor: freezed == biggestExpenseMinor ? _self.biggestExpenseMinor : biggestExpenseMinor // ignore: cast_nullable_to_non_nullable
as int?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,expenseCategories: null == expenseCategories ? _self.expenseCategories : expenseCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryBreakdownItem>,incomeCategories: null == incomeCategories ? _self.incomeCategories : incomeCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryBreakdownItem>,expenseFlow: null == expenseFlow ? _self.expenseFlow : expenseFlow // ignore: cast_nullable_to_non_nullable
as List<FlowBarItem>,incomeFlow: null == incomeFlow ? _self.incomeFlow : incomeFlow // ignore: cast_nullable_to_non_nullable
as List<FlowBarItem>,accountFlows: null == accountFlows ? _self.accountFlows : accountFlows // ignore: cast_nullable_to_non_nullable
as List<AccountFlowItem>,netWorthSparklineMinor: null == netWorthSparklineMinor ? _self.netWorthSparklineMinor : netWorthSparklineMinor // ignore: cast_nullable_to_non_nullable
as List<int>,budgetProgress: null == budgetProgress ? _self.budgetProgress : budgetProgress // ignore: cast_nullable_to_non_nullable
as List<BudgetProgressItem>,tagBreakdown: null == tagBreakdown ? _self.tagBreakdown : tagBreakdown // ignore: cast_nullable_to_non_nullable
as List<TagBreakdownItem>,bills: null == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<BillStatusItem>,unbudgetedExpenseMinor: null == unbudgetedExpenseMinor ? _self.unbudgetedExpenseMinor : unbudgetedExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,unbudgetedExpenseCount: null == unbudgetedExpenseCount ? _self.unbudgetedExpenseCount : unbudgetedExpenseCount // ignore: cast_nullable_to_non_nullable
as int,hasAnyBudgets: null == hasAnyBudgets ? _self.hasAnyBudgets : hasAnyBudgets // ignore: cast_nullable_to_non_nullable
as bool,savingsRatePercent: freezed == savingsRatePercent ? _self.savingsRatePercent : savingsRatePercent // ignore: cast_nullable_to_non_nullable
as double?,avgDailySpendMinor: null == avgDailySpendMinor ? _self.avgDailySpendMinor : avgDailySpendMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AnalysisSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectedExpenseBreakdownCopyWith<$Res>? get projection {
    if (_self.projection == null) {
    return null;
  }

  return $ProjectedExpenseBreakdownCopyWith<$Res>(_self.projection!, (value) {
    return _then(_self.copyWith(projection: value));
  });
}
}


/// Adds pattern-matching-related methods to [AnalysisSnapshot].
extension AnalysisSnapshotPatterns on AnalysisSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalysisSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalysisSnapshot() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalysisSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _AnalysisSnapshot():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalysisSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _AnalysisSnapshot() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PeriodRange range,  int periodExpenseMinor,  int periodIncomeMinor,  int periodNetMinor,  int prevExpenseMinor,  int prevIncomeMinor,  int prevNetMinor,  int? projectedMonthEndExpenseMinor,  ProjectedExpenseBreakdown? projection,  int? coreDailySpendMinor,  String? biggestExpenseDescription,  int? biggestExpenseMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  List<CategoryBreakdownItem> expenseCategories,  List<CategoryBreakdownItem> incomeCategories,  List<FlowBarItem> expenseFlow,  List<FlowBarItem> incomeFlow,  List<AccountFlowItem> accountFlows,  List<int> netWorthSparklineMinor,  List<BudgetProgressItem> budgetProgress,  List<TagBreakdownItem> tagBreakdown,  List<BillStatusItem> bills,  int unbudgetedExpenseMinor,  int unbudgetedExpenseCount,  bool hasAnyBudgets,  double? savingsRatePercent,  int avgDailySpendMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalysisSnapshot() when $default != null:
return $default(_that.range,_that.periodExpenseMinor,_that.periodIncomeMinor,_that.periodNetMinor,_that.prevExpenseMinor,_that.prevIncomeMinor,_that.prevNetMinor,_that.projectedMonthEndExpenseMinor,_that.projection,_that.coreDailySpendMinor,_that.biggestExpenseDescription,_that.biggestExpenseMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.expenseCategories,_that.incomeCategories,_that.expenseFlow,_that.incomeFlow,_that.accountFlows,_that.netWorthSparklineMinor,_that.budgetProgress,_that.tagBreakdown,_that.bills,_that.unbudgetedExpenseMinor,_that.unbudgetedExpenseCount,_that.hasAnyBudgets,_that.savingsRatePercent,_that.avgDailySpendMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PeriodRange range,  int periodExpenseMinor,  int periodIncomeMinor,  int periodNetMinor,  int prevExpenseMinor,  int prevIncomeMinor,  int prevNetMinor,  int? projectedMonthEndExpenseMinor,  ProjectedExpenseBreakdown? projection,  int? coreDailySpendMinor,  String? biggestExpenseDescription,  int? biggestExpenseMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  List<CategoryBreakdownItem> expenseCategories,  List<CategoryBreakdownItem> incomeCategories,  List<FlowBarItem> expenseFlow,  List<FlowBarItem> incomeFlow,  List<AccountFlowItem> accountFlows,  List<int> netWorthSparklineMinor,  List<BudgetProgressItem> budgetProgress,  List<TagBreakdownItem> tagBreakdown,  List<BillStatusItem> bills,  int unbudgetedExpenseMinor,  int unbudgetedExpenseCount,  bool hasAnyBudgets,  double? savingsRatePercent,  int avgDailySpendMinor)  $default,) {final _that = this;
switch (_that) {
case _AnalysisSnapshot():
return $default(_that.range,_that.periodExpenseMinor,_that.periodIncomeMinor,_that.periodNetMinor,_that.prevExpenseMinor,_that.prevIncomeMinor,_that.prevNetMinor,_that.projectedMonthEndExpenseMinor,_that.projection,_that.coreDailySpendMinor,_that.biggestExpenseDescription,_that.biggestExpenseMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.expenseCategories,_that.incomeCategories,_that.expenseFlow,_that.incomeFlow,_that.accountFlows,_that.netWorthSparklineMinor,_that.budgetProgress,_that.tagBreakdown,_that.bills,_that.unbudgetedExpenseMinor,_that.unbudgetedExpenseCount,_that.hasAnyBudgets,_that.savingsRatePercent,_that.avgDailySpendMinor);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PeriodRange range,  int periodExpenseMinor,  int periodIncomeMinor,  int periodNetMinor,  int prevExpenseMinor,  int prevIncomeMinor,  int prevNetMinor,  int? projectedMonthEndExpenseMinor,  ProjectedExpenseBreakdown? projection,  int? coreDailySpendMinor,  String? biggestExpenseDescription,  int? biggestExpenseMinor,  String currencyCode,  String currencySymbol,  int decimalPlaces,  List<CategoryBreakdownItem> expenseCategories,  List<CategoryBreakdownItem> incomeCategories,  List<FlowBarItem> expenseFlow,  List<FlowBarItem> incomeFlow,  List<AccountFlowItem> accountFlows,  List<int> netWorthSparklineMinor,  List<BudgetProgressItem> budgetProgress,  List<TagBreakdownItem> tagBreakdown,  List<BillStatusItem> bills,  int unbudgetedExpenseMinor,  int unbudgetedExpenseCount,  bool hasAnyBudgets,  double? savingsRatePercent,  int avgDailySpendMinor)?  $default,) {final _that = this;
switch (_that) {
case _AnalysisSnapshot() when $default != null:
return $default(_that.range,_that.periodExpenseMinor,_that.periodIncomeMinor,_that.periodNetMinor,_that.prevExpenseMinor,_that.prevIncomeMinor,_that.prevNetMinor,_that.projectedMonthEndExpenseMinor,_that.projection,_that.coreDailySpendMinor,_that.biggestExpenseDescription,_that.biggestExpenseMinor,_that.currencyCode,_that.currencySymbol,_that.decimalPlaces,_that.expenseCategories,_that.incomeCategories,_that.expenseFlow,_that.incomeFlow,_that.accountFlows,_that.netWorthSparklineMinor,_that.budgetProgress,_that.tagBreakdown,_that.bills,_that.unbudgetedExpenseMinor,_that.unbudgetedExpenseCount,_that.hasAnyBudgets,_that.savingsRatePercent,_that.avgDailySpendMinor);case _:
  return null;

}
}

}

/// @nodoc


class _AnalysisSnapshot implements AnalysisSnapshot {
  const _AnalysisSnapshot({required this.range, required this.periodExpenseMinor, required this.periodIncomeMinor, required this.periodNetMinor, this.prevExpenseMinor = 0, this.prevIncomeMinor = 0, this.prevNetMinor = 0, this.projectedMonthEndExpenseMinor, this.projection, this.coreDailySpendMinor, this.biggestExpenseDescription, this.biggestExpenseMinor, required this.currencyCode, required this.currencySymbol, this.decimalPlaces = 2,  List<CategoryBreakdownItem> expenseCategories = const <CategoryBreakdownItem>[],  List<CategoryBreakdownItem> incomeCategories = const <CategoryBreakdownItem>[],  List<FlowBarItem> expenseFlow = const <FlowBarItem>[],  List<FlowBarItem> incomeFlow = const <FlowBarItem>[],  List<AccountFlowItem> accountFlows = const <AccountFlowItem>[],  List<int> netWorthSparklineMinor = const <int>[],  List<BudgetProgressItem> budgetProgress = const <BudgetProgressItem>[],  List<TagBreakdownItem> tagBreakdown = const <TagBreakdownItem>[],  List<BillStatusItem> bills = const <BillStatusItem>[], this.unbudgetedExpenseMinor = 0, this.unbudgetedExpenseCount = 0, this.hasAnyBudgets = false, this.savingsRatePercent, required this.avgDailySpendMinor}): _expenseCategories = expenseCategories,_incomeCategories = incomeCategories,_expenseFlow = expenseFlow,_incomeFlow = incomeFlow,_accountFlows = accountFlows,_netWorthSparklineMinor = netWorthSparklineMinor,_budgetProgress = budgetProgress,_tagBreakdown = tagBreakdown,_bills = bills;
  

@override final  PeriodRange range;
@override final  int periodExpenseMinor;
@override final  int periodIncomeMinor;
@override final  int periodNetMinor;
@override@JsonKey() final  int prevExpenseMinor;
@override@JsonKey() final  int prevIncomeMinor;
@override@JsonKey() final  int prevNetMinor;
@override final  int? projectedMonthEndExpenseMinor;
@override final  ProjectedExpenseBreakdown? projection;
@override final  int? coreDailySpendMinor;
@override final  String? biggestExpenseDescription;
@override final  int? biggestExpenseMinor;
@override final  String currencyCode;
@override final  String currencySymbol;
@override@JsonKey() final  int decimalPlaces;
 final  List<CategoryBreakdownItem> _expenseCategories;
@override@JsonKey() List<CategoryBreakdownItem> get expenseCategories {
  if (_expenseCategories is EqualUnmodifiableListView) return _expenseCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenseCategories);
}

 final  List<CategoryBreakdownItem> _incomeCategories;
@override@JsonKey() List<CategoryBreakdownItem> get incomeCategories {
  if (_incomeCategories is EqualUnmodifiableListView) return _incomeCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_incomeCategories);
}

 final  List<FlowBarItem> _expenseFlow;
@override@JsonKey() List<FlowBarItem> get expenseFlow {
  if (_expenseFlow is EqualUnmodifiableListView) return _expenseFlow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenseFlow);
}

 final  List<FlowBarItem> _incomeFlow;
@override@JsonKey() List<FlowBarItem> get incomeFlow {
  if (_incomeFlow is EqualUnmodifiableListView) return _incomeFlow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_incomeFlow);
}

 final  List<AccountFlowItem> _accountFlows;
@override@JsonKey() List<AccountFlowItem> get accountFlows {
  if (_accountFlows is EqualUnmodifiableListView) return _accountFlows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accountFlows);
}

 final  List<int> _netWorthSparklineMinor;
@override@JsonKey() List<int> get netWorthSparklineMinor {
  if (_netWorthSparklineMinor is EqualUnmodifiableListView) return _netWorthSparklineMinor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_netWorthSparklineMinor);
}

 final  List<BudgetProgressItem> _budgetProgress;
@override@JsonKey() List<BudgetProgressItem> get budgetProgress {
  if (_budgetProgress is EqualUnmodifiableListView) return _budgetProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_budgetProgress);
}

 final  List<TagBreakdownItem> _tagBreakdown;
@override@JsonKey() List<TagBreakdownItem> get tagBreakdown {
  if (_tagBreakdown is EqualUnmodifiableListView) return _tagBreakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagBreakdown);
}

 final  List<BillStatusItem> _bills;
@override@JsonKey() List<BillStatusItem> get bills {
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bills);
}

@override@JsonKey() final  int unbudgetedExpenseMinor;
@override@JsonKey() final  int unbudgetedExpenseCount;
@override@JsonKey() final  bool hasAnyBudgets;
@override final  double? savingsRatePercent;
@override final  int avgDailySpendMinor;

/// Create a copy of AnalysisSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalysisSnapshotCopyWith<_AnalysisSnapshot> get copyWith => __$AnalysisSnapshotCopyWithImpl<_AnalysisSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalysisSnapshot&&(identical(other.range, range) || other.range == range)&&(identical(other.periodExpenseMinor, periodExpenseMinor) || other.periodExpenseMinor == periodExpenseMinor)&&(identical(other.periodIncomeMinor, periodIncomeMinor) || other.periodIncomeMinor == periodIncomeMinor)&&(identical(other.periodNetMinor, periodNetMinor) || other.periodNetMinor == periodNetMinor)&&(identical(other.prevExpenseMinor, prevExpenseMinor) || other.prevExpenseMinor == prevExpenseMinor)&&(identical(other.prevIncomeMinor, prevIncomeMinor) || other.prevIncomeMinor == prevIncomeMinor)&&(identical(other.prevNetMinor, prevNetMinor) || other.prevNetMinor == prevNetMinor)&&(identical(other.projectedMonthEndExpenseMinor, projectedMonthEndExpenseMinor) || other.projectedMonthEndExpenseMinor == projectedMonthEndExpenseMinor)&&(identical(other.projection, projection) || other.projection == projection)&&(identical(other.coreDailySpendMinor, coreDailySpendMinor) || other.coreDailySpendMinor == coreDailySpendMinor)&&(identical(other.biggestExpenseDescription, biggestExpenseDescription) || other.biggestExpenseDescription == biggestExpenseDescription)&&(identical(other.biggestExpenseMinor, biggestExpenseMinor) || other.biggestExpenseMinor == biggestExpenseMinor)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol)&&(identical(other.decimalPlaces, decimalPlaces) || other.decimalPlaces == decimalPlaces)&&const DeepCollectionEquality().equals(other.expenseCategories, _expenseCategories)&&const DeepCollectionEquality().equals(other.incomeCategories, _incomeCategories)&&const DeepCollectionEquality().equals(other.expenseFlow, _expenseFlow)&&const DeepCollectionEquality().equals(other.incomeFlow, _incomeFlow)&&const DeepCollectionEquality().equals(other.accountFlows, _accountFlows)&&const DeepCollectionEquality().equals(other.netWorthSparklineMinor, _netWorthSparklineMinor)&&const DeepCollectionEquality().equals(other.budgetProgress, _budgetProgress)&&const DeepCollectionEquality().equals(other.tagBreakdown, _tagBreakdown)&&const DeepCollectionEquality().equals(other.bills, _bills)&&(identical(other.unbudgetedExpenseMinor, unbudgetedExpenseMinor) || other.unbudgetedExpenseMinor == unbudgetedExpenseMinor)&&(identical(other.unbudgetedExpenseCount, unbudgetedExpenseCount) || other.unbudgetedExpenseCount == unbudgetedExpenseCount)&&(identical(other.hasAnyBudgets, hasAnyBudgets) || other.hasAnyBudgets == hasAnyBudgets)&&(identical(other.savingsRatePercent, savingsRatePercent) || other.savingsRatePercent == savingsRatePercent)&&(identical(other.avgDailySpendMinor, avgDailySpendMinor) || other.avgDailySpendMinor == avgDailySpendMinor));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,range,periodExpenseMinor,periodIncomeMinor,periodNetMinor,prevExpenseMinor,prevIncomeMinor,prevNetMinor,projectedMonthEndExpenseMinor,projection,coreDailySpendMinor,biggestExpenseDescription,biggestExpenseMinor,currencyCode,currencySymbol,decimalPlaces,const DeepCollectionEquality().hash(_expenseCategories),const DeepCollectionEquality().hash(_incomeCategories),const DeepCollectionEquality().hash(_expenseFlow),const DeepCollectionEquality().hash(_incomeFlow),const DeepCollectionEquality().hash(_accountFlows),const DeepCollectionEquality().hash(_netWorthSparklineMinor),const DeepCollectionEquality().hash(_budgetProgress),const DeepCollectionEquality().hash(_tagBreakdown),const DeepCollectionEquality().hash(_bills),unbudgetedExpenseMinor,unbudgetedExpenseCount,hasAnyBudgets,savingsRatePercent,avgDailySpendMinor]);
}

@override
String toString() {
    return 'AnalysisSnapshot(range: $range, periodExpenseMinor: $periodExpenseMinor, periodIncomeMinor: $periodIncomeMinor, periodNetMinor: $periodNetMinor, prevExpenseMinor: $prevExpenseMinor, prevIncomeMinor: $prevIncomeMinor, prevNetMinor: $prevNetMinor, projectedMonthEndExpenseMinor: $projectedMonthEndExpenseMinor, projection: $projection, coreDailySpendMinor: $coreDailySpendMinor, biggestExpenseDescription: $biggestExpenseDescription, biggestExpenseMinor: $biggestExpenseMinor, currencyCode: $currencyCode, currencySymbol: $currencySymbol, decimalPlaces: $decimalPlaces, expenseCategories: $expenseCategories, incomeCategories: $incomeCategories, expenseFlow: $expenseFlow, incomeFlow: $incomeFlow, accountFlows: $accountFlows, netWorthSparklineMinor: $netWorthSparklineMinor, budgetProgress: $budgetProgress, tagBreakdown: $tagBreakdown, bills: $bills, unbudgetedExpenseMinor: $unbudgetedExpenseMinor, unbudgetedExpenseCount: $unbudgetedExpenseCount, hasAnyBudgets: $hasAnyBudgets, savingsRatePercent: $savingsRatePercent, avgDailySpendMinor: $avgDailySpendMinor)';
}


}

/// @nodoc
abstract mixin class _$AnalysisSnapshotCopyWith<$Res> implements $AnalysisSnapshotCopyWith<$Res> {
  factory _$AnalysisSnapshotCopyWith(_AnalysisSnapshot value, $Res Function(_AnalysisSnapshot) _then) = __$AnalysisSnapshotCopyWithImpl;
@override @useResult
$Res call({
 PeriodRange range, int periodExpenseMinor, int periodIncomeMinor, int periodNetMinor, int prevExpenseMinor, int prevIncomeMinor, int prevNetMinor, int? projectedMonthEndExpenseMinor, ProjectedExpenseBreakdown? projection, int? coreDailySpendMinor, String? biggestExpenseDescription, int? biggestExpenseMinor, String currencyCode, String currencySymbol, int decimalPlaces, List<CategoryBreakdownItem> expenseCategories, List<CategoryBreakdownItem> incomeCategories, List<FlowBarItem> expenseFlow, List<FlowBarItem> incomeFlow, List<AccountFlowItem> accountFlows, List<int> netWorthSparklineMinor, List<BudgetProgressItem> budgetProgress, List<TagBreakdownItem> tagBreakdown, List<BillStatusItem> bills, int unbudgetedExpenseMinor, int unbudgetedExpenseCount, bool hasAnyBudgets, double? savingsRatePercent, int avgDailySpendMinor
});


@override $ProjectedExpenseBreakdownCopyWith<$Res>? get projection;

}
/// @nodoc
class __$AnalysisSnapshotCopyWithImpl<$Res>
    implements _$AnalysisSnapshotCopyWith<$Res> {
  __$AnalysisSnapshotCopyWithImpl(this._self, this._then);

  final _AnalysisSnapshot _self;
  final $Res Function(_AnalysisSnapshot) _then;

/// Create a copy of AnalysisSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = null,Object? periodExpenseMinor = null,Object? periodIncomeMinor = null,Object? periodNetMinor = null,Object? prevExpenseMinor = null,Object? prevIncomeMinor = null,Object? prevNetMinor = null,Object? projectedMonthEndExpenseMinor = freezed,Object? projection = freezed,Object? coreDailySpendMinor = freezed,Object? biggestExpenseDescription = freezed,Object? biggestExpenseMinor = freezed,Object? currencyCode = null,Object? currencySymbol = null,Object? decimalPlaces = null,Object? expenseCategories = null,Object? incomeCategories = null,Object? expenseFlow = null,Object? incomeFlow = null,Object? accountFlows = null,Object? netWorthSparklineMinor = null,Object? budgetProgress = null,Object? tagBreakdown = null,Object? bills = null,Object? unbudgetedExpenseMinor = null,Object? unbudgetedExpenseCount = null,Object? hasAnyBudgets = null,Object? savingsRatePercent = freezed,Object? avgDailySpendMinor = null,}) {
  return _then(_AnalysisSnapshot(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as PeriodRange,periodExpenseMinor: null == periodExpenseMinor ? _self.periodExpenseMinor : periodExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,periodIncomeMinor: null == periodIncomeMinor ? _self.periodIncomeMinor : periodIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,periodNetMinor: null == periodNetMinor ? _self.periodNetMinor : periodNetMinor // ignore: cast_nullable_to_non_nullable
as int,prevExpenseMinor: null == prevExpenseMinor ? _self.prevExpenseMinor : prevExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,prevIncomeMinor: null == prevIncomeMinor ? _self.prevIncomeMinor : prevIncomeMinor // ignore: cast_nullable_to_non_nullable
as int,prevNetMinor: null == prevNetMinor ? _self.prevNetMinor : prevNetMinor // ignore: cast_nullable_to_non_nullable
as int,projectedMonthEndExpenseMinor: freezed == projectedMonthEndExpenseMinor ? _self.projectedMonthEndExpenseMinor : projectedMonthEndExpenseMinor // ignore: cast_nullable_to_non_nullable
as int?,projection: freezed == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as ProjectedExpenseBreakdown?,coreDailySpendMinor: freezed == coreDailySpendMinor ? _self.coreDailySpendMinor : coreDailySpendMinor // ignore: cast_nullable_to_non_nullable
as int?,biggestExpenseDescription: freezed == biggestExpenseDescription ? _self.biggestExpenseDescription : biggestExpenseDescription // ignore: cast_nullable_to_non_nullable
as String?,biggestExpenseMinor: freezed == biggestExpenseMinor ? _self.biggestExpenseMinor : biggestExpenseMinor // ignore: cast_nullable_to_non_nullable
as int?,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,decimalPlaces: null == decimalPlaces ? _self.decimalPlaces : decimalPlaces // ignore: cast_nullable_to_non_nullable
as int,expenseCategories: null == expenseCategories ? _self._expenseCategories : expenseCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryBreakdownItem>,incomeCategories: null == incomeCategories ? _self._incomeCategories : incomeCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryBreakdownItem>,expenseFlow: null == expenseFlow ? _self._expenseFlow : expenseFlow // ignore: cast_nullable_to_non_nullable
as List<FlowBarItem>,incomeFlow: null == incomeFlow ? _self._incomeFlow : incomeFlow // ignore: cast_nullable_to_non_nullable
as List<FlowBarItem>,accountFlows: null == accountFlows ? _self._accountFlows : accountFlows // ignore: cast_nullable_to_non_nullable
as List<AccountFlowItem>,netWorthSparklineMinor: null == netWorthSparklineMinor ? _self._netWorthSparklineMinor : netWorthSparklineMinor // ignore: cast_nullable_to_non_nullable
as List<int>,budgetProgress: null == budgetProgress ? _self._budgetProgress : budgetProgress // ignore: cast_nullable_to_non_nullable
as List<BudgetProgressItem>,tagBreakdown: null == tagBreakdown ? _self._tagBreakdown : tagBreakdown // ignore: cast_nullable_to_non_nullable
as List<TagBreakdownItem>,bills: null == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<BillStatusItem>,unbudgetedExpenseMinor: null == unbudgetedExpenseMinor ? _self.unbudgetedExpenseMinor : unbudgetedExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,unbudgetedExpenseCount: null == unbudgetedExpenseCount ? _self.unbudgetedExpenseCount : unbudgetedExpenseCount // ignore: cast_nullable_to_non_nullable
as int,hasAnyBudgets: null == hasAnyBudgets ? _self.hasAnyBudgets : hasAnyBudgets // ignore: cast_nullable_to_non_nullable
as bool,savingsRatePercent: freezed == savingsRatePercent ? _self.savingsRatePercent : savingsRatePercent // ignore: cast_nullable_to_non_nullable
as double?,avgDailySpendMinor: null == avgDailySpendMinor ? _self.avgDailySpendMinor : avgDailySpendMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AnalysisSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectedExpenseBreakdownCopyWith<$Res>? get projection {
    if (_self.projection == null) {
    return null;
  }

  return $ProjectedExpenseBreakdownCopyWith<$Res>(_self.projection!, (value) {
    return _then(_self.copyWith(projection: value));
  });
}
}

// dart format on
