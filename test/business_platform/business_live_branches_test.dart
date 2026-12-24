import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_live_branch_editor_page.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_branches_section.dart';

const _bakeryApp = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
const _bakeryBusiness = 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb';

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

class _Lookup implements VerifiedApplicationLookup {
  @override
  Future<List<VerifiedApplicationSummary>> verifiedApplications({
    required String accessToken,
  }) async =>
      const [VerifiedApplicationSummary(id: _bakeryApp, title: 'Bakery')];
}

class _NoCatalog implements AuthoritativeCatalogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

Map<String, dynamic> _branchJson({
  String id = 'branch-1',
  String name = 'Chilonzor',
  String status = 'active',
  bool? openNow = true,
  List<Map<String, dynamic>>? weekly,
}) =>
    {
      'branch_id': id,
      'business_id': _bakeryBusiness,
      'name': name,
      'city': 'Toshkent',
      'address_text': 'Chilonzor 9',
      'landmark': null,
      'phone': '+998901234567',
      'latitude': 41.3,
      'longitude': 69.24,
      'status': status,
      'timezone': 'Asia/Tashkent',
      'is_open_now': openNow,
      'weekly_hours': weekly ??
          [for (final day in defaultLiveWeek()) day.toJson()],
      'hour_exceptions': [
        {
          'day': '2027-01-01',
          'is_closed': true,
          'opens_at': null,
          'closes_at': null,
          'note': 'Yangi yil',
        },
      ],
      'created_at': '2026-12-21T10:00:00Z',
      'updated_at': '2026-12-21T10:00:00Z',
    };

class _Branches implements LiveBranchRepository {
  _Branches({this.active = true});

  final bool active;
  List<LiveBranch> stored = [LiveBranch.fromJson(_branchJson())];
  final List<String> calls = [];
  AuthoritativeCatalogFailure? hoursFailure;
  LiveBranchDraft? lastDraft;
  List<LiveWeekdayHours>? lastWeek;
  List<LiveHourException>? lastExceptions;

  @override
  Future<List<LiveBusinessSummary>> myBusinesses({
    required String accessToken,
  }) async {
    calls.add('mine');
    return [
      LiveBusinessSummary(
        businessId: _bakeryBusiness,
        applicationId: _bakeryApp,
        displayName: 'Bakery',
        isActive: active,
      ),
    ];
  }

  @override
  Future<List<LiveBranch>> listBranches({
    required String accessToken,
    required String businessId,
  }) async {
    calls.add('list:$businessId');
    return stored;
  }

  @override
  Future<LiveBranch> createBranch({
    required String accessToken,
    required String businessId,
    required LiveBranchDraft draft,
  }) async {
    calls.add('create');
    lastDraft = draft;
    final created = LiveBranch.fromJson(
      _branchJson(id: 'branch-2', name: draft.name.trim(), openNow: null, weekly: const []),
    );
    stored = [...stored, created];
    return created;
  }

  @override
  Future<LiveBranch> updateBranch({
    required String accessToken,
    required String businessId,
    required String branchId,
    required LiveBranchDraft draft,
  }) async {
    calls.add('update:$branchId');
    lastDraft = draft;
    return LiveBranch.fromJson(
      _branchJson(id: branchId, name: draft.name.trim(), status: draft.status.wireValue),
    );
  }

  @override
  Future<LiveBranch> saveHours({
    required String accessToken,
    required String businessId,
    required String branchId,
    required List<LiveWeekdayHours> weekly,
    required List<LiveHourException> exceptions,
  }) async {
    calls.add('hours:$branchId');
    lastWeek = weekly;
    lastExceptions = exceptions;
    final failure = hoursFailure;
    if (failure != null) {
      throw failure;
    }
    return LiveBranch.fromJson(
      _branchJson(
        id: branchId,
        name: lastDraft?.name.trim() ?? 'Chilonzor',
        weekly: [for (final day in weekly) day.toJson()],
      ),
    );
  }
}

