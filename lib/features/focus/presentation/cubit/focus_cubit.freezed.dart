// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FocusState {

 AsyncValue<List<SessionModel>> get currentSessions; AsyncValue<CalendarType> get calendarType; int get focusDuration; int get shortBreakDuration; int get longBreakDuration; bool get isTimerRunning;
/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusStateCopyWith<FocusState> get copyWith => _$FocusStateCopyWithImpl<FocusState>(this as FocusState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusState&&(identical(other.currentSessions, currentSessions) || other.currentSessions == currentSessions)&&(identical(other.calendarType, calendarType) || other.calendarType == calendarType)&&(identical(other.focusDuration, focusDuration) || other.focusDuration == focusDuration)&&(identical(other.shortBreakDuration, shortBreakDuration) || other.shortBreakDuration == shortBreakDuration)&&(identical(other.longBreakDuration, longBreakDuration) || other.longBreakDuration == longBreakDuration)&&(identical(other.isTimerRunning, isTimerRunning) || other.isTimerRunning == isTimerRunning));
}


@override
int get hashCode => Object.hash(runtimeType,currentSessions,calendarType,focusDuration,shortBreakDuration,longBreakDuration,isTimerRunning);

@override
String toString() {
  return 'FocusState(currentSessions: $currentSessions, calendarType: $calendarType, focusDuration: $focusDuration, shortBreakDuration: $shortBreakDuration, longBreakDuration: $longBreakDuration, isTimerRunning: $isTimerRunning)';
}


}

/// @nodoc
abstract mixin class $FocusStateCopyWith<$Res>  {
  factory $FocusStateCopyWith(FocusState value, $Res Function(FocusState) _then) = _$FocusStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<List<SessionModel>> currentSessions, AsyncValue<CalendarType> calendarType, int focusDuration, int shortBreakDuration, int longBreakDuration, bool isTimerRunning
});


$AsyncValueCopyWith<List<SessionModel>, $Res> get currentSessions;$AsyncValueCopyWith<CalendarType, $Res> get calendarType;

}
/// @nodoc
class _$FocusStateCopyWithImpl<$Res>
    implements $FocusStateCopyWith<$Res> {
  _$FocusStateCopyWithImpl(this._self, this._then);

  final FocusState _self;
  final $Res Function(FocusState) _then;

/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentSessions = null,Object? calendarType = null,Object? focusDuration = null,Object? shortBreakDuration = null,Object? longBreakDuration = null,Object? isTimerRunning = null,}) {
  return _then(_self.copyWith(
currentSessions: null == currentSessions ? _self.currentSessions : currentSessions // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<SessionModel>>,calendarType: null == calendarType ? _self.calendarType : calendarType // ignore: cast_nullable_to_non_nullable
as AsyncValue<CalendarType>,focusDuration: null == focusDuration ? _self.focusDuration : focusDuration // ignore: cast_nullable_to_non_nullable
as int,shortBreakDuration: null == shortBreakDuration ? _self.shortBreakDuration : shortBreakDuration // ignore: cast_nullable_to_non_nullable
as int,longBreakDuration: null == longBreakDuration ? _self.longBreakDuration : longBreakDuration // ignore: cast_nullable_to_non_nullable
as int,isTimerRunning: null == isTimerRunning ? _self.isTimerRunning : isTimerRunning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<SessionModel>, $Res> get currentSessions {
  
  return $AsyncValueCopyWith<List<SessionModel>, $Res>(_self.currentSessions, (value) {
    return _then(_self.copyWith(currentSessions: value));
  });
}/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<CalendarType, $Res> get calendarType {
  
  return $AsyncValueCopyWith<CalendarType, $Res>(_self.calendarType, (value) {
    return _then(_self.copyWith(calendarType: value));
  });
}
}


/// Adds pattern-matching-related methods to [FocusState].
extension FocusStatePatterns on FocusState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusState value)  $default,){
final _that = this;
switch (_that) {
case _FocusState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusState value)?  $default,){
final _that = this;
switch (_that) {
case _FocusState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<List<SessionModel>> currentSessions,  AsyncValue<CalendarType> calendarType,  int focusDuration,  int shortBreakDuration,  int longBreakDuration,  bool isTimerRunning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusState() when $default != null:
return $default(_that.currentSessions,_that.calendarType,_that.focusDuration,_that.shortBreakDuration,_that.longBreakDuration,_that.isTimerRunning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<List<SessionModel>> currentSessions,  AsyncValue<CalendarType> calendarType,  int focusDuration,  int shortBreakDuration,  int longBreakDuration,  bool isTimerRunning)  $default,) {final _that = this;
switch (_that) {
case _FocusState():
return $default(_that.currentSessions,_that.calendarType,_that.focusDuration,_that.shortBreakDuration,_that.longBreakDuration,_that.isTimerRunning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<List<SessionModel>> currentSessions,  AsyncValue<CalendarType> calendarType,  int focusDuration,  int shortBreakDuration,  int longBreakDuration,  bool isTimerRunning)?  $default,) {final _that = this;
switch (_that) {
case _FocusState() when $default != null:
return $default(_that.currentSessions,_that.calendarType,_that.focusDuration,_that.shortBreakDuration,_that.longBreakDuration,_that.isTimerRunning);case _:
  return null;

}
}

}

/// @nodoc


class _FocusState implements FocusState {
  const _FocusState({required this.currentSessions, required this.calendarType, this.focusDuration = 25, this.shortBreakDuration = 5, this.longBreakDuration = 15, this.isTimerRunning = false});
  

@override final  AsyncValue<List<SessionModel>> currentSessions;
@override final  AsyncValue<CalendarType> calendarType;
@override@JsonKey() final  int focusDuration;
@override@JsonKey() final  int shortBreakDuration;
@override@JsonKey() final  int longBreakDuration;
@override@JsonKey() final  bool isTimerRunning;

/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusStateCopyWith<_FocusState> get copyWith => __$FocusStateCopyWithImpl<_FocusState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusState&&(identical(other.currentSessions, currentSessions) || other.currentSessions == currentSessions)&&(identical(other.calendarType, calendarType) || other.calendarType == calendarType)&&(identical(other.focusDuration, focusDuration) || other.focusDuration == focusDuration)&&(identical(other.shortBreakDuration, shortBreakDuration) || other.shortBreakDuration == shortBreakDuration)&&(identical(other.longBreakDuration, longBreakDuration) || other.longBreakDuration == longBreakDuration)&&(identical(other.isTimerRunning, isTimerRunning) || other.isTimerRunning == isTimerRunning));
}


