part of 'focus_cubit.dart';

@freezed
abstract class FocusState with _$FocusState {
  const factory FocusState({
    required AsyncValue<List<SessionModel>> currentSessions,
    required AsyncValue<CalendarType> calendarType,
  }) = _FocusState;
}
