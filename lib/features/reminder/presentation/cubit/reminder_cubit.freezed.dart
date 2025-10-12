// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReminderState {

 AsyncValue<bool> get saveStatus; AsyncValue<CalendarType> get calendarType; AsyncValue<List<ScheduleModel>> get reminders;
/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderStateCopyWith<ReminderState> get copyWith => _$ReminderStateCopyWithImpl<ReminderState>(this as ReminderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderState&&(identical(other.saveStatus, saveStatus) || other.saveStatus == saveStatus)&&(identical(other.calendarType, calendarType) || other.calendarType == calendarType)&&(identical(other.reminders, reminders) || other.reminders == reminders));
}


@override
int get hashCode => Object.hash(runtimeType,saveStatus,calendarType,reminders);

@override
String toString() {
  return 'ReminderState(saveStatus: $saveStatus, calendarType: $calendarType, reminders: $reminders)';
}


}

/// @nodoc
abstract mixin class $ReminderStateCopyWith<$Res>  {
  factory $ReminderStateCopyWith(ReminderState value, $Res Function(ReminderState) _then) = _$ReminderStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<bool> saveStatus, AsyncValue<CalendarType> calendarType, AsyncValue<List<ScheduleModel>> reminders
});


$AsyncValueCopyWith<bool, $Res> get saveStatus;$AsyncValueCopyWith<CalendarType, $Res> get calendarType;$AsyncValueCopyWith<List<ScheduleModel>, $Res> get reminders;

}
/// @nodoc
class _$ReminderStateCopyWithImpl<$Res>
    implements $ReminderStateCopyWith<$Res> {
  _$ReminderStateCopyWithImpl(this._self, this._then);

  final ReminderState _self;
  final $Res Function(ReminderState) _then;

/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saveStatus = null,Object? calendarType = null,Object? reminders = null,}) {
  return _then(_self.copyWith(
saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,calendarType: null == calendarType ? _self.calendarType : calendarType // ignore: cast_nullable_to_non_nullable
as AsyncValue<CalendarType>,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<ScheduleModel>>,
  ));
}
/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get saveStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.saveStatus, (value) {
    return _then(_self.copyWith(saveStatus: value));
  });
}/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<CalendarType, $Res> get calendarType {
  
  return $AsyncValueCopyWith<CalendarType, $Res>(_self.calendarType, (value) {
    return _then(_self.copyWith(calendarType: value));
  });
}/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<ScheduleModel>, $Res> get reminders {
  
  return $AsyncValueCopyWith<List<ScheduleModel>, $Res>(_self.reminders, (value) {
    return _then(_self.copyWith(reminders: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReminderState].
extension ReminderStatePatterns on ReminderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderState value)  $default,){
final _that = this;
switch (_that) {
case _ReminderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderState value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<bool> saveStatus,  AsyncValue<CalendarType> calendarType,  AsyncValue<List<ScheduleModel>> reminders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderState() when $default != null:
return $default(_that.saveStatus,_that.calendarType,_that.reminders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<bool> saveStatus,  AsyncValue<CalendarType> calendarType,  AsyncValue<List<ScheduleModel>> reminders)  $default,) {final _that = this;
switch (_that) {
case _ReminderState():
return $default(_that.saveStatus,_that.calendarType,_that.reminders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<bool> saveStatus,  AsyncValue<CalendarType> calendarType,  AsyncValue<List<ScheduleModel>> reminders)?  $default,) {final _that = this;
switch (_that) {
case _ReminderState() when $default != null:
return $default(_that.saveStatus,_that.calendarType,_that.reminders);case _:
  return null;

}
}

}

/// @nodoc


class _ReminderState implements ReminderState {
  const _ReminderState({required this.saveStatus, required this.calendarType, required this.reminders});
  

@override final  AsyncValue<bool> saveStatus;
@override final  AsyncValue<CalendarType> calendarType;
@override final  AsyncValue<List<ScheduleModel>> reminders;

/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderStateCopyWith<_ReminderState> get copyWith => __$ReminderStateCopyWithImpl<_ReminderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderState&&(identical(other.saveStatus, saveStatus) || other.saveStatus == saveStatus)&&(identical(other.calendarType, calendarType) || other.calendarType == calendarType)&&(identical(other.reminders, reminders) || other.reminders == reminders));
}


@override
int get hashCode => Object.hash(runtimeType,saveStatus,calendarType,reminders);

@override
String toString() {
  return 'ReminderState(saveStatus: $saveStatus, calendarType: $calendarType, reminders: $reminders)';
}


}

/// @nodoc
abstract mixin class _$ReminderStateCopyWith<$Res> implements $ReminderStateCopyWith<$Res> {
  factory _$ReminderStateCopyWith(_ReminderState value, $Res Function(_ReminderState) _then) = __$ReminderStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<bool> saveStatus, AsyncValue<CalendarType> calendarType, AsyncValue<List<ScheduleModel>> reminders
});


@override $AsyncValueCopyWith<bool, $Res> get saveStatus;@override $AsyncValueCopyWith<CalendarType, $Res> get calendarType;@override $AsyncValueCopyWith<List<ScheduleModel>, $Res> get reminders;

}
/// @nodoc
class __$ReminderStateCopyWithImpl<$Res>
    implements _$ReminderStateCopyWith<$Res> {
  __$ReminderStateCopyWithImpl(this._self, this._then);

  final _ReminderState _self;
  final $Res Function(_ReminderState) _then;

/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saveStatus = null,Object? calendarType = null,Object? reminders = null,}) {
  return _then(_ReminderState(
saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,calendarType: null == calendarType ? _self.calendarType : calendarType // ignore: cast_nullable_to_non_nullable
as AsyncValue<CalendarType>,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<ScheduleModel>>,
  ));
}

/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get saveStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.saveStatus, (value) {
    return _then(_self.copyWith(saveStatus: value));
  });
}/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<CalendarType, $Res> get calendarType {
  
  return $AsyncValueCopyWith<CalendarType, $Res>(_self.calendarType, (value) {
    return _then(_self.copyWith(calendarType: value));
  });
}/// Create a copy of ReminderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<ScheduleModel>, $Res> get reminders {
  
  return $AsyncValueCopyWith<List<ScheduleModel>, $Res>(_self.reminders, (value) {
    return _then(_self.copyWith(reminders: value));
  });
}
}

// dart format on
