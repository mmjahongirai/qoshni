import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/network/auth_refresh_interceptor.dart';

/// Answers 401 unless the request carries the token in [validToken].
class _TokenAdapter implements HttpClientAdapter {
  _TokenAdapter(this.validToken);

  String validToken;
  final List<String?> seenAuth = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final auth = options.headers['Authorization'] as String?;
    seenAuth.add(auth);
    final ok = auth == 'Bearer $validToken';
    return ResponseBody.fromString(
      jsonEncode(ok ? {'ok': true} : {'code': 'authentication_required'}),
      ok ? 200 : 401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dio(_TokenAdapter adapter, AccessTokenRefresher refresh) {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
    ..httpClientAdapter = adapter;
  dio.interceptors.add(AuthRefreshInterceptor(dio: dio, refresh: refresh));
  return dio;
}

Options _bearer(String token) =>
    Options(headers: {'Authorization': 'Bearer $token'});

void main() {
  test('expired token is refreshed and the request retried once', () async {
    final adapter = _TokenAdapter('fresh');
    var refreshCalls = 0;
    final dio = _dio(adapter, () async {
      refreshCalls++;
      return 'fresh';
    });

    final response =
        await dio.post<dynamic>('/api/v1/checkout/quotes', options: _bearer('old'));

    expect(response.statusCode, 200);
    expect(refreshCalls, 1);
    expect(adapter.seenAuth, ['Bearer old', 'Bearer fresh']);
  });

  test('a file upload is sent again after the refresh', () async {
    final adapter = _TokenAdapter('fresh');
    final dio = _dio(adapter, () async => 'fresh');
    final response = await dio.post<dynamic>(
      '/api/v1/media',
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes([1, 2, 3], filename: 'photo'),
      }),
      options: _bearer('old'),
    );
    expect(response.statusCode, 200);
    expect(adapter.seenAuth, ['Bearer old', 'Bearer fresh']);
  });

  test('failed refresh keeps the original 401', () async {
    final adapter = _TokenAdapter('fresh');
    final dio = _dio(adapter, () async => null);

    await expectLater(
      dio.get<dynamic>('/api/v1/orders', options: _bearer('old')),
      throwsA(
        isA<DioException>()
            .having((e) => e.response?.statusCode, 'status', 401),
      ),
    );
    expect(adapter.seenAuth, ['Bearer old']);
  });

  test('retries only once when the new token is also rejected', () async {
    final adapter = _TokenAdapter('never');
    var refreshCalls = 0;
    final dio = _dio(adapter, () async {
      refreshCalls++;
      return 'still-bad';
    });

    await expectLater(
      dio.get<dynamic>('/api/v1/orders', options: _bearer('old')),
      throwsA(isA<DioException>()),
    );
    expect(refreshCalls, 1);
    expect(adapter.seenAuth, ['Bearer old', 'Bearer still-bad']);
  });

  test('auth endpoints and requests without a token are not retried',
      () async {
    final adapter = _TokenAdapter('fresh');
    var refreshCalls = 0;
    final dio = _dio(adapter, () async {
      refreshCalls++;
      return 'fresh';
    });

    await expectLater(
      dio.post<dynamic>('/api/v1/auth/sessions/refresh', options: _bearer('old')),
      throwsA(isA<DioException>()),
    );
    await expectLater(
      dio.get<dynamic>('/api/v1/orders'),
      throwsA(isA<DioException>()),
    );
    expect(refreshCalls, 0);
  });

  test('parallel 401s share one refresh call', () async {
    final adapter = _TokenAdapter('fresh');
    var refreshCalls = 0;
    final dio = _dio(adapter, () async {
      refreshCalls++;
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return 'fresh';
    });

    final results = await Future.wait([
      dio.get<dynamic>('/api/v1/orders', options: _bearer('old')),
      dio.get<dynamic>('/api/v1/orders', options: _bearer('old')),
    ]);

    expect(results.map((r) => r.statusCode), [200, 200]);
    expect(refreshCalls, 1);
  });
}
