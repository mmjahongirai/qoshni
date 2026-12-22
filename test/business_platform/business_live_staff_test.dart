import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/application/business_live_catalog_controller.dart';
import 'package:qoshni/features/business_platform/application/business_live_staff_controller.dart';
import 'package:qoshni/features/business_platform/application/staff_invitations_controller.dart';
import 'package:qoshni/features/business_platform/data/live_business_lookup.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff_repository.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_branches_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_catalog_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_staff_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/staff_invitations_section.dart';

const _app1 = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
const _business = 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb';

const _configured = AppConfig(
  environment: AppEnvironment.development,
  appName: 'test',
  apiBaseUrl: 'https://api.example.test',
  enableLogging: false,
  enableBusinessProfileSamples: false,
  enableBusinessOfferingSamples: false,
  enableRemoteSearchDiscovery: false,
);

const _failure = AuthoritativeCatalogFailure(
  code: AuthoritativeCatalogErrorCode.network,
  message: 'offline',
);

class _Token implements AccessTokenReader {
  @override
  String? get accessToken => 'session-token';
}

/// Any catalog call fails the test: operators must not trigger one.
class _NoCatalog implements AuthoritativeCatalogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _Branches implements LiveBranchRepository {
  _Branches(this.role, {this.active = true, this.fails = false});

  BusinessMemberRole? role;
  final bool active;
  final bool fails;

  @override
  Future<List<LiveBusinessSummary>> myBusinesses({
    required String accessToken,
  }) async {
    if (fails) {
      throw _failure;
    }
    return [
      if (role != null)
        LiveBusinessSummary(
          businessId: _business,
          applicationId: _app1,
          displayName: 'Bakery',
          isActive: active,
          role: role!,
        ),
    ];
  }

