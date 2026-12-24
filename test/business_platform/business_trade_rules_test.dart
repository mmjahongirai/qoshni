import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/application/business_trade_rules_controller.dart';
import 'package:qoshni/features/business_platform/data/live_business_lookup.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/domain/trade_rules/trade_rules.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_trade_rules_section.dart';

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

class _NoCatalog implements AuthoritativeCatalogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _Businesses implements LiveBranchRepository {
  _Businesses(this.role);

  final BusinessMemberRole role;

  @override
  Future<List<LiveBusinessSummary>> myBusinesses({
    required String accessToken,
  }) async =>
      [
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

class _Rules implements TradeRulesRepository {
  final List<String> calls = [];
  bool fails = false;
  LiveDiscountDraft? draft;
  DeliverySettings delivery = const DeliverySettings();

  void _call(String name) {
    calls.add(name);
    if (fails) {
      throw _failure;
    }
  }

  LiveDiscount _discount(LiveDiscountState state) => LiveDiscount(
        discountId: 'd1',
        percent: 15,
        startsAt: DateTime(2026),
        state: state,
      );

  @override
  Future<int?> minimumOrder({
    required String accessToken,
    required String businessId,
  }) async {
    _call('minimum');
    return null;
  }

  @override
  Future<int?> saveMinimumOrder({
    required String accessToken,
    required String businessId,
    required int? amountMinor,
  }) async {
    _call('save:$amountMinor');
    return amountMinor;
  }

  @override
  Future<DeliverySettings> deliverySettings({
    required String accessToken,
    required String businessId,
  }) async {
    _call('delivery');
    return delivery;
  }

  @override
  Future<DeliverySettings> saveDeliverySettings({
    required String accessToken,
    required String businessId,
    required DeliverySettings settings,
  }) async {
    _call('save-delivery:${settings.toJson()}');
    return settings;
  }

  @override
  Future<List<LiveDiscount>> listDiscounts({
    required String accessToken,
    required String businessId,
  }) async {
    _call('list');
    return [_discount(LiveDiscountState.running)];
  }

  @override
  Future<LiveDiscount> createDiscount({
    required String accessToken,
    required String businessId,
    required LiveDiscountDraft draft,
  }) async {
    _call('create');
    this.draft = draft;
    return LiveDiscount(
      discountId: 'd2',
      catalogItemId: draft.catalogItemId,
      itemTitle: 'Bread',
      amountMinor: draft.amountMinor,
      percent: draft.percent,
      startsAt: DateTime(2026),
      state: LiveDiscountState.running,
    );
  }

  @override
  Future<LiveDiscount> endDiscount({
    required String accessToken,
    required String businessId,
    required String discountId,
  }) async {
    _call('end:$discountId');
    return _discount(LiveDiscountState.ended);
  }
}

Future<BusinessTradeRulesController> _controller(
  _Rules rules, [
  BusinessMemberRole role = BusinessMemberRole.owner,
]) async {
  final businesses = _Businesses(role);
  final integration = BusinessCatalogIntegrationController(
    config: _configured,
    accessTokenReader: _Token(),
    applications: LiveBusinessLookup(businesses),
    catalog: _NoCatalog(),
  );
  await integration.refresh();
  final branches = BusinessLiveBranchesController(
    integration: integration,
    repository: businesses,
  );
  await branches.load();
  return BusinessTradeRulesController(
    branches: branches,
    repository: rules,
    loadItems: () async => [
      AuthoritativeCatalogItem(
        catalogItemId: 'item-1',
        businessApplicationId: 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        catalogItemStableId: 'bread',
        offeringKind: AuthoritativeOfferingKind.product,
        title: 'Bread',
        unitPriceMinor: 8000,
        currencyCode: 'UZS',
        pricingRevision: 1,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
        status: AuthoritativeCatalogItemStatus.active,
      ),
    ],
  );
}

Future<void> _pump(
  WidgetTester tester,
  BusinessTradeRulesController controller,
) async {
  tester.view.physicalSize = const Size(1000, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(
        body: SingleChildScrollView(
          child: BusinessTradeRulesSection(controller: controller),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String key) async {
  await tester.tap(find.byKey(ValueKey(key)));
  await tester.pumpAndSettle();
}

void main() {
  test('typed amounts: spaces are fine, everything else is refused', () {
    expect(parseTradeAmount('50 000'), 50000);
    for (final bad in ['', '0', '-5', '1.5', 'abc', '1000000001']) {
      expect(parseTradeAmount(bad), isNull, reason: bad);
    }
  });

  testWidgets('operators see nothing and trigger no request', (tester) async {
    final rules = _Rules();
    await _pump(tester, await _controller(rules, BusinessMemberRole.operator));
    expect(find.text('Selling rules'), findsNothing);
    expect(rules.calls, isEmpty);
  });

  testWidgets('a failed load says so instead of showing "no minimum"',
      (tester) async {
    final rules = _Rules()..fails = true;
    await _pump(tester, await _controller(rules));
    expect(find.textContaining('did not load'), findsOneWidget);
    expect(find.text('No minimum'), findsNothing);
    expect(find.byKey(const ValueKey('trade-discount-add')), findsNothing);
  });

  testWidgets('minimum order is set, then cleared', (tester) async {
    final rules = _Rules();
    await _pump(tester, await _controller(rules));
    expect(find.text('No minimum'), findsOneWidget);

    await _tap(tester, 'trade-minimum-order');
    await tester.enterText(
      find.byKey(const ValueKey('trade-minimum-field')),
      '50 000',
    );
    await _tap(tester, 'trade-minimum-save');
    expect(find.text('50,000 so‘m'), findsOneWidget);

    await _tap(tester, 'trade-minimum-order');
    await tester.enterText(
      find.byKey(const ValueKey('trade-minimum-field')),
      '',
    );
    await _tap(tester, 'trade-minimum-save');
    expect(find.text('No minimum'), findsOneWidget);
    expect(rules.calls, containsAllInOrder(['save:50000', 'save:null']));
  });

  testWidgets('a failed save keeps the dialog and the old value',
      (tester) async {
    final rules = _Rules();
    await _pump(tester, await _controller(rules));
    rules.fails = true;
    await _tap(tester, 'trade-minimum-order');
    await tester.enterText(
      find.byKey(const ValueKey('trade-minimum-field')),
      '900',
    );
    await _tap(tester, 'trade-minimum-save');
    expect(find.text('Not saved. Try again.'), findsOneWidget);
    expect(find.text('No minimum'), findsOneWidget);
  });

  testWidgets('an amount off one item must stay below its price',
      (tester) async {
    final rules = _Rules();
    await _pump(tester, await _controller(rules));
    await _tap(tester, 'trade-discount-add');

    final value = find.byKey(const ValueKey('trade-discount-value'));
    await tester.enterText(value, '91');
    await _tap(tester, 'trade-discount-save');
    expect(find.text('Enter a whole number from 1 to 90'), findsOneWidget);

    await tester.tap(find.text('Amount'));
    await tester.pumpAndSettle();
    await _tap(tester, 'trade-discount-item');
    await tester.tap(find.text('Bread').last);
    await tester.pumpAndSettle();
    await tester.enterText(value, '8 000');
    await _tap(tester, 'trade-discount-save');
    expect(
      find.text('The discount must be less than the item price'),
      findsOneWidget,
    );
    expect(rules.draft, isNull);

    await tester.enterText(value, '500');
    await _tap(tester, 'trade-discount-save');
    expect(
      rules.draft?.toJson(),
      {'catalog_item_id': 'item-1', 'amount_minor': 500},
    );
    expect(find.text('500 so‘m · Bread'), findsOneWidget);
  });

  testWidgets('a discount ends only after confirmation', (tester) async {
    final rules = _Rules();
    await _pump(tester, await _controller(rules));
    expect(find.text('15% · All products and services'), findsOneWidget);
    await _tap(tester, 'trade-discount-end-d1');
    expect(rules.calls, isNot(contains('end:d1')));
    await _tap(tester, 'trade-discount-end-confirm');
    expect(rules.calls, contains('end:d1'));
    expect(find.text('Ended'), findsOneWidget);
    expect(find.byKey(const ValueKey('trade-discount-end-d1')), findsNothing);
  });

  testWidgets('delivery is offered for a fee, then turned off', (tester) async {
    final rules = _Rules();
    await _pump(tester, await _controller(rules));
    expect(find.text('No delivery'), findsOneWidget);

    await _tap(tester, 'trade-delivery');
    expect(find.byKey(const ValueKey('trade-delivery-fee')), findsNothing);
    await _tap(tester, 'trade-delivery-switch');
    await _tap(tester, 'trade-delivery-save');
    expect(find.textContaining('Enter a whole number'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('trade-delivery-fee')),
      '15 000',
    );
    await tester.enterText(
      find.byKey(const ValueKey('trade-delivery-free-over')),
      '200000',
    );
    await _tap(tester, 'trade-delivery-save');
    expect(find.text('15,000 so‘m, free from 200,000 so‘m'), findsOneWidget);

    await _tap(tester, 'trade-delivery');
    await _tap(tester, 'trade-delivery-switch');
    await _tap(tester, 'trade-delivery-save');
    expect(find.text('No delivery'), findsOneWidget);
    expect(
      rules.calls.where((call) => call.startsWith('save-delivery')),
      [
        'save-delivery:{mode: flat, flat_fee_minor: 15000, free_over_minor: 200000, per_km_minor: null, radius_m: null}',
        'save-delivery:{mode: off, flat_fee_minor: null, free_over_minor: null, per_km_minor: null, radius_m: null}',
      ],
    );
  });

  testWidgets('a fee by distance needs a price per km and a limit',
      (tester) async {
    final rules = _Rules()..delivery = const DeliverySettings(feeMinor: 5000);
    await _pump(tester, await _controller(rules));
    await _tap(tester, 'trade-delivery');
    await _tap(tester, 'trade-delivery-by-distance');
    await _tap(tester, 'trade-delivery-save');
    expect(find.textContaining('from 1 to 100'), findsOneWidget);
    expect(rules.calls.where((c) => c.startsWith('save-delivery')), isEmpty);

    await tester.enterText(
      find.byKey(const ValueKey('trade-delivery-per-km')),
      '1500',
    );
    await tester.enterText(
      find.byKey(const ValueKey('trade-delivery-radius')),
      '12',
    );
    await _tap(tester, 'trade-delivery-save');
    expect(
      find.text('5,000 so‘m + 1,500 so‘m per km · up to 12 km'),
      findsOneWidget,
    );
    expect(
      rules.calls.last,
      contains('mode: distance, flat_fee_minor: 5000, free_over_minor: null, '
          'per_km_minor: 1500, radius_m: 12000'),
    );
  });

  testWidgets('a refused save is seen on a small screen', (tester) async {
    final rules = _Rules()
      ..delivery = const DeliverySettings(
        feeMinor: 5000,
        perKmMinor: 1500,
        radiusM: 10000,
      );
    await _pump(tester, await _controller(rules));
    tester.view.physicalSize = const Size(360, 560);
    await tester.pumpAndSettle();
    await _tap(tester, 'trade-delivery');
    rules.fails = true;
    await _tap(tester, 'trade-delivery-save');
    expect(find.text('Not saved. Try again.').hitTestable(), findsOneWidget);
  });

  testWidgets('zero is free delivery, and a failed save keeps the old fee',
      (tester) async {
    final rules = _Rules()..delivery = const DeliverySettings(feeMinor: 7000);
    await _pump(tester, await _controller(rules));
    expect(find.text('7,000 so‘m'), findsOneWidget);
    await _tap(tester, 'trade-delivery');
    await tester.enterText(
      find.byKey(const ValueKey('trade-delivery-fee')),
      '0',
    );
    rules.fails = true;
    await _tap(tester, 'trade-delivery-save');
    expect(find.text('Not saved. Try again.'), findsOneWidget);
    expect(find.text('7,000 so‘m'), findsOneWidget);
    rules.fails = false;
    await _tap(tester, 'trade-delivery-save');
    expect(find.text('Free'), findsOneWidget);
  });
}
