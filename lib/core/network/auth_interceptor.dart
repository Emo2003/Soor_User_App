import 'package:dio/dio.dart';

import '../services/storage_services.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await StorageService.getToken();

      if (token != null && token.isNotEmpty) {
        options.headers['token'] = token;

        if (options.method.toUpperCase() == 'GET' ||
            options.method.toUpperCase() == 'POST') {
          options.headers.addAll({
            'Authorization': 'Bearer $token',
          });
        }
      }

      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }
}
