// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => _TaskModel(
  title: json['title'] as String,
  desc: json['desc'] as String,
  subject: json['subject'] as String,
  progress: (json['progress'] as num).toInt(),
  category: json['category'] as String,
  priority: json['priority'] as String,
  dueDate: const TimestampConverter().fromJson(json['dueDate'] as Timestamp),
  enablePomodoro: json['enablePomodoro'] as bool,
  uid: json['uid'] as String,
  pomodoroSessions: (json['pomodoroSessions'] as num?)?.toInt(),
  breakTimePreference: (json['breakTimePreference'] as num?)?.toInt(),
  id: json['id'] as String?,
  taskUrl: json['taskUrl'] as String?,
);

Map<String, dynamic> _$TaskModelToJson(_TaskModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'desc': instance.desc,
      'subject': instance.subject,
      'progress': instance.progress,
      'category': instance.category,
      'priority': instance.priority,
      'dueDate': const TimestampConverter().toJson(instance.dueDate),
      'enablePomodoro': instance.enablePomodoro,
      'uid': instance.uid,
      'pomodoroSessions': instance.pomodoroSessions,
      'breakTimePreference': instance.breakTimePreference,
      'id': instance.id,
      'taskUrl': instance.taskUrl,
    };
