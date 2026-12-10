import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';
import '../models/appointment.dart';
import '../models/slot.dart';

class AppointmentsRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<PaginatedResponse<Appointment>>> getMyAppointments({
    String? status,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.appointments,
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
          (item) => Appointment.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> getAppointment(String id) async {
    try {
      final response = await _dioClient.dio.get(Endpoints.appointmentDetail(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> createAppointment({
    required String doctorId,
    required String facilityId,
    required DateTime slotStart,
    required DateTime slotEnd,
    String? reasonForVisit,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.appointments,
        data: {
          'doctorId': doctorId,
          'facilityId': facilityId,
          'slotStart': slotStart.toUtc().toIso8601String(),
          'slotEnd': slotEnd.toUtc().toIso8601String(),
          if (reasonForVisit != null) 'reasonForVisit': reasonForVisit,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> cancelAppointment({
    required String id,
    String? reason,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        Endpoints.appointmentCancel(id),
        data: reason != null ? {'reason': reason} : null,
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> rescheduleAppointment({
    required String id,
    required DateTime slotStart,
    required DateTime slotEnd,
    String? reason,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.appointmentReschedule(id),
        data: {
          'slotStart': slotStart.toUtc().toIso8601String(),
          'slotEnd': slotEnd.toUtc().toIso8601String(),
          if (reason != null) 'reason': reason,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  // Doctor/Facility Admin actions
  Future<ApiResponse<Appointment>> confirmAppointment(String id) async {
    try {
      final response = await _dioClient.dio.patch(Endpoints.appointmentConfirm(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> rejectAppointment({
    required String id,
    required String reason,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        Endpoints.appointmentReject(id),
        data: {'reason': reason},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> completeAppointment(String id) async {
    try {
      final response = await _dioClient.dio.patch(Endpoints.appointmentComplete(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Appointment>> markNoShow(String id) async {
    try {
      final response = await _dioClient.dio.patch(Endpoints.appointmentNoShow(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Appointment.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<List<Slot>>> getAvailableSlots({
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

  Future<ApiResponse<PaginatedResponse<Appointment>>> getAppointmentsForDoctor({
    String? status,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.doctorAppointments,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
          if (dateFrom != null) 'date_from': dateFrom,
          if (dateTo != null) 'date_to': dateTo,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Appointment.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Appointment>>> getAppointmentsForFacility({
    String? status,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.facilityAdminAppointments,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
          if (dateFrom != null) 'date_from': dateFrom,
          if (dateTo != null) 'date_to': dateTo,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Appointment.fromJson(item as Map<String, dynamic>),
        ),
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