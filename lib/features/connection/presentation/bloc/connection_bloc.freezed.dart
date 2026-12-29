// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent()';
}


}

/// @nodoc
class $ConnectionEventCopyWith<$Res>  {
$ConnectionEventCopyWith(ConnectionEvent _, $Res Function(ConnectionEvent) __);
}


/// Adds pattern-matching-related methods to [ConnectionEvent].
extension ConnectionEventPatterns on ConnectionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConnectionStarted value)?  started,TResult Function( ConnectionProbeAndSaveSubmitted value)?  probeAndSaveSubmitted,TResult Function( ConnectionSubmitRequested value)?  submitRequested,TResult Function( ConnectionUrlChanged value)?  urlChanged,TResult Function( ConnectionUrlValidated value)?  urlValidated,TResult Function( ConnectionTokenChanged value)?  tokenChanged,TResult Function( ConnectionTokenValidated value)?  tokenValidated,TResult Function( ConnectionObscureTokenToggled value)?  obscureTokenToggled,TResult Function( ConnectionInsecureHttpToggled value)?  insecureHttpToggled,TResult Function( ConnectionDisconnectRequested value)?  disconnectRequested,TResult Function( ConnectionErrorCleared value)?  errorCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConnectionStarted() when started != null:
return started(_that);case ConnectionProbeAndSaveSubmitted() when probeAndSaveSubmitted != null:
return probeAndSaveSubmitted(_that);case ConnectionSubmitRequested() when submitRequested != null:
return submitRequested(_that);case ConnectionUrlChanged() when urlChanged != null:
return urlChanged(_that);case ConnectionUrlValidated() when urlValidated != null:
return urlValidated(_that);case ConnectionTokenChanged() when tokenChanged != null:
return tokenChanged(_that);case ConnectionTokenValidated() when tokenValidated != null:
return tokenValidated(_that);case ConnectionObscureTokenToggled() when obscureTokenToggled != null:
return obscureTokenToggled(_that);case ConnectionInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that);case ConnectionDisconnectRequested() when disconnectRequested != null:
return disconnectRequested(_that);case ConnectionErrorCleared() when errorCleared != null:
return errorCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConnectionStarted value)  started,required TResult Function( ConnectionProbeAndSaveSubmitted value)  probeAndSaveSubmitted,required TResult Function( ConnectionSubmitRequested value)  submitRequested,required TResult Function( ConnectionUrlChanged value)  urlChanged,required TResult Function( ConnectionUrlValidated value)  urlValidated,required TResult Function( ConnectionTokenChanged value)  tokenChanged,required TResult Function( ConnectionTokenValidated value)  tokenValidated,required TResult Function( ConnectionObscureTokenToggled value)  obscureTokenToggled,required TResult Function( ConnectionInsecureHttpToggled value)  insecureHttpToggled,required TResult Function( ConnectionDisconnectRequested value)  disconnectRequested,required TResult Function( ConnectionErrorCleared value)  errorCleared,}){
final _that = this;
switch (_that) {
case ConnectionStarted():
return started(_that);case ConnectionProbeAndSaveSubmitted():
return probeAndSaveSubmitted(_that);case ConnectionSubmitRequested():
return submitRequested(_that);case ConnectionUrlChanged():
return urlChanged(_that);case ConnectionUrlValidated():
return urlValidated(_that);case ConnectionTokenChanged():
return tokenChanged(_that);case ConnectionTokenValidated():
return tokenValidated(_that);case ConnectionObscureTokenToggled():
return obscureTokenToggled(_that);case ConnectionInsecureHttpToggled():
return insecureHttpToggled(_that);case ConnectionDisconnectRequested():
return disconnectRequested(_that);case ConnectionErrorCleared():
return errorCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConnectionStarted value)?  started,TResult? Function( ConnectionProbeAndSaveSubmitted value)?  probeAndSaveSubmitted,TResult? Function( ConnectionSubmitRequested value)?  submitRequested,TResult? Function( ConnectionUrlChanged value)?  urlChanged,TResult? Function( ConnectionUrlValidated value)?  urlValidated,TResult? Function( ConnectionTokenChanged value)?  tokenChanged,TResult? Function( ConnectionTokenValidated value)?  tokenValidated,TResult? Function( ConnectionObscureTokenToggled value)?  obscureTokenToggled,TResult? Function( ConnectionInsecureHttpToggled value)?  insecureHttpToggled,TResult? Function( ConnectionDisconnectRequested value)?  disconnectRequested,TResult? Function( ConnectionErrorCleared value)?  errorCleared,}){
final _that = this;
switch (_that) {
case ConnectionStarted() when started != null:
return started(_that);case ConnectionProbeAndSaveSubmitted() when probeAndSaveSubmitted != null:
return probeAndSaveSubmitted(_that);case ConnectionSubmitRequested() when submitRequested != null:
return submitRequested(_that);case ConnectionUrlChanged() when urlChanged != null:
return urlChanged(_that);case ConnectionUrlValidated() when urlValidated != null:
return urlValidated(_that);case ConnectionTokenChanged() when tokenChanged != null:
return tokenChanged(_that);case ConnectionTokenValidated() when tokenValidated != null:
return tokenValidated(_that);case ConnectionObscureTokenToggled() when obscureTokenToggled != null:
return obscureTokenToggled(_that);case ConnectionInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that);case ConnectionDisconnectRequested() when disconnectRequested != null:
return disconnectRequested(_that);case ConnectionErrorCleared() when errorCleared != null:
return errorCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String serverUrl,  String token,  bool allowInsecureHttp)?  probeAndSaveSubmitted,TResult Function( String serverUrl,  String token)?  submitRequested,TResult Function()?  urlChanged,TResult Function( String serverUrl)?  urlValidated,TResult Function()?  tokenChanged,TResult Function( String token)?  tokenValidated,TResult Function()?  obscureTokenToggled,TResult Function( bool allowInsecureHttp,  String serverUrl)?  insecureHttpToggled,TResult Function()?  disconnectRequested,TResult Function()?  errorCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConnectionStarted() when started != null:
return started();case ConnectionProbeAndSaveSubmitted() when probeAndSaveSubmitted != null:
return probeAndSaveSubmitted(_that.serverUrl,_that.token,_that.allowInsecureHttp);case ConnectionSubmitRequested() when submitRequested != null:
return submitRequested(_that.serverUrl,_that.token);case ConnectionUrlChanged() when urlChanged != null:
return urlChanged();case ConnectionUrlValidated() when urlValidated != null:
return urlValidated(_that.serverUrl);case ConnectionTokenChanged() when tokenChanged != null:
return tokenChanged();case ConnectionTokenValidated() when tokenValidated != null:
return tokenValidated(_that.token);case ConnectionObscureTokenToggled() when obscureTokenToggled != null:
return obscureTokenToggled();case ConnectionInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that.allowInsecureHttp,_that.serverUrl);case ConnectionDisconnectRequested() when disconnectRequested != null:
return disconnectRequested();case ConnectionErrorCleared() when errorCleared != null:
return errorCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String serverUrl,  String token,  bool allowInsecureHttp)  probeAndSaveSubmitted,required TResult Function( String serverUrl,  String token)  submitRequested,required TResult Function()  urlChanged,required TResult Function( String serverUrl)  urlValidated,required TResult Function()  tokenChanged,required TResult Function( String token)  tokenValidated,required TResult Function()  obscureTokenToggled,required TResult Function( bool allowInsecureHttp,  String serverUrl)  insecureHttpToggled,required TResult Function()  disconnectRequested,required TResult Function()  errorCleared,}) {final _that = this;
switch (_that) {
case ConnectionStarted():
return started();case ConnectionProbeAndSaveSubmitted():
return probeAndSaveSubmitted(_that.serverUrl,_that.token,_that.allowInsecureHttp);case ConnectionSubmitRequested():
return submitRequested(_that.serverUrl,_that.token);case ConnectionUrlChanged():
return urlChanged();case ConnectionUrlValidated():
return urlValidated(_that.serverUrl);case ConnectionTokenChanged():
return tokenChanged();case ConnectionTokenValidated():
return tokenValidated(_that.token);case ConnectionObscureTokenToggled():
return obscureTokenToggled();case ConnectionInsecureHttpToggled():
return insecureHttpToggled(_that.allowInsecureHttp,_that.serverUrl);case ConnectionDisconnectRequested():
return disconnectRequested();case ConnectionErrorCleared():
return errorCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String serverUrl,  String token,  bool allowInsecureHttp)?  probeAndSaveSubmitted,TResult? Function( String serverUrl,  String token)?  submitRequested,TResult? Function()?  urlChanged,TResult? Function( String serverUrl)?  urlValidated,TResult? Function()?  tokenChanged,TResult? Function( String token)?  tokenValidated,TResult? Function()?  obscureTokenToggled,TResult? Function( bool allowInsecureHttp,  String serverUrl)?  insecureHttpToggled,TResult? Function()?  disconnectRequested,TResult? Function()?  errorCleared,}) {final _that = this;
switch (_that) {
case ConnectionStarted() when started != null:
return started();case ConnectionProbeAndSaveSubmitted() when probeAndSaveSubmitted != null:
return probeAndSaveSubmitted(_that.serverUrl,_that.token,_that.allowInsecureHttp);case ConnectionSubmitRequested() when submitRequested != null:
return submitRequested(_that.serverUrl,_that.token);case ConnectionUrlChanged() when urlChanged != null:
return urlChanged();case ConnectionUrlValidated() when urlValidated != null:
return urlValidated(_that.serverUrl);case ConnectionTokenChanged() when tokenChanged != null:
return tokenChanged();case ConnectionTokenValidated() when tokenValidated != null:
return tokenValidated(_that.token);case ConnectionObscureTokenToggled() when obscureTokenToggled != null:
return obscureTokenToggled();case ConnectionInsecureHttpToggled() when insecureHttpToggled != null:
return insecureHttpToggled(_that.allowInsecureHttp,_that.serverUrl);case ConnectionDisconnectRequested() when disconnectRequested != null:
return disconnectRequested();case ConnectionErrorCleared() when errorCleared != null:
return errorCleared();case _:
  return null;

}
}

}

