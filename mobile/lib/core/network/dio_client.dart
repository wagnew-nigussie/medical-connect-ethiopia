import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/endpoints.dart';
import '../storage/secure_storage.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal();

  late final Dio _dio;
  bool _isRefreshing = false;

  Dio get dio => _dio;

  void initialize() {
    _dio = Dio(BaseOptions(
      baseUrl: Endpoints.baseUrl,
      connectTimeout: const Duration(milliseconds: 30000),
      receiveTimeout: const Duration(milliseconds: 30000),
      sendTimeout: const Duration(milliseconds: 30000),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) => status != null && status < 500,
    ));

    _dio.interceptors.addAll([
      _authInterceptor(),
      _loggingInterceptor(),
      _errorInterceptor(),
    ]);
  }

  Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final accessToken = await SecureStorage.getAccessToken();
        if (accessToken != null) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        }
        return handler.next(options);
      },
      onError: (DioException error, handler) async {
        if (error.response?.statusCode == 401 && !_isRefreshing) {
          final requestPath = error.requestOptions.path;
          if (!requestPath.contains('/auth/refresh') && 
              !requestPath.contains('/auth/login') && 
              !requestPath.contains('/auth/register')) {
            
            _isRefreshing = true;
            try {
              final refreshed = await _refreshToken();
              if (refreshed) {
                final newAccessToken = await SecureStorage.getAccessToken();
                if (newAccessToken != null) {
                  error.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
                  final response = await _dio.fetch(error.requestOptions);
                  return handler.resolve(response);
                }
              }
            } catch (e) {
              await SecureStorage.clearAll();
              // Navigate to login would be handled by the app
            } finally {
              _isRefreshing = false;
            }
          }
        }
        return handler.next(error);
      },
    );
  }

  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) {
          print('🌐 REQUEST[${options.method}] => ${options.uri}');
          print('Headers: ${options.headers}');
          if (options.data != null) {
            print('Data: ${options.data}');
          }
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          print('✅ RESPONSE[${response.statusCode}] => ${response.requestOptions.uri}');
          print('Data: ${response.data}');
        }
        return handler.next(response);
      },
     
onError: (DioException error, handler) {
  if (kDebugMode) {
    print('========== DIO NETWORK ERROR ==========');
    print('URL: ${error.requestOptions.uri}');
    print('TYPE: ${error.type}');
    print('MESSAGE: ${error.message}');
    print('ERROR: ${error.error}');
    print('RESPONSE: ${error.response?.data}');
    print('STATUS: ${error.response?.statusCode}');
    print('STACK TRACE: ${error.stackTrace}');
    print('========================================');
  }
  return handler.next(error);
},

    );
  }

  Interceptor _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (DioException error, handler) {
        if (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.sendTimeout) {
          return handler.next(DioException(
            requestOptions: error.requestOptions,
            type: DioExceptionType.connectionTimeout,
            error: 'Connection timeout. Please check your internet connection.',
          ));
        }
        
        if (error.type == DioExceptionType.connectionError) {
          return handler.next(DioException(
            requestOptions: error.requestOptions,
            type: DioExceptionType.connectionError,
            error: 'Network error. Please check your internet connection.',
          ));
        }

        if (error.response?.statusCode == 401) {
          return handler.next(DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            type: DioExceptionType.badResponse,
            error: 'Session expired. Please login again.',
          ));
        }

        if (error.response?.statusCode == 403) {
          return handler.next(DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            type: DioExceptionType.badResponse,
            error: 'You do not have permission to perform this action.',
          ));
        }

        if (error.response?.statusCode == 404) {
          return handler.next(DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            type: DioExceptionType.badResponse,
            error: 'Resource not found.',
          ));
        }

        if (error.response != null && error.response!.data != null) {
          final errorData = error.response!.data;
          String errorMessage = 'An error occurred';
          
          if (errorData is Map<String, dynamic>) {
            errorMessage = errorData['message'] ?? 
                          errorData['error'] ?? 
                          errorData['errors']?.toString() ?? 
                          'An error occurred';
          } else if (errorData is String) {
            errorMessage = errorData;
          }
          
          return handler.next(DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            type: DioExceptionType.badResponse,
            error: errorMessage,
          ));
        }

        return handler.next(error);
      },
    );
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await SecureStorage.getRefreshToken();
      if (refreshToken == null) return false;

      final response = await _dio.post(
        Endpoints.refresh,
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final data = response.data['data'];
        await SecureStorage.saveTokens(
          data['accessToken'],
          data['refreshToken'],
        );
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }
}