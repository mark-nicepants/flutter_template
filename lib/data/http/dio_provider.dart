import 'package:dio/dio.dart';
import 'package:flutter_template/shared/config/app_env.dart';
import 'package:flutter_template/data/http/http_logging_interceptor.dart';

Dio buildDio(AppEnv env) {
  final dio = Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {'Accept': 'application/json'},
    ),
  );
  if (env.enableLogging) {
    dio.interceptors.add(HttpLoggingInterceptor());
  }
  return dio;
}
