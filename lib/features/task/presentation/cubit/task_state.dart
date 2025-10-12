part of 'task_cubit.dart';

@freezed
abstract class TaskState with _$TaskState {
  const factory TaskState({
    required AsyncValue<bool> saveTaskStatus,
    required AsyncValue<TaskModel> upcomingTomorrowTasks,
    required AsyncValue<TaskModel> upcomingTasks,
    required AsyncValue<TaskModel> priorityTasks,
    required AsyncValue<TaskModel> pendingTasks,
    required AsyncValue<TaskModel> overdueTasks,
    required AsyncValue<CalendarType> calendarType,
  }) = _TaskState;
}
