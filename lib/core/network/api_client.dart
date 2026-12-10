import 'package:dio/dio.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/logging/app_logger.dart';
import 'package:qoshni/core/network/api_interceptors.dart';

/// Shared HTTP client.
///
/// Timeouts are generous because the free backend host sleeps when idle and
/// needs up to about a minute to wake (see `warmUpBackend`).
class ApiClient {
  ApiClient({
    required AppConfig config,
    required AppLogger logger,
    Dio? dio,
  }) : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: config.apiConfigured ? config.apiBaseUrl : 'http://invalid.local',
                connectTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 60),
                sendTimeout: const Duration(seconds: 30),
                headers: const {
                  'Accept': 'application/json',
                  'Content-Type': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.addAll([
      AppLogInterceptor(logger),
      AppErrorInterceptor(),
    ]);
  }

  final Dio _dio;

  Dio get dio => _dio;
}
