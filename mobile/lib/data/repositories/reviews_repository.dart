import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';
import '../models/review.dart';
import '../models/notification.dart';

class ReviewsRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<PaginatedResponse<Review>>> getMyReviews({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.reviews,
        queryParameters: {'page': page, 'limit': limit},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Review.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Review>> createReview({
    required String appointmentId,
    required int rating,
    int? doctorRating,
    int? facilityRating,
    String? comment,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.reviews,
        data: {
          'appointmentId': appointmentId,
          'rating': rating,
          if (doctorRating != null) 'doctorRating': doctorRating,
          if (facilityRating != null) 'facilityRating': facilityRating,
          if (comment != null) 'comment': comment,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Review.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Review>> updateReview({
    required String id,
    int? rating,
    int? doctorRating,
    int? facilityRating,
    String? comment,
  }) async {
    try {
      final response = await _dioClient.dio.patch(
        Endpoints.reviewDetail(id),
        data: {
          if (rating != null) 'rating': rating,
          if (doctorRating != null) 'doctorRating': doctorRating,
          if (facilityRating != null) 'facilityRating': facilityRating,
          if (comment != null) 'comment': comment,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Review.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> deleteReview(String id) async {
    try {
      await _dioClient.dio.delete(Endpoints.reviewDetail(id));
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Review>>> getFacilityReviews({
    required String facilityId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        '${Endpoints.facilities}/$facilityId/reviews',
        queryParameters: {'page': page, 'limit': limit},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Review.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<PaginatedResponse<Review>>> getDoctorReviews({
    required String doctorId,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        '${Endpoints.doctors}/$doctorId/reviews',
        queryParameters: {'page': page, 'limit': limit},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Review.fromJson(item as Map<String, dynamic>),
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