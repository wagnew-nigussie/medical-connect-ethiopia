/// Simple success/failure wrapper for service calls.
sealed class ApiResult<T> {
  const ApiResult();

  R when<R>({
    required R Function(T data) success,
    required R Function(String message) failure,
  });
}

class ApiSuccess<T> extends ApiResult<T> {
  const ApiSuccess(this.data);
  final T data;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(String message) failure,
  }) =>
      success(data);
}

class ApiFailure<T> extends ApiResult<T> {
  const ApiFailure(this.message, {this.code, this.statusCode});
  final String message;
  final String? code;
  final int? statusCode;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(String message) failure,
  }) =>
      failure(message);
}
