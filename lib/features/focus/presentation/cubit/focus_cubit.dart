import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/features/focus/data/focus_model.dart';
import 'package:siajad_mobile/util/logger.dart';

part 'focus_state.dart';

part 'focus_cubit.freezed.dart';

class FocusCubit extends Cubit<FocusState> {
  FocusCubit()
    : super(
        const FocusState(
          currentSessions: AsyncValue.loading(),
          calendarType: AsyncValue.data(CalendarType.week),
        ),
      );

  final FirebaseFirestore _db = DbHelper.db;

  void changeCalendarType(CalendarType type) {
    emit(state.copyWith(calendarType: AsyncValue.data(type)));
    getCurrentSessions();
  }

  Future<void> getCurrentSessions() async {
    emit(state.copyWith(currentSessions: const AsyncValue.loading()));
    try {
      final calendarType = state.calendarType.maybeMap(
        orElse: () => CalendarType.week,
        data: (s) => s.data,
      );

      final now = DateTime.now();

      DateTime startDate;
      DateTime endDate;

      if (calendarType == CalendarType.day) {
        // Show the WEEK of current date → Sunday to Saturday
        startDate = now.subtract(Duration(days: now.weekday % 7)); // Sunday
        endDate = startDate.add(const Duration(days: 7)); // Saturday + 1 day
      } else if (calendarType == CalendarType.week) {
        // Show the MONTH of current date
        startDate = DateTime(now.year, now.month, 1);
        endDate = DateTime(now.year, now.month + 1, 1);
      } else if (calendarType == CalendarType.month) {
        // Show the YEAR of current date
        startDate = DateTime(now.year, 1, 1);
        endDate = DateTime(now.year + 1, 1, 1);
      } else {
        // Default fallback: current week
        startDate = now.subtract(Duration(days: now.weekday % 7));
        endDate = startDate.add(const Duration(days: 7));
      }

      final snapshot = await _db
          .collection(DbHelper.users)
          .doc(DbHelper.auth.currentUser!.uid)
          .collection(DbHelper.sessions)
          .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('date', isLessThan: Timestamp.fromDate(endDate))
          .orderBy('date')
          .get();

      logger.d(
        'Fetched ${snapshot.docs.length} sessions from $startDate to $endDate (type: $calendarType)',
      );

      final sessions = snapshot.docs
          .map((doc) => SessionModel.fromJson(doc.data()))
          .toList();

      emit(state.copyWith(currentSessions: AsyncValue.data(sessions)));
    } catch (e, st) {
      logger.e('Error fetching current sessions $e', stackTrace: st);
      emit(state.copyWith(currentSessions: AsyncValue.error(e.toString())));
    }
  }
}
