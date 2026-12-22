import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';

/// Server staff of a business. `branchIds` null means every branch.
///
/// Failures are thrown as `AuthoritativeCatalogFailure`.
abstract class LiveStaffRepository {
  Future<List<LiveStaffMember>> listStaff({
    required String accessToken,
    required String businessId,
  });

  /// Invites [phone], or renews its unanswered invitation.
  Future<LiveStaffMember> invite({
    required String accessToken,
    required String businessId,
    required String phone,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  });

  Future<LiveStaffMember> update({
    required String accessToken,
    required String businessId,
    required String staffId,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  });

  Future<void> remove({
    required String accessToken,
    required String businessId,
    required String staffId,
  });

  Future<List<StaffInvitation>> myInvitations({required String accessToken});

  Future<void> answerInvitation({
    required String accessToken,
    required String invitationId,
    required bool accept,
  });
}
