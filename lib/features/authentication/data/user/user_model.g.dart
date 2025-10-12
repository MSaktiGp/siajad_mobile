// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  username: json['username'] as String,
  email: json['email'] as String,
  fullName: json['fullName'] as String?,
  id: json['id'] as String?,
  imageUrl: json['imageUrl'] as String?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'fullName': instance.fullName,
      'id': instance.id,
      'imageUrl': instance.imageUrl,
    };

_DetailModel _$DetailModelFromJson(Map<String, dynamic> json) => _DetailModel(
  fullName: json['fullName'] as String,
  university: json['university'] as String,
  major: json['major'] as String,
  semester: json['semester'] as String,
  usualStudySession: (json['usualStudySession'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  usualStudyTime: (json['usualStudyTime'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  preferredStudyStyles: (json['preferredStudyStyles'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  oftenProcrastinate: (json['oftenProcrastinate'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  targetGPA: json['targetGPA'] as num,
  mainGoals: (json['mainGoals'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  desiredAIStyles: (json['desiredAIStyles'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  classScheduleUrl: json['classScheduleUrl'] as String?,
);

Map<String, dynamic> _$DetailModelToJson(_DetailModel instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'university': instance.university,
      'major': instance.major,
      'semester': instance.semester,
      'usualStudySession': instance.usualStudySession,
      'usualStudyTime': instance.usualStudyTime,
      'preferredStudyStyles': instance.preferredStudyStyles,
      'oftenProcrastinate': instance.oftenProcrastinate,
      'targetGPA': instance.targetGPA,
      'mainGoals': instance.mainGoals,
      'desiredAIStyles': instance.desiredAIStyles,
      'classScheduleUrl': instance.classScheduleUrl,
    };
