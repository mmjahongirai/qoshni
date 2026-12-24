import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/application/business_order_inbox_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order_repository.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_order_inbox_section.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';

const _bakery = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
const _cafe = 'cccccccc-cccc-cccc-cccc-cccccccccccc';
const _orderId = 'dddddddd-dddd-dddd-dddd-dddddddddddd';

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
  _Lookup(this.items);

  List<VerifiedApplicationSummary> items;

  @override
  Future<List<VerifiedApplicationSummary>> verifiedApplications({
    required String accessToken,
  }) async =>
      items;
}

class _NoCatalog implements AuthoritativeCatalogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

BusinessOrder _order(
  BusinessOrderStatus status, {
  OrderFulfillment fulfillment = OrderFulfillment.notStarted,
}) =>
    BusinessOrder(
      orderId: _orderId,
      status: status,
      fulfillment: fulfillment,
      totalMinor: 16000,
      currencyCode: 'UZS',
      createdAt: DateTime(2026, 12, 10, 16, 5),
      lines: const [
        BusinessOrderLine(
          catalogItemStableId: 'bread',
          title: 'Village bread',
          quantity: 2,
          unitPriceMinor: 8000,
          lineSubtotalMinor: 16000,
        ),
      ],
    );

class _Orders implements BusinessOrderRepository {
  final Map<String, List<BusinessOrder>> byBusiness = {
    _bakery: [_order(BusinessOrderStatus.pendingAcceptance)],
    _cafe: const [],
  };
  final List<String> listCalls = [];
  final List<String> decisions = [];
  AuthoritativeCatalogFailure? decisionFailure;

  @override
  Future<List<BusinessOrder>> listOrders({
    required String accessToken,
    required String applicationId,
  }) async {
    listCalls.add(applicationId);
    return byBusiness[applicationId] ?? const [];
  }

  @override
  Future<BusinessOrder> acceptOrder({
    required String accessToken,
    required String applicationId,
    required String orderId,
  }) async =>
      _decide('accept', applicationId, BusinessOrderStatus.accepted);

  @override
  Future<BusinessOrder> rejectOrder({
    required String accessToken,
    required String applicationId,
    required String orderId,
  }) async =>
      _decide('reject', applicationId, BusinessOrderStatus.rejected);

  @override
  Future<BusinessOrder> updateFulfillment({
    required String accessToken,
    required String applicationId,
    required String orderId,
    required OrderFulfillment step,
  }) async {
    decisions.add('${step.wireValue}:$applicationId');
    final failure = decisionFailure;
    if (failure != null) {
      throw failure;
    }
    final updated = _order(BusinessOrderStatus.accepted, fulfillment: step);
    byBusiness[applicationId] = [updated];
    return updated;
  }

  @override
  Future<BusinessOrder> collectCash({
    required String accessToken,
    required String applicationId,
    required String orderId,
  }) async {
    decisions.add('cash:$applicationId');
    // Like the server's decision answer: no address, but paid.
    return BusinessOrder(
      orderId: _orderId,
      status: BusinessOrderStatus.accepted,
      fulfillment: byBusiness[applicationId]!.single.fulfillment,
      totalMinor: 16000,
      currencyCode: 'UZS',
      createdAt: DateTime(2026, 12, 10, 16, 5),
      lines: const [],
      payment: OrderPayment.paid,
    );
  }

  BusinessOrder _decide(String what, String app, BusinessOrderStatus to) {
    decisions.add('$what:$app');
    final failure = decisionFailure;
    if (failure != null) {
      byBusiness[app] = [_order(BusinessOrderStatus.expired)];
      throw failure;
    }
    byBusiness[app] = [_order(to)];
    return _order(to);
  }
}

BusinessCatalogIntegrationController _integration(_Lookup lookup) =>
    BusinessCatalogIntegrationController(
      config: _configured,
      accessTokenReader: _Token(),
      applications: lookup,
      catalog: _NoCatalog(),
    );

final _twoBusinesses = _Lookup(const [
  VerifiedApplicationSummary(id: _bakery, title: 'Bakery'),
  VerifiedApplicationSummary(id: _cafe, title: 'Cafe'),
]);

