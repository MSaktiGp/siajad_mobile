import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/error/exceptions.dart';
import 'package:siajad_mobile/features/authentication/data/user/user_model.dart';
import 'package:siajad_mobile/features/focus/data/focus_model.dart';
import 'package:siajad_mobile/util/error_util.dart';
import 'package:siajad_mobile/util/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state.dart';

part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit()
    : super(
        const AuthState(
          loginStatus: AsyncValue.initial(),
          registerStatus: AsyncValue.initial(),
          logoutStatus: AsyncValue.initial(),
          forgotPasswordStatus: AsyncValue.initial(),
          user: AsyncValue.initial(),
          verifyEmailStatus: AsyncValue.initial(),
          settingSaveStatus: AsyncValue.initial(),
        ),
      );

  final FirebaseFirestore db = DbHelper.db;
  final FirebaseAuth auth = DbHelper.auth;

  Future<void> forgotPassword(String email) async {
    try {
      emit(
        state.copyWith(
          forgotPasswordStatus: const AsyncValue.loading(),
        ),
      );
      await auth.sendPasswordResetEmail(email: email);
      emit(
        state.copyWith(
          forgotPasswordStatus: const AsyncValue.data(true),
        ),
      );
    } catch (e) {
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          forgotPasswordStatus: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<void> resendEmailVerification() async {
    try {
      emit(
        state.copyWith(
          verifyEmailStatus: const AsyncValue.loading(),
        ),
      );
      final user = auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        emit(
          state.copyWith(
            verifyEmailStatus: const AsyncValue.data(true),
          ),
        );
      } else {
        throw Failure('User not found or already verified');
      }
    } catch (e) {
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          verifyEmailStatus: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<void> checkSession() async {
    try {
      emit(
        state.copyWith(
          user: const AsyncValue.loading(),
        ),
      );
      final session = auth.currentUser;
      logger.i('Session: ${session?.uid} ${session?.email}');
      var hasSession = false;

      if (session != null) {
        await session.reload();
        logger.d('Email verified: ${session.emailVerified}');
        final user = await _getUserById(session.uid);
        if (user != null) {
          final data = UserModel.fromJson(user.toJson());
          hasSession = true;
          emit(
            state.copyWith(
              user: AsyncValue.data(
                data.copyWith(
                  isEmailVerified: session.emailVerified,
                  detail: user.detail,
                ),
              ),
            ),
          );
        }
      }
      if (!hasSession) {
        logger.i('No session found');
        emit(state.copyWith(user: const AsyncValue.initial()));
      }
    } catch (e) {
      emit(
        state.copyWith(
          user: AsyncValue.error(e.toString()),
        ),
      );
    }
  }

  Future<void> logout() async {
    try {
      emit(
        state.copyWith(
          logoutStatus: const AsyncValue.loading(),
          user: const AsyncValue.loading(),
        ),
      );
      await auth.signOut();
      emit(
        state.copyWith(
          logoutStatus: const AsyncValue.data(true),
          user: const AsyncValue.initial(),
        ),
      );
    } catch (e) {
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          logoutStatus: AsyncValue.error(message),
          user: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<void> register(String username, String email, String password) async {
    try {
      emit(
        state.copyWith(
          registerStatus: const AsyncValue.loading(),
          user: const AsyncValue.loading(),
        ),
      );
      // Check username availability
      final existingUser = await _getUserByUsername(username);
      if (existingUser != null) {
        throw Failure('Username already taken');
      }
      final res = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await res.user?.sendEmailVerification();
      if (res.user != null) {
        final user = UserModel(
          id: res.user!.uid,
          username: username,
          email: email,
        );
        await db
            .collection(DbHelper.users)
            .doc(res.user!.uid)
            .set(user.toJson());
        emit(
          state.copyWith(
            registerStatus: const AsyncValue.data(true),
            user: AsyncValue.data(user),
          ),
        );
      } else {
        throw Failure('User not found');
      }
    } catch (e, s) {
      logger.e('Register error $e', stackTrace: s);
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          registerStatus: AsyncValue.error(message),
          user: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<void> login(String email, String password) async {
    try {
      emit(
        state.copyWith(
          loginStatus: const AsyncValue.loading(),
          user: const AsyncValue.loading(),
        ),
      );
      final res = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (res.user != null) {
        final user = await _getUserById(res.user!.uid);
        if (user != null) {
          emit(
            state.copyWith(
              loginStatus: const AsyncValue.data(true),
              user: AsyncValue.data(
                user.copyWith(
                  isEmailVerified: res.user!.emailVerified,
                ),
              ),
            ),
          );
        } else {
          throw Failure('User not found');
        }
      } else {
        throw Failure('User not found');
      }
    } catch (e) {
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          loginStatus: AsyncValue.error(message),
          user: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<UserModel?> _getUserByUsername(String username) async {
    final query = await db
        .collection(DbHelper.users)
        .where('username', isEqualTo: username)
        .limit(1)
        .get();
    if (query.docs.isNotEmpty) {
      var user = UserModel.fromJson(query.docs.first.data());
      // Get user's detail
      final detailData = await db
          .collection(DbHelper.users)
          .doc(user.id)
          .collection(DbHelper.info)
          .doc(DbHelper.detail)
          .get();
      if (detailData.exists) {
        user = user.copyWith(detail: DetailModel.fromJson(detailData.data()!));
      }

      // Get user's focus
      final focusData = await db
          .collection(DbHelper.users)
          .doc(user.id)
          .collection(DbHelper.info)
          .doc(DbHelper.focus)
          .get();
      if (focusData.exists) {
        user = user.copyWith(focus: FocusModel.fromJson(focusData.data()!));
      }
      return user;
    }
    return null;
  }

  Future<UserModel?> _getUserById(String id) async {
    final data = await db.collection(DbHelper.users).doc(id).get();
    if (data.exists) {
      var user = UserModel.fromJson(data.data()!);
      // Get user's detail
      final detailData = await db
          .collection(DbHelper.users)
          .doc(id)
          .collection(DbHelper.info)
          .doc(DbHelper.detail)
          .get();
      if (detailData.exists) {
        user = user.copyWith(detail: DetailModel.fromJson(detailData.data()!));
      }

      // Get user's focus
      final focusData = await db
          .collection(DbHelper.users)
          .doc(id)
          .collection(DbHelper.info)
          .doc(DbHelper.focus)
          .get();
      if (focusData.exists) {
        user = user.copyWith(focus: FocusModel.fromJson(focusData.data()!));
      }
      return user;
    }
    return null;
  }

  Future<void> updateUserDetail(DetailModel detail) async {
    try {
      emit(
        state.copyWith(
          user: const AsyncValue.loading(),
        ),
      );
      final currentUser = auth.currentUser;
      if (currentUser != null) {
        await db
            .collection(DbHelper.users)
            .doc(currentUser.uid)
            .collection(DbHelper.info)
            .doc(DbHelper.detail)
            .set(detail.toJson());
        final user = await _getUserById(currentUser.uid);
        if (user != null) {
          emit(
            state.copyWith(
              user: AsyncValue.data(
                user.copyWith(
                  isEmailVerified: currentUser.emailVerified,
                ),
              ),
            ),
          );
        } else {
          throw Failure('User not found');
        }
      } else {
        throw Failure('No authenticated user');
      }
    } catch (e) {
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          user: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<void> updateProfileImage(XFile file) async {
    try {
      emit(
        state.copyWith(
          user: const AsyncValue.loading(),
        ),
      );
      final currentUser = auth.currentUser;
      if (currentUser != null) {
        // Upload to Supabase Storage
        final fileName = '${currentUser.uid}.png';
        final response = await DbHelper.supabaseDb.storage
            .from(DbHelper.profileBucket)
            .upload(
              fileName,
              File(file.path),
              fileOptions: const FileOptions(upsert: true),
            );
        logger.d('Upload response: $response');
        final imageUrl =
            '${DbHelper.baseUrl}/${DbHelper.profileBucket}/$fileName';
        // Update user document
        await db.collection(DbHelper.users).doc(currentUser.uid).update({
          'imageUrl': imageUrl,
        });
        final user = await _getUserById(currentUser.uid);
        if (user != null) {
          emit(
            state.copyWith(
              user: AsyncValue.data(
                user.copyWith(
                  isEmailVerified: currentUser.emailVerified,
                ),
              ),
            ),
          );
        } else {
          throw Failure('User not found');
        }
      } else {
        throw Failure('No authenticated user');
      }
    } catch (e, s) {
      logger.e('Update profile image error: $e', stackTrace: s);
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          user: AsyncValue.error(message),
        ),
      );
    }
  }

  Future<void> updateUserFocus(FocusModel focus) async {
    final user = state.user;
    try {
      emit(
        state.copyWith(
          user: const AsyncValue.loading(),
          settingSaveStatus: const AsyncValue.loading(),
        ),
      );
      final currentUser = auth.currentUser;
      if (currentUser != null) {
        await db
            .collection(DbHelper.users)
            .doc(currentUser.uid)
            .collection(DbHelper.info)
            .doc(DbHelper.focus)
            .set(focus.toJson());
        final user = await _getUserById(currentUser.uid);
        if (user != null) {
          emit(
            state.copyWith(
              user: AsyncValue.data(
                user.copyWith(
                  isEmailVerified: currentUser.emailVerified,
                ),
              ),
              settingSaveStatus: const AsyncValue.data(true),
            ),
          );
        } else {
          throw Failure('User not found');
        }
      }
    } catch (e, s) {
      logger.e('Update focus error: $e', stackTrace: s);
      final message = ErrorUtils.getErrorMessage(e);
      emit(
        state.copyWith(
          settingSaveStatus: AsyncValue.error(message)
        ),
      );
    }
  }
}
