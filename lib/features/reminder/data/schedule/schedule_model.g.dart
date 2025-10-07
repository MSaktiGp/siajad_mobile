// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduleModel _$ScheduleModelFromJson(Map<String, dynamic> json) =>
    _ScheduleModel(
      id: json['id'] as String?,
      subject: json['subject'] as String,
      lecturer: json['lecturer'] == null
          ? null
          : UserModel.fromJson(json['lecturer'] as Map<String, dynamic>),
      location: json['location'] as String?,
      reminderType: json['reminderType'] as String?,
      repeatType: json['repeatType'] as String?,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
    );

Map<String, dynamic> _$ScheduleModelToJson(_ScheduleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subject': instance.subject,
      'lecturer': instance.lecturer,
      'location': instance.location,
      'reminderType': instance.reminderType,
      'repeatType': instance.repeatType,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
    };
