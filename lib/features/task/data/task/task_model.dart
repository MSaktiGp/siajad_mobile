import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
abstract class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String title,
    required String desc,
    required int progress,
    required String category,
    required String priority,
    required DateTime dueDate,
    required bool enablePomodoro,
    required String uid,
    int? pomodoroSessions,
    int? breakTimePreference,
    String? id,
    String? taskUrl,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, Object?> json) => _$TaskModelFromJson(json);
}

TaskModel generateDummyTask() {
  return TaskModel(
    uid: '1',
    id: '1',
    title: 'Jaringan Komputer',
    desc: 'Laporan Praktikum',
    progress: 70,
    category: 'Report',
    priority: 'Urgent',
    enablePomodoro: false,
    dueDate: DateTime.now().add(const Duration(days: 3)),
  );
}
