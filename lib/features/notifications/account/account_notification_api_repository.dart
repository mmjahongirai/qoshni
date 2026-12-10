import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/notifications/account/account_notification.dart';

class AccountNotificationApiRepository implements AccountNotificationRepository {
  AccountNotificationApiRepository({required ApiClient apiClient})
      : _dio = apiClient.dio;

  final Dio _dio;

  static const _path = '/api/v1/notifications';

  Options _auth(String token) =>
      Options(headers: {'Authorization': 'Bearer $token'});

  @override
  Future<AccountNotificationPage> list({required String accessToken}) async {
    final data = await _guard(
      () => _dio.get<Map<String, dynamic>>(_path, options: _auth(accessToken)),
    );
    final items = data['notifications'];
    if (items is! List) {
      throw const AccountNotificationFailure('Unexpected response.');
    }
    return AccountNotificationPage(
      notifications: items
          .whereType<Map<String, dynamic>>()
          .map(AccountNotification.fromJson)
          .toList(growable: false),
      unreadCount: (data['unread_count'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  Future<void> markRead({
    required String accessToken,
    required String notificationId,
  }) async {
    await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '$_path/$notificationId/read',
        options: _auth(accessToken),
      ),
    );
  }

  @override
  Future<void> markAllRead({required String accessToken}) async {
    await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '$_path/read-all',
        options: _auth(accessToken),
      ),
    );
  }

  Future<Map<String, dynamic>> _guard(
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      final response = await call();
      return response.data ?? const {};
    } on DioException catch (error) {
      throw AccountNotificationFailure(
        error.message ?? 'Request failed.',
        statusCode: error.response?.statusCode,
      );
    }
  }
}
