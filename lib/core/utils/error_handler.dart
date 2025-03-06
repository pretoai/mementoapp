import 'package:firebase_auth/firebase_auth.dart';

class AppError {
  final String message;
  final String? code;
  final dynamic originalError;

  AppError(this.message, {this.code, this.originalError});

  @override
  String toString() => message;
}

class ErrorHandler {
  static AppError handleError(dynamic error) {
    if (error is FirebaseAuthException) {
      return _handleAuthError(error);
    } else if (error is FirebaseException) {
      return _handleFirebaseError(error);
    } else if (error is FirebaseException && error.plugin == 'firebase_storage') {
      return _handleStorageError(error);
    } else {
      return AppError(
        'An unexpected error occurred. Please try again.',
        originalError: error,
      );
    }
  }

  static AppError _handleAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'user-not-found':
        return AppError(
          'No user found with this email address.',
          code: error.code,
          originalError: error,
        );
      case 'wrong-password':
        return AppError(
          'Incorrect password. Please try again.',
          code: error.code,
          originalError: error,
        );
      case 'email-already-in-use':
        return AppError(
          'An account already exists with this email.',
          code: error.code,
          originalError: error,
        );
      case 'weak-password':
        return AppError(
          'Please choose a stronger password.',
          code: error.code,
          originalError: error,
        );
      case 'invalid-email':
        return AppError(
          'Please enter a valid email address.',
          code: error.code,
          originalError: error,
        );
      case 'operation-not-allowed':
        return AppError(
          'This operation is not allowed. Please contact support.',
          code: error.code,
          originalError: error,
        );
      case 'user-disabled':
        return AppError(
          'This account has been disabled. Please contact support.',
          code: error.code,
          originalError: error,
        );
      case 'too-many-requests':
        return AppError(
          'Too many attempts. Please try again later.',
          code: error.code,
          originalError: error,
        );
      default:
        return AppError(
          'Authentication error: ${error.message}',
          code: error.code,
          originalError: error,
        );
    }
  }

  static AppError _handleFirebaseError(FirebaseException error) {
    switch (error.code) {
      case 'permission-denied':
        return AppError(
          'You do not have permission to perform this action.',
          code: error.code,
          originalError: error,
        );
      case 'not-found':
        return AppError(
          'The requested resource was not found.',
          code: error.code,
          originalError: error,
        );
      case 'already-exists':
        return AppError(
          'This resource already exists.',
          code: error.code,
          originalError: error,
        );
      case 'failed-precondition':
        return AppError(
          'Operation failed due to the current state of the system.',
          code: error.code,
          originalError: error,
        );
      case 'aborted':
        return AppError(
          'The operation was aborted. Please try again.',
          code: error.code,
          originalError: error,
        );
      case 'out-of-range':
        return AppError(
          'Operation was attempted past the valid range.',
          code: error.code,
          originalError: error,
        );
      case 'unimplemented':
        return AppError(
          'This feature is not implemented yet.',
          code: error.code,
          originalError: error,
        );
      case 'internal':
        return AppError(
          'An internal error occurred. Please try again later.',
          code: error.code,
          originalError: error,
        );
      case 'unavailable':
        return AppError(
          'The service is currently unavailable. Please try again later.',
          code: error.code,
          originalError: error,
        );
      case 'data-loss':
        return AppError(
          'Unrecoverable data loss or corruption.',
          code: error.code,
          originalError: error,
        );
      case 'unauthenticated':
        return AppError(
          'You need to be authenticated to perform this action.',
          code: error.code,
          originalError: error,
        );
      default:
        return AppError(
          'Database error: ${error.message}',
          code: error.code,
          originalError: error,
        );
    }
  }

  static AppError _handleStorageError(FirebaseException error) {
    switch (error.code) {
      case 'object-not-found':
        return AppError(
          'The requested file was not found.',
          code: error.code,
          originalError: error,
        );
      case 'unauthorized':
        return AppError(
          'You do not have permission to access this file.',
          code: error.code,
          originalError: error,
        );
      case 'canceled':
        return AppError(
          'The operation was canceled.',
          code: error.code,
          originalError: error,
        );
      case 'quota-exceeded':
        return AppError(
          'Storage quota exceeded. Please contact support.',
          code: error.code,
          originalError: error,
        );
      default:
        return AppError(
          'Storage error: ${error.message}',
          code: error.code,
          originalError: error,
        );
    }
  }
} 