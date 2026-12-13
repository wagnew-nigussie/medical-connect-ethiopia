import 'package:dio/dio.dart';

import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';

class FacilityAdminRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<Map<String, dynamic>>> getOverview() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityAdminOverview);
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> getFacility() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityAdminProfile);
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> listDepartments() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityAdminDepartments);
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> listDoctors() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityAdminDoctors);
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> updateFacility(
    Map<String, dynamic> payload,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        Endpoints.facilityAdminProfile,
        data: payload,
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> createDepartment({
    required String name,
    String? description,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.facilityAdminDepartments,
        data: {
          'name': name,
          if (description != null && description.isNotEmpty) 'description': description,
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

  Future<ApiResponse<Map<String, dynamic>>> updateDepartment(
    String id, {
    String? name,
    String? description,
    bool? isActive,
  }) async {
    try {
      final response = await _dioClient.dio.put(
        '${Endpoints.facilityAdminDepartments}/$id',
        data: {
          if (name != null) 'name': name,
          if (description != null) 'description': description,
          if (isActive != null) 'isActive': isActive,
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

  Future<ApiResponse<void>> deactivateDepartment(String id) async {
    try {
      await _dioClient.dio.delete('${Endpoints.facilityAdminDepartments}/$id');
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> addDoctor({
    required String firstName,
    required String lastName,
    String? phone,
    String? email,
    String? password,
    String? specialtyId,
    String? licenseNo,
    String? bio,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.facilityAdminDoctors,
        data: {
          'firstName': firstName,
          'lastName': lastName,
          if (phone != null && phone.isNotEmpty) 'phone': phone,
          if (email != null && email.isNotEmpty) 'email': email,
          if (password != null && password.isNotEmpty) 'password': password,
          if (specialtyId != null) 'specialtyId': specialtyId,
          if (licenseNo != null && licenseNo.isNotEmpty) 'licenseNo': licenseNo,
          if (bio != null && bio.isNotEmpty) 'bio': bio,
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

  Future<ApiResponse<List<Map<String, dynamic>>>> listHours() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityAdminHours);
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> setHours(
    List<Map<String, dynamic>> hours,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        Endpoints.facilityAdminHours,
        data: {'hours': hours},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> listClosures() async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityAdminClosures);
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> addClosure({
    required DateTime startAt,
    required DateTime endAt,
    String? reason,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.facilityAdminClosures,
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

  Future<ApiResponse<void>> removeClosure(String id) async {
    try {
      await _dioClient.dio.delete('${Endpoints.facilityAdminClosures}/$id');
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
