import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/endpoints.dart';
import '../models/api_response.dart';

class Complaint {
  final String id;
  final String userId;
  final String subject;
  final String body;
  final String status;
  final String? category;
  final String? targetType;
  final String? targetId;
  final String? resolutionNote;
  final DateTime? handledAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  Complaint({
    required this.id,
    required this.userId,
    required this.subject,
    required this.body,
    required this.status,
    this.category,
    this.targetType,
    this.targetId,
    this.resolutionNote,
    this.handledAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      body: json['body'] as String? ?? json['description'] as String? ?? '',
      status: json['status'] as String? ?? '',
      category: json['category'] as String?,
      targetType: json['target_type'] as String?,
      targetId: json['target_id'] as String?,
      resolutionNote: json['resolution_note'] as String?,
      handledAt: json['handled_at'] != null
          ? DateTime.tryParse(json['handled_at'] as String)
          : null,
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'subject': subject,
      'body': body,
      'status': status,
      'category': category,
      'target_type': targetType,
      'target_id': targetId,
      'resolution_note': resolutionNote,
      'handled_at': handledAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get statusDisplay {
    switch (status) {
      case 'open':
        return 'Open';
      case 'in_review':
        return 'In Review';
      case 'resolved':
        return 'Resolved';
      case 'dismissed':
        return 'Dismissed';
      default:
        return status;
    }
  }
}

class ComplaintsRepository {
  final DioClient _dioClient = DioClient();

  Future<ApiResponse<PaginatedResponse<Complaint>>> getMyComplaints({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        Endpoints.complaints,
        queryParameters: {'page': page, 'limit': limit},
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => PaginatedResponse.fromJson(
          data as Map<String, dynamic>,
          (item) => Complaint.fromJson(item as Map<String, dynamic>),
        ),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Complaint>> getComplaint(String id) async {
    try {
      final response = await _dioClient.dio.get(Endpoints.complaintDetail(id));
      return ApiResponse.fromJson(
        response.data,
        (data) => Complaint.fromJson(data as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  Future<ApiResponse<Complaint>> createComplaint({
    required String subject,
    required String body,
    String? category,
    String? targetType,
    String? targetId,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        Endpoints.complaints,
        data: {
          'subject': subject,
          'description': body,
          if (category != null) 'category': category,
          if (targetType != null) 'targetType': targetType,
          if (targetId != null) 'targetId': targetId,
        },
      );
      return ApiResponse.fromJson(
        response.data,
        (data) => Complaint.fromJson(data as Map<String, dynamic>),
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