  @override
  Future<List<LiveBranch>> listBranches({
    required String accessToken,
    required String businessId,
  }) async =>
      const [
        LiveBranch(
          branchId: 'branch-1',
          businessId: _business,
          name: 'Chilonzor',
          city: 'Toshkent',
          addressText: 'Chilonzor 9',
          status: LiveBranchStatus.active,
          weeklyHours: [],
          hourExceptions: [],
        ),
      ];

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _Staff implements LiveStaffRepository {
  final List<String> calls = [];
  AuthoritativeCatalogFailure? failure;
  List<StaffInvitation> invitations = const [
    StaffInvitation(
      invitationId: 'inv-1',
      businessName: 'Bakery',
      role: BusinessMemberRole.operator,
    ),
  ];
  void Function()? onAccept;

  LiveStaffMember _member(
    String id,
    String phone,
    BusinessMemberRole role,
    List<String>? branchIds,
  ) =>
      LiveStaffMember(
        staffId: id,
        phone: phone,
        role: role,
        branchIds: branchIds,
        isActive: id == 'staff-1',
        displayName: id == 'staff-1' ? 'Aziz' : null,
      );

  void _check() {
    final error = failure;
    if (error != null) {
      throw error;
    }
  }

  @override
  Future<List<LiveStaffMember>> listStaff({
    required String accessToken,
    required String businessId,
  }) async {
    calls.add('list');
    return [
      _member('staff-1', '+998901112233', BusinessMemberRole.operator, ['branch-1']),
    ];
  }

  @override
  Future<LiveStaffMember> invite({
    required String accessToken,
    required String businessId,
    required String phone,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  }) async {
    calls.add('invite:$phone:${role.wireValue}:$branchIds');
    _check();
    return _member('staff-2', phone, role, branchIds);
  }

  @override
  Future<LiveStaffMember> update({
    required String accessToken,
    required String businessId,
    required String staffId,
    required BusinessMemberRole role,
    required List<String>? branchIds,
  }) async {
    calls.add('update:$staffId:${role.wireValue}:$branchIds');
    _check();
    return _member(staffId, '+998901112233', role, branchIds);
  }

  @override
  Future<void> remove({
    required String accessToken,
    required String businessId,
    required String staffId,
  }) async {
    calls.add('remove:$staffId');
    _check();
  }

  @override
  Future<List<StaffInvitation>> myInvitations({
    required String accessToken,
  }) async =>
      invitations;

  @override
  Future<void> answerInvitation({
    required String accessToken,
    required String invitationId,
    required bool accept,
  }) async {
    calls.add('${accept ? 'accept' : 'decline'}:$invitationId');
    _check();
    if (accept) {
      onAccept?.call();
    }
  }
}

BusinessCatalogIntegrationController _integration(_Branches branches) =>
    BusinessCatalogIntegrationController(
      config: _configured,
      accessTokenReader: _Token(),
      applications: LiveBusinessLookup(branches),
      catalog: _NoCatalog(),
    );

Future<BusinessLiveStaffController> _controller(
  _Staff staff,
  _Branches branches,
) async {
  final integration = _integration(branches);
  await integration.refresh();
  final live = BusinessLiveBranchesController(
    integration: integration,
    repository: branches,
  );
  await live.load();
  return BusinessLiveStaffController(branches: live, repository: staff);
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1000, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('roles: missing means owner, unknown gets the fewest rights', () {
    expect(BusinessMemberRole.fromWire(null), BusinessMemberRole.owner);
    expect(BusinessMemberRole.fromWire('auditor'), BusinessMemberRole.operator);
    expect(BusinessMemberRole.manager.managesCatalog, isTrue);
    expect(BusinessMemberRole.manager.addsBranches, isFalse);
    expect(BusinessMemberRole.manager.managesStaff, isFalse);
  });

  test('null branch_ids means every branch; an empty list does not', () {
    Map<String, dynamic> json(Object? branches) => {
          'staff_id': 's',
          'phone': '+998901112233',
          'role': 'manager',
          'branch_ids': branches,
          'status': 'invited',
          'invitation_expires_at': '2026-01-01T00:00:00Z',
        };
    expect(LiveStaffMember.fromJson(json(null)).branchIds, isNull);
    final limited = LiveStaffMember.fromJson(json(<String>[]));
    expect(limited.branchIds, isEmpty);
    expect(limited.invitationExpired(DateTime.utc(2026, 2)), isTrue);
  });

  test('a suspended business is not linked', () async {
    final integration =
        _integration(_Branches(BusinessMemberRole.owner, active: false));
    await integration.refresh();
    expect(
      integration.blocker,
      BusinessCatalogLinkBlocker.noVerifiedApplication,
    );
  });

  test('a failed lookup ends as unavailable, not as loading', () async {
    final integration =
        _integration(_Branches(BusinessMemberRole.owner, fails: true));
    await integration.refresh();
    expect(integration.phase, BusinessCatalogLinkPhase.unavailable);
    expect(integration.blocker, BusinessCatalogLinkBlocker.lookupFailed);
  });

  testWidgets('owner sees staff and invites one limited to a branch',
      (tester) async {
    final repository = _Staff();
    final controller =
        await _controller(repository, _Branches(BusinessMemberRole.owner));
    await _pump(tester, BusinessLiveStaffSection(controller: controller));

    expect(find.text('Aziz · +998901112233'), findsOneWidget);
    expect(find.text('Operator · Chilonzor'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('business-live-staff-add')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('live-staff-save')));
    await tester.pumpAndSettle();
    expect(find.text('Enter +998 and 9 digits'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('live-staff-phone')),
      '+998 90 765 43 21',
    );
    await tester.tap(find.byKey(const ValueKey('live-staff-all-branches')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('live-staff-save')));
    await tester.pumpAndSettle();
    expect(find.text('Select at least one branch'), findsOneWidget);
    expect(repository.calls, ['list']);

    await tester.tap(find.byKey(const ValueKey('live-staff-branch-branch-1')));
    await tester.tap(find.byKey(const ValueKey('live-staff-save')));
    await tester.pumpAndSettle();

    expect(repository.calls.last, 'invite:+998907654321:operator:[branch-1]');
    expect(find.text('+998907654321'), findsOneWidget);
    expect(find.textContaining('Invited, waiting'), findsOneWidget);
  });

  testWidgets('a refused invitation keeps the form and says why',
      (tester) async {
    final repository = _Staff()
      ..failure = const AuthoritativeCatalogFailure(
        code: AuthoritativeCatalogErrorCode.conflict,
        message: 'x',
        serverCode: 'staff_exists',
      );
    final controller =
        await _controller(repository, _Branches(BusinessMemberRole.owner));
    await _pump(tester, BusinessLiveStaffSection(controller: controller));
    await tester.tap(find.byKey(const ValueKey('business-live-staff-add')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('live-staff-phone')),
      '+998901112233',
    );
    await tester.tap(find.byKey(const ValueKey('live-staff-save')));
    await tester.pumpAndSettle();

    expect(find.text('This number is already on your staff.'), findsOneWidget);
    expect(controller.staff, hasLength(1));
  });

  testWidgets('removing asks first, then drops the member', (tester) async {
    final repository = _Staff();
    final controller =
        await _controller(repository, _Branches(BusinessMemberRole.owner));
    await _pump(tester, BusinessLiveStaffSection(controller: controller));
    await tester.tap(find.byKey(const ValueKey('business-live-staff-staff-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('live-staff-remove')));
    await tester.pumpAndSettle();
    expect(repository.calls, ['list']);

    await tester.tap(find.byKey(const ValueKey('live-staff-remove-confirm')));
    await tester.pumpAndSettle();
    expect(repository.calls.last, 'remove:staff-1');
    expect(find.text('No staff yet.'), findsOneWidget);
  });

  for (final role in [BusinessMemberRole.manager, BusinessMemberRole.operator]) {
    testWidgets('${role.name} sees no staff section and cannot add branches',
        (tester) async {
      final repository = _Staff();
      final controller = await _controller(repository, _Branches(role));
      await _pump(
        tester,
        Column(
          children: [
            BusinessLiveStaffSection(controller: controller),
            BusinessLiveBranchesSection(controller: controller.branches),
          ],
        ),
      );

      expect(find.text('Staff'), findsNothing);
      expect(repository.calls, isEmpty);
      expect(find.text('Chilonzor'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('business-live-branch-add')),
        findsNothing,
      );
      expect(
        controller.branches.canEdit,
        role == BusinessMemberRole.manager,
      );
    });
  }

  testWidgets('operator gets no catalog and stays linked', (tester) async {
    final catalog = BusinessLiveCatalogController(
      _integration(_Branches(BusinessMemberRole.operator)),
    );
    await _pump(tester, BusinessLiveCatalogSection(catalog: catalog));

    expect(find.byKey(const Key('live-catalog-add')), findsNothing);
    expect(find.byKey(const Key('live-catalog-error')), findsNothing);
    expect(catalog.integration.isLiveCatalogReady, isTrue);
  });

  testWidgets('accepting an invitation links the business', (tester) async {
    final branches = _Branches(null);
    final repository = _Staff()
      ..onAccept = () => branches.role = BusinessMemberRole.operator;
    final integration = _integration(branches);
    final controller = StaffInvitationsController(
      integration: integration,
      repository: repository,
    );
    await _pump(tester, StaffInvitationsSection(controller: controller));
    expect(find.text('Bakery invites you to join its staff'), findsOneWidget);
    expect(find.text('Your role: Operator'), findsOneWidget);

    await tester
        .tap(find.byKey(const ValueKey('staff-invitation-accept-inv-1')));
    await tester.pumpAndSettle();

    expect(repository.calls, ['accept:inv-1']);
    expect(find.textContaining('invites you'), findsNothing);
    expect(integration.role, BusinessMemberRole.operator);
  });

  testWidgets('a failed answer keeps the invitation', (tester) async {
    final repository = _Staff()..failure = _failure;
    final controller = StaffInvitationsController(
      integration: _integration(_Branches(null)),
      repository: repository,
    );
    await _pump(tester, StaffInvitationsSection(controller: controller));
    await tester
        .tap(find.byKey(const ValueKey('staff-invitation-decline-inv-1')));
    await tester.pumpAndSettle();

    expect(find.text('Your answer was not saved. Try again.'), findsOneWidget);
    expect(find.textContaining('invites you'), findsOneWidget);
  });
}