/// @nodoc


class ConnectionStarted implements ConnectionEvent {
  const ConnectionStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent.started()';
}


}




/// @nodoc


class ConnectionProbeAndSaveSubmitted implements ConnectionEvent {
  const ConnectionProbeAndSaveSubmitted({required this.serverUrl, required this.token, required this.allowInsecureHttp});
  

 final  String serverUrl;
 final  String token;
 final  bool allowInsecureHttp;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionProbeAndSaveSubmittedCopyWith<ConnectionProbeAndSaveSubmitted> get copyWith => _$ConnectionProbeAndSaveSubmittedCopyWithImpl<ConnectionProbeAndSaveSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionProbeAndSaveSubmitted&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl)&&(identical(other.token, token) || other.token == token)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverUrl,token,allowInsecureHttp);
}

@override
String toString() {
    return 'ConnectionEvent.probeAndSaveSubmitted(serverUrl: $serverUrl, token: $token, allowInsecureHttp: $allowInsecureHttp)';
}


}

/// @nodoc
abstract mixin class $ConnectionProbeAndSaveSubmittedCopyWith<$Res> implements $ConnectionEventCopyWith<$Res> {
  factory $ConnectionProbeAndSaveSubmittedCopyWith(ConnectionProbeAndSaveSubmitted value, $Res Function(ConnectionProbeAndSaveSubmitted) _then) = _$ConnectionProbeAndSaveSubmittedCopyWithImpl;
@useResult
$Res call({
 String serverUrl, String token, bool allowInsecureHttp
});




}
/// @nodoc
class _$ConnectionProbeAndSaveSubmittedCopyWithImpl<$Res>
    implements $ConnectionProbeAndSaveSubmittedCopyWith<$Res> {
  _$ConnectionProbeAndSaveSubmittedCopyWithImpl(this._self, this._then);

  final ConnectionProbeAndSaveSubmitted _self;
  final $Res Function(ConnectionProbeAndSaveSubmitted) _then;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serverUrl = null,Object? token = null,Object? allowInsecureHttp = null,}) {
  return _then(ConnectionProbeAndSaveSubmitted(
serverUrl: null == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ConnectionSubmitRequested implements ConnectionEvent {
  const ConnectionSubmitRequested({required this.serverUrl, required this.token});
  

 final  String serverUrl;
 final  String token;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionSubmitRequestedCopyWith<ConnectionSubmitRequested> get copyWith => _$ConnectionSubmitRequestedCopyWithImpl<ConnectionSubmitRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionSubmitRequested&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverUrl,token);
}

@override
String toString() {
    return 'ConnectionEvent.submitRequested(serverUrl: $serverUrl, token: $token)';
}


}

/// @nodoc
abstract mixin class $ConnectionSubmitRequestedCopyWith<$Res> implements $ConnectionEventCopyWith<$Res> {
  factory $ConnectionSubmitRequestedCopyWith(ConnectionSubmitRequested value, $Res Function(ConnectionSubmitRequested) _then) = _$ConnectionSubmitRequestedCopyWithImpl;
@useResult
$Res call({
 String serverUrl, String token
});




}
/// @nodoc
class _$ConnectionSubmitRequestedCopyWithImpl<$Res>
    implements $ConnectionSubmitRequestedCopyWith<$Res> {
  _$ConnectionSubmitRequestedCopyWithImpl(this._self, this._then);

  final ConnectionSubmitRequested _self;
  final $Res Function(ConnectionSubmitRequested) _then;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serverUrl = null,Object? token = null,}) {
  return _then(ConnectionSubmitRequested(
serverUrl: null == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConnectionUrlChanged implements ConnectionEvent {
  const ConnectionUrlChanged();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionUrlChanged);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent.urlChanged()';
}


}




/// @nodoc


class ConnectionUrlValidated implements ConnectionEvent {
  const ConnectionUrlValidated(this.serverUrl);
  

 final  String serverUrl;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionUrlValidatedCopyWith<ConnectionUrlValidated> get copyWith => _$ConnectionUrlValidatedCopyWithImpl<ConnectionUrlValidated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionUrlValidated&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverUrl);
}

