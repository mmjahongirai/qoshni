import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff_repository.dart';

/// Offers to join a business, for the signed-in phone number.
class StaffInvitationsController extends ChangeNotifier {
  StaffInvitationsController({
    required this.integration,
    required this.repository,
  });

  final BusinessCatalogIntegrationController integration;
  final LiveStaffRepository repository;

  List<StaffInvitation> invitations = const [];
  bool answering = false;
  bool answerFailed = false;

  String? get _token {
    final token = integration.accessTokenReader.accessToken;
    return integration.config.apiConfigured && (token?.isNotEmpty ?? false)
        ? token
        : null;
  }

  /// A failed load shows nothing: most people have no invitation.
  Future<void> load() async {
    answerFailed = false;
    final token = _token;
    if (token == null) {
      invitations = const [];
      notifyListeners();
      return;
    }
    try {
      invitations = await repository.myInvitations(accessToken: token);
    } on AuthoritativeCatalogFailure {
      invitations = const [];
    }
    notifyListeners();
  }

  /// After accepting, the business appears among the linked ones.
  Future<void> answer(String invitationId, {required bool accept}) async {
    final token = _token;
    if (token == null || answering) {
      return;
    }
    answering = true;
    answerFailed = false;
    notifyListeners();
    try {
      await repository.answerInvitation(
        accessToken: token,
        invitationId: invitationId,
        accept: accept,
      );
      invitations = [
        for (final invitation in invitations)
          if (invitation.invitationId != invitationId) invitation,
      ];
      if (accept) {
        await integration.refresh();
      }
    } on AuthoritativeCatalogFailure {
      answerFailed = true;
    } finally {
      answering = false;
      notifyListeners();
    }
  }
}
