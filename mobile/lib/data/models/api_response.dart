class ApiResponse<T> {
  final bool success;
  final String? message;
  final T? data;
  final Map<String, dynamic>? meta;
  final List<ApiError>? errors;

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.meta,
    this.errors,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      meta: json['meta'] as Map<String, dynamic>?,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => ApiError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return {
      'success': success,
      'message': message,
      'data': data != null ? toJsonT(data!) : null,
      'meta': meta,
      'errors': errors?.map((e) => e.toJson()).toList(),
    };
  }
}

class ApiError {
  final String field;
  final String message;
  final String? code;

  ApiError({required this.field, required this.message, this.code});

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      field: json['field'] as String? ?? '',
      message: json['message'] as String? ?? 'Unknown error',
      code: json['code'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'field': field, 'message': message, 'code': code};
  }
}

class PaginatedResponse<T> {
  final List<T> items;
  final int total;
  final int page;
  final int limit;
  final int totalPages;
  final bool hasNextPage;
  final bool hasPrevPage;

  PaginatedResponse({
    required this.items,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
    required this.hasNextPage,
    required this.hasPrevPage,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) {
    final data = json['data'] is Map
        ? Map<String, dynamic>.from(json['data'] as Map)
        : json;

    final meta = data['meta'] is Map
        ? Map<String, dynamic>.from(data['meta'] as Map)
        : json['meta'] is Map
        ? Map<String, dynamic>.from(json['meta'] as Map)
        : data;

    final page = _toInt(meta['page'], 1);
    final limit = _toInt(meta['limit'], 20);
    final total = _toInt(meta['total'], 0);
    final totalPages = _toInt(
      meta['totalPages'],
      total == 0 ? 1 : (total / limit).ceil(),
    );

    return PaginatedResponse<T>(
      items:
          (data['items'] as List<dynamic>?)
              ?.map((item) => fromJsonT(item))
              .toList() ??
          [],
      total: total,
      page: page,
      limit: limit,
      totalPages: totalPages,
      hasNextPage: meta['hasNextPage'] as bool? ?? page < totalPages,
      hasPrevPage: meta['hasPrevPage'] as bool? ?? page > 1,
    );
  }

  static int _toInt(dynamic value, int fallback) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
