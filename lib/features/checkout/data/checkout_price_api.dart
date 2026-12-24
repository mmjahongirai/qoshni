import 'package:dio/dio.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/checkout/data/checkout_quote_dtos.dart';
import 'package:qoshni/features/checkout/data/demo_catalog_backend_ids.dart';
import 'package:qoshni/features/checkout/data/order_placement_dtos.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/checkout/domain/qoshni_delivery_target.dart';
import 'package:qoshni/features/checkout/domain/qoshni_price_quote.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_price.dart';

/// Reads what the server charges for a cart, without reserving anything.
class CheckoutPriceApi {
  CheckoutPriceApi({
    required AppConfig appConfig,
    required ApiClient apiClient,
    required this.accessTokenProvider,
  })  : _appConfig = appConfig,
        _dio = apiClient.dio;

  final AppConfig _appConfig;
  final Dio _dio;
  final Future<String?> Function() accessTokenProvider;

  /// Null when it cannot be known now (no server, not signed in, no network).
  Future<QoshniServerPrice?> fetch(
    List<QoshniPriceLineSnapshot> lines,
    QoshniCheckoutFulfillmentType fulfillment,
    QoshniDeliveryTarget target,
  ) async {
    if (!_appConfig.apiConfigured || _appConfig.apiBaseUrl.isEmpty) {
      return null;
    }
    final token = await accessTokenProvider();
    if (token == null || token.isEmpty) {
      return null;
    }
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/v1/checkout/prepare',
        data: CheckoutQuoteIssueRequestDto(
          fulfillmentType: fulfillment.wireValue,
          target: target,
          lines: [
            for (final line in lines)
              PlaceOrderLineRequestDto(
                businessStableId: backendBusinessStableId(line.businessStableId),
                catalogItemStableId: line.catalogItemStableId,
                quantity: line.quantity,
              ),
          ],
        ).toJson(),
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      final data = response.data;
      return data == null ? null : QoshniServerPrice.fromJson(data);
    } on DioException {
      return null;
    }
  }
}