Future<BusinessLiveBranchesController> _controller(_Branches repository) async {
  final integration = BusinessCatalogIntegrationController(
    config: _configured,
    accessTokenReader: _Token(),
    applications: _Lookup(),
    catalog: _NoCatalog(),
  );
  await integration.refresh();
  return BusinessLiveBranchesController(
    integration: integration,
    repository: repository,
  );
}

Widget _app(Widget child) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    );

void main() {
  group('json', () {
    test('branch parses hours, exceptions and open state', () {
      final branch = LiveBranch.fromJson(_branchJson());

      expect(branch.status, LiveBranchStatus.active);
      expect(branch.isOpenNow, isTrue);
      expect(branch.hasHours, isTrue);
      expect(branch.weeklyHours.last.isClosed, isTrue);
      expect(branch.hourExceptions.single.day, DateTime(2027, 1, 1));
      expect(branch.hourExceptions.single.toJson(), {
        'day': '2027-01-01',
        'is_closed': true,
        'note': 'Yangi yil',
      });
    });

    test('unknown status reads as inactive', () {
      expect(LiveBranchStatus.fromWire('gone'), LiveBranchStatus.inactive);
      expect(
        LiveBranchStatus.fromWire('temporarily_closed'),
        LiveBranchStatus.temporarilyClosed,
      );
    });

    test('draft sends blank optional fields as null so they clear', () {
      const draft = LiveBranchDraft(
        name: ' Yunusobod ',
        city: 'Toshkent',
        addressText: 'Amir Temur 1',
        landmark: '  ',
        phone: '',
        status: LiveBranchStatus.temporarilyClosed,
      );
      expect(draft.toJson(), {
        'name': 'Yunusobod',
        'city': 'Toshkent',
        'address_text': 'Amir Temur 1',
        'landmark': null,
        'phone': null,
        'latitude': null,
        'longitude': null,
        'status': 'temporarily_closed',
      });
    });

    test('closed day omits times; phone separators are removed', () {
      expect(
        const LiveWeekdayHours(weekday: 7, isClosed: true).toJson(),
        {'weekday': 7, 'is_closed': true},
      );
      expect(compactPhone('+998 (90) 123-45-67'), '+998901234567');
    });
  });

  group('controller', () {
    test('finds the business for the linked application and lists branches', () async {
      final repository = _Branches();
      final controller = await _controller(repository);

      await controller.load();

      expect(repository.calls, ['mine', 'list:$_bakeryBusiness']);
      expect(controller.business?.businessId, _bakeryBusiness);
      expect(controller.branches.single.name, 'Chilonzor');
      expect(controller.canEdit, isTrue);
    });

    test('new branch is created, then its hours are saved', () async {
      final repository = _Branches();
      final controller = await _controller(repository);
      await controller.load();

      final saved = await controller.save(
        draft: const LiveBranchDraft(
          name: 'Yunusobod',
          city: 'Toshkent',
          addressText: 'Amir Temur 1',
          status: LiveBranchStatus.active,
        ),
        weekly: defaultLiveWeek(),
      );

      expect(saved?.branchId, 'branch-2');
      expect(saved?.hasHours, isTrue);
      expect(repository.calls.skip(2), ['create', 'hours:branch-2']);
      expect(controller.branches.map((b) => b.branchId), ['branch-1', 'branch-2']);
    });

    test('a failed hours save keeps the saved branch and reports the failure', () async {
      final repository = _Branches()
        ..hoursFailure = const AuthoritativeCatalogFailure(
          code: AuthoritativeCatalogErrorCode.validationFailed,
          message: 'bad',
        );
      final controller = await _controller(repository);
      await controller.load();

      final saved = await controller.save(
        draft: const LiveBranchDraft(
          name: 'Yunusobod',
          city: 'Toshkent',
          addressText: 'Amir Temur 1',
          status: LiveBranchStatus.active,
        ),
        weekly: defaultLiveWeek(),
      );

      expect(saved, isNull);
      expect(controller.failure?.code, AuthoritativeCatalogErrorCode.validationFailed);
      expect(controller.branches.map((b) => b.branchId), ['branch-1', 'branch-2']);
      expect(controller.saving, isFalse);
    });

    test('a suspended business is read-only', () async {
      final repository = _Branches(active: false);
      final controller = await _controller(repository);
      await controller.load();

      expect(controller.canEdit, isFalse);
      final saved = await controller.save(
        branchId: 'branch-1',
        draft: const LiveBranchDraft(
          name: 'X',
          city: 'Y',
          addressText: 'Z',
          status: LiveBranchStatus.active,
        ),
        weekly: defaultLiveWeek(),
      );
      expect(saved, isNull);
      expect(repository.calls, ['mine', 'list:$_bakeryBusiness']);
    });
  });

  group('widgets', () {
    testWidgets('section lists server branches with open state', (tester) async {
      final controller = await _controller(_Branches());

      await tester.pumpWidget(
        _app(
          Scaffold(
            body: SingleChildScrollView(
              child: BusinessLiveBranchesSection(controller: controller),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Branches and opening hours'), findsOneWidget);
      expect(find.text('Chilonzor'), findsOneWidget);
      expect(find.textContaining('Working · Open now'), findsOneWidget);
      expect(find.byKey(const ValueKey('business-live-branch-add')), findsOneWidget);
    });

    testWidgets('suspended business shows no add or edit', (tester) async {
      final controller = await _controller(_Branches(active: false));

      await tester.pumpWidget(
        _app(
          Scaffold(
            body: SingleChildScrollView(
              child: BusinessLiveBranchesSection(controller: controller),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('The business is suspended, so branches cannot be changed.'),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('business-live-branch-add')), findsNothing);
    });

    testWidgets('editor validates, then saves a temporarily closed branch', (tester) async {
      tester.view.physicalSize = const Size(1200, 3200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final repository = _Branches();
      final controller = await _controller(repository);
      await controller.load();
      final branch = controller.branches.single;

      await tester.pumpWidget(
        _app(BusinessLiveBranchEditorPage(controller: controller, branch: branch)),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const ValueKey('live-branch-name')), '  ');
      await tester.enterText(find.byKey(const ValueKey('live-branch-phone')), '12345');
      await tester.ensureVisible(find.byKey(const ValueKey('live-branch-save')));
      await tester.tap(find.byKey(const ValueKey('live-branch-save')));
      await tester.pumpAndSettle();

      expect(find.text('Fill this in'), findsOneWidget);
      expect(find.text('Enter +998 and 9 digits'), findsOneWidget);
      expect(repository.calls, ['mine', 'list:$_bakeryBusiness']);

      await tester.enterText(find.byKey(const ValueKey('live-branch-name')), 'Yunusobod');
      await tester.enterText(
        find.byKey(const ValueKey('live-branch-phone')),
        '+998 90 765 43 21',
      );
      await tester.ensureVisible(find.byKey(const ValueKey('live-branch-status')));
      await tester.tap(find.byKey(const ValueKey('live-branch-status')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Temporarily closed').last);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('live-branch-save')));
      await tester.tap(find.byKey(const ValueKey('live-branch-save')));
      await tester.pumpAndSettle();

      expect(repository.calls.skip(2), ['update:branch-1', 'hours:branch-1']);
      expect(repository.lastDraft?.phone, '+998907654321');
      expect(repository.lastDraft?.status, LiveBranchStatus.temporarilyClosed);
      expect(repository.lastWeek, hasLength(7));
      expect(repository.lastExceptions?.single.note, 'Yangi yil');
      expect(controller.branches.single.name, 'Yunusobod');
    });
  });
}