@override
String toString() {
    return 'ConnectionEvent.urlValidated(serverUrl: $serverUrl)';
}


}

/// @nodoc
abstract mixin class $ConnectionUrlValidatedCopyWith<$Res> implements $ConnectionEventCopyWith<$Res> {
  factory $ConnectionUrlValidatedCopyWith(ConnectionUrlValidated value, $Res Function(ConnectionUrlValidated) _then) = _$ConnectionUrlValidatedCopyWithImpl;
@useResult
$Res call({
 String serverUrl
});




}
/// @nodoc
class _$ConnectionUrlValidatedCopyWithImpl<$Res>
    implements $ConnectionUrlValidatedCopyWith<$Res> {
  _$ConnectionUrlValidatedCopyWithImpl(this._self, this._then);

  final ConnectionUrlValidated _self;
  final $Res Function(ConnectionUrlValidated) _then;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serverUrl = null,}) {
  return _then(ConnectionUrlValidated(
null == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConnectionTokenChanged implements ConnectionEvent {
  const ConnectionTokenChanged();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionTokenChanged);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent.tokenChanged()';
}


}




/// @nodoc


class ConnectionTokenValidated implements ConnectionEvent {
  const ConnectionTokenValidated(this.token);
  

 final  String token;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionTokenValidatedCopyWith<ConnectionTokenValidated> get copyWith => _$ConnectionTokenValidatedCopyWithImpl<ConnectionTokenValidated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionTokenValidated&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode {
    return Object.hash(runtimeType,token);
}

@override
String toString() {
    return 'ConnectionEvent.tokenValidated(token: $token)';
}


}

/// @nodoc
abstract mixin class $ConnectionTokenValidatedCopyWith<$Res> implements $ConnectionEventCopyWith<$Res> {
  factory $ConnectionTokenValidatedCopyWith(ConnectionTokenValidated value, $Res Function(ConnectionTokenValidated) _then) = _$ConnectionTokenValidatedCopyWithImpl;
@useResult
$Res call({
 String token
});




}
/// @nodoc
class _$ConnectionTokenValidatedCopyWithImpl<$Res>
    implements $ConnectionTokenValidatedCopyWith<$Res> {
  _$ConnectionTokenValidatedCopyWithImpl(this._self, this._then);

  final ConnectionTokenValidated _self;
  final $Res Function(ConnectionTokenValidated) _then;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,}) {
  return _then(ConnectionTokenValidated(
null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConnectionObscureTokenToggled implements ConnectionEvent {
  const ConnectionObscureTokenToggled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionObscureTokenToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent.obscureTokenToggled()';
}


}




/// @nodoc


class ConnectionInsecureHttpToggled implements ConnectionEvent {
  const ConnectionInsecureHttpToggled({required this.allowInsecureHttp, required this.serverUrl});
  

 final  bool allowInsecureHttp;
 final  String serverUrl;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionInsecureHttpToggledCopyWith<ConnectionInsecureHttpToggled> get copyWith => _$ConnectionInsecureHttpToggledCopyWithImpl<ConnectionInsecureHttpToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionInsecureHttpToggled&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,allowInsecureHttp,serverUrl);
}

@override
String toString() {
    return 'ConnectionEvent.insecureHttpToggled(allowInsecureHttp: $allowInsecureHttp, serverUrl: $serverUrl)';
}


}