@override
int get hashCode => Object.hash(runtimeType,currentSessions,calendarType,focusDuration,shortBreakDuration,longBreakDuration,isTimerRunning);

@override
String toString() {
  return 'FocusState(currentSessions: $currentSessions, calendarType: $calendarType, focusDuration: $focusDuration, shortBreakDuration: $shortBreakDuration, longBreakDuration: $longBreakDuration, isTimerRunning: $isTimerRunning)';
}


}

/// @nodoc
abstract mixin class _$FocusStateCopyWith<$Res> implements $FocusStateCopyWith<$Res> {
  factory _$FocusStateCopyWith(_FocusState value, $Res Function(_FocusState) _then) = __$FocusStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<List<SessionModel>> currentSessions, AsyncValue<CalendarType> calendarType, int focusDuration, int shortBreakDuration, int longBreakDuration, bool isTimerRunning
});


@override $AsyncValueCopyWith<List<SessionModel>, $Res> get currentSessions;@override $AsyncValueCopyWith<CalendarType, $Res> get calendarType;

}
/// @nodoc
class __$FocusStateCopyWithImpl<$Res>
    implements _$FocusStateCopyWith<$Res> {
  __$FocusStateCopyWithImpl(this._self, this._then);

  final _FocusState _self;
  final $Res Function(_FocusState) _then;

/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentSessions = null,Object? calendarType = null,Object? focusDuration = null,Object? shortBreakDuration = null,Object? longBreakDuration = null,Object? isTimerRunning = null,}) {
  return _then(_FocusState(
currentSessions: null == currentSessions ? _self.currentSessions : currentSessions // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<SessionModel>>,calendarType: null == calendarType ? _self.calendarType : calendarType // ignore: cast_nullable_to_non_nullable
as AsyncValue<CalendarType>,focusDuration: null == focusDuration ? _self.focusDuration : focusDuration // ignore: cast_nullable_to_non_nullable
as int,shortBreakDuration: null == shortBreakDuration ? _self.shortBreakDuration : shortBreakDuration // ignore: cast_nullable_to_non_nullable
as int,longBreakDuration: null == longBreakDuration ? _self.longBreakDuration : longBreakDuration // ignore: cast_nullable_to_non_nullable
as int,isTimerRunning: null == isTimerRunning ? _self.isTimerRunning : isTimerRunning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<SessionModel>, $Res> get currentSessions {
  
  return $AsyncValueCopyWith<List<SessionModel>, $Res>(_self.currentSessions, (value) {
    return _then(_self.copyWith(currentSessions: value));
  });
}/// Create a copy of FocusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<CalendarType, $Res> get calendarType {
  
  return $AsyncValueCopyWith<CalendarType, $Res>(_self.calendarType, (value) {
    return _then(_self.copyWith(calendarType: value));
  });
}
}

// dart format on
