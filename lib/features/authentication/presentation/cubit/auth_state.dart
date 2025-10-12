part of 'auth_cubit.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required AsyncValue<bool> loginStatus,
    required AsyncValue<bool> registerStatus,
    required AsyncValue<bool> logoutStatus,
    required AsyncValue<bool> forgotPasswordStatus,
    required AsyncValue<bool> verifyEmailStatus,
    required AsyncValue<bool> settingSaveStatus,
    required AsyncValue<UserModel> user,
  }) = _AuthState;
}
