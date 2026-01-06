part of 'focus_cubit.dart';

@freezed
abstract class FocusState with _$FocusState {
  const factory FocusState({
    required AsyncValue<List<SessionModel>> currentSessions,
    required AsyncValue<CalendarType> calendarType,
    
    @Default(25) int focusDuration,
    @Default(5) int shortBreakDuration,
    @Default(15) int longBreakDuration,
    @Default(false) bool isTimerRunning,
  }) = _FocusState;
}