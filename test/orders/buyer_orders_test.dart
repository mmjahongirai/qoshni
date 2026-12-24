import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/orders/application/buyer_order_controller.dart';
import 'package:qoshni/features/orders/domain/buyer_order.dart';
import 'package:qoshni/features/orders/presentation/my_orders_page.dart';

Map<String, dynamic> _json({
  String id = 'a1b2c3d4-0000-0000-0000-000000000001',
  String status = 'pending_acceptance',
  String? shop = 'Namuna — Baraka Market',
  int quantity = 2,
  String fulfillment = 'not_started',
}) =>
    {
      'order_id': id,
      'status': status,
      'payment_status': 'unpaid',
      'fulfillment_status': fulfillment,
      'currency_code': 'UZS',
      'subtotal_minor': 8000 * quantity,
      'total_minor': 8000 * quantity,
      'business_display_name': shop,
      'created_at': '2026-12-15T09:30:00Z',
      'updated_at': '2026-12-15T09:30:00Z',
      'lines': [
        {
          'business_stable_id': 'app:x',
          'catalog_item_stable_id': 'baraka-fresh-bread',
          'title_snapshot': 'Namuna — qishloq noni',
          'quantity': quantity,
          'unit_price_minor': 8000,
          'line_subtotal_minor': 8000 * quantity,
          'currency_code': 'UZS',
        },
      ],
    };

class _Repo implements BuyerOrderRepository {
  _Repo(this.orders);

  List<BuyerOrder> orders;
  bool failList = false;
  bool failCancel = false;
  final List<String> tokens = [];
  final List<String> cancelled = [];

  @override
  Future<List<BuyerOrder>> listOrders({required String accessToken}) async {
    tokens.add(accessToken);
    if (failList) {
      throw const BuyerOrderFailure('down', statusCode: 503);
    }
    return orders;
  }

  @override
  Future<BuyerOrder> cancelOrder({
    required String accessToken,
    required String orderId,
  }) async {
    if (failCancel) {
      throw const BuyerOrderFailure('conflict', statusCode: 404);
    }
    cancelled.add(orderId);
    return BuyerOrder.fromJson(_json(id: orderId, status: 'cancelled'));
  }
}

Widget _host(BuyerOrderController controller) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: MyOrdersPage(controller: controller),
    );

