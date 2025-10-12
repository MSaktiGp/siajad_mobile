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
  DateTime selectedDate = DateTime.now();

  Future<void> saveReminder(ScheduleModel reminder) async {
    emit(state.copyWith(saveStatus: const AsyncValue.loading()));
    try {
      final docRef = reminder.id == null
          ? db.collection(DbHelper.schedules).doc()
          : db.collection(DbHelper.schedules).doc(reminder.id);
      final newReminder = reminder.copyWith(id: docRef.id);
      await docRef.set(newReminder.toJson());
      emit(state.copyWith(saveStatus: const AsyncValue.data(true)));
      getReminders();
    } catch (e) {
      emit(state.copyWith(saveStatus: AsyncValue.error(e.toString())));
    }
  }

  Future<void> getReminders() async {
    try {
      emit(state.copyWith(reminders: const AsyncValue.loading()));
      final startOfDay = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      );
      final endOfDay = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        23,
        59,
        59,
      );

      final snapshot = await db
          .collection(DbHelper.schedules)
          .where(
            'startAt',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
          )
          .where('startAt', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
          .get();

      final reminders = snapshot.docs
          .map((doc) => ScheduleModel.fromJson(doc.data()))
          .toList();

      emit(state.copyWith(reminders: AsyncValue.data(reminders)));
    } catch (e) {
      emit(state.copyWith(reminders: AsyncValue.error(e.toString())));
    }
  }
}
