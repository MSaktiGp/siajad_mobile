import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';

part 'reminder_state.dart';

part 'reminder_cubit.freezed.dart';

class ReminderCubit extends Cubit<ReminderState> {
  ReminderCubit()
    : super(
        const ReminderState(
          saveStatus: AsyncValue.initial(),
          calendarType: AsyncValue.data(CalendarType.week),
          reminders: AsyncValue.initial(),
        ),
      );

  final FirebaseFirestore db = DbHelper.db;

  Future<void> saveReminder(ScheduleModel reminder) async {
    emit(state.copyWith(saveStatus: const AsyncValue.loading()));
    try {
      final docRef = reminder.id == null
          ? db.collection('reminders').doc()
          : db.collection('reminders').doc(reminder.id);
      final newReminder = reminder.copyWith(id: docRef.id);
      await docRef.set(newReminder.toJson());
      emit(state.copyWith(saveStatus: const AsyncValue.data(true)));
    } catch (e) {
      emit(state.copyWith(saveStatus: AsyncValue.error(e.toString())));
    }
  }
}
