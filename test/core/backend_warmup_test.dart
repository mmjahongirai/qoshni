import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/logging/app_logger.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/core/network/backend_warmup.dart';

AppConfig _config({String apiBaseUrl = 'https://api.example.test'}) => AppConfig(
      environment: AppEnvironment.development,
      appName: 'test',
      apiBaseUrl: apiBaseUrl,
      enableLogging: false,
      enableBusinessProfileSamples: false,
      enableBusinessOfferingSamples: false,
      enableRemoteSearchDiscovery: false,
    );

void main() {
  test('pings /health and reports success', () async {
    final adapter = _RecordingAdapter(statusCode: 200);
    final config = _config();
    final ok = await warmUpBackend(
      apiClient: ApiClient(
        config: config,
        logger: AppLogger(config),
        dio: Dio(BaseOptions(baseUrl: config.apiBaseUrl))..httpClientAdapter = adapter,
      ),
      config: config,
      logger: AppLogger(config),
    );
    expect(ok, isTrue);
    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.uri.path, '/health');
    expect(adapter.requests.single.receiveTimeout, kBackendWarmUpTimeout);
  });

  test('swallows network errors and reports failure', () async {
    final config = _config();
    final ok = await warmUpBackend(
      apiClient: ApiClient(
        config: config,
        logger: AppLogger(config),
        dio: Dio(BaseOptions(baseUrl: config.apiBaseUrl))
          ..httpClientAdapter = _ThrowingAdapter(),
      ),
      config: config,
      logger: AppLogger(config),
    );
    expect(ok, isFalse);
  });

  test('does nothing when no API base URL is configured', () async {
    final adapter = _RecordingAdapter(statusCode: 200);
    final config = _config(apiBaseUrl: '');
    final ok = await warmUpBackend(
      apiClient: ApiClient(
        config: config,
        logger: AppLogger(config),
        dio: Dio()..httpClientAdapter = adapter,
      ),
      config: config,
      logger: AppLogger(config),
    );
    expect(ok, isFalse);
    expect(adapter.requests, isEmpty);
  });

  test('shared client waits long enough for a cold start', () {
    final config = _config();
    final options = ApiClient(config: config, logger: AppLogger(config)).dio.options;
    expect(options.connectTimeout, greaterThanOrEqualTo(const Duration(seconds: 60)));
    expect(options.receiveTimeout, greaterThanOrEqualTo(const Duration(seconds: 60)));
  });
}

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter({required this.statusCode});

  final int statusCode;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode({'status': 'ok', 'service': 'qoshni', 'version': 'test'}),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _ThrowingAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    throw DioException.connectionTimeout(
      timeout: const Duration(seconds: 1),
      requestOptions: options,
    );
  }

  @override
  void close({bool force = false}) {}
}
