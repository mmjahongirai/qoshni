import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order_repository.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';

class BusinessOrderApiRepository implements BusinessOrderRepository {
  BusinessOrderApiRepository({required ApiClient apiClient})
      : _dio = apiClient.dio;

  final Dio _dio;

  static const _prefix = '/api/v1/business/onboarding/applications';

  String _orders(String applicationId) => '$_prefix/$applicationId/orders';

  @override
  Future<List<BusinessOrder>> listOrders({
    required String accessToken,
    required String applicationId,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'GET',
      path: _orders(applicationId),
    );
    final orders = data['orders'];
    if (orders is! List) {
      throw _malformed();
    }
    return orders
        .whereType<Map<String, dynamic>>()
        .map(BusinessOrder.fromJson)
        .toList(growable: false);
  }

  @override
  Future<BusinessOrder> acceptOrder({
    required String accessToken,
    required String applicationId,
    required String orderId,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'POST',
      path: '${_orders(applicationId)}/$orderId/acceptance',
    );
    return BusinessOrder.fromJson(data);
  }

  @override
  Future<BusinessOrder> rejectOrder({
    required String accessToken,
    required String applicationId,
    required String orderId,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'POST',
      path: '${_orders(applicationId)}/$orderId/rejection',
    );
    return BusinessOrder.fromJson(data);
  }

  @override
  Future<BusinessOrder> updateFulfillment({
    required String accessToken,
    required String applicationId,
    required String orderId,
    required OrderFulfillment step,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'POST',
      path: '${_orders(applicationId)}/$orderId/fulfillment',
      body: {'fulfillment_status': step.wireValue},
    );
    return BusinessOrder.fromJson(data);
  }

  @override
  Future<BusinessOrder> collectCash({
    required String accessToken,
    required String applicationId,
    required String orderId,
  }) async {
    final data = await _send(
      accessToken: accessToken,
      method: 'POST',
      path: '${_orders(applicationId)}/$orderId/cash-collected',
    );
    return BusinessOrder.fromJson(data);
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
      message: 'Unexpected order response.',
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
