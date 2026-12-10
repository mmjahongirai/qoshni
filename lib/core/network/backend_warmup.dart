import 'package:dio/dio.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/logging/app_logger.dart';
import 'package:qoshni/core/network/api_client.dart';

/// How long the warm-up ping waits. Free hosting can take close to a minute
/// to start a sleeping instance, so this is longer than normal requests.
const Duration kBackendWarmUpTimeout = Duration(seconds: 90);

/// Sends one `GET /health` so a sleeping backend starts while the user is
/// still looking at the first screen. Never throws; the result is only logged.
///
/// Returns `true` when the backend answered with 2xx, `false` otherwise
/// (including when no API base URL is configured).
Future<bool> warmUpBackend({
  required ApiClient apiClient,
  required AppConfig config,
  required AppLogger logger,
}) async {
  if (!config.apiConfigured) {
    return false;
  }
  try {
    final response = await apiClient.dio.get<Object?>(
      '/health',
      options: Options(
        receiveTimeout: kBackendWarmUpTimeout,
        sendTimeout: kBackendWarmUpTimeout,
      ),
    );
    final status = response.statusCode ?? 0;
    final ok = status >= 200 && status < 300;
    logger.info('Backend warm-up finished (HTTP $status)');
    return ok;
  } on Object catch (error) {
    logger.info('Backend warm-up did not complete: ${error.runtimeType}');
    return false;
  }
}
