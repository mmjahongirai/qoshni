import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';

/// Server branches of the business linked in [integration].
///
/// Shows only what the server returned; nothing is kept on the device.
class BusinessLiveBranchesController extends ChangeNotifier {
  BusinessLiveBranchesController({
    required this.integration,
    required this.repository,
  });

  final BusinessCatalogIntegrationController integration;
  final LiveBranchRepository repository;

  bool loading = false;
  bool saving = false;
  LiveBusinessSummary? business;
  List<LiveBranch> branches = const [];
  AuthoritativeCatalogFailure? failure;

  bool get isReady => integration.isLiveCatalogReady;

  bool get _active => business?.isActive ?? false;

  /// Nobody changes a suspended business; operators only look.
  bool get canEdit => _active && (business?.role.editsBranches ?? false);

  bool get canAdd => _active && (business?.role.addsBranches ?? false);

  LiveBranch? findById(String branchId) {
    for (final branch in branches) {
      if (branch.branchId == branchId) {
        return branch;
      }
    }
    return null;
  }

  Future<void> load() async {
    final token = integration.accessTokenReader.accessToken;
    final applicationId = integration.applicationId;
    if (!isReady || token == null || applicationId == null) {
      business = null;
      branches = const [];
      failure = null;
      notifyListeners();
      return;
    }
    loading = true;
    failure = null;
    notifyListeners();
    try {
      final mine = await repository.myBusinesses(accessToken: token);
      LiveBusinessSummary? match;
      for (final candidate in mine) {
        if (candidate.applicationId == applicationId) {
          match = candidate;
        }
      }
      if (match == null) {
        throw const AuthoritativeCatalogFailure(
          code: AuthoritativeCatalogErrorCode.notFound,
          message: 'Business not found.',
        );
      }
      final listed = await repository.listBranches(
        accessToken: token,
        businessId: match.businessId,
      );
      if (integration.applicationId != applicationId) {
        return;
      }
      business = match;
      branches = listed;
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
      business = null;
      branches = const [];
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Creates or updates a branch, then saves its hours. Returns the server's
  /// branch, or null after a failure (see [failure]).
  ///
  /// When the branch is saved but the hours are not, the branch keeps its
  /// previous hours and [failure] is set.
  Future<LiveBranch?> save({
    String? branchId,
    required LiveBranchDraft draft,
    required List<LiveWeekdayHours> weekly,
    List<LiveHourException> exceptions = const [],
  }) async {
    final token = integration.accessTokenReader.accessToken;
    final businessId = business?.businessId;
    if (token == null || businessId == null || saving) {
      return null;
    }
    if (branchId == null ? !canAdd : !canEdit) {
      return null;
    }
    saving = true;
    failure = null;
    notifyListeners();
    try {
      var saved = branchId == null
          ? await repository.createBranch(
              accessToken: token,
              businessId: businessId,
              draft: draft,
            )
          : await repository.updateBranch(
              accessToken: token,
              businessId: businessId,
              branchId: branchId,
              draft: draft,
            );
      _replace(saved);
      saved = await repository.saveHours(
        accessToken: token,
        businessId: businessId,
        branchId: saved.branchId,
        weekly: weekly,
        exceptions: exceptions,
      );
      _replace(saved);
      return saved;
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
      return null;
    } finally {
      saving = false;
      notifyListeners();
    }
  }

  void _replace(LiveBranch saved) {
    final index = branches.indexWhere((b) => b.branchId == saved.branchId);
    branches = index < 0
        ? [...branches, saved]
        : [
            for (final branch in branches)
              if (branch.branchId == saved.branchId) saved else branch,
          ];
  }
}