void main() {
  group('business selection', () {
    test('several businesses wait for a pick, then link the picked one', () async {
      final integration = _integration(_twoBusinesses);
      await integration.refresh();
      expect(integration.blocker, BusinessCatalogLinkBlocker.ambiguousApplication);
      expect(integration.isLiveCatalogReady, isFalse);
      expect(integration.available.map((s) => s.title), ['Bakery', 'Cafe']);

      integration.select(_cafe);

      expect(integration.isLiveCatalogReady, isTrue);
      expect(integration.applicationId, _cafe);
      expect(integration.applicationTitle, 'Cafe');
    });

    test('a pick survives refresh while the business is still listed', () async {
      final lookup = _Lookup(_twoBusinesses.items);
      final integration = _integration(lookup);
      await integration.refresh();
      integration.select(_cafe);

      await integration.refresh();
      expect(integration.applicationId, _cafe);

      lookup.items = [_twoBusinesses.items.first, const VerifiedApplicationSummary(id: 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', title: 'Other')];
      await integration.refresh();
      expect(integration.applicationId, isNull);
      expect(integration.blocker, BusinessCatalogLinkBlocker.ambiguousApplication);
    });

    test('ids that are not listed cannot be picked', () async {
      final integration = _integration(_twoBusinesses);
      await integration.refresh();
      integration.select('ffffffff-ffff-ffff-ffff-ffffffffffff');
      expect(integration.isLiveCatalogReady, isFalse);
    });
  });

  group('inbox controller', () {
    test('lists nothing until a business is linked', () async {
      final integration = _integration(_twoBusinesses);
      await integration.refresh();
      final orders = _Orders();
      final inbox = BusinessOrderInboxController(integration: integration, repository: orders);

      await inbox.load();

      expect(inbox.orders, isEmpty);
      expect(orders.listCalls, isEmpty);
    });

    test('accept replaces the row with the server answer', () async {
      final integration = _integration(_twoBusinesses);
      await integration.refresh();
      integration.select(_bakery);
      final orders = _Orders();
      final inbox = BusinessOrderInboxController(integration: integration, repository: orders);
      await inbox.load();
      expect(inbox.waitingCount, 1);

      final ok = await inbox.accept(_orderId);

      expect(ok, isTrue);
      expect(orders.decisions, ['accept:$_bakery']);
      expect(inbox.orders.single.status, BusinessOrderStatus.accepted);
      expect(inbox.waitingCount, 0);
    });

    test('a conflict reloads the list so the current status shows', () async {
      final integration = _integration(_twoBusinesses);
      await integration.refresh();
      integration.select(_bakery);
      final orders = _Orders()
        ..decisionFailure = const AuthoritativeCatalogFailure(
          code: AuthoritativeCatalogErrorCode.conflict,
          message: 'This order cannot be accepted.',
        );
      final inbox = BusinessOrderInboxController(integration: integration, repository: orders);
      await inbox.load();

      final ok = await inbox.accept(_orderId);

      expect(ok, isFalse);
      expect(inbox.orders.single.status, BusinessOrderStatus.expired);
      expect(orders.listCalls, [_bakery, _bakery]);
    });

    test('accepted order moves to ready, then handed over', () async {
      final integration = _integration(_twoBusinesses);
      await integration.refresh();
      integration.select(_bakery);
      final orders = _Orders();
      orders.byBusiness[_bakery] = [_order(BusinessOrderStatus.accepted)];
      final inbox = BusinessOrderInboxController(integration: integration, repository: orders);
      await inbox.load();
      expect(inbox.orders.single.canMarkReady, isTrue);

      expect(await inbox.markReady(_orderId), isTrue);
      expect(inbox.orders.single.fulfillment, OrderFulfillment.ready);
      expect(inbox.orders.single.canMarkReady, isFalse);
      expect(inbox.orders.single.canHandOver, isTrue);

      expect(await inbox.markHandedOver(_orderId), isTrue);
      expect(inbox.orders.single.fulfillment, OrderFulfillment.fulfilled);
      expect(inbox.orders.single.canHandOver, isFalse);
      expect(orders.decisions, ['ready:$_bakery', 'fulfilled:$_bakery']);
    });

    test('waiting or closed orders offer no fulfillment steps', () {
      for (final status in [
        BusinessOrderStatus.pendingAcceptance,
        BusinessOrderStatus.rejected,
        BusinessOrderStatus.cancelled,
        BusinessOrderStatus.expired,
      ]) {
        expect(_order(status).canMarkReady, isFalse, reason: status.name);
        expect(_order(status).canHandOver, isFalse, reason: status.name);
      }
    });

    test('order json carries the fulfillment step', () {
      final order = BusinessOrder.fromJson({
        'order_id': _orderId,
        'status': 'accepted',
        'fulfillment_status': 'ready',
        'total_minor': 1,
        'currency_code': 'UZS',
        'created_at': '2026-12-10T11:05:00Z',
        'lines': const [],
      });
      expect(order.fulfillment, OrderFulfillment.ready);
      expect(
        BusinessOrder.fromJson({'fulfillment_status': 'teleported'}).fulfillment,
        OrderFulfillment.unknown,
      );
    });
  });

  testWidgets('a delivery order shows the way, is sent out and paid in cash',
      (tester) async {
    final integration = _integration(_twoBusinesses);
    await integration.refresh();
    integration.select(_bakery);
    final orders = _Orders();
    orders.byBusiness[_bakery] = [
      BusinessOrder.fromJson({
        'order_id': _orderId,
        'status': 'accepted',
        'payment_status': 'unpaid',
        'fulfillment_status': 'ready',
        'fulfillment_type': 'delivery',
        'total_minor': 21000,
        'currency_code': 'UZS',
        'created_at': '2026-12-10T11:05:00Z',
        'delivery_distance_m': 2340,
        'delivery_address': {
          'latitude': 41.311081,
          'longitude': 69.240562,
          'street': 'Navoiy',
          'house': '12',
          'entrance': '2',
          'contact_phone': '+998 90 000 00 00',
        },
        'lines': const [],
      }),
    ];
    final inbox = BusinessOrderInboxController(
      integration: integration,
      repository: orders,
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: SingleChildScrollView(
            child: BusinessOrderInboxSection(inbox: inbox),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ready, not sent yet'), findsOneWidget);
    final way = find.textContaining('Navoiy 12 · entrance 2');
    expect(way, findsOneWidget);
    expect(find.textContaining('+998 90 000 00 00'), findsOneWidget);
    expect(find.textContaining('2.3 km'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('business-order-out-$_orderId')));
    await tester.pumpAndSettle();
    expect(find.text('On its way'), findsOneWidget);
    expect(way, findsOneWidget);
    expect(
      find.byKey(const ValueKey('business-order-out-$_orderId')),
      findsNothing,
    );

    await tester.tap(find.byKey(const ValueKey('business-order-cash-$_orderId')));
    await tester.pumpAndSettle();
    expect(find.text('Money received'), findsOneWidget);
    expect(way, findsOneWidget);

    await tester
        .tap(find.byKey(const ValueKey('business-order-handover-$_orderId')));
    await tester.pumpAndSettle();
    expect(way, findsNothing);
    expect(orders.decisions, [
      'out_for_delivery:$_bakery',
      'cash:$_bakery',
      'fulfilled:$_bakery',
    ]);
  });

  testWidgets('owner accepts a waiting order from the inbox', (tester) async {
    final integration = _integration(_twoBusinesses);
    await integration.refresh();
    integration.select(_bakery);
    final orders = _Orders();
    final inbox = BusinessOrderInboxController(integration: integration, repository: orders);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: SingleChildScrollView(child: BusinessOrderInboxSection(inbox: inbox)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Orders (1)'), findsOneWidget);
    expect(find.text('Waiting for you'), findsOneWidget);
    expect(find.text('Village bread × 2'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('business-order-accept-$_orderId')));
    await tester.pumpAndSettle();

    expect(find.text('Accepted'), findsOneWidget);
    expect(find.byKey(const ValueKey('business-order-accept-$_orderId')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('business-order-ready-$_orderId')));
    await tester.pumpAndSettle();
    expect(find.text('Ready for pickup'), findsOneWidget);
    expect(find.byKey(const ValueKey('business-order-ready-$_orderId')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('business-order-handover-$_orderId')));
    await tester.pumpAndSettle();
    expect(find.text('Handed over'), findsOneWidget);
    expect(find.byKey(const ValueKey('business-order-handover-$_orderId')), findsNothing);

    integration.select(_cafe);
    await tester.pumpAndSettle();
    expect(orders.listCalls.last, _cafe);
    expect(find.text('No orders yet.'), findsOneWidget);
  });
}
