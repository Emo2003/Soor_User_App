import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    handler.next(options);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    if (err.response?.statusCode == 401) {
      // Token expired or unauthorized
      // Handle session expiration here
    }

    if (err.response?.statusCode == 403) {
      // Access forbidden
    }

    handler.next(err);
  }
}