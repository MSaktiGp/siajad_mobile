import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/features/focus/presentation/cubit/focus_cubit.dart';
import 'package:siajad_mobile/features/reminder/presentation/cubit/reminder_cubit.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/injector/injector.dart';

class BlocModule {
  BlocModule._();

  static void init() {
    Injector.instance
      ..registerLazySingleton<AuthCubit>(
        AuthCubit.new,
      )
      ..registerLazySingleton<TaskCubit>(
        TaskCubit.new,
      )
      ..registerLazySingleton<ReminderCubit>(
        ReminderCubit.new,
      )
      ..registerLazySingleton<FocusCubit>(
        FocusCubit.new,
      );
  }
}
