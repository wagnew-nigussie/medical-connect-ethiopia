import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';
import '../models/user.dart';

class ProfileRepository {
  final DioClient _dioClient = DioClient();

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
        Endpoints.me,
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
        (data) => User.fromJson(data as Map<String, dynamic>),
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

  Future<ApiResponse<void>> uploadAvatar(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'avatar': await MultipartFile.fromFile(filePath),
      });
      await _dioClient.dio.post(
        '${Endpoints.baseUrl}/users/avatar',
        data: formData,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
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