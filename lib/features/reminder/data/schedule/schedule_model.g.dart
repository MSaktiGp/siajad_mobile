// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduleModel _$ScheduleModelFromJson(
  Map<String, dynamic> json,
) => _ScheduleModel(
  title: json['title'] as String,
  lecturer: json['lecturer'] as String,
  place: json['place'] as String,
  reminderType: json['reminderType'] as String,
  repeat: json['repeat'] as String,
  startAt: const TimestampConverter().fromJson(json['startAt'] as Timestamp),
  endAt: const TimestampConverter().fromJson(json['endAt'] as Timestamp),
  remindAt: const TimestampConverter().fromJson(json['remindAt'] as Timestamp),
  uid: json['uid'] as String,
  id: json['id'] as String?,
  pushNotification: json['pushNotification'] as bool? ?? false,
  emailReminder: json['emailReminder'] as bool? ?? false,
  soundAlert: json['soundAlert'] as bool? ?? false,
);

Map<String, dynamic> _$ScheduleModelToJson(_ScheduleModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'lecturer': instance.lecturer,
      'place': instance.place,
      'reminderType': instance.reminderType,
      'repeat': instance.repeat,
      'startAt': const TimestampConverter().toJson(instance.startAt),
      'endAt': const TimestampConverter().toJson(instance.endAt),
      'remindAt': const TimestampConverter().toJson(instance.remindAt),
      'uid': instance.uid,
      'id': instance.id,
      'pushNotification': instance.pushNotification,
      'emailReminder': instance.emailReminder,
      'soundAlert': instance.soundAlert,
    };
