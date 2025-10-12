import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/injector/injector.dart';

class BlocModule {
  BlocModule._();

  static void init() {
    Injector.instance
      ..registerLazySingleton<AuthCubit>(
        AuthCubit.new,
      );
  }
}
