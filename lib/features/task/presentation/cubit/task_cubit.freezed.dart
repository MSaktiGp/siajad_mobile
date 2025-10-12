// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskState {

 AsyncValue<bool> get saveTaskStatus; AsyncValue<List<TaskModel>> get upcomingTomorrowTasks; AsyncValue<List<TaskModel>> get upcomingTasks; AsyncValue<List<TaskModel>> get priorityTasks; AsyncValue<List<TaskModel>> get pendingTasks; AsyncValue<List<TaskModel>> get overdueTasks; AsyncValue<List<TaskModel>> get currentTasks; AsyncValue<CalendarType> get calendarType;
/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskStateCopyWith<TaskState> get copyWith => _$TaskStateCopyWithImpl<TaskState>(this as TaskState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskState&&(identical(other.saveTaskStatus, saveTaskStatus) || other.saveTaskStatus == saveTaskStatus)&&(identical(other.upcomingTomorrowTasks, upcomingTomorrowTasks) || other.upcomingTomorrowTasks == upcomingTomorrowTasks)&&(identical(other.upcomingTasks, upcomingTasks) || other.upcomingTasks == upcomingTasks)&&(identical(other.priorityTasks, priorityTasks) || other.priorityTasks == priorityTasks)&&(identical(other.pendingTasks, pendingTasks) || other.pendingTasks == pendingTasks)&&(identical(other.overdueTasks, overdueTasks) || other.overdueTasks == overdueTasks)&&(identical(other.currentTasks, currentTasks) || other.currentTasks == currentTasks)&&(identical(other.calendarType, calendarType) || other.calendarType == calendarType));
}


@override
int get hashCode => Object.hash(runtimeType,saveTaskStatus,upcomingTomorrowTasks,upcomingTasks,priorityTasks,pendingTasks,overdueTasks,currentTasks,calendarType);

@override
String toString() {
  return 'TaskState(saveTaskStatus: $saveTaskStatus, upcomingTomorrowTasks: $upcomingTomorrowTasks, upcomingTasks: $upcomingTasks, priorityTasks: $priorityTasks, pendingTasks: $pendingTasks, overdueTasks: $overdueTasks, currentTasks: $currentTasks, calendarType: $calendarType)';
}


}

