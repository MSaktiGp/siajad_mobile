part of 'reminder_cubit.dart';

@freezed
abstract class ReminderState with _$ReminderState {
  const factory ReminderState({
    required AsyncValue<bool> saveStatus,
    required AsyncValue<CalendarType> calendarType,
    required AsyncValue<List<ScheduleModel>> reminders,
  }) = _ReminderState;
}
