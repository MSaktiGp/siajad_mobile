// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => _TaskModel(
  id: json['id'] as String?,
  title: json['title'] as String,
  desc: json['desc'] as String?,
  progress: (json['progress'] as num).toInt(),
  category: json['category'] as String,
  priority: json['priority'] as String,
  dueDate: DateTime.parse(json['dueDate'] as String),
);

Map<String, dynamic> _$TaskModelToJson(_TaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'desc': instance.desc,
      'progress': instance.progress,
      'category': instance.category,
      'priority': instance.priority,
      'dueDate': instance.dueDate.toIso8601String(),
    };
