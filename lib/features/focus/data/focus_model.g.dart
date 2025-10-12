// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FocusModel _$FocusModelFromJson(Map<String, dynamic> json) => _FocusModel(
  focusMode: json['focusMode'] as bool,
  blockApp: json['blockApp'] as bool,
  enableMusic: json['enableMusic'] as bool,
  isCountdown: json['isCountdown'] as bool,
);

Map<String, dynamic> _$FocusModelToJson(_FocusModel instance) =>
    <String, dynamic>{
      'focusMode': instance.focusMode,
      'blockApp': instance.blockApp,
      'enableMusic': instance.enableMusic,
      'isCountdown': instance.isCountdown,
    };

_SessionModel _$SessionModelFromJson(Map<String, dynamic> json) =>
    _SessionModel(
      date: const TimestampConverter().fromJson(json['date'] as Timestamp),
      focusedSeconds: (json['focusedSeconds'] as num).toInt(),
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$SessionModelToJson(_SessionModel instance) =>
    <String, dynamic>{
      'date': const TimestampConverter().toJson(instance.date),
      'focusedSeconds': instance.focusedSeconds,
      'uid': instance.uid,
    };
