import 'package:dio/dio.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';

/// Turns a failed `/business` call into the failure the controllers expect.
AuthoritativeCatalogFailure businessApiFailure(DioException error) {
  if (error.type == DioExceptionType.connectionError ||
      error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.receiveTimeout ||
      error.type == DioExceptionType.sendTimeout) {
    return const AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.network,
      message: 'Network connection failed.',
    );
  }
  final data = error.response?.data;
  final payload = data is Map ? Map<String, dynamic>.from(data) : null;
  return AuthoritativeCatalogFailure(
    code: switch (error.response?.statusCode) {
      401 => AuthoritativeCatalogErrorCode.authenticationRequired,
      403 => AuthoritativeCatalogErrorCode.forbidden,
      404 => AuthoritativeCatalogErrorCode.notFound,
      409 => AuthoritativeCatalogErrorCode.conflict,
      422 => AuthoritativeCatalogErrorCode.validationFailed,
      _ => AuthoritativeCatalogErrorCode.unknown,
    },
    message: (payload?['message'] as String?) ?? 'Request failed.',
    serverCode: payload?['code'] as String?,
  );
}
