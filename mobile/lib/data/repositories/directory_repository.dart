import 'package:dio/dio.dart';

import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';
import '../models/facility.dart';
import '../models/doctor.dart';
import '../models/slot.dart';

class DirectoryRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<PaginatedResponse<Facility>>> searchFacilities({
    String? query,
    String? cityId,
    String? regionId,
    String? type,
    String? specialtyId,
    double? lat,
    double? lng,
    double? radiusKm,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{'page': page, 'limit': limit};
      if (query != null && query.isNotEmpty) queryParams['search'] = query;
      if (cityId != null) queryParams['cityId'] = cityId;
      if (regionId != null) queryParams['region_id'] = regionId;
      if (type != null) queryParams['type'] = type;
      if (specialtyId != null) queryParams['specialty_id'] = specialtyId;
      if (lat != null) queryParams['lat'] = lat;
      if (lng != null) queryParams['lng'] = lng;
      if (radiusKm != null) queryParams['radius_km'] = radiusKm;

      final response = await _dioClient.dio.get(
        Endpoints.facilities,
        queryParameters: queryParams,
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Facility.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Facility>> getFacility(String id) async {
    try {
      final response = await _dioClient.dio.get(Endpoints.facilityDetail(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Facility.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Doctor>>> getFacilityDoctors({
    required String facilityId,
    String? specialtyId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.facilityDoctors(facilityId),
        queryParameters: {
          'page': page,
          'limit': limit,
          if (specialtyId != null) 'specialty_id': specialtyId,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Doctor.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> getFacilityDepartments(
    String facilityId,
  ) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.facilityDepartments(facilityId),
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).cast<Map<String, dynamic>>(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Doctor>>> searchDoctors({
    String? query,
    String? specialtyId,
    String? cityId,
    String? facilityId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.doctors,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (query != null && query.isNotEmpty) 'q': query,
          if (specialtyId != null) 'specialty_id': specialtyId,
          if (cityId != null) 'city_id': cityId,
          if (facilityId != null) 'facility_id': facilityId,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Doctor.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Doctor>> getDoctor(String id) async {
    try {
      final response = await _dioClient.dio.get(Endpoints.doctorDetail(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Doctor.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Slot>>> getDoctorAvailability({
    required String doctorId,
    required String facilityId,
    required String date,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.appointmentSlots,
        queryParameters: {
          'doctorId': doctorId,
          'facilityId': facilityId,
          'date': date,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List)
            .map((item) => Slot.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> getRegions() async {
    try {
      final response = await _dioClient.dio.get(
        '${Endpoints.baseUrl}/reference/regions',
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).cast<Map<String, dynamic>>(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> getCities({
    String? regionId,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        '${Endpoints.baseUrl}/reference/cities',
        queryParameters: regionId != null ? {'region_id': regionId} : null,
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).cast<Map<String, dynamic>>(),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Map<String, dynamic>>>> getSpecialties() async {
    try {
      final response = await _dioClient.dio.get(
        '${Endpoints.baseUrl}/reference/specialties',
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => (data as List).cast<Map<String, dynamic>>(),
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
