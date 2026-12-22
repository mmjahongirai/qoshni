import 'package:dio/dio.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/business_platform/data/business_api_failure.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff_repository.dart';

class LiveStaffApiRepository implements LiveStaffRepository {
  LiveStaffApiRepository({required ApiClient apiClient}) : _dio = apiClient.dio;

  final Dio _dio;

  static const _invitations = '/api/v1/me/business-invitations';

  static String _staff(String businessId) =>
      '/api/v1/business/$businessId/staff';

  @override
  Future<List<LiveStaffMember>> listStaff({
    required String accessToken,
    required String businessId,
  }) async {
    final data = await _send(accessToken, 'GET', _staff(businessId));
    return _parse(data, (json) => _rows(json['staff'], LiveStaffMember.fromJson));
  }

  @override
  Future<LiveStaffMember> invite({
    required String accessToken,
    required String businessId,
    required String phone,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  }) async {
    final data = await _send(
      accessToken,
      'POST',
      _staff(businessId),
      body: {'phone': phone, 'role': role.wireValue, 'branch_ids': branchIds},
    );
    return _parse(data, LiveStaffMember.fromJson);
  }

  @override
  Future<LiveStaffMember> update({
    required String accessToken,
    required String businessId,
    required String staffId,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  }) async {
    final data = await _send(
      accessToken,
      'PATCH',
      '${_staff(businessId)}/$staffId',
      body: {'role': role.wireValue, 'branch_ids': branchIds},
    );
    return _parse(data, LiveStaffMember.fromJson);
  }

  @override
  Future<void> remove({
    required String accessToken,
    required String businessId,
    required String staffId,
  }) async {
    await _send(accessToken, 'DELETE', '${_staff(businessId)}/$staffId');
  }

  @override
  Future<List<StaffInvitation>> myInvitations({
    required String accessToken,
  }) async {
    final data = await _send(accessToken, 'GET', _invitations);
    return _parse(
      data,
      (json) => _rows(json['invitations'], StaffInvitation.fromJson),
    );
  }

  @override
  Future<void> answerInvitation({
    required String accessToken,
    required String invitationId,
    required bool accept,
  }) async {
    final answer = accept ? 'acceptance' : 'decline';
    await _send(accessToken, 'POST', '$_invitations/$invitationId/$answer');
  }

  List<T> _rows<T>(Object? raw, T Function(Map<String, dynamic>) parse) =>
      (raw as List)
          .whereType<Map<String, dynamic>>()
          .map(parse)
          .toList(growable: false);

  T _parse<T>(Object? data, T Function(Map<String, dynamic>) parse) {
    try {
      return parse(data! as Map<String, dynamic>);
    } on Object {
      throw const AuthoritativeCatalogFailure(
        code: AuthoritativeCatalogErrorCode.malformedResponse,
        message: 'Unexpected staff response.',
      );
    }
  }

  /// The body, or null for an empty (204) answer.
  Future<Object?> _send(
    String accessToken,
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await _dio.request<Object?>(
        path,
        data: body,
        options: Options(
          method: method,
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );
      return response.data;
    } on DioException catch (error) {
      throw businessApiFailure(error);
    }
  }
}
