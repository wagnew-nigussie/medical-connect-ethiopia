import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';
import '../models/user.dart';
import '../models/facility.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';
import '../models/slot.dart';
import '../models/review.dart';
import '../models/notification.dart';

class AuthRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<AuthResponse>> register({
    required String phone,
    required String password,
    required String firstName,
    required String lastName,
    String? email,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.register,
        data: {
          'phone': phone,
          'password': password,
          'firstName': firstName,
          'lastName': lastName,
          if (email != null) 'email': email,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => AuthResponse.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<AuthResponse>> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.login,
        data: {
          'identifier': identifier,
          'password': password,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => AuthResponse.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> logout(String refreshToken) async {
    try {
      await _dioClient.dio.post(
        Endpoints.logout,
        data: {'refreshToken': refreshToken},
      );
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<AuthResponse>> refreshToken(String refreshToken) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.refresh,
        data: {'refreshToken': refreshToken},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => AuthResponse.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<User>> getProfile() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.me);
      return ApiResponse.fromJson(
        response.data,
        (data) => User.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<User>> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? dateOfBirth,
    String? gender,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        Endpoints.profile,
        data: {
          if (firstName != null) 'firstName': firstName,
          if (lastName != null) 'lastName': lastName,
          if (email != null) 'email': email,
          if (dateOfBirth != null) 'dateOfBirth': dateOfBirth,
          if (gender != null) 'gender': gender,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => User.fromJson(data is Map && data['user'] is Map
            ? Map<String, dynamic>.from(data['user'] as Map)
            : data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await _dioClient.dio.post(
        Endpoints.changePassword,
        data: {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
        },
      );
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> forgotPassword(String identifier) async {
    try {
      await _dioClient.dio.post(
        Endpoints.forgotPassword,
        data: {'identifier': identifier},
      );
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {
    try {
      await _dioClient.dio.post(
        Endpoints.resetPassword,
        data: {
          'identifier': identifier,
          'code': code,
          'newPassword': newPassword,
        },
      );
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  ApiResponse<T> _handleError<T>(DioException e) {
    String message = e.error?.toString() ?? 'An error occurred';
    if (e.response?.data != null && e.response!.data is Map) {
      message = e.response!.data['message'] ?? message;
    }
    return ApiResponse<T>(
      success: false,
      message: message,
      errors: e.response?.data['errors'] != null
          ? (e.response!.data['errors'] as List)
              .map((e) => ApiError.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
    );
  }
}

class AuthResponse {
  final User user;
  final String accessToken;
  final String refreshToken;

  AuthResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }
}