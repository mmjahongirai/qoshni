import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';

/// Server branches of the owner's business.
///
/// Failures are thrown as `AuthoritativeCatalogFailure`.
abstract class LiveBranchRepository {
  Future<List<LiveBusinessSummary>> myBusinesses({required String accessToken});

  Future<List<LiveBranch>> listBranches({
    required String accessToken,
    required String businessId,
  });

  Future<LiveBranch> createBranch({
    required String accessToken,
    required String businessId,
    required LiveBranchDraft draft,
  });

  Future<LiveBranch> updateBranch({
    required String accessToken,
    required String businessId,
    required String branchId,
    required LiveBranchDraft draft,
  });

  /// Replaces the weekly hours and exception days.
  Future<LiveBranch> saveHours({
    required String accessToken,
    required String businessId,
    required String branchId,
    required List<LiveWeekdayHours> weekly,
    required List<LiveHourException> exceptions,
  });
}
