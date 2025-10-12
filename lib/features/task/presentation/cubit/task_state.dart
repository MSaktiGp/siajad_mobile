part of 'task_cubit.dart';

@freezed
abstract class TaskState with _$TaskState {
  const factory TaskState({
    required AsyncValue<bool> saveTaskStatus,
    required AsyncValue<List<TaskModel>> upcomingTomorrowTasks,
    required AsyncValue<List<TaskModel>> upcomingTasks,
    required AsyncValue<List<TaskModel>> priorityTasks,
    required AsyncValue<List<TaskModel>> pendingTasks,
    required AsyncValue<List<TaskModel>> overdueTasks,
    required AsyncValue<List<TaskModel>> currentTasks,
    required AsyncValue<CalendarType> calendarType,
  }) = _TaskState;
}
