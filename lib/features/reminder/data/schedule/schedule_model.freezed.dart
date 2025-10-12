// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduleModel {

 String get title; String get lecturer; String get place; String get reminderType; String get repeat;@TimestampConverter() DateTime get startAt;@TimestampConverter() DateTime get endAt;@TimestampConverter() DateTime get remindAt; String get uid; String? get id; bool get pushNotification; bool get emailReminder; bool get soundAlert;
/// Create a copy of ScheduleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleModelCopyWith<ScheduleModel> get copyWith => _$ScheduleModelCopyWithImpl<ScheduleModel>(this as ScheduleModel, _$identity);

  /// Serializes this ScheduleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleModel&&(identical(other.title, title) || other.title == title)&&(identical(other.lecturer, lecturer) || other.lecturer == lecturer)&&(identical(other.place, place) || other.place == place)&&(identical(other.reminderType, reminderType) || other.reminderType == reminderType)&&(identical(other.repeat, repeat) || other.repeat == repeat)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.remindAt, remindAt) || other.remindAt == remindAt)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.id, id) || other.id == id)&&(identical(other.pushNotification, pushNotification) || other.pushNotification == pushNotification)&&(identical(other.emailReminder, emailReminder) || other.emailReminder == emailReminder)&&(identical(other.soundAlert, soundAlert) || other.soundAlert == soundAlert));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,lecturer,place,reminderType,repeat,startAt,endAt,remindAt,uid,id,pushNotification,emailReminder,soundAlert);

@override
String toString() {
  return 'ScheduleModel(title: $title, lecturer: $lecturer, place: $place, reminderType: $reminderType, repeat: $repeat, startAt: $startAt, endAt: $endAt, remindAt: $remindAt, uid: $uid, id: $id, pushNotification: $pushNotification, emailReminder: $emailReminder, soundAlert: $soundAlert)';
}


}

