// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {

 AsyncValue<bool> get loginStatus; AsyncValue<bool> get registerStatus; AsyncValue<bool> get logoutStatus; AsyncValue<bool> get forgotPasswordStatus; AsyncValue<bool> get verifyEmailStatus; AsyncValue<bool> get settingSaveStatus; AsyncValue<UserModel> get user;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.loginStatus, loginStatus) || other.loginStatus == loginStatus)&&(identical(other.registerStatus, registerStatus) || other.registerStatus == registerStatus)&&(identical(other.logoutStatus, logoutStatus) || other.logoutStatus == logoutStatus)&&(identical(other.forgotPasswordStatus, forgotPasswordStatus) || other.forgotPasswordStatus == forgotPasswordStatus)&&(identical(other.verifyEmailStatus, verifyEmailStatus) || other.verifyEmailStatus == verifyEmailStatus)&&(identical(other.settingSaveStatus, settingSaveStatus) || other.settingSaveStatus == settingSaveStatus)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,loginStatus,registerStatus,logoutStatus,forgotPasswordStatus,verifyEmailStatus,settingSaveStatus,user);

@override
String toString() {
  return 'AuthState(loginStatus: $loginStatus, registerStatus: $registerStatus, logoutStatus: $logoutStatus, forgotPasswordStatus: $forgotPasswordStatus, verifyEmailStatus: $verifyEmailStatus, settingSaveStatus: $settingSaveStatus, user: $user)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<bool> loginStatus, AsyncValue<bool> registerStatus, AsyncValue<bool> logoutStatus, AsyncValue<bool> forgotPasswordStatus, AsyncValue<bool> verifyEmailStatus, AsyncValue<bool> settingSaveStatus, AsyncValue<UserModel> user
});


