// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'internet_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternetState {

 bool get isOnline; bool get displayOnlineOnlyInApp; InternetStatus get status; ConnectivityResult get actualConnectionType;
/// Create a copy of InternetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternetStateCopyWith<InternetState> get copyWith => _$InternetStateCopyWithImpl<InternetState>(this as InternetState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternetState&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.displayOnlineOnlyInApp, displayOnlineOnlyInApp) || other.displayOnlineOnlyInApp == displayOnlineOnlyInApp)&&(identical(other.status, status) || other.status == status)&&(identical(other.actualConnectionType, actualConnectionType) || other.actualConnectionType == actualConnectionType));
}


@override
int get hashCode => Object.hash(runtimeType,isOnline,displayOnlineOnlyInApp,status,actualConnectionType);

@override
String toString() {
  return 'InternetState(isOnline: $isOnline, displayOnlineOnlyInApp: $displayOnlineOnlyInApp, status: $status, actualConnectionType: $actualConnectionType)';
}


}

/// @nodoc
abstract mixin class $InternetStateCopyWith<$Res>  {
  factory $InternetStateCopyWith(InternetState value, $Res Function(InternetState) _then) = _$InternetStateCopyWithImpl;
@useResult
$Res call({
 bool isOnline, bool displayOnlineOnlyInApp, InternetStatus status, ConnectivityResult actualConnectionType
});




}
/// @nodoc
class _$InternetStateCopyWithImpl<$Res>
    implements $InternetStateCopyWith<$Res> {
  _$InternetStateCopyWithImpl(this._self, this._then);

  final InternetState _self;
  final $Res Function(InternetState) _then;

/// Create a copy of InternetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isOnline = null,Object? displayOnlineOnlyInApp = null,Object? status = null,Object? actualConnectionType = null,}) {
  return _then(_self.copyWith(
isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,displayOnlineOnlyInApp: null == displayOnlineOnlyInApp ? _self.displayOnlineOnlyInApp : displayOnlineOnlyInApp // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternetStatus,actualConnectionType: null == actualConnectionType ? _self.actualConnectionType : actualConnectionType // ignore: cast_nullable_to_non_nullable
as ConnectivityResult,
  ));
}

}


/// Adds pattern-matching-related methods to [InternetState].
extension InternetStatePatterns on InternetState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Initial value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Initial value)  $default,){
final _that = this;
switch (_that) {
case _Initial():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Initial value)?  $default,){
final _that = this;
switch (_that) {
case _Initial() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isOnline,  bool displayOnlineOnlyInApp,  InternetStatus status,  ConnectivityResult actualConnectionType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when $default != null:
return $default(_that.isOnline,_that.displayOnlineOnlyInApp,_that.status,_that.actualConnectionType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isOnline,  bool displayOnlineOnlyInApp,  InternetStatus status,  ConnectivityResult actualConnectionType)  $default,) {final _that = this;
switch (_that) {
case _Initial():
return $default(_that.isOnline,_that.displayOnlineOnlyInApp,_that.status,_that.actualConnectionType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isOnline,  bool displayOnlineOnlyInApp,  InternetStatus status,  ConnectivityResult actualConnectionType)?  $default,) {final _that = this;
switch (_that) {
case _Initial() when $default != null:
return $default(_that.isOnline,_that.displayOnlineOnlyInApp,_that.status,_that.actualConnectionType);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements InternetState {
  const _Initial({this.isOnline = false, this.displayOnlineOnlyInApp = false, this.status = InternetStatus.initial, this.actualConnectionType = ConnectivityResult.none});
  

@override@JsonKey() final  bool isOnline;
@override@JsonKey() final  bool displayOnlineOnlyInApp;
@override@JsonKey() final  InternetStatus status;
@override@JsonKey() final  ConnectivityResult actualConnectionType;

/// Create a copy of InternetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.displayOnlineOnlyInApp, displayOnlineOnlyInApp) || other.displayOnlineOnlyInApp == displayOnlineOnlyInApp)&&(identical(other.status, status) || other.status == status)&&(identical(other.actualConnectionType, actualConnectionType) || other.actualConnectionType == actualConnectionType));
}


@override
int get hashCode => Object.hash(runtimeType,isOnline,displayOnlineOnlyInApp,status,actualConnectionType);

@override
String toString() {
  return 'InternetState(isOnline: $isOnline, displayOnlineOnlyInApp: $displayOnlineOnlyInApp, status: $status, actualConnectionType: $actualConnectionType)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $InternetStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 bool isOnline, bool displayOnlineOnlyInApp, InternetStatus status, ConnectivityResult actualConnectionType
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of InternetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isOnline = null,Object? displayOnlineOnlyInApp = null,Object? status = null,Object? actualConnectionType = null,}) {
  return _then(_Initial(
isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,displayOnlineOnlyInApp: null == displayOnlineOnlyInApp ? _self.displayOnlineOnlyInApp : displayOnlineOnlyInApp // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternetStatus,actualConnectionType: null == actualConnectionType ? _self.actualConnectionType : actualConnectionType // ignore: cast_nullable_to_non_nullable
as ConnectivityResult,
  ));
}


}

// dart format on
