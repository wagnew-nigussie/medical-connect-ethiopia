import 'package:dio/dio.dart';

import 'app_exception.dart';

/// Maps Dio/network errors to a user-facing [AppException].
class ErrorMapper {
  ErrorMapper._();

  static AppException from(Object error) {
    if (error is AppException) return error;

    if (error is DioException) {
      final response = error.response;
      final data = response?.data;

      // Backend shape: { success: false, error: { code, message } }
      if (data is Map) {
        final err = data['error'];
        if (err is Map) {
          final message = err['message']?.toString();
          final code = err['code']?.toString();
          if (message != null && message.isNotEmpty) {
            return AppException(
              message,
              code: code,
              statusCode: response?.statusCode,
              cause: error,
            );
          }
        }
        final msg = data['message']?.toString();
        if (msg != null && msg.isNotEmpty) {
          return AppException(msg, statusCode: response?.statusCode, cause: error);
        }
      }

      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return AppException(
            'The request took too long. Please check your connection and try again.',
            code: 'TIMEOUT',
            statusCode: response?.statusCode,
            cause: error,
          );
        case DioExceptionType.connectionError:
          return AppException(
            'Unable to reach the server. Please check your connection.',
            code: 'NETWORK_ERROR',
            cause: error,
          );
        case DioExceptionType.badResponse:
          return AppException(
            _messageForStatus(response?.statusCode),
            statusCode: response?.statusCode,
            cause: error,
          );
        case DioExceptionType.cancel:
          return const AppException('The request was cancelled.', code: 'CANCELLED');
        case DioExceptionType.badCertificate:
          return const AppException(
            'A secure connection could not be established.',
            code: 'BAD_CERTIFICATE',
          );
        case DioExceptionType.unknown:
        default:
          return const AppException(
            'Something went wrong. Please try again.',
            code: 'UNKNOWN',
          );
      }
    }

    return AppException('Something went wrong. Please try again.', cause: error);
  }

  static String _messageForStatus(int? status) {
    switch (status) {
      case 400:
        return 'The request was not valid. Please check your input.';
      case 401:
        return 'Your session has expired. Please sign in again.';
      case 403:
        return 'You do not have permission to do this.';
      case 404:
        return 'The requested item was not found.';
      case 409:
        return 'This action conflicts with the current state. Please refresh and try again.';
      case 423:
        return 'Your account is temporarily locked. Please try again later.';
      case 429:
        return 'Too many requests. Please wait a moment and try again.';
      default:
        if (status != null && status >= 500) {
          return 'The server is having trouble right now. Please try again shortly.';
        }
        return 'Something went wrong. Please try again.';
    }
  }
}
