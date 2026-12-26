import 'package:dio/dio.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/checkout/domain/qoshni_branch_availability.dart';

/// Reads the branches a buyer can order from.
class BranchAvailabilityApi {
  BranchAvailabilityApi({
    required AppConfig appConfig,
    required ApiClient apiClient,
  })  : _appConfig = appConfig,
        _dio = apiClient.dio;

  final AppConfig _appConfig;
  final Dio _dio;

  /// Null when it cannot be known now (no server, no network).
  /// The server checks the branch again when the order is placed.
  Future<QoshniBranchAvailability?> fetch(String businessStableId) async {
    if (!_appConfig.apiConfigured || _appConfig.apiBaseUrl.isEmpty) {
      return null;
    }
    final id = Uri.encodeComponent(businessStableId);
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/catalog/businesses/$id/branches',
      );
      final data = response.data;
      return data == null ? null : QoshniBranchAvailability.fromJson(data);
    } on DioException {
      return null;
    }
  }
}