/// @nodoc
abstract mixin class $ConnectionInsecureHttpToggledCopyWith<$Res> implements $ConnectionEventCopyWith<$Res> {
  factory $ConnectionInsecureHttpToggledCopyWith(ConnectionInsecureHttpToggled value, $Res Function(ConnectionInsecureHttpToggled) _then) = _$ConnectionInsecureHttpToggledCopyWithImpl;
@useResult
$Res call({
 bool allowInsecureHttp, String serverUrl
});




}
/// @nodoc
class _$ConnectionInsecureHttpToggledCopyWithImpl<$Res>
    implements $ConnectionInsecureHttpToggledCopyWith<$Res> {
  _$ConnectionInsecureHttpToggledCopyWithImpl(this._self, this._then);

  final ConnectionInsecureHttpToggled _self;
  final $Res Function(ConnectionInsecureHttpToggled) _then;

/// Create a copy of ConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? allowInsecureHttp = null,Object? serverUrl = null,}) {
  return _then(ConnectionInsecureHttpToggled(
allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,serverUrl: null == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConnectionDisconnectRequested implements ConnectionEvent {
  const ConnectionDisconnectRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionDisconnectRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent.disconnectRequested()';
}


}




/// @nodoc


class ConnectionErrorCleared implements ConnectionEvent {
  const ConnectionErrorCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionErrorCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConnectionEvent.errorCleared()';
}


}




/// @nodoc
mixin _$ConnectionState {

 bool get allowInsecureHttp; bool get obscureToken; ConnectionFieldError? get urlError; ConnectionFieldError? get tokenError;
/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionStateCopyWith<ConnectionState> get copyWith => _$ConnectionStateCopyWithImpl<ConnectionState>(this as ConnectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConnectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionState&&(identical(other.allowInsecureHttp, _this.allowInsecureHttp) || other.allowInsecureHttp == _this.allowInsecureHttp)&&(identical(other.obscureToken, _this.obscureToken) || other.obscureToken == _this.obscureToken)&&(identical(other.urlError, _this.urlError) || other.urlError == _this.urlError)&&(identical(other.tokenError, _this.tokenError) || other.tokenError == _this.tokenError));
}


@override
int get hashCode {
  final _this = this as ConnectionState;
  return Object.hash(runtimeType,_this.allowInsecureHttp,_this.obscureToken,_this.urlError,_this.tokenError);
}

@override
String toString() {
  final _this = this as ConnectionState;
  return 'ConnectionState(allowInsecureHttp: ${_this.allowInsecureHttp}, obscureToken: ${_this.obscureToken}, urlError: ${_this.urlError}, tokenError: ${_this.tokenError})';
}


}

