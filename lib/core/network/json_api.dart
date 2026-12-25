import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';

/// A call the server refused, or that never reached it.
class ApiFailure implements Exception {
  const ApiFailure(this.message, {this.statusCode});

  final String message;

  /// Null when there was no usable answer.
  final int? statusCode;

  @override
  String toString() => 'ApiFailure($statusCode): $message';
}

/// Sends JSON for the signed-in person; every failure is an [ApiFailure].
class JsonApi {
  JsonApi({required ApiClient apiClient, required this.accessToken})
      : _dio = apiClient.dio;

  final Dio _dio;

  /// Null when signed out.
  final String? Function() accessToken;

  Future<T> send<T>(
    String method,
    String path,
    T Function(Map<String, dynamic>) parse, {
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
  }) async {
    final token = accessToken();
    if (token == null || token.isEmpty) {
      throw const ApiFailure('Signed out.', statusCode: 401);
    }
    final Map<String, dynamic>? data;
    try {
      final response = await _dio.request<Map<String, dynamic>>(
        '/api/v1/$path',
        data: body,
        queryParameters: query,
        options: Options(
          method: method,
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
      data = response.data;
    } on DioException catch (error) {
      throw ApiFailure(
        error.message ?? 'Request failed.',
        statusCode: error.response?.statusCode,
      );
    }
    try {
      return parse(data!);
    } on Object {
      throw const ApiFailure('Unexpected response.');
    }
  }
}

/// Reads `data[key]` as a list of objects.
List<T> jsonList<T>(
  Map<String, dynamic> data,
  String key,
  T Function(Map<String, dynamic>) parse,
) =>
    [
      for (final item in data[key] as List) parse(item as Map<String, dynamic>),
    ];