/// @nodoc
abstract mixin class $ScheduleModelCopyWith<$Res>  {
  factory $ScheduleModelCopyWith(ScheduleModel value, $Res Function(ScheduleModel) _then) = _$ScheduleModelCopyWithImpl;
@useResult
$Res call({
 String title, String lecturer, String place, String reminderType, String repeat,@TimestampConverter() DateTime startAt,@TimestampConverter() DateTime endAt,@TimestampConverter() DateTime remindAt, String uid, String? id, bool pushNotification, bool emailReminder, bool soundAlert
});




}
/// @nodoc
class _$ScheduleModelCopyWithImpl<$Res>
    implements $ScheduleModelCopyWith<$Res> {
  _$ScheduleModelCopyWithImpl(this._self, this._then);

  final ScheduleModel _self;
  final $Res Function(ScheduleModel) _then;

/// Create a copy of ScheduleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? lecturer = null,Object? place = null,Object? reminderType = null,Object? repeat = null,Object? startAt = null,Object? endAt = null,Object? remindAt = null,Object? uid = null,Object? id = freezed,Object? pushNotification = null,Object? emailReminder = null,Object? soundAlert = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lecturer: null == lecturer ? _self.lecturer : lecturer // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,reminderType: null == reminderType ? _self.reminderType : reminderType // ignore: cast_nullable_to_non_nullable
as String,repeat: null == repeat ? _self.repeat : repeat // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,remindAt: null == remindAt ? _self.remindAt : remindAt // ignore: cast_nullable_to_non_nullable
as DateTime,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,pushNotification: null == pushNotification ? _self.pushNotification : pushNotification // ignore: cast_nullable_to_non_nullable
as bool,emailReminder: null == emailReminder ? _self.emailReminder : emailReminder // ignore: cast_nullable_to_non_nullable
as bool,soundAlert: null == soundAlert ? _self.soundAlert : soundAlert // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduleModel].
extension ScheduleModelPatterns on ScheduleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduleModel value)  $default,){
final _that = this;
switch (_that) {
case _ScheduleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduleModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String lecturer,  String place,  String reminderType,  String repeat, @TimestampConverter()  DateTime startAt, @TimestampConverter()  DateTime endAt, @TimestampConverter()  DateTime remindAt,  String uid,  String? id,  bool pushNotification,  bool emailReminder,  bool soundAlert)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduleModel() when $default != null:
return $default(_that.title,_that.lecturer,_that.place,_that.reminderType,_that.repeat,_that.startAt,_that.endAt,_that.remindAt,_that.uid,_that.id,_that.pushNotification,_that.emailReminder,_that.soundAlert);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String lecturer,  String place,  String reminderType,  String repeat, @TimestampConverter()  DateTime startAt, @TimestampConverter()  DateTime endAt, @TimestampConverter()  DateTime remindAt,  String uid,  String? id,  bool pushNotification,  bool emailReminder,  bool soundAlert)  $default,) {final _that = this;
switch (_that) {
case _ScheduleModel():
return $default(_that.title,_that.lecturer,_that.place,_that.reminderType,_that.repeat,_that.startAt,_that.endAt,_that.remindAt,_that.uid,_that.id,_that.pushNotification,_that.emailReminder,_that.soundAlert);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String lecturer,  String place,  String reminderType,  String repeat, @TimestampConverter()  DateTime startAt, @TimestampConverter()  DateTime endAt, @TimestampConverter()  DateTime remindAt,  String uid,  String? id,  bool pushNotification,  bool emailReminder,  bool soundAlert)?  $default,) {final _that = this;
switch (_that) {
case _ScheduleModel() when $default != null:
return $default(_that.title,_that.lecturer,_that.place,_that.reminderType,_that.repeat,_that.startAt,_that.endAt,_that.remindAt,_that.uid,_that.id,_that.pushNotification,_that.emailReminder,_that.soundAlert);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduleModel implements ScheduleModel {
  const _ScheduleModel({required this.title, required this.lecturer, required this.place, required this.reminderType, required this.repeat, @TimestampConverter() required this.startAt, @TimestampConverter() required this.endAt, @TimestampConverter() required this.remindAt, required this.uid, this.id, this.pushNotification = false, this.emailReminder = false, this.soundAlert = false});
  factory _ScheduleModel.fromJson(Map<String, dynamic> json) => _$ScheduleModelFromJson(json);

@override final  String title;
@override final  String lecturer;
@override final  String place;
@override final  String reminderType;
@override final  String repeat;
@override@TimestampConverter() final  DateTime startAt;
@override@TimestampConverter() final  DateTime endAt;
@override@TimestampConverter() final  DateTime remindAt;
@override final  String uid;
@override final  String? id;
@override@JsonKey() final  bool pushNotification;
@override@JsonKey() final  bool emailReminder;
@override@JsonKey() final  bool soundAlert;

/// Create a copy of ScheduleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleModelCopyWith<_ScheduleModel> get copyWith => __$ScheduleModelCopyWithImpl<_ScheduleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduleModel&&(identical(other.title, title) || other.title == title)&&(identical(other.lecturer, lecturer) || other.lecturer == lecturer)&&(identical(other.place, place) || other.place == place)&&(identical(other.reminderType, reminderType) || other.reminderType == reminderType)&&(identical(other.repeat, repeat) || other.repeat == repeat)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.remindAt, remindAt) || other.remindAt == remindAt)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.id, id) || other.id == id)&&(identical(other.pushNotification, pushNotification) || other.pushNotification == pushNotification)&&(identical(other.emailReminder, emailReminder) || other.emailReminder == emailReminder)&&(identical(other.soundAlert, soundAlert) || other.soundAlert == soundAlert));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,lecturer,place,reminderType,repeat,startAt,endAt,remindAt,uid,id,pushNotification,emailReminder,soundAlert);

@override
String toString() {
  return 'ScheduleModel(title: $title, lecturer: $lecturer, place: $place, reminderType: $reminderType, repeat: $repeat, startAt: $startAt, endAt: $endAt, remindAt: $remindAt, uid: $uid, id: $id, pushNotification: $pushNotification, emailReminder: $emailReminder, soundAlert: $soundAlert)';
}


}

/// @nodoc
abstract mixin class _$ScheduleModelCopyWith<$Res> implements $ScheduleModelCopyWith<$Res> {
  factory _$ScheduleModelCopyWith(_ScheduleModel value, $Res Function(_ScheduleModel) _then) = __$ScheduleModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String lecturer, String place, String reminderType, String repeat,@TimestampConverter() DateTime startAt,@TimestampConverter() DateTime endAt,@TimestampConverter() DateTime remindAt, String uid, String? id, bool pushNotification, bool emailReminder, bool soundAlert
});




}
/// @nodoc
class __$ScheduleModelCopyWithImpl<$Res>
    implements _$ScheduleModelCopyWith<$Res> {
  __$ScheduleModelCopyWithImpl(this._self, this._then);

  final _ScheduleModel _self;
  final $Res Function(_ScheduleModel) _then;

/// Create a copy of ScheduleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? lecturer = null,Object? place = null,Object? reminderType = null,Object? repeat = null,Object? startAt = null,Object? endAt = null,Object? remindAt = null,Object? uid = null,Object? id = freezed,Object? pushNotification = null,Object? emailReminder = null,Object? soundAlert = null,}) {
  return _then(_ScheduleModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,lecturer: null == lecturer ? _self.lecturer : lecturer // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,reminderType: null == reminderType ? _self.reminderType : reminderType // ignore: cast_nullable_to_non_nullable
as String,repeat: null == repeat ? _self.repeat : repeat // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,remindAt: null == remindAt ? _self.remindAt : remindAt // ignore: cast_nullable_to_non_nullable
as DateTime,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,pushNotification: null == pushNotification ? _self.pushNotification : pushNotification // ignore: cast_nullable_to_non_nullable
as bool,emailReminder: null == emailReminder ? _self.emailReminder : emailReminder // ignore: cast_nullable_to_non_nullable
as bool,soundAlert: null == soundAlert ? _self.soundAlert : soundAlert // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
