import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';

/// Active businesses the signed-in person owns or works for.
class LiveBusinessLookup implements VerifiedApplicationLookup {
  LiveBusinessLookup(this._repository);

  final LiveBranchRepository _repository;

  @override
  Future<List<VerifiedApplicationSummary>> verifiedApplications({
    required String accessToken,
  }) async {
    final businesses = await _repository.myBusinesses(accessToken: accessToken);
    return [
      for (final business in businesses)
        if (business.isActive &&
            authoritativeApplicationIdPattern.hasMatch(business.applicationId))
          VerifiedApplicationSummary(
            id: business.applicationId,
            title: business.displayName.trim().isEmpty
                ? business.applicationId
                : business.displayName.trim(),
            role: business.role,
          ),
    ];
  }
}
