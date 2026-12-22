import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff_repository.dart';

/// Staff of the business loaded in [branches]. Only its owner sees them.
class BusinessLiveStaffController extends ChangeNotifier {
  BusinessLiveStaffController({
    required this.branches,
    required this.repository,
  });

  final BusinessLiveBranchesController branches;
  final LiveStaffRepository repository;

  bool loading = false;
  bool saving = false;
  List<LiveStaffMember> staff = const [];
  AuthoritativeCatalogFailure? failure;

  String? get _token => branches.integration.accessTokenReader.accessToken;

  bool get isAvailable => branches.business?.role.managesStaff ?? false;

  /// A suspended business can remove people but not invite them.
  bool get canInvite => isAvailable && (branches.business?.isActive ?? false);

  Future<void> load() async {
    final token = _token;
    final businessId = branches.business?.businessId;
    staff = const [];
    failure = null;
    if (!isAvailable || token == null || businessId == null) {
      notifyListeners();
      return;
    }
    loading = true;
    notifyListeners();
    try {
      final listed = await repository.listStaff(
        accessToken: token,
        businessId: businessId,
      );
      if (branches.business?.businessId == businessId) {
        staff = listed;
      }
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> invite({
    required String phone,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  }) {
    return _write((token, businessId) async {
      final saved = await repository.invite(
        accessToken: token,
        businessId: businessId,
        phone: phone,
        role: role,
        branchIds: branchIds,
      );
      return [
        for (final member in staff)
          if (member.staffId != saved.staffId) member,
        saved,
      ];
    });
  }

  Future<bool> update({
    required String staffId,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  }) {
    return _write((token, businessId) async {
      final saved = await repository.update(
        accessToken: token,
        businessId: businessId,
        staffId: staffId,
        role: role,
        branchIds: branchIds,
      );
      return [
        for (final member in staff)
          if (member.staffId == staffId) saved else member,
      ];
    });
  }

  Future<bool> remove(String staffId) {
    return _write((token, businessId) async {
      await repository.remove(
        accessToken: token,
        businessId: businessId,
        staffId: staffId,
      );
      return [
        for (final member in staff)
          if (member.staffId != staffId) member,
      ];
    });
  }

  Future<bool> _write(
    Future<List<LiveStaffMember>> Function(String token, String businessId)
        action,
  ) async {
    final token = _token;
    final businessId = branches.business?.businessId;
    if (saving || !isAvailable || token == null || businessId == null) {
      return false;
    }
    saving = true;
    failure = null;
    notifyListeners();
    try {
      final changed = await action(token, businessId);
      if (branches.business?.businessId == businessId) {
        staff = changed;
      }
      return true;
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
      return false;
    } finally {
      saving = false;
      notifyListeners();
    }
  }
}
