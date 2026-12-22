/// Business staff, their roles and invitations as the server stores them.
library;

/// The signed-in person's role in a business.
enum BusinessMemberRole {
  owner('owner'),
  manager('manager'),
  operator('operator');

  const BusinessMemberRole(this.wireValue);

  final String wireValue;

  /// A missing role means owner: older servers list only owned businesses.
  /// An unknown one gets the fewest rights.
  static BusinessMemberRole fromWire(Object? value) {
    if (value == null) {
      return BusinessMemberRole.owner;
    }
    for (final role in values) {
      if (role.wireValue == value) {
        return role;
      }
    }
    return BusinessMemberRole.operator;
  }

  // The server enforces these; the app only hides what would be refused.
  bool get managesCatalog => this != BusinessMemberRole.operator;
  bool get editsBranches => this != BusinessMemberRole.operator;
  bool get addsBranches => this == BusinessMemberRole.owner;
  bool get managesStaff => this == BusinessMemberRole.owner;
}

class LiveStaffMember {
  const LiveStaffMember({
    required this.staffId,
    required this.phone,
    required this.role,
    required this.isActive,
    this.displayName,
    this.branchIds,
    this.invitationExpiresAt,
  });

  factory LiveStaffMember.fromJson(Map<String, dynamic> json) {
    final branches = json['branch_ids'];
    return LiveStaffMember(
      staffId: json['staff_id'] as String,
      phone: json['phone'] as String? ?? '',
      displayName: json['display_name'] as String?,
      role: BusinessMemberRole.fromWire(json['role']),
      branchIds: branches is List
          ? branches.whereType<String>().toList(growable: false)
          : null,
      isActive: json['status'] == 'active',
      invitationExpiresAt:
          DateTime.tryParse(json['invitation_expires_at'] as String? ?? '')
              ?.toLocal(),
    );
  }

  final String staffId;
  final String phone;
  final String? displayName;
  final BusinessMemberRole role;

  /// Null means every branch.
  final List<String>? branchIds;

  /// False while the invitation is unanswered.
  final bool isActive;
  final DateTime? invitationExpiresAt;

  bool invitationExpired(DateTime now) =>
      !isActive && (invitationExpiresAt?.isBefore(now) ?? false);
}

/// An offer to join a business, for the signed-in phone number.
class StaffInvitation {
  const StaffInvitation({
    required this.invitationId,
    required this.businessName,
    required this.role,
  });

  factory StaffInvitation.fromJson(Map<String, dynamic> json) {
    return StaffInvitation(
      invitationId: json['invitation_id'] as String,
      businessName: json['business_name'] as String? ?? '',
      role: BusinessMemberRole.fromWire(json['role']),
    );
  }

  final String invitationId;
  final String businessName;
  final BusinessMemberRole role;
}
