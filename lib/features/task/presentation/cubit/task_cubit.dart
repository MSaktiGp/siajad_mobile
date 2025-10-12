import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/util/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'task_state.dart';

part 'task_cubit.freezed.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit()
    : super(
        const TaskState(
          saveTaskStatus: AsyncValue.initial(),
          upcomingTomorrowTasks: AsyncValue.initial(),
          upcomingTasks: AsyncValue.initial(),
          priorityTasks: AsyncValue.initial(),
          pendingTasks: AsyncValue.initial(),
          overdueTasks: AsyncValue.initial(),
          currentTasks: AsyncValue.initial(),
          calendarType: AsyncValue.data(CalendarType.week),
        ),
      );

  final FirebaseFirestore db = DbHelper.db;
  final SupabaseClient supabaseDb = DbHelper.supabaseDb;
  DateTime selectedDate = DateTime.now();

  void changeCalendarType(CalendarType type) {
    emit(state.copyWith(calendarType: AsyncValue.data(type)));

    // Calendar type = day => Fetch tasks for today
    // Calendar type = week => Fetch tasks for this week
    // Calendar type = month => Fetch tasks for this month
    getMyCurrentTasks(calendarType: type);
  }

  void getAllData() {
    logger.d('Getting all task data');
    getMyUpcomingTomorrowTasks();
    getMyUpcomingTasks();
    getMyPriorityTasks();
    getMyPendingTasks();
    getMyOverdueTasks();
    getMyCurrentTasks();
  }

  /// ===============================
  /// ✅ Save Task + Upload file
  /// ===============================
  Future<void> saveTask(TaskModel task, {XFile? file}) async {
    emit(state.copyWith(saveTaskStatus: const AsyncValue.loading()));
    try {
      logger.d('Task File $file, Task Url ${task.taskUrl}');
      final id = task.id;
      final docRef = id == null
          ? db.collection(DbHelper.tasks).doc()
          : db.collection(DbHelper.tasks).doc(id);

      // Upload file if exists to Supabase Storage
      String? fileUrl;
      if (file != null) {
        // delete old file if exists
        if (task.taskUrl != null) {
          final oldFileName = task.taskUrl!
              .split('${DbHelper.scheduleBucket}/')
              .last;
          await supabaseDb.storage.from(DbHelper.scheduleBucket).remove([
            oldFileName,
          ]);
        }
        final fileName =
            '${DateTime.now().millisecondsSinceEpoch}_${file.name}';
        logger.d('Uploading file: $fileName');
        await supabaseDb.storage
            .from(DbHelper.scheduleBucket)
            .upload(
              fileName,
              File(file.path),
              fileOptions: const FileOptions(upsert: true),
            );
        fileUrl = '${DbHelper.baseUrl}/${DbHelper.scheduleBucket}/$fileName';
        logger.d('File uploaded: $fileUrl');
      }

      final newTask = task.copyWith(
        id: docRef.id,
        taskUrl: fileUrl ?? task.taskUrl,
      );

      await docRef.set(newTask.toJson());

      emit(state.copyWith(saveTaskStatus: const AsyncValue.data(true)));
      getAllData();
    } catch (e) {
      emit(state.copyWith(saveTaskStatus: AsyncValue.error(e.toString())));
    }
  }

  /// ===============================
  /// 📅 Upcoming Tomorrow Tasks
  /// ===============================
  Future<void> getMyUpcomingTomorrowTasks() async {
    emit(state.copyWith(upcomingTomorrowTasks: const AsyncValue.loading()));
    try {
      final now = DateTime.now();
      final tomorrow = DateTime(now.year, now.month, now.day + 1);

      final startOfTomorrow = Timestamp.fromDate(
        DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 0, 0, 0),
      );
      final endOfTomorrow = Timestamp.fromDate(
        DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 23, 59, 59),
      );

      final querySnapshot = await db
          .collection(DbHelper.tasks)
          .where('dueDate', isGreaterThanOrEqualTo: startOfTomorrow)
          .where('dueDate', isLessThanOrEqualTo: endOfTomorrow)
          .where('progress', isNotEqualTo: 100)
          .get();

      final tasks = querySnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();

      emit(state.copyWith(upcomingTomorrowTasks: AsyncValue.data(tasks)));
    } catch (e) {
      emit(
        state.copyWith(upcomingTomorrowTasks: AsyncValue.error(e.toString())),
      );
    }
  }

  /// ===============================
  /// 📅 Upcoming Tasks (dueDate > now, progress < 100)
  /// ===============================
  Future<void> getMyUpcomingTasks() async {
    emit(state.copyWith(upcomingTasks: const AsyncValue.loading()));
    try {
      final now = Timestamp.fromDate(DateTime.now());
      final querySnapshot = await db
          .collection(DbHelper.tasks)
          .where('dueDate', isGreaterThan: now)
          .where('progress', isLessThan: 100)
          .get();
      logger.d('Upcoming Tasks Snapshot: ${querySnapshot.docs.length}');

      final tasks = querySnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();

      emit(state.copyWith(upcomingTasks: AsyncValue.data(tasks)));
    } catch (e) {
      emit(state.copyWith(upcomingTasks: AsyncValue.error(e.toString())));
    }
  }

  /// ===============================
  /// 🚨 Priority Tasks (priority == Urgent OR High)
  /// ===============================
  Future<void> getMyPriorityTasks() async {
    emit(state.copyWith(priorityTasks: const AsyncValue.loading()));
    try {
      final urgentSnapshot = await db
          .collection(DbHelper.tasks)
          .where('priority', isEqualTo: 'Urgent')
          .get();
      final highSnapshot = await db
          .collection(DbHelper.tasks)
          .where('priority', isEqualTo: 'High')
          .get();

      final urgentTasks = urgentSnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();
      final highTasks = highSnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();

      final tasks = [...urgentTasks, ...highTasks];

      emit(state.copyWith(priorityTasks: AsyncValue.data(tasks)));
    } catch (e) {
      emit(state.copyWith(priorityTasks: AsyncValue.error(e.toString())));
    }
  }

  /// ===============================
  /// ⏰ Overdue Tasks (dueDate < now, progress < 100)
  /// ===============================
  Future<void> getMyOverdueTasks() async {
    emit(state.copyWith(overdueTasks: const AsyncValue.loading()));
    try {
      final now = Timestamp.fromDate(DateTime.now());
      final querySnapshot = await db
          .collection(DbHelper.tasks)
          .where('dueDate', isLessThan: now)
          .where('progress', isLessThan: 100)
          .get();

      final tasks = querySnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();

      emit(state.copyWith(overdueTasks: AsyncValue.data(tasks)));
    } catch (e) {
      emit(state.copyWith(overdueTasks: AsyncValue.error(e.toString())));
    }
  }

  /// ===============================
  /// 📝 Pending Tasks (progress < 100)
  /// ===============================
  Future<void> getMyPendingTasks() async {
    emit(state.copyWith(pendingTasks: const AsyncValue.loading()));
    try {
      final querySnapshot = await db
          .collection(DbHelper.tasks)
          .where('progress', isLessThan: 100)
          .get();

      final tasks = querySnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();

      emit(state.copyWith(pendingTasks: AsyncValue.data(tasks)));
    } catch (e) {
      emit(state.copyWith(pendingTasks: AsyncValue.error(e.toString())));
    }
  }

  /// ===============================
  /// 📆 Current Tasks (filtered by selectedDate & calendarType)
  /// ===============================
  Future<void> getMyCurrentTasks({CalendarType? calendarType}) async {
    emit(state.copyWith(currentTasks: const AsyncValue.loading()));

    try {
      final type = calendarType ??
          state.calendarType.maybeMap(
            orElse: () => CalendarType.day,
            data: (s) => s.data,
          );

      DateTime startDate;
      DateTime endDate;

      if (type == CalendarType.day) {
        // 🔸 Selected date only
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
        // 🔸 Week range (start from Sunday)
        startDate = selectedDate.subtract(
          Duration(days: selectedDate.weekday % 7),
        );
        endDate = startDate.add(const Duration(days: 7));
      } else if (type == CalendarType.month) {
        // 🔸 Whole month
        startDate = DateTime(selectedDate.year, selectedDate.month, 1);
        endDate = DateTime(selectedDate.year, selectedDate.month + 1, 1);
      } else {
        // fallback (day)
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

      logger.d('Fetching tasks from $startDate to $endDate (type: $type)');

      final querySnapshot = await db
          .collection(DbHelper.tasks)
          .where('dueDate', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('dueDate', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .orderBy('dueDate')
          .get();

      final tasks = querySnapshot.docs
          .map((doc) => TaskModel.fromJson(doc.data()))
          .toList();

      logger.d(
        'Fetched ${tasks.length} tasks from $startDate to $endDate (type: $type)',
      );

      emit(state.copyWith(currentTasks: AsyncValue.data(tasks)));
    } catch (e, st) {
      logger.e('Error fetching current tasks $e', stackTrace: st);
      emit(state.copyWith(currentTasks: AsyncValue.error(e.toString())));
    }
  }
}
