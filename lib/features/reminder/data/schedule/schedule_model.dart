import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/features/authentication/data/user/user_model.dart';

part 'schedule_model.freezed.dart';
part 'schedule_model.g.dart';

@freezed
abstract class ScheduleModel with _$ScheduleModel {
  const factory ScheduleModel({
    String? id,
    required String subject,
    UserModel? lecturer,
    String? location,
    String? reminderType,
    String? repeatType,
    required DateTime startTime,
    required DateTime? endTime,
  }) = _ScheduleModel;

  factory ScheduleModel.fromJson(Map<String, Object?> json) => _$ScheduleModelFromJson(json);
}

ScheduleModel generateDummySchedule() {
  return ScheduleModel(
    id: '1',
    subject: 'Pemrograman Web',
    lecturer: generateDummyUser(),
    location: 'Lab 205',
    startTime: DateTime(2025, 1, 1, 8),
    endTime: DateTime(2025, 1, 1, 9, 30),
  );
}