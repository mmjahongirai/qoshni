import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';

/// Why the server refused to delete the account, or how the call failed.
enum AccountDeletionError {
  ownsBusiness,
  walletNotEmpty,
  authenticationRequired,
  network,
  unknown,
}

class AccountDeletionFailure implements Exception {
  const AccountDeletionFailure(this.error);

  final AccountDeletionError error;

  @override
  String toString() => 'AccountDeletionFailure(${error.name})';
}

abstract class AccountDeletionRepository {
  /// Deletes (anonymises) the signed-in account. Throws [AccountDeletionFailure].
  Future<void> deleteAccount(String accessToken);
}

class AccountDeletionApiRepository implements AccountDeletionRepository {
  AccountDeletionApiRepository({required ApiClient apiClient})
      : _dio = apiClient.dio;

  final Dio _dio;

  @override
  Future<void> deleteAccount(String accessToken) async {
    try {
      await _dio.delete<void>(
        '/api/v1/me',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (error) {
      throw AccountDeletionFailure(_map(error));
    }
  }

  AccountDeletionError _map(DioException error) {
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return AccountDeletionError.network;
    }
    final status = error.response?.statusCode;
    if (status == 401) {
      return AccountDeletionError.authenticationRequired;
    }
    final body = error.response?.data;
    final code = body is Map && body['error'] is Map
        ? (body['error'] as Map)['code']
        : null;
    return switch (code) {
      'owns_business' => AccountDeletionError.ownsBusiness,
      'wallet_not_empty' => AccountDeletionError.walletNotEmpty,
      _ => AccountDeletionError.unknown,
    };
  }
}
