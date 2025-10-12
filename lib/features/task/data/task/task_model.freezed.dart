// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskModel {

 String get title; String get desc; String get subject; int get progress; String get category; String get priority;@TimestampConverter() DateTime get dueDate; bool get enablePomodoro; String get uid; int? get pomodoroSessions; int? get breakTimePreference; String? get id; String? get taskUrl;
/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskModelCopyWith<TaskModel> get copyWith => _$TaskModelCopyWithImpl<TaskModel>(this as TaskModel, _$identity);

  /// Serializes this TaskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskModel&&(identical(other.title, title) || other.title == title)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.category, category) || other.category == category)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.enablePomodoro, enablePomodoro) || other.enablePomodoro == enablePomodoro)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.pomodoroSessions, pomodoroSessions) || other.pomodoroSessions == pomodoroSessions)&&(identical(other.breakTimePreference, breakTimePreference) || other.breakTimePreference == breakTimePreference)&&(identical(other.id, id) || other.id == id)&&(identical(other.taskUrl, taskUrl) || other.taskUrl == taskUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,desc,subject,progress,category,priority,dueDate,enablePomodoro,uid,pomodoroSessions,breakTimePreference,id,taskUrl);

@override
String toString() {
  return 'TaskModel(title: $title, desc: $desc, subject: $subject, progress: $progress, category: $category, priority: $priority, dueDate: $dueDate, enablePomodoro: $enablePomodoro, uid: $uid, pomodoroSessions: $pomodoroSessions, breakTimePreference: $breakTimePreference, id: $id, taskUrl: $taskUrl)';
}


}

/// @nodoc
abstract mixin class $TaskModelCopyWith<$Res>  {
  factory $TaskModelCopyWith(TaskModel value, $Res Function(TaskModel) _then) = _$TaskModelCopyWithImpl;
@useResult
$Res call({
 String title, String desc, String subject, int progress, String category, String priority,@TimestampConverter() DateTime dueDate, bool enablePomodoro, String uid, int? pomodoroSessions, int? breakTimePreference, String? id, String? taskUrl
});




}
/// @nodoc
class _$TaskModelCopyWithImpl<$Res>
    implements $TaskModelCopyWith<$Res> {
  _$TaskModelCopyWithImpl(this._self, this._then);

  final TaskModel _self;
  final $Res Function(TaskModel) _then;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? desc = null,Object? subject = null,Object? progress = null,Object? category = null,Object? priority = null,Object? dueDate = null,Object? enablePomodoro = null,Object? uid = null,Object? pomodoroSessions = freezed,Object? breakTimePreference = freezed,Object? id = freezed,Object? taskUrl = freezed,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime,enablePomodoro: null == enablePomodoro ? _self.enablePomodoro : enablePomodoro // ignore: cast_nullable_to_non_nullable
as bool,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,pomodoroSessions: freezed == pomodoroSessions ? _self.pomodoroSessions : pomodoroSessions // ignore: cast_nullable_to_non_nullable
as int?,breakTimePreference: freezed == breakTimePreference ? _self.breakTimePreference : breakTimePreference // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,taskUrl: freezed == taskUrl ? _self.taskUrl : taskUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskModel].
extension TaskModelPatterns on TaskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskModel value)  $default,){
final _that = this;
switch (_that) {
case _TaskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskModel value)?  $default,){
final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String desc,  String subject,  int progress,  String category,  String priority, @TimestampConverter()  DateTime dueDate,  bool enablePomodoro,  String uid,  int? pomodoroSessions,  int? breakTimePreference,  String? id,  String? taskUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
return $default(_that.title,_that.desc,_that.subject,_that.progress,_that.category,_that.priority,_that.dueDate,_that.enablePomodoro,_that.uid,_that.pomodoroSessions,_that.breakTimePreference,_that.id,_that.taskUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String desc,  String subject,  int progress,  String category,  String priority, @TimestampConverter()  DateTime dueDate,  bool enablePomodoro,  String uid,  int? pomodoroSessions,  int? breakTimePreference,  String? id,  String? taskUrl)  $default,) {final _that = this;
switch (_that) {
case _TaskModel():
return $default(_that.title,_that.desc,_that.subject,_that.progress,_that.category,_that.priority,_that.dueDate,_that.enablePomodoro,_that.uid,_that.pomodoroSessions,_that.breakTimePreference,_that.id,_that.taskUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String desc,  String subject,  int progress,  String category,  String priority, @TimestampConverter()  DateTime dueDate,  bool enablePomodoro,  String uid,  int? pomodoroSessions,  int? breakTimePreference,  String? id,  String? taskUrl)?  $default,) {final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
return $default(_that.title,_that.desc,_that.subject,_that.progress,_that.category,_that.priority,_that.dueDate,_that.enablePomodoro,_that.uid,_that.pomodoroSessions,_that.breakTimePreference,_that.id,_that.taskUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskModel implements TaskModel {
  const _TaskModel({required this.title, required this.desc, required this.subject, required this.progress, required this.category, required this.priority, @TimestampConverter() required this.dueDate, required this.enablePomodoro, required this.uid, this.pomodoroSessions, this.breakTimePreference, this.id, this.taskUrl});
  factory _TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);

@override final  String title;
@override final  String desc;
@override final  String subject;
@override final  int progress;
@override final  String category;
@override final  String priority;
@override@TimestampConverter() final  DateTime dueDate;
@override final  bool enablePomodoro;
@override final  String uid;
@override final  int? pomodoroSessions;
@override final  int? breakTimePreference;
@override final  String? id;
@override final  String? taskUrl;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskModelCopyWith<_TaskModel> get copyWith => __$TaskModelCopyWithImpl<_TaskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskModel&&(identical(other.title, title) || other.title == title)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.category, category) || other.category == category)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.enablePomodoro, enablePomodoro) || other.enablePomodoro == enablePomodoro)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.pomodoroSessions, pomodoroSessions) || other.pomodoroSessions == pomodoroSessions)&&(identical(other.breakTimePreference, breakTimePreference) || other.breakTimePreference == breakTimePreference)&&(identical(other.id, id) || other.id == id)&&(identical(other.taskUrl, taskUrl) || other.taskUrl == taskUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,desc,subject,progress,category,priority,dueDate,enablePomodoro,uid,pomodoroSessions,breakTimePreference,id,taskUrl);

