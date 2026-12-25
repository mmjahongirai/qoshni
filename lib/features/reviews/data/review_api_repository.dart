import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';

class ReviewApiRepository implements ReviewRepository {
  ReviewApiRepository({required ApiClient apiClient}) : _dio = apiClient.dio;

  final Dio _dio;

  @override
  Future<ReviewPage> shopReviews({
    required String businessStableId,
    required int limit,
    required int offset,
  }) =>
      _send(
        'GET',
        'catalog/businesses/${Uri.encodeComponent(businessStableId)}/reviews',
        ReviewPage.fromJson,
        query: {'limit': limit, 'offset': offset},
      );

  @override
  Future<ReviewPage> businessReviews({
    required String accessToken,
    required String businessId,
    required int limit,
    required int offset,
  }) =>
      _send(
        'GET',
        'business/$businessId/reviews',
        ReviewPage.fromJson,
        accessToken: accessToken,
        query: {'limit': limit, 'offset': offset},
      );

  @override
  Future<ShopReview> reply({
    required String accessToken,
    required String businessId,
    required String reviewId,
    required String text,
  }) =>
      _send(
        'POST',
        'business/$businessId/reviews/$reviewId/reply',
        ShopReview.fromJson,
        accessToken: accessToken,
        body: {'text': text},
      );

  @override
  Future<void> report({
    required String accessToken,
    required ReportTarget target,
    required String targetId,
    required ReportReason reason,
    String? text,
  }) =>
      _send<void>(
        'POST',
        'reports',
        (_) {},
        accessToken: accessToken,
        body: {
          'target_kind': target.wireValue,
          'target_id': targetId,
          'reason_code': reason.wireValue,
          'text': text,
        },
      );

  Future<T> _send<T>(
    String method,
    String path,
    T Function(Map<String, dynamic>) parse, {
    String? accessToken,
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
  }) async {
    final Map<String, dynamic>? data;
    try {
      final response = await _dio.request<Map<String, dynamic>>(
        '/api/v1/$path',
        data: body,
        queryParameters: query,
        options: Options(
          method: method,
          headers: {
            if (accessToken != null) 'Authorization': 'Bearer $accessToken',
          },
        ),
      );
      data = response.data;
    } on DioException catch (error) {
      throw ReviewFailure(
        error.message ?? 'Request failed.',
        statusCode: error.response?.statusCode,
      );
    }
    try {
      return parse(data!);
    } on Object {
      throw const ReviewFailure('Unexpected response.');
    }
  }
}
