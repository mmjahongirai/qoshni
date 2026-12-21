import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';

class LiveBranchApiRepository implements LiveBranchRepository {
  LiveBranchApiRepository({required ApiClient apiClient})
      : _dio = apiClient.dio;

  final Dio _dio;

  static const _prefix = '/api/v1/business';

  @override
  Future<List<LiveBusinessSummary>> myBusinesses({
    required String accessToken,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'GET',
      path: '$_prefix/mine',
    );
    return _list(data['businesses'], LiveBusinessSummary.fromJson);
  }

  @override
  Future<List<LiveBranch>> listBranches({
    required String accessToken,
    required String businessId,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'GET',
      path: '$_prefix/$businessId/branches',
    );
    return _list(data['branches'], LiveBranch.fromJson);
  }

  @override
  Future<LiveBranch> createBranch({
    required String accessToken,
    required String businessId,
    required LiveBranchDraft draft,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'POST',
      path: '$_prefix/$businessId/branches',
      body: draft.toJson(),
    );
    return _branch(data);
  }

  @override
  Future<LiveBranch> updateBranch({
    required String accessToken,
    required String businessId,
    required String branchId,
    required LiveBranchDraft draft,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'PATCH',
      path: '$_prefix/$businessId/branches/$branchId',
      body: draft.toJson(),
    );
    return _branch(data);
  }

  @override
  Future<LiveBranch> saveHours({
    required String accessToken,
    required String businessId,
    required String branchId,
    required List<LiveWeekdayHours> weekly,
    required List<LiveHourException> exceptions,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'PUT',
      path: '$_prefix/$businessId/branches/$branchId/hours',
      body: {
        'weekly': [for (final day in weekly) day.toJson()],
        'exceptions': [for (final day in exceptions) day.toJson()],
      },
    );
    return _branch(data);
  }

  List<T> _list<T>(Object? raw, T Function(Map<String, dynamic>) parse) {
    if (raw is! List) {
      throw _malformed();
    }
    try {
      return raw.whereType<Map<String, dynamic>>().map(parse).toList(
            growable: false,
          );
    } on Object {
      throw _malformed();
    }
  }

  LiveBranch _branch(Map<String, dynamic> data) {
    try {
      return LiveBranch.fromJson(data);
    } on Object {
      throw _malformed();
    }
  }

  Future<Map<String, dynamic>> _send({
    required String accessToken,
    required String method,
    required String path,
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await _dio.request<Map<String, dynamic>>(
        path,
        data: body,
        options: Options(
          method: method,
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );
      final data = response.data;
      if (data == null) {
        throw _malformed();
      }
      return data;
    } on AuthoritativeCatalogFailure {
      rethrow;
    } on DioException catch (error) {
      throw _mapDioError(error);
    }
  }

  AuthoritativeCatalogFailure _malformed() {
    return const AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.malformedResponse,
      message: 'Unexpected branch response.',
    );
  }

  AuthoritativeCatalogFailure _mapDioError(DioException error) {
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
}
