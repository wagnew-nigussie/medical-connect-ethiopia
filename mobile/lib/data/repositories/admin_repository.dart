import 'package:dio/dio.dart';

import '../../core/network/dio_client.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';

class AdminRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<Map<String, dynamic>>> getOverview() async {
    try {
      final response = await _dioClient.dio.get(
        '${Endpoints.baseUrl}${AppConstants.adminEndpoint}/overview',
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Map<String, dynamic>.from(data as Map),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Map<String, dynamic>>>> listFacilities({
    String? status,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.adminFacilities,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Map<String, dynamic>.from(item as Map),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Map<String, dynamic>>>> listDoctors({
    String? status,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.adminDoctors,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Map<String, dynamic>.from(item as Map),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Map<String, dynamic>>>> listUsers({
    String? role,
    String? status,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.adminUsers,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (role != null) 'role': role,
          if (status != null) 'status': status,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Map<String, dynamic>.from(item as Map),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> verifyFacility(
    String id, {
    required String status,
    String? note,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        '${Endpoints.adminFacilities}/$id/verify',
        data: {
          'status': status,
          if (note != null) 'note': note,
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

  Future<ApiResponse<Map<String, dynamic>>> verifyDoctor(
    String id, {
    required String status,
    String? note,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        '${Endpoints.adminDoctors}/$id/verify',
        data: {
          'status': status,
          if (note != null) 'note': note,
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

  Future<ApiResponse<Map<String, dynamic>>> updateUserStatus(
    String id, {
    required String status,
    String? reason,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        '${Endpoints.adminUsers}/$id/status',
        data: {
          'status': status,
          if (reason != null) 'reason': reason,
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

  Future<ApiResponse<PaginatedResponse<Map<String, dynamic>>>> listComplaints({
    String? status,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.complaints,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Map<String, dynamic>.from(item as Map),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> updateComplaintStatus(
    String id, {
    required String status,
    String? resolutionNote,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        '${Endpoints.complaints}/$id/status',
        data: {
          'status': status,
          if (resolutionNote != null) 'resolutionNote': resolutionNote,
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

  Future<ApiResponse<PaginatedResponse<Map<String, dynamic>>>> listAuditLogs({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.adminAuditLogs,
        queryParameters: {'page': page, 'limit': limit},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Map<String, dynamic>.from(item as Map),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> createReference({
    required String type,
    required String name,
    String? regionId,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.adminReference,
        data: {
          'type': type,
          'name': name,
          if (regionId != null) 'regionId': regionId,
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
