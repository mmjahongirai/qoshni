import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/orders/domain/buyer_order.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';

class BuyerOrderApiRepository implements BuyerOrderRepository {
  BuyerOrderApiRepository({required ApiClient apiClient}) : _dio = apiClient.dio;

  final Dio _dio;

  static const _path = '/api/v1/orders';

  Options _auth(String token) =>
      Options(headers: {'Authorization': 'Bearer $token'});

  @override
  Future<List<BuyerOrder>> listOrders({required String accessToken}) async {
    final data = await _guard(
      () => _dio.get<Map<String, dynamic>>(_path, options: _auth(accessToken)),
    );
    final orders = data['orders'];
    if (orders is! List) {
      throw const BuyerOrderFailure('Unexpected response.');
    }
    return orders
        .whereType<Map<String, dynamic>>()
        .map(BuyerOrder.fromJson)
        .toList(growable: false);
  }

  @override
  Future<BuyerOrder> cancelOrder({
    required String accessToken,
    required String orderId,
  }) async {
    final data = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '$_path/$orderId/cancel',
        options: _auth(accessToken),
      ),
    );
    return BuyerOrder.fromJson(data);
  }

  @override
  Future<Uri> onlinePaymentLink({
    required String accessToken,
    required String orderId,
    required OnlinePaymentProvider provider,
  }) async {
    final data = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '$_path/$orderId/online-payment',
        data: {'provider': provider.wireValue},
        options: _auth(accessToken),
      ),
    );
    final link = Uri.tryParse(data['url'] as String? ?? '');
    if (link == null || !link.isScheme('https')) {
      throw const BuyerOrderFailure('Unexpected response.');
    }
    return link;
  }

  @override
  Future<void> reviewOrder({
    required String accessToken,
    required String orderId,
    required int rating,
    String? text,
  }) =>
      _guard(
        () => _dio.post<Map<String, dynamic>>(
          '$_path/$orderId/review',
          data: {'rating': rating, 'text': text},
          options: _auth(accessToken),
        ),
      );

  Future<Map<String, dynamic>> _guard(
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      final response = await call();
      final data = response.data;
      if (data == null) {
        throw const BuyerOrderFailure('Empty response.');
      }
      return data;
    } on DioException catch (error) {
      throw BuyerOrderFailure(
        error.message ?? 'Request failed.',
        statusCode: error.response?.statusCode,
      );
    }
  }
}