/// @nodoc
abstract mixin class $TaskStateCopyWith<$Res>  {
  factory $TaskStateCopyWith(TaskState value, $Res Function(TaskState) _then) = _$TaskStateCopyWithImpl;
@useResult
$Res call({
 AsyncValue<bool> saveTaskStatus, AsyncValue<List<TaskModel>> upcomingTomorrowTasks, AsyncValue<List<TaskModel>> upcomingTasks, AsyncValue<List<TaskModel>> priorityTasks, AsyncValue<List<TaskModel>> pendingTasks, AsyncValue<List<TaskModel>> overdueTasks, AsyncValue<List<TaskModel>> currentTasks, AsyncValue<CalendarType> calendarType
});


$AsyncValueCopyWith<bool, $Res> get saveTaskStatus;$AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTomorrowTasks;$AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTasks;$AsyncValueCopyWith<List<TaskModel>, $Res> get priorityTasks;$AsyncValueCopyWith<List<TaskModel>, $Res> get pendingTasks;$AsyncValueCopyWith<List<TaskModel>, $Res> get overdueTasks;$AsyncValueCopyWith<List<TaskModel>, $Res> get currentTasks;$AsyncValueCopyWith<CalendarType, $Res> get calendarType;

}
/// @nodoc
class _$TaskStateCopyWithImpl<$Res>
    implements $TaskStateCopyWith<$Res> {
  _$TaskStateCopyWithImpl(this._self, this._then);

  final TaskState _self;
  final $Res Function(TaskState) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saveTaskStatus = null,Object? upcomingTomorrowTasks = null,Object? upcomingTasks = null,Object? priorityTasks = null,Object? pendingTasks = null,Object? overdueTasks = null,Object? currentTasks = null,Object? calendarType = null,}) {
  return _then(_self.copyWith(
saveTaskStatus: null == saveTaskStatus ? _self.saveTaskStatus : saveTaskStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,upcomingTomorrowTasks: null == upcomingTomorrowTasks ? _self.upcomingTomorrowTasks : upcomingTomorrowTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,upcomingTasks: null == upcomingTasks ? _self.upcomingTasks : upcomingTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,priorityTasks: null == priorityTasks ? _self.priorityTasks : priorityTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,pendingTasks: null == pendingTasks ? _self.pendingTasks : pendingTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,overdueTasks: null == overdueTasks ? _self.overdueTasks : overdueTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,currentTasks: null == currentTasks ? _self.currentTasks : currentTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,calendarType: null == calendarType ? _self.calendarType : calendarType // ignore: cast_nullable_to_non_nullable
as AsyncValue<CalendarType>,
  ));
}
/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get saveTaskStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.saveTaskStatus, (value) {
    return _then(_self.copyWith(saveTaskStatus: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTomorrowTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.upcomingTomorrowTasks, (value) {
    return _then(_self.copyWith(upcomingTomorrowTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.upcomingTasks, (value) {
    return _then(_self.copyWith(upcomingTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get priorityTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.priorityTasks, (value) {
    return _then(_self.copyWith(priorityTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get pendingTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.pendingTasks, (value) {
    return _then(_self.copyWith(pendingTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get overdueTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.overdueTasks, (value) {
    return _then(_self.copyWith(overdueTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get currentTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.currentTasks, (value) {
    return _then(_self.copyWith(currentTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<CalendarType, $Res> get calendarType {
  
  return $AsyncValueCopyWith<CalendarType, $Res>(_self.calendarType, (value) {
    return _then(_self.copyWith(calendarType: value));
  });
}
}


/// Adds pattern-matching-related methods to [TaskState].
extension TaskStatePatterns on TaskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskState value)  $default,){
final _that = this;
switch (_that) {
case _TaskState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskState value)?  $default,){
final _that = this;
switch (_that) {
case _TaskState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsyncValue<bool> saveTaskStatus,  AsyncValue<List<TaskModel>> upcomingTomorrowTasks,  AsyncValue<List<TaskModel>> upcomingTasks,  AsyncValue<List<TaskModel>> priorityTasks,  AsyncValue<List<TaskModel>> pendingTasks,  AsyncValue<List<TaskModel>> overdueTasks,  AsyncValue<List<TaskModel>> currentTasks,  AsyncValue<CalendarType> calendarType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskState() when $default != null:
return $default(_that.saveTaskStatus,_that.upcomingTomorrowTasks,_that.upcomingTasks,_that.priorityTasks,_that.pendingTasks,_that.overdueTasks,_that.currentTasks,_that.calendarType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsyncValue<bool> saveTaskStatus,  AsyncValue<List<TaskModel>> upcomingTomorrowTasks,  AsyncValue<List<TaskModel>> upcomingTasks,  AsyncValue<List<TaskModel>> priorityTasks,  AsyncValue<List<TaskModel>> pendingTasks,  AsyncValue<List<TaskModel>> overdueTasks,  AsyncValue<List<TaskModel>> currentTasks,  AsyncValue<CalendarType> calendarType)  $default,) {final _that = this;
switch (_that) {
case _TaskState():
return $default(_that.saveTaskStatus,_that.upcomingTomorrowTasks,_that.upcomingTasks,_that.priorityTasks,_that.pendingTasks,_that.overdueTasks,_that.currentTasks,_that.calendarType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsyncValue<bool> saveTaskStatus,  AsyncValue<List<TaskModel>> upcomingTomorrowTasks,  AsyncValue<List<TaskModel>> upcomingTasks,  AsyncValue<List<TaskModel>> priorityTasks,  AsyncValue<List<TaskModel>> pendingTasks,  AsyncValue<List<TaskModel>> overdueTasks,  AsyncValue<List<TaskModel>> currentTasks,  AsyncValue<CalendarType> calendarType)?  $default,) {final _that = this;
switch (_that) {
case _TaskState() when $default != null:
return $default(_that.saveTaskStatus,_that.upcomingTomorrowTasks,_that.upcomingTasks,_that.priorityTasks,_that.pendingTasks,_that.overdueTasks,_that.currentTasks,_that.calendarType);case _:
  return null;

}
}

}

/// @nodoc


class _TaskState implements TaskState {
  const _TaskState({required this.saveTaskStatus, required this.upcomingTomorrowTasks, required this.upcomingTasks, required this.priorityTasks, required this.pendingTasks, required this.overdueTasks, required this.currentTasks, required this.calendarType});
  

@override final  AsyncValue<bool> saveTaskStatus;
@override final  AsyncValue<List<TaskModel>> upcomingTomorrowTasks;
@override final  AsyncValue<List<TaskModel>> upcomingTasks;
@override final  AsyncValue<List<TaskModel>> priorityTasks;
@override final  AsyncValue<List<TaskModel>> pendingTasks;
@override final  AsyncValue<List<TaskModel>> overdueTasks;
@override final  AsyncValue<List<TaskModel>> currentTasks;
@override final  AsyncValue<CalendarType> calendarType;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskStateCopyWith<_TaskState> get copyWith => __$TaskStateCopyWithImpl<_TaskState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskState&&(identical(other.saveTaskStatus, saveTaskStatus) || other.saveTaskStatus == saveTaskStatus)&&(identical(other.upcomingTomorrowTasks, upcomingTomorrowTasks) || other.upcomingTomorrowTasks == upcomingTomorrowTasks)&&(identical(other.upcomingTasks, upcomingTasks) || other.upcomingTasks == upcomingTasks)&&(identical(other.priorityTasks, priorityTasks) || other.priorityTasks == priorityTasks)&&(identical(other.pendingTasks, pendingTasks) || other.pendingTasks == pendingTasks)&&(identical(other.overdueTasks, overdueTasks) || other.overdueTasks == overdueTasks)&&(identical(other.currentTasks, currentTasks) || other.currentTasks == currentTasks)&&(identical(other.calendarType, calendarType) || other.calendarType == calendarType));
}


@override
int get hashCode => Object.hash(runtimeType,saveTaskStatus,upcomingTomorrowTasks,upcomingTasks,priorityTasks,pendingTasks,overdueTasks,currentTasks,calendarType);

@override
String toString() {
  return 'TaskState(saveTaskStatus: $saveTaskStatus, upcomingTomorrowTasks: $upcomingTomorrowTasks, upcomingTasks: $upcomingTasks, priorityTasks: $priorityTasks, pendingTasks: $pendingTasks, overdueTasks: $overdueTasks, currentTasks: $currentTasks, calendarType: $calendarType)';
}


}

/// @nodoc
abstract mixin class _$TaskStateCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory _$TaskStateCopyWith(_TaskState value, $Res Function(_TaskState) _then) = __$TaskStateCopyWithImpl;
@override @useResult
$Res call({
 AsyncValue<bool> saveTaskStatus, AsyncValue<List<TaskModel>> upcomingTomorrowTasks, AsyncValue<List<TaskModel>> upcomingTasks, AsyncValue<List<TaskModel>> priorityTasks, AsyncValue<List<TaskModel>> pendingTasks, AsyncValue<List<TaskModel>> overdueTasks, AsyncValue<List<TaskModel>> currentTasks, AsyncValue<CalendarType> calendarType
});


@override $AsyncValueCopyWith<bool, $Res> get saveTaskStatus;@override $AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTomorrowTasks;@override $AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTasks;@override $AsyncValueCopyWith<List<TaskModel>, $Res> get priorityTasks;@override $AsyncValueCopyWith<List<TaskModel>, $Res> get pendingTasks;@override $AsyncValueCopyWith<List<TaskModel>, $Res> get overdueTasks;@override $AsyncValueCopyWith<List<TaskModel>, $Res> get currentTasks;@override $AsyncValueCopyWith<CalendarType, $Res> get calendarType;

}
/// @nodoc
class __$TaskStateCopyWithImpl<$Res>
    implements _$TaskStateCopyWith<$Res> {
  __$TaskStateCopyWithImpl(this._self, this._then);

  final _TaskState _self;
  final $Res Function(_TaskState) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saveTaskStatus = null,Object? upcomingTomorrowTasks = null,Object? upcomingTasks = null,Object? priorityTasks = null,Object? pendingTasks = null,Object? overdueTasks = null,Object? currentTasks = null,Object? calendarType = null,}) {
  return _then(_TaskState(
saveTaskStatus: null == saveTaskStatus ? _self.saveTaskStatus : saveTaskStatus // ignore: cast_nullable_to_non_nullable
as AsyncValue<bool>,upcomingTomorrowTasks: null == upcomingTomorrowTasks ? _self.upcomingTomorrowTasks : upcomingTomorrowTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,upcomingTasks: null == upcomingTasks ? _self.upcomingTasks : upcomingTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,priorityTasks: null == priorityTasks ? _self.priorityTasks : priorityTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,pendingTasks: null == pendingTasks ? _self.pendingTasks : pendingTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,overdueTasks: null == overdueTasks ? _self.overdueTasks : overdueTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,currentTasks: null == currentTasks ? _self.currentTasks : currentTasks // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<TaskModel>>,calendarType: null == calendarType ? _self.calendarType : calendarType // ignore: cast_nullable_to_non_nullable
as AsyncValue<CalendarType>,
  ));
}

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<bool, $Res> get saveTaskStatus {
  
  return $AsyncValueCopyWith<bool, $Res>(_self.saveTaskStatus, (value) {
    return _then(_self.copyWith(saveTaskStatus: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTomorrowTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.upcomingTomorrowTasks, (value) {
    return _then(_self.copyWith(upcomingTomorrowTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get upcomingTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.upcomingTasks, (value) {
    return _then(_self.copyWith(upcomingTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get priorityTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.priorityTasks, (value) {
    return _then(_self.copyWith(priorityTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get pendingTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.pendingTasks, (value) {
    return _then(_self.copyWith(pendingTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get overdueTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.overdueTasks, (value) {
    return _then(_self.copyWith(overdueTasks: value));
  });
}/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AsyncValueCopyWith<List<TaskModel>, $Res> get currentTasks {
  
  return $AsyncValueCopyWith<List<TaskModel>, $Res>(_self.currentTasks, (value) {
    return _then(_self.copyWith(currentTasks: value));
  });
}/// Create a copy of TaskState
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
