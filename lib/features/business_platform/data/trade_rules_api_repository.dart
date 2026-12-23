import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/business_platform/data/business_api_failure.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/trade_rules/trade_rules.dart';

class TradeRulesApiRepository implements TradeRulesRepository {
  TradeRulesApiRepository({required ApiClient apiClient}) : _dio = apiClient.dio;

  final Dio _dio;

  @override
  Future<int?> minimumOrder({
    required String accessToken,
    required String businessId,
  }) =>
      _send(accessToken, 'GET', businessId, 'order-rules', _minimum);

  @override
  Future<int?> saveMinimumOrder({
    required String accessToken,
    required String businessId,
    required int? amountMinor,
  }) =>
      _send(
        accessToken,
        'PUT',
        businessId,
        'order-rules',
        _minimum,
        body: {'min_order_minor': amountMinor},
      );

  @override
  Future<DeliverySettings> deliverySettings({
    required String accessToken,
    required String businessId,
  }) =>
      _send(
        accessToken,
        'GET',
        businessId,
        'delivery-settings',
        DeliverySettings.fromJson,
      );

  @override
  Future<DeliverySettings> saveDeliverySettings({
    required String accessToken,
    required String businessId,
    required DeliverySettings settings,
  }) =>
      _send(
        accessToken,
        'PUT',
        businessId,
        'delivery-settings',
        DeliverySettings.fromJson,
        body: settings.toJson(),
      );

  @override
  Future<List<LiveDiscount>> listDiscounts({
    required String accessToken,
    required String businessId,
  }) =>
      _send(
        accessToken,
        'GET',
        businessId,
        'discounts',
        (data) => [
          for (final item in data['discounts'] as List)
            LiveDiscount.fromJson(item as Map<String, dynamic>),
        ],
      );

  @override
  Future<LiveDiscount> createDiscount({
    required String accessToken,
    required String businessId,
    required LiveDiscountDraft draft,
  }) =>
      _send(
        accessToken,
        'POST',
        businessId,
        'discounts',
        LiveDiscount.fromJson,
        body: draft.toJson(),
      );

  @override
  Future<LiveDiscount> endDiscount({
    required String accessToken,
    required String businessId,
    required String discountId,
  }) =>
      _send(
        accessToken,
        'POST',
        businessId,
        'discounts/$discountId/end',
        LiveDiscount.fromJson,
      );

  static int? _minimum(Map<String, dynamic> data) =>
      (data['min_order_minor'] as num?)?.toInt();

  Future<T> _send<T>(
    String accessToken,
    String method,
    String businessId,
    String path,
    T Function(Map<String, dynamic>) parse, {
    Map<String, dynamic>? body,
  }) async {
    final Map<String, dynamic>? data;
    try {
      final response = await _dio.request<Map<String, dynamic>>(
        '/api/v1/business/$businessId/$path',
        data: body,
        options: Options(
          method: method,
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );
      data = response.data;
    } on DioException catch (error) {
      throw businessApiFailure(error);
    }
    try {
      return parse(data!);
    } on Object {
      throw const AuthoritativeCatalogFailure(
        code: AuthoritativeCatalogErrorCode.unknown,
        message: 'Unexpected response.',
      );
    }
  }
}
