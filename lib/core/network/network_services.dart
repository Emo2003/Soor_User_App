import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:soor_app/core/const/constant.dart';
import 'package:soor_app/core/network/sanitized_dio_logger.dart';

import 'auth_interceptor.dart';


@lazySingleton
class NetworkService {
  late Dio dio;

  NetworkService() {
    init();
  }

  void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: Constant.baseUrl,
        connectTimeout: const Duration(seconds: 50),
        receiveTimeout: const Duration(seconds: 50),
        followRedirects: false,
        headers: {"Content-Type": "application/json"},
      ),

    );
    dio.interceptors.add(AuthInterceptor());

    if (kDebugMode) {
      dio.interceptors.add(SanitizedDioLogger());
    }
  }
}