$AsyncValueCopyWith<bool, $Res> get loginStatus;$AsyncValueCopyWith<bool, $Res> get registerStatus;$AsyncValueCopyWith<bool, $Res> get logoutStatus;$AsyncValueCopyWith<bool, $Res> get forgotPasswordStatus;$AsyncValueCopyWith<bool, $Res> get verifyEmailStatus;$AsyncValueCopyWith<bool, $Res> get settingSaveStatus;$AsyncValueCopyWith<UserModel, $Res> get user;

}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loginStatus = null,Object? registerStatus = null,Object? logoutStatus = null,Object? forgotPasswordStatus = null,Object? verifyEmailStatus = null,Object? settingSaveStatus = null,Object? user = null,}) {
  return _then(_self.copyWith(
loginStatus: null == loginStatus ? _self.loginStatus : loginStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,registerStatus: null == registerStatus ? _self.registerStatus : registerStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,logoutStatus: null == logoutStatus ? _self.logoutStatus : logoutStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,forgotPasswordStatus: null == forgotPasswordStatus ? _self.forgotPasswordStatus : forgotPasswordStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,verifyEmailStatus: null == verifyEmailStatus ? _self.verifyEmailStatus : verifyEmailStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,settingSaveStatus: null == settingSaveStatus ? _self.settingSaveStatus : settingSaveStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AsyncValue<UserModel>,
  ));
}
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get loginStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.loginStatus, (value) {
    return _then(_self.copyWith(loginStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get registerStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.registerStatus, (value) {
    return _then(_self.copyWith(registerStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get logoutStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.logoutStatus, (value) {
    return _then(_self.copyWith(logoutStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get forgotPasswordStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.forgotPasswordStatus, (value) {
    return _then(_self.copyWith(forgotPasswordStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get verifyEmailStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.verifyEmailStatus, (value) {
    return _then(_self.copyWith(verifyEmailStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get settingSaveStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.settingSaveStatus, (value) {
    return _then(_self.copyWith(settingSaveStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<UserModel, $Res> get user {
  
  return $AsyncValueCopyWith<UserModel, $Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<bool> loginStatus,  AsyncValue<bool> registerStatus,  AsyncValue<bool> logoutStatus,  AsyncValue<bool> forgotPasswordStatus,  AsyncValue<bool> verifyEmailStatus,  AsyncValue<bool> settingSaveStatus,  AsyncValue<UserModel> user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.loginStatus,_that.registerStatus,_that.logoutStatus,_that.forgotPasswordStatus,_that.verifyEmailStatus,_that.settingSaveStatus,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<bool> loginStatus,  AsyncValue<bool> registerStatus,  AsyncValue<bool> logoutStatus,  AsyncValue<bool> forgotPasswordStatus,  AsyncValue<bool> verifyEmailStatus,  AsyncValue<bool> settingSaveStatus,  AsyncValue<UserModel> user)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.loginStatus,_that.registerStatus,_that.logoutStatus,_that.forgotPasswordStatus,_that.verifyEmailStatus,_that.settingSaveStatus,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<bool> loginStatus,  AsyncValue<bool> registerStatus,  AsyncValue<bool> logoutStatus,  AsyncValue<bool> forgotPasswordStatus,  AsyncValue<bool> verifyEmailStatus,  AsyncValue<bool> settingSaveStatus,  AsyncValue<UserModel> user)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.loginStatus,_that.registerStatus,_that.logoutStatus,_that.forgotPasswordStatus,_that.verifyEmailStatus,_that.settingSaveStatus,_that.user);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
  const _AuthState({required this.loginStatus, required this.registerStatus, required this.logoutStatus, required this.forgotPasswordStatus, required this.verifyEmailStatus, required this.settingSaveStatus, required this.user});
  

@override final  AsyncValue<bool> loginStatus;
@override final  AsyncValue<bool> registerStatus;
@override final  AsyncValue<bool> logoutStatus;
@override final  AsyncValue<bool> forgotPasswordStatus;
@override final  AsyncValue<bool> verifyEmailStatus;
@override final  AsyncValue<bool> settingSaveStatus;
@override final  AsyncValue<UserModel> user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.loginStatus, loginStatus) || other.loginStatus == loginStatus)&&(identical(other.registerStatus, registerStatus) || other.registerStatus == registerStatus)&&(identical(other.logoutStatus, logoutStatus) || other.logoutStatus == logoutStatus)&&(identical(other.forgotPasswordStatus, forgotPasswordStatus) || other.forgotPasswordStatus == forgotPasswordStatus)&&(identical(other.verifyEmailStatus, verifyEmailStatus) || other.verifyEmailStatus == verifyEmailStatus)&&(identical(other.settingSaveStatus, settingSaveStatus) || other.settingSaveStatus == settingSaveStatus)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,loginStatus,registerStatus,logoutStatus,forgotPasswordStatus,verifyEmailStatus,settingSaveStatus,user);

@override
String toString() {
  return 'AuthState(loginStatus: $loginStatus, registerStatus: $registerStatus, logoutStatus: $logoutStatus, forgotPasswordStatus: $forgotPasswordStatus, verifyEmailStatus: $verifyEmailStatus, settingSaveStatus: $settingSaveStatus, user: $user)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<bool> loginStatus, AsyncValue<bool> registerStatus, AsyncValue<bool> logoutStatus, AsyncValue<bool> forgotPasswordStatus, AsyncValue<bool> verifyEmailStatus, AsyncValue<bool> settingSaveStatus, AsyncValue<UserModel> user
});


@override $AsyncValueCopyWith<bool, $Res> get loginStatus;@override $AsyncValueCopyWith<bool, $Res> get registerStatus;@override $AsyncValueCopyWith<bool, $Res> get logoutStatus;@override $AsyncValueCopyWith<bool, $Res> get forgotPasswordStatus;@override $AsyncValueCopyWith<bool, $Res> get verifyEmailStatus;@override $AsyncValueCopyWith<bool, $Res> get settingSaveStatus;@override $AsyncValueCopyWith<UserModel, $Res> get user;

}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loginStatus = null,Object? registerStatus = null,Object? logoutStatus = null,Object? forgotPasswordStatus = null,Object? verifyEmailStatus = null,Object? settingSaveStatus = null,Object? user = null,}) {
  return _then(_AuthState(
loginStatus: null == loginStatus ? _self.loginStatus : loginStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,registerStatus: null == registerStatus ? _self.registerStatus : registerStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,logoutStatus: null == logoutStatus ? _self.logoutStatus : logoutStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,forgotPasswordStatus: null == forgotPasswordStatus ? _self.forgotPasswordStatus : forgotPasswordStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,verifyEmailStatus: null == verifyEmailStatus ? _self.verifyEmailStatus : verifyEmailStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,settingSaveStatus: null == settingSaveStatus ? _self.settingSaveStatus : settingSaveStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AsyncValue<UserModel>,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get loginStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.loginStatus, (value) {
    return _then(_self.copyWith(loginStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get registerStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.registerStatus, (value) {
    return _then(_self.copyWith(registerStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get logoutStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.logoutStatus, (value) {
    return _then(_self.copyWith(logoutStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get forgotPasswordStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.forgotPasswordStatus, (value) {
    return _then(_self.copyWith(forgotPasswordStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get verifyEmailStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.verifyEmailStatus, (value) {
    return _then(_self.copyWith(verifyEmailStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get settingSaveStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.settingSaveStatus, (value) {
    return _then(_self.copyWith(settingSaveStatus: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<UserModel, $Res> get user {
  
  return $AsyncValueCopyWith<UserModel, $Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