@override
String toString() {
  return 'TaskModel(title: $title, desc: $desc, subject: $subject, progress: $progress, category: $category, priority: $priority, dueDate: $dueDate, enablePomodoro: $enablePomodoro, uid: $uid, pomodoroSessions: $pomodoroSessions, breakTimePreference: $breakTimePreference, id: $id, taskUrl: $taskUrl)';
}


}

/// @nodoc
abstract mixin class _$TaskModelCopyWith<$Res> implements $TaskModelCopyWith<$Res> {
  factory _$TaskModelCopyWith(_TaskModel value, $Res Function(_TaskModel) _then) = __$TaskModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String desc, String subject, int progress, String category, String priority,@TimestampConverter() DateTime dueDate, bool enablePomodoro, String uid, int? pomodoroSessions, int? breakTimePreference, String? id, String? taskUrl
});




}
/// @nodoc
class __$TaskModelCopyWithImpl<$Res>
    implements _$TaskModelCopyWith<$Res> {
  __$TaskModelCopyWithImpl(this._self, this._then);

  final _TaskModel _self;
  final $Res Function(_TaskModel) _then;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? desc = null,Object? subject = null,Object? progress = null,Object? category = null,Object? priority = null,Object? dueDate = null,Object? enablePomodoro = null,Object? uid = null,Object? pomodoroSessions = freezed,Object? breakTimePreference = freezed,Object? id = freezed,Object? taskUrl = freezed,}) {
  return _then(_TaskModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime,enablePomodoro: null == enablePomodoro ? _self.enablePomodoro : enablePomodoro // ignore: cast_nullable_to_non_nullable
as bool,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,pomodoroSessions: freezed == pomodoroSessions ? _self.pomodoroSessions : pomodoroSessions // ignore: cast_nullable_to_non_nullable
as int?,breakTimePreference: freezed == breakTimePreference ? _self.breakTimePreference : breakTimePreference // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,taskUrl: freezed == taskUrl ? _self.taskUrl : taskUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
