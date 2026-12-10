/// Normalized application error surfaced to the UI layer.
class AppException implements Exception {
  const AppException(this.message, {this.code, this.statusCode, this.cause});

  final String message;
  final String? code;
  final int? statusCode;
  final Object? cause;

  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isNetwork => code == 'NETWORK_ERROR';
  bool get isTimeout => code == 'TIMEOUT';

  @override
  String toString() => 'AppException($code, $statusCode): $message';
}
