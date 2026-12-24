import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/data/live_business_lookup.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_reviews_page.dart';

import '../reviews/fake_reviews.dart';

const _configured = AppConfig(
  environment: AppEnvironment.development,
  appName: 'test',
  apiBaseUrl: 'https://api.example.test',
  enableLogging: false,
  enableBusinessProfileSamples: false,
  enableBusinessOfferingSamples: false,
  enableRemoteSearchDiscovery: false,
);

class _Token implements AccessTokenReader {
  @override
  String? get accessToken => 'session-token';
}

class _NoCatalog implements AuthoritativeCatalogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _Businesses implements LiveBranchRepository {
  _Businesses(this.role);

  /// Null for someone without a business.
  final BusinessMemberRole? role;

  @override
  Future<List<LiveBusinessSummary>> myBusinesses({
    required String accessToken,
  }) async =>
      [
        if (role case final role?)
          LiveBusinessSummary(
            businessId: 'business-1',
            applicationId: 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
            displayName: 'Bakery',
            isActive: true,
            role: role,
          ),
      ];

  @override
  Future<List<LiveBranch>> listBranches({
    required String accessToken,
    required String businessId,
  }) async =>
      const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// Opens the page the way a typed address does: nothing is loaded yet.
Future<void> _pump(
  WidgetTester tester,
  FakeReviews reviews, [
  BusinessMemberRole? role = BusinessMemberRole.owner,
]) async {
  final businesses = _Businesses(role);
  final branches = BusinessLiveBranchesController(
    integration: BusinessCatalogIntegrationController(
      config: _configured,
      accessTokenReader: _Token(),
      applications: LiveBusinessLookup(businesses),
      catalog: _NoCatalog(),
    ),
    repository: businesses,
  );
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: BusinessReviewsPage(branches: branches, repository: reviews),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the owner answers a review and can change the answer', (tester) async {
    final reviews = FakeReviews([review('r1', text: 'Cold bread')]);
    await _pump(tester, reviews);
    expect(find.text('Cold bread'), findsOneWidget);

    await tester.tap(find.text('Answer'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '  Sorry  ');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(reviews.calls, ['business:business-1:0', 'reply:business-1:r1:Sorry']);
    expect(find.text('Store’s answer: Sorry'), findsOneWidget);
    expect(find.text('Change the answer'), findsOneWidget);
  });

  testWidgets('a failed answer is not shown as saved', (tester) async {
    final reviews = FakeReviews([review('r1')]);
    await _pump(tester, reviews);
    reviews.failWith = 503;
    await tester.tap(find.text('Answer'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Sorry');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Could not save the answer.'), findsOneWidget);
    expect(find.textContaining('Store’s answer'), findsNothing);
  });

  testWidgets('an operator reads but does not answer', (tester) async {
    await _pump(tester, FakeReviews([review('r1', text: 'Nice')]), BusinessMemberRole.operator);
    expect(find.text('Nice'), findsOneWidget);
    expect(find.text('Answer'), findsNothing);
  });

  testWidgets('a hidden review is marked and closed', (tester) async {
    await _pump(tester, FakeReviews([review('r1', hidden: true)]));
    expect(find.textContaining('Hidden by a moderator'), findsOneWidget);
    expect(find.text('Answer'), findsNothing);
    expect(find.byTooltip('Report this review'), findsNothing);
  });

  testWidgets('without a business nothing is made up', (tester) async {
    final reviews = FakeReviews([review('r1')]);
    await _pump(tester, reviews, null);
    expect(find.textContaining('once your verified business is connected'), findsOneWidget);
    expect(reviews.calls, isEmpty);
  });
}
