import 'package:flutter_bloc/flutter_bloc.dart';

// Enum untuk tipe pengguna
enum UserType { free, pro }

// State untuk status pengguna
class UserStatusState {
  final UserType userType;
  final bool isLoading;

  UserStatusState({
    this.userType = UserType.free,
    this.isLoading = false,
  });

  UserStatusState copyWith({
    UserType? userType,
    bool? isLoading,
  }) {
    return UserStatusState(
      userType: userType ?? this.userType,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// Cubit untuk mengelola status pengguna
class UserStatusCubit extends Cubit<UserStatusState> {
  UserStatusCubit() : super(UserStatusState());

  // Fungsi untuk upgrade ke PRO (simulasi)
  void upgradeToPro() async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(seconds: 2)); // Simulasi network call
    emit(state.copyWith(userType: UserType.pro, isLoading: false));
  }

  // Fungsi untuk downgrade ke Free
  void downgradeToFree() {
    emit(state.copyWith(userType: UserType.free));
  }

  // Cek apakah pengguna PRO
  bool get isPro => state.userType == UserType.pro;
}