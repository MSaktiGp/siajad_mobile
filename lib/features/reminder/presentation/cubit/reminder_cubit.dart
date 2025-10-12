import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';
import 'package:siajad_mobile/util/logger.dart';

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

  void changeCalendarType(CalendarType type) {
    emit(state.copyWith(calendarType: AsyncValue.data(type)));

    // Calendar type = day => Fetch reminders for today
    // Calendar type = week => Fetch reminders for this week
    // Calendar type = month => Fetch reminders for this month
    getReminders(calendarType: type);
  }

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

  /// ===============================
  /// ⏰ Reminders (filtered by selectedDate & calendarType)
  /// ===============================
  Future<void> getReminders({CalendarType? calendarType}) async {
    try {
      emit(state.copyWith(reminders: const AsyncValue.loading()));

      final type =
          calendarType ??
          state.calendarType.maybeMap(
            orElse: () => CalendarType.day,
            data: (s) => s.data,
          );

      DateTime startDate;
      DateTime endDate;

      if (type == CalendarType.day) {
        // 📅 Daily range (selectedDate)
        startDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          0,
          0,
          0,
        );
        endDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          23,
          59,
          59,
        );
      } else if (type == CalendarType.week) {
        // 📅 Weekly range (start from Sunday)
        startDate = selectedDate.subtract(
          Duration(days: selectedDate.weekday % 7),
        );
        endDate = startDate.add(const Duration(days: 7));
      } else if (type == CalendarType.month) {
        // 📅 Monthly range (full month)
        startDate = DateTime(selectedDate.year, selectedDate.month, 1);
        endDate = DateTime(selectedDate.year, selectedDate.month + 1, 1);
      } else {
        // fallback (daily)
        startDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          0,
          0,
          0,
        );
        endDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          23,
          59,
          59,
        );
      }

      final snapshot = await db
          .collection(DbHelper.schedules)
          .where(
            'startAt',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
          )
          .where(
            'startAt',
            isLessThanOrEqualTo: Timestamp.fromDate(endDate),
          )
          .orderBy('startAt')
          .get();

      final reminders = snapshot.docs
          .map((doc) => ScheduleModel.fromJson(doc.data()))
          .toList();

      logger.d(
        'Fetched ${reminders.length} reminders from $startDate to $endDate (type: $type)',
      );

      emit(state.copyWith(reminders: AsyncValue.data(reminders)));
    } catch (e, st) {
      logger.e('Error fetching reminders $e', stackTrace: st);
      emit(state.copyWith(reminders: AsyncValue.error(e.toString())));
    }
  }
}
