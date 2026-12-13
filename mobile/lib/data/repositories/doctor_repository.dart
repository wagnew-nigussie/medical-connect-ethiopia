import 'package:dio/dio.dart';

import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';

class DoctorRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<Map<String, dynamic>>> getOverview() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.doctorOverview);
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> getProfile() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.doctorProfile);
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> listAvailability() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.doctorAvailabilityMgmt);
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> listTimeOff() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.doctorTimeOffMgmt);
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> updateProfile({
    String? firstName,
    String? lastName,
    String? specialtyId,
    String? licenseNo,
    String? bio,
    String? email,
    String? phone,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        Endpoints.doctorProfile,
        data: {
          if (firstName != null) 'firstName': firstName,
          if (lastName != null) 'lastName': lastName,
          if (specialtyId != null) 'specialtyId': specialtyId,
          if (licenseNo != null) 'licenseNo': licenseNo,
          if (bio != null) 'bio': bio,
          if (email != null) 'email': email,
          if (phone != null) 'phone': phone,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> addAvailability({
    required String facilityId,
    required int weekday,
    required String startTime,
    required String endTime,
    int? slotMinutes,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.doctorAvailabilityMgmt,
        data: {
          'facilityId': facilityId,
          'weekday': weekday,
          'startTime': startTime,
          'endTime': endTime,
          if (slotMinutes != null) 'slotMinutes': slotMinutes,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> deleteAvailability(String id) async {
    try {
      await _dioClient.dio.delete('${Endpoints.doctorAvailabilityMgmt}/$id');
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> addTimeOff({
    required DateTime startAt,
    required DateTime endAt,
    String? reason,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.doctorTimeOffMgmt,
        data: {
          'startAt': startAt.toUtc().toIso8601String(),
          'endAt': endAt.toUtc().toIso8601String(),
          if (reason != null && reason.isNotEmpty) 'reason': reason,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> deleteTimeOff(String id) async {
    try {
      await _dioClient.dio.delete('${Endpoints.doctorTimeOffMgmt}/$id');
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
