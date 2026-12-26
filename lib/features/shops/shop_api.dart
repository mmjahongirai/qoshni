import 'package:dio/dio.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/search/domain/qoshni_search_location.dart';
import 'package:qoshni/features/shops/shop.dart';

/// Which shops to list; nearest first when [near] is set.
class ShopQuery {
  const ShopQuery({this.category, this.text = '', this.near, this.shopIds});

  final ServiceCategoryId? category;
  final String text;
  final QoshniSearchLocation? near;
  final List<String>? shopIds;
}

/// Shops and their items. Browsing needs no account.
class ShopApi {
  ShopApi({required AppConfig appConfig, required ApiClient apiClient})
      : _config = appConfig,
        _dio = apiClient.dio;

  /// The server's page and id limit.
  static const maxPageSize = 50;

  final AppConfig _config;
  final Dio _dio;

  /// Throws [ApiFailure].
  Future<ShopPage> list(ShopQuery query, {int limit = 20, int offset = 0}) =>
      _get(
        'catalog/businesses',
        {
          if (query.category case final category?) 'category': category.name,
          if (query.text.trim() case final text when text.isNotEmpty) 'q': text,
          if (query.near case final near?) ...{
            'latitude': near.latitude,
            'longitude': near.longitude,
          },
          if (query.shopIds case final ids?) 'business_id': ids,
          'limit': limit,
          'offset': offset,
        },
        (data) => ShopPage(
          shops: jsonList(
            data,
            'businesses',
            (json) => Shop.fromJson(json, baseUrl: _config.apiBaseUrl),
          ),
          hasMore: data['has_more'] as bool,
        ),
      );

  /// Null when the shop is not open to buyers any more. Throws [ApiFailure].
  Future<ShopCatalog?> catalog(String shopId) async {
    try {
      return await _get(
        'catalog/businesses/${Uri.encodeComponent(shopId)}/items',
        const {},
        (data) => ShopCatalog(
          title: data['business_title'] as String,
          items: jsonList(
            data,
            'items',
            (json) => ShopItem.fromJson(json, baseUrl: _config.apiBaseUrl),
          ),
        ),
      );
    } on ApiFailure catch (failure) {
      if (failure.statusCode == 404) {
        return null;
      }
      rethrow;
    }
  }

  Future<T> _get<T>(
    String path,
    Map<String, dynamic> query,
    T Function(Map<String, dynamic>) parse,
  ) async {
    if (!_config.apiConfigured) {
      throw const ApiFailure('No server.');
    }
    final Map<String, dynamic>? data;
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/$path',
        queryParameters: query,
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
