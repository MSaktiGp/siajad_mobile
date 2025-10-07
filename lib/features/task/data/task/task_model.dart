import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
abstract class TaskModel with _$TaskModel {
  const factory TaskModel({
    String? id,
    required String title,
    String? desc,
    required int progress,
    required String category,
    required String priority,
    required DateTime dueDate,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, Object?> json) => _$TaskModelFromJson(json);
}

TaskModel generateDummyTask() {
  return TaskModel(
    id: '1',
    title: 'Jaringan Komputer',
    desc: 'Laporan Praktikum',
    progress: 70,
    category: 'Report',
    priority: 'Urgent',
    dueDate: DateTime.now().add(Duration(days: 3)),
  );
}