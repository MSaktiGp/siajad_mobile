import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/features/authentication/data/user/user_model.dart';
import 'package:siajad_mobile/util/timestamp_converter.dart';

part 'schedule_model.freezed.dart';

part 'schedule_model.g.dart';

@freezed
abstract class ScheduleModel with _$ScheduleModel {
  const factory ScheduleModel({
    required String title,
    required String lecturer,
    required String place,
    required String reminderType,
    required String repeat,
    @TimestampConverter() required DateTime startAt,
    @TimestampConverter() required DateTime endAt,
    @TimestampConverter() required DateTime remindAt,
    required String uid,
    String? id,
    @Default(false) bool pushNotification,
    @Default(false) bool emailReminder,
    @Default(false) bool soundAlert,
  }) = _ScheduleModel;

  factory ScheduleModel.fromJson(Map<String, Object?> json) =>
      _$ScheduleModelFromJson(json);
}

ScheduleModel generateDummySchedule() {
  return ScheduleModel(
    uid: '1',
    id: '1',
    title: 'Mathematics',
    lecturer: 'Dr. John Doe',
    place: 'Room 101',
    reminderType: 'Email',
    repeat: 'Weekly',
    startAt: DateTime.now().add(const Duration(days: 1, hours: 9)),
    endAt: DateTime.now().add(const Duration(days: 1, hours: 10)),
    remindAt: DateTime.now().add(
      const Duration(days: 1, hours: 8, minutes: 30),
    ),
  );
}