/// @nodoc
abstract mixin class $ConnectionStateCopyWith<$Res>  {
  factory $ConnectionStateCopyWith(ConnectionState value, $Res Function(ConnectionState) _then) = _$ConnectionStateCopyWithImpl;
@useResult
$Res call({
 bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});




}
/// @nodoc
class _$ConnectionStateCopyWithImpl<$Res>
    implements $ConnectionStateCopyWith<$Res> {
  _$ConnectionStateCopyWithImpl(this._self, this._then);

  final ConnectionState _self;
  final $Res Function(ConnectionState) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(_self.copyWith(
allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectionState].
extension ConnectionStatePatterns on ConnectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConnectionInitial value)?  initial,TResult Function( ConnectionLoading value)?  loading,TResult Function( ConnectionLoaded value)?  loaded,TResult Function( ConnectionConnected value)?  connected,TResult Function( ConnectionDisconnected value)?  disconnected,TResult Function( ConnectionError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConnectionInitial() when initial != null:
return initial(_that);case ConnectionLoading() when loading != null:
return loading(_that);case ConnectionLoaded() when loaded != null:
return loaded(_that);case ConnectionConnected() when connected != null:
return connected(_that);case ConnectionDisconnected() when disconnected != null:
return disconnected(_that);case ConnectionError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConnectionInitial value)  initial,required TResult Function( ConnectionLoading value)  loading,required TResult Function( ConnectionLoaded value)  loaded,required TResult Function( ConnectionConnected value)  connected,required TResult Function( ConnectionDisconnected value)  disconnected,required TResult Function( ConnectionError value)  error,}){
final _that = this;
switch (_that) {
case ConnectionInitial():
return initial(_that);case ConnectionLoading():
return loading(_that);case ConnectionLoaded():
return loaded(_that);case ConnectionConnected():
return connected(_that);case ConnectionDisconnected():
return disconnected(_that);case ConnectionError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConnectionInitial value)?  initial,TResult? Function( ConnectionLoading value)?  loading,TResult? Function( ConnectionLoaded value)?  loaded,TResult? Function( ConnectionConnected value)?  connected,TResult? Function( ConnectionDisconnected value)?  disconnected,TResult? Function( ConnectionError value)?  error,}){
final _that = this;
switch (_that) {
case ConnectionInitial() when initial != null:
return initial(_that);case ConnectionLoading() when loading != null:
return loading(_that);case ConnectionLoaded() when loaded != null:
return loaded(_that);case ConnectionConnected() when connected != null:
return connected(_that);case ConnectionDisconnected() when disconnected != null:
return disconnected(_that);case ConnectionError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  initial,TResult Function( ConnectionEntity? currentConnection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  loading,TResult Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  loaded,TResult Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  connected,TResult Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  disconnected,TResult Function( AppError error,  ConnectionEntity? lastConnection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConnectionInitial() when initial != null:
return initial(_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionLoading() when loading != null:
return loading(_that.currentConnection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionLoaded() when loaded != null:
return loaded(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionConnected() when connected != null:
return connected(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionDisconnected() when disconnected != null:
return disconnected(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionError() when error != null:
return error(_that.error,_that.lastConnection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)  initial,required TResult Function( ConnectionEntity? currentConnection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)  loading,required TResult Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)  loaded,required TResult Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)  connected,required TResult Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)  disconnected,required TResult Function( AppError error,  ConnectionEntity? lastConnection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)  error,}) {final _that = this;
switch (_that) {
case ConnectionInitial():
return initial(_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionLoading():
return loading(_that.currentConnection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionLoaded():
return loaded(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionConnected():
return connected(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionDisconnected():
return disconnected(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionError():
return error(_that.error,_that.lastConnection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  initial,TResult? Function( ConnectionEntity? currentConnection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  loading,TResult? Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  loaded,TResult? Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  connected,TResult? Function( ConnectionEntity connection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  disconnected,TResult? Function( AppError error,  ConnectionEntity? lastConnection,  bool allowInsecureHttp,  bool obscureToken,  ConnectionFieldError? urlError,  ConnectionFieldError? tokenError)?  error,}) {final _that = this;
switch (_that) {
case ConnectionInitial() when initial != null:
return initial(_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionLoading() when loading != null:
return loading(_that.currentConnection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionLoaded() when loaded != null:
return loaded(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionConnected() when connected != null:
return connected(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionDisconnected() when disconnected != null:
return disconnected(_that.connection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case ConnectionError() when error != null:
return error(_that.error,_that.lastConnection,_that.allowInsecureHttp,_that.obscureToken,_that.urlError,_that.tokenError);case _:
  return null;

}
}

}

/// @nodoc


class ConnectionInitial implements ConnectionState {
  const ConnectionInitial({this.allowInsecureHttp = false, this.obscureToken = true, this.urlError, this.tokenError});
  

@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool obscureToken;
@override final  ConnectionFieldError? urlError;
@override final  ConnectionFieldError? tokenError;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionInitialCopyWith<ConnectionInitial> get copyWith => _$ConnectionInitialCopyWithImpl<ConnectionInitial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionInitial&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.obscureToken, obscureToken) || other.obscureToken == obscureToken)&&(identical(other.urlError, urlError) || other.urlError == urlError)&&(identical(other.tokenError, tokenError) || other.tokenError == tokenError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,allowInsecureHttp,obscureToken,urlError,tokenError);
}

@override
String toString() {
    return 'ConnectionState.initial(allowInsecureHttp: $allowInsecureHttp, obscureToken: $obscureToken, urlError: $urlError, tokenError: $tokenError)';
}


}

/// @nodoc
abstract mixin class $ConnectionInitialCopyWith<$Res> implements $ConnectionStateCopyWith<$Res> {
  factory $ConnectionInitialCopyWith(ConnectionInitial value, $Res Function(ConnectionInitial) _then) = _$ConnectionInitialCopyWithImpl;
@override @useResult
$Res call({
 bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});




}
/// @nodoc
class _$ConnectionInitialCopyWithImpl<$Res>
    implements $ConnectionInitialCopyWith<$Res> {
  _$ConnectionInitialCopyWithImpl(this._self, this._then);

  final ConnectionInitial _self;
  final $Res Function(ConnectionInitial) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(ConnectionInitial(
allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}


}

/// @nodoc


class ConnectionLoading implements ConnectionState {
  const ConnectionLoading({this.currentConnection, this.allowInsecureHttp = false, this.obscureToken = true, this.urlError, this.tokenError});
  

 final  ConnectionEntity? currentConnection;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool obscureToken;
@override final  ConnectionFieldError? urlError;
@override final  ConnectionFieldError? tokenError;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionLoadingCopyWith<ConnectionLoading> get copyWith => _$ConnectionLoadingCopyWithImpl<ConnectionLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionLoading&&(identical(other.currentConnection, currentConnection) || other.currentConnection == currentConnection)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.obscureToken, obscureToken) || other.obscureToken == obscureToken)&&(identical(other.urlError, urlError) || other.urlError == urlError)&&(identical(other.tokenError, tokenError) || other.tokenError == tokenError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currentConnection,allowInsecureHttp,obscureToken,urlError,tokenError);
}

@override
String toString() {
    return 'ConnectionState.loading(currentConnection: $currentConnection, allowInsecureHttp: $allowInsecureHttp, obscureToken: $obscureToken, urlError: $urlError, tokenError: $tokenError)';
}


}

/// @nodoc
abstract mixin class $ConnectionLoadingCopyWith<$Res> implements $ConnectionStateCopyWith<$Res> {
  factory $ConnectionLoadingCopyWith(ConnectionLoading value, $Res Function(ConnectionLoading) _then) = _$ConnectionLoadingCopyWithImpl;
@override @useResult
$Res call({
 ConnectionEntity? currentConnection, bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});


$ConnectionEntityCopyWith<$Res>? get currentConnection;

}
/// @nodoc
class _$ConnectionLoadingCopyWithImpl<$Res>
    implements $ConnectionLoadingCopyWith<$Res> {
  _$ConnectionLoadingCopyWithImpl(this._self, this._then);

  final ConnectionLoading _self;
  final $Res Function(ConnectionLoading) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentConnection = freezed,Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(ConnectionLoading(
currentConnection: freezed == currentConnection ? _self.currentConnection : currentConnection // ignore: cast_nullable_to_non_nullable
as ConnectionEntity?,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionEntityCopyWith<$Res>? get currentConnection {
    if (_self.currentConnection == null) {
    return null;
  }

  return $ConnectionEntityCopyWith<$Res>(_self.currentConnection!, (value) {
    return _then(_self.copyWith(currentConnection: value));
  });
}
}

/// @nodoc


class ConnectionLoaded implements ConnectionState {
  const ConnectionLoaded(this.connection, {this.allowInsecureHttp = false, this.obscureToken = true, this.urlError, this.tokenError});
  

 final  ConnectionEntity connection;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool obscureToken;
@override final  ConnectionFieldError? urlError;
@override final  ConnectionFieldError? tokenError;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionLoadedCopyWith<ConnectionLoaded> get copyWith => _$ConnectionLoadedCopyWithImpl<ConnectionLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionLoaded&&(identical(other.connection, connection) || other.connection == connection)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.obscureToken, obscureToken) || other.obscureToken == obscureToken)&&(identical(other.urlError, urlError) || other.urlError == urlError)&&(identical(other.tokenError, tokenError) || other.tokenError == tokenError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,connection,allowInsecureHttp,obscureToken,urlError,tokenError);
}

@override
String toString() {
    return 'ConnectionState.loaded(connection: $connection, allowInsecureHttp: $allowInsecureHttp, obscureToken: $obscureToken, urlError: $urlError, tokenError: $tokenError)';
}


}

/// @nodoc
abstract mixin class $ConnectionLoadedCopyWith<$Res> implements $ConnectionStateCopyWith<$Res> {
  factory $ConnectionLoadedCopyWith(ConnectionLoaded value, $Res Function(ConnectionLoaded) _then) = _$ConnectionLoadedCopyWithImpl;
@override @useResult
$Res call({
 ConnectionEntity connection, bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});


$ConnectionEntityCopyWith<$Res> get connection;

}
/// @nodoc
class _$ConnectionLoadedCopyWithImpl<$Res>
    implements $ConnectionLoadedCopyWith<$Res> {
  _$ConnectionLoadedCopyWithImpl(this._self, this._then);

  final ConnectionLoaded _self;
  final $Res Function(ConnectionLoaded) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connection = null,Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(ConnectionLoaded(
null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as ConnectionEntity,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionEntityCopyWith<$Res> get connection {
  
  return $ConnectionEntityCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}

/// @nodoc


class ConnectionConnected implements ConnectionState {
  const ConnectionConnected(this.connection, {this.allowInsecureHttp = false, this.obscureToken = true, this.urlError, this.tokenError});
  

 final  ConnectionEntity connection;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool obscureToken;
@override final  ConnectionFieldError? urlError;
@override final  ConnectionFieldError? tokenError;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionConnectedCopyWith<ConnectionConnected> get copyWith => _$ConnectionConnectedCopyWithImpl<ConnectionConnected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionConnected&&(identical(other.connection, connection) || other.connection == connection)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.obscureToken, obscureToken) || other.obscureToken == obscureToken)&&(identical(other.urlError, urlError) || other.urlError == urlError)&&(identical(other.tokenError, tokenError) || other.tokenError == tokenError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,connection,allowInsecureHttp,obscureToken,urlError,tokenError);
}

@override
String toString() {
    return 'ConnectionState.connected(connection: $connection, allowInsecureHttp: $allowInsecureHttp, obscureToken: $obscureToken, urlError: $urlError, tokenError: $tokenError)';
}


}

/// @nodoc
abstract mixin class $ConnectionConnectedCopyWith<$Res> implements $ConnectionStateCopyWith<$Res> {
  factory $ConnectionConnectedCopyWith(ConnectionConnected value, $Res Function(ConnectionConnected) _then) = _$ConnectionConnectedCopyWithImpl;
@override @useResult
$Res call({
 ConnectionEntity connection, bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});


$ConnectionEntityCopyWith<$Res> get connection;

}
/// @nodoc
class _$ConnectionConnectedCopyWithImpl<$Res>
    implements $ConnectionConnectedCopyWith<$Res> {
  _$ConnectionConnectedCopyWithImpl(this._self, this._then);

  final ConnectionConnected _self;
  final $Res Function(ConnectionConnected) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connection = null,Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(ConnectionConnected(
null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as ConnectionEntity,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionEntityCopyWith<$Res> get connection {
  
  return $ConnectionEntityCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}

/// @nodoc


class ConnectionDisconnected implements ConnectionState {
  const ConnectionDisconnected(this.connection, {this.allowInsecureHttp = false, this.obscureToken = true, this.urlError, this.tokenError});
  

 final  ConnectionEntity connection;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool obscureToken;
@override final  ConnectionFieldError? urlError;
@override final  ConnectionFieldError? tokenError;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionDisconnectedCopyWith<ConnectionDisconnected> get copyWith => _$ConnectionDisconnectedCopyWithImpl<ConnectionDisconnected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionDisconnected&&(identical(other.connection, connection) || other.connection == connection)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.obscureToken, obscureToken) || other.obscureToken == obscureToken)&&(identical(other.urlError, urlError) || other.urlError == urlError)&&(identical(other.tokenError, tokenError) || other.tokenError == tokenError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,connection,allowInsecureHttp,obscureToken,urlError,tokenError);
}

@override
String toString() {
    return 'ConnectionState.disconnected(connection: $connection, allowInsecureHttp: $allowInsecureHttp, obscureToken: $obscureToken, urlError: $urlError, tokenError: $tokenError)';
}


}

/// @nodoc
abstract mixin class $ConnectionDisconnectedCopyWith<$Res> implements $ConnectionStateCopyWith<$Res> {
  factory $ConnectionDisconnectedCopyWith(ConnectionDisconnected value, $Res Function(ConnectionDisconnected) _then) = _$ConnectionDisconnectedCopyWithImpl;
@override @useResult
$Res call({
 ConnectionEntity connection, bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});


$ConnectionEntityCopyWith<$Res> get connection;

}
/// @nodoc
class _$ConnectionDisconnectedCopyWithImpl<$Res>
    implements $ConnectionDisconnectedCopyWith<$Res> {
  _$ConnectionDisconnectedCopyWithImpl(this._self, this._then);

  final ConnectionDisconnected _self;
  final $Res Function(ConnectionDisconnected) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connection = null,Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(ConnectionDisconnected(
null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as ConnectionEntity,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionEntityCopyWith<$Res> get connection {
  
  return $ConnectionEntityCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}

/// @nodoc


class ConnectionError implements ConnectionState {
  const ConnectionError({required this.error, this.lastConnection, this.allowInsecureHttp = false, this.obscureToken = true, this.urlError, this.tokenError});
  

 final  AppError error;
 final  ConnectionEntity? lastConnection;
@override@JsonKey() final  bool allowInsecureHttp;
@override@JsonKey() final  bool obscureToken;
@override final  ConnectionFieldError? urlError;
@override final  ConnectionFieldError? tokenError;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionErrorCopyWith<ConnectionError> get copyWith => _$ConnectionErrorCopyWithImpl<ConnectionError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionError&&(identical(other.error, error) || other.error == error)&&(identical(other.lastConnection, lastConnection) || other.lastConnection == lastConnection)&&(identical(other.allowInsecureHttp, allowInsecureHttp) || other.allowInsecureHttp == allowInsecureHttp)&&(identical(other.obscureToken, obscureToken) || other.obscureToken == obscureToken)&&(identical(other.urlError, urlError) || other.urlError == urlError)&&(identical(other.tokenError, tokenError) || other.tokenError == tokenError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,lastConnection,allowInsecureHttp,obscureToken,urlError,tokenError);
}

@override
String toString() {
    return 'ConnectionState.error(error: $error, lastConnection: $lastConnection, allowInsecureHttp: $allowInsecureHttp, obscureToken: $obscureToken, urlError: $urlError, tokenError: $tokenError)';
}


}

/// @nodoc
abstract mixin class $ConnectionErrorCopyWith<$Res> implements $ConnectionStateCopyWith<$Res> {
  factory $ConnectionErrorCopyWith(ConnectionError value, $Res Function(ConnectionError) _then) = _$ConnectionErrorCopyWithImpl;
@override @useResult
$Res call({
 AppError error, ConnectionEntity? lastConnection, bool allowInsecureHttp, bool obscureToken, ConnectionFieldError? urlError, ConnectionFieldError? tokenError
});


$AppErrorCopyWith<$Res> get error;$ConnectionEntityCopyWith<$Res>? get lastConnection;

}
/// @nodoc
class _$ConnectionErrorCopyWithImpl<$Res>
    implements $ConnectionErrorCopyWith<$Res> {
  _$ConnectionErrorCopyWithImpl(this._self, this._then);

  final ConnectionError _self;
  final $Res Function(ConnectionError) _then;

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? lastConnection = freezed,Object? allowInsecureHttp = null,Object? obscureToken = null,Object? urlError = freezed,Object? tokenError = freezed,}) {
  return _then(ConnectionError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppError,lastConnection: freezed == lastConnection ? _self.lastConnection : lastConnection // ignore: cast_nullable_to_non_nullable
as ConnectionEntity?,allowInsecureHttp: null == allowInsecureHttp ? _self.allowInsecureHttp : allowInsecureHttp // ignore: cast_nullable_to_non_nullable
as bool,obscureToken: null == obscureToken ? _self.obscureToken : obscureToken // ignore: cast_nullable_to_non_nullable
as bool,urlError: freezed == urlError ? _self.urlError : urlError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,tokenError: freezed == tokenError ? _self.tokenError : tokenError // ignore: cast_nullable_to_non_nullable
as ConnectionFieldError?,
  ));
}

/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppErrorCopyWith<$Res> get error {
  
  return $AppErrorCopyWith<$Res>(_self.error, (value) {
    return _then(_self.copyWith(error: value));
  });
}/// Create a copy of ConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionEntityCopyWith<$Res>? get lastConnection {
    if (_self.lastConnection == null) {
    return null;
  }

  return $ConnectionEntityCopyWith<$Res>(_self.lastConnection!, (value) {
    return _then(_self.copyWith(lastConnection: value));
  });
}
}

// dart format on
