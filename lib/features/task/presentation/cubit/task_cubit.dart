import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/util/logger.dart';
import 'package:supabase/src/supabase_client.dart';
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
          calendarType: AsyncValue.data(CalendarType.week),
        ),
      );

  final FirebaseFirestore db = DbHelper.db;
  final SupabaseClient supabaseDb = DbHelper.supabaseDb;

  Future<void> saveTask(TaskModel task, {XFile? file}) async {
    emit(state.copyWith(saveTaskStatus: const AsyncValue.loading()));
    try {
      logger.d('Task File $file');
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
    } catch (e) {
      emit(state.copyWith(saveTaskStatus: AsyncValue.error(e.toString())));
    }
  }
}
