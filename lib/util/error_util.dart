import 'package:firebase_auth/firebase_auth.dart';
import 'package:siajad_mobile/error/exceptions.dart';

class ErrorUtils {
  static String getErrorMessage(dynamic e) {
    if (e is Failure) {
      return e.message;
    } else if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'user-not-found':
          return 'User not found';
        case 'wrong-password':
          return 'Wrong password';
        case 'email-already-in-use':
          return 'Email already in use';
        case 'invalid-email':
          return 'Invalid email';
        case 'operation-not-allowed':
          return 'Operation not allowed';
        default:
          return e.message ?? 'An unknown error occurred';
      }
    } else {
      return e.toString();
    }
  }
}