import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';
import '../models/notification.dart';

class NotificationsRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<PaginatedResponse<Notification>>> getNotifications({
    int page = 1,
    int limit = 20,
    bool? unreadOnly,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.notifications,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (unreadOnly == true) 'unread_only': 'true',
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Notification.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Notification>> getNotification(String id) async {
    try {
      final response = await _dioClient.dio.get('${Endpoints.notifications}/$id');
      return ApiResponse.fromJson(
        response.data,
        (data) => Notification.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> markAsRead(String id) async {
    try {
      await _dioClient.dio.patch(Endpoints.notificationRead(id));
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> markAllAsRead() async {
    try {
      await _dioClient.dio.patch(Endpoints.notificationsMarkAllRead);
      return ApiResponse(success: true);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<int>> getUnreadCount() async {
    try {
      final response = await _dioClient.dio.get('${Endpoints.notifications}/unread-count');
      return ApiResponse.fromJson(
        response.data,
        (data) => data as int,
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<void>> registerDeviceToken(String fcmToken) async {
    try {
      await _dioClient.dio.post(
        '${Endpoints.baseUrl}/device-tokens',
        data: {'fcm_token': fcmToken},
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