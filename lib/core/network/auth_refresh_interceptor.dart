import 'package:dio/dio.dart';

/// Gets a fresh access token once the old one has expired, or null when the
/// session cannot be renewed.
typedef AccessTokenRefresher = Future<String?> Function();

/// Renews the access token and retries the request once when the server
/// answers 401 to a request that carried a bearer token.
///
/// Access tokens live 15 minutes, so without this every signed-in screen
/// starts failing a quarter of an hour after sign-in. Auth endpoints are
/// skipped so a failing refresh call cannot loop. Parallel 401s share one
/// refresh call.
class AuthRefreshInterceptor extends Interceptor {
  AuthRefreshInterceptor({required this.dio, required this.refresh});

  static const retriedFlag = 'qoshni_auth_retried';
  static const _authPathPrefix = '/api/v1/auth';

  final Dio dio;
  final AccessTokenRefresher refresh;
  Future<String?>? _inFlight;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final header = options.headers['Authorization'];
    final eligible = err.response?.statusCode == 401 &&
        header is String &&
        header.startsWith('Bearer ') &&
        options.extra[retriedFlag] != true &&
        !options.path.startsWith(_authPathPrefix);
    if (!eligible) {
      handler.next(err);
      return;
    }

    String? token;
    try {
      token = await (_inFlight ??= refresh());
    } catch (_) {
      token = null;
    } finally {
      _inFlight = null;
    }
    if (token == null || token.isEmpty) {
      handler.next(err);
      return;
    }

    options.headers['Authorization'] = 'Bearer $token';
    options.extra[retriedFlag] = true;
    // Form data can be sent only once.
    final data = options.data;
    if (data is FormData) {
      options.data = data.clone();
    }
    try {
      handler.resolve(await dio.fetch<dynamic>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }
}