void main() {
  group('BuyerOrder.fromJson', () {
    test('reads the server snapshot', () {
      final order = BuyerOrder.fromJson(_json());

      expect(order.status, BuyerOrderStatus.pendingAcceptance);
      expect(order.status.canCancel, isTrue);
      expect(order.businessName, 'Namuna — Baraka Market');
      expect(order.totalMinor, 16000);
      expect(order.totalUnits, 2);
      expect(order.shortReference, 'A1B2C3D4');
      expect(order.lines.single.title, 'Namuna — qishloq noni');
    });

    test('unknown status is not cancellable', () {
      final order = BuyerOrder.fromJson(_json(status: 'shipped_to_mars'));

      expect(order.status, BuyerOrderStatus.unknown);
      expect(order.status.canCancel, isFalse);
    });

    test('only a waiting order can be cancelled', () {
      for (final status in BuyerOrderStatus.values) {
        expect(status.canCancel, status == BuyerOrderStatus.pendingAcceptance);
      }
    });
  });

  group('BuyerOrderController', () {
    test('signed out shows nothing and calls nothing', () async {
      final repo = _Repo([BuyerOrder.fromJson(_json())]);
      final controller = BuyerOrderController(repository: repo, accessToken: () => null);

      await controller.load();

      expect(controller.orders, isEmpty);
      expect(repo.tokens, isEmpty);
    });

    test('loads with the current token', () async {
      final repo = _Repo([BuyerOrder.fromJson(_json())]);
      final controller = BuyerOrderController(repository: repo, accessToken: () => 'tok');

      await controller.load();

      expect(repo.tokens, ['tok']);
      expect(controller.orders.single.businessName, 'Namuna — Baraka Market');
      expect(controller.failed, isFalse);
    });

    test('a failed load is reported, not faked', () async {
      final repo = _Repo([])..failList = true;
      final controller = BuyerOrderController(repository: repo, accessToken: () => 'tok');

      await controller.load();

      expect(controller.failed, isTrue);
      expect(controller.orders, isEmpty);
    });

    test('cancel replaces the row with the server answer', () async {
      final id = BuyerOrder.fromJson(_json()).orderId;
      final repo = _Repo([BuyerOrder.fromJson(_json())]);
      final controller = BuyerOrderController(repository: repo, accessToken: () => 'tok');
      await controller.load();

      final ok = await controller.cancel(id);

      expect(ok, isTrue);
      expect(repo.cancelled, [id]);
      expect(controller.orders.single.status, BuyerOrderStatus.cancelled);
      expect(controller.busy, isEmpty);
    });

    test('a failed cancel reloads to show the real status', () async {
      final id = BuyerOrder.fromJson(_json()).orderId;
      final repo = _Repo([BuyerOrder.fromJson(_json())])..failCancel = true;
      final controller = BuyerOrderController(repository: repo, accessToken: () => 'tok');
      await controller.load();
      repo.orders = [BuyerOrder.fromJson(_json(status: 'accepted'))];

      final ok = await controller.cancel(id);

      expect(ok, isFalse);
      expect(controller.cancelFailed, isTrue);
      expect(controller.orders.single.status, BuyerOrderStatus.accepted);
    });

    test('clear forgets everything', () async {
      final repo = _Repo([BuyerOrder.fromJson(_json())]);
      final controller = BuyerOrderController(repository: repo, accessToken: () => 'tok');
      await controller.load();

      controller.clear();

      expect(controller.orders, isEmpty);
    });
  });

  group('MyOrdersPage', () {
    testWidgets('shows shop, items, total and status', (tester) async {
      final controller = BuyerOrderController(
        repository: _Repo([
          BuyerOrder.fromJson(_json()),
          BuyerOrder.fromJson(
            _json(id: 'ffff0000-0000-0000-0000-000000000002', status: 'accepted', quantity: 1),
          ),
        ]),
        accessToken: () => 'tok',
      );

      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();

      expect(find.text('My orders'), findsOneWidget);
      expect(find.text('Namuna — Baraka Market'), findsNWidgets(2));
      expect(find.text('Namuna — qishloq noni × 2'), findsOneWidget);
      expect(find.textContaining('Total: 16,000 so‘m'), findsOneWidget);
      expect(find.text('Waiting for the store'), findsOneWidget);
      expect(find.text('Accepted by the store'), findsOneWidget);
      expect(find.text('Cancel order'), findsOneWidget);
    });

    testWidgets('accepted orders show ready and received steps', (tester) async {
      final controller = BuyerOrderController(
        repository: _Repo([
          BuyerOrder.fromJson(_json(status: 'accepted', fulfillment: 'ready')),
          BuyerOrder.fromJson(
            _json(
              id: 'ffff0000-0000-0000-0000-000000000002',
              status: 'accepted',
              fulfillment: 'fulfilled',
            ),
          ),
        ]),
        accessToken: () => 'tok',
      );

      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();

      expect(find.text('Ready — you can pick it up'), findsOneWidget);
      expect(find.text('Received'), findsOneWidget);
      expect(find.text('Accepted by the store'), findsNothing);
      expect(find.text('Cancel order'), findsNothing);
    });

    testWidgets('a delivery is never called ready for pickup', (tester) async {
      Map<String, dynamic> delivery(String id, String step) => {
            ..._json(id: id, status: 'accepted', fulfillment: step),
            'fulfillment_type': 'delivery',
            'delivery_address': {
              'latitude': 41.3,
              'longitude': 69.2,
              'street': 'Navoiy',
              'house': '12',
            },
          };
      final controller = BuyerOrderController(
        repository: _Repo([
          BuyerOrder.fromJson(delivery('a1', 'ready')),
          BuyerOrder.fromJson(delivery('b2', 'out_for_delivery')),
        ]),
        accessToken: () => 'tok',
      );
      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();
      expect(find.text('Ready — it will leave soon'), findsOneWidget);
      expect(find.text('On its way'), findsOneWidget);
      expect(find.text('Ready — you can pick it up'), findsNothing);
      expect(find.textContaining('Navoiy 12'), findsNWidgets(2));
    });

    testWidgets('cancel asks first, then shows cancelled', (tester) async {
      final repo = _Repo([BuyerOrder.fromJson(_json())]);
      final controller = BuyerOrderController(repository: repo, accessToken: () => 'tok');

      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel order'));
      await tester.pumpAndSettle();

      expect(find.text('Cancel this order?'), findsOneWidget);
      await tester.tap(find.text('Keep order'));
      await tester.pumpAndSettle();
      expect(repo.cancelled, isEmpty);

      await tester.tap(find.text('Cancel order'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Cancel order'));
      await tester.pumpAndSettle();

      expect(repo.cancelled, hasLength(1));
      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.text('Cancel order'), findsNothing);
    });

    testWidgets('empty list explains where orders appear', (tester) async {
      final controller = BuyerOrderController(repository: _Repo([]), accessToken: () => 'tok');

      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();

      expect(find.text('No orders yet'), findsOneWidget);
    });

    testWidgets('signed out asks to sign in', (tester) async {
      final controller = BuyerOrderController(repository: _Repo([]), accessToken: () => null);

      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();

      expect(find.text('Sign in to see your orders.'), findsOneWidget);
    });

    testWidgets('load failure offers a retry', (tester) async {
      final controller = BuyerOrderController(
        repository: _Repo([])..failList = true,
        accessToken: () => 'tok',
      );

      await tester.pumpWidget(_host(controller));
      await tester.pumpAndSettle();

      expect(find.text('Could not load your orders. Try again.'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Refresh'), findsOneWidget);
    });

    testWidgets('Uzbek labels', (tester) async {
      final controller = BuyerOrderController(
        repository: _Repo([BuyerOrder.fromJson(_json())]),
        accessToken: () => 'tok',
      );

      await tester.pumpWidget(MaterialApp(
        locale: const Locale('uz'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: MyOrdersPage(controller: controller),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Buyurtmalarim'), findsOneWidget);
      expect(find.text('Do‘kon javobini kutyapti'), findsOneWidget);
      expect(find.text('Buyurtmani bekor qilish'), findsOneWidget);
    });
  });
}
