import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/app/app.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/locale_controller.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/routing/app_router.dart';
import 'package:qoshni/routing/route_paths.dart';

const _config = AppConfig(
  environment: AppEnvironment.development,
  appName: 'test',
  apiBaseUrl: 'https://api.example.test',
  enableLogging: false,
);

Map<String, dynamic> _shopJson(String id, String title, {bool open = true}) => {
      'business_stable_id': id,
      'title': title,
      'service_category': 'groceries',
      'item_count': 1,
      'matched_items': <String>[],
      'cover': null,
      'review_count': 2,
      'average_rating': 4.5,
      'accepts_orders': open,
      'next_open_time': open ? null : '09:00',
      'next_open_in_days': open ? null : 1,
      'branch_count': 1,
      'city': 'Toshkent',
      'address_text': 'Navoiy 1',
      'latitude': 41.3,
      'longitude': 69.2,
      'distance_m': null,
    };

Map<String, dynamic> _itemJson(String id, String title, {int? stock = 5}) => {
      'catalog_item_stable_id': id,
      'offering_kind': 'product',
      'category_id': null,
      'title': title,
      'description': 'About $title',
      'unit_price_minor': 8000,
      'currency_code': 'UZS',
      'pricing_revision': 1,
      'available_quantity': stock,
      'images': <Object>[],
    };

/// Answers like the server does for two shops.
class _Server implements HttpClientAdapter {
  final shops = [
    _shopJson('business:1', 'Bakery'),
    _shopJson('business:2', 'Dairy', open: false),
  ];
  final items = {
    'business:1': [_itemJson('bread', 'Bread'), _itemJson('cake', 'Cake', stock: 0)],
    'business:2': [_itemJson('milk', 'Milk')],
  };
  final listQueries = <Map<String, List<String>>>[];
  bool down = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (down) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    final path = options.uri.pathSegments;
    if (options.uri.path.endsWith('/catalog/businesses')) {
      final query = options.uri.queryParametersAll;
      listQueries.add(query);
      final ids = query['business_id'];
      final text = query['q']?.single.toLowerCase();
      return _json({
        'businesses': [
          for (final shop in shops)
            if (ids == null || ids.contains(shop['business_stable_id']))
              if (text == null ||
                  (shop['title'] as String).toLowerCase().contains(text))
                shop,
        ],
        'has_more': false,
      });
    }
    final shop = path.length > 4 ? path[4] : '';
    if (path.last == 'items' && items.containsKey(shop)) {
      return _json({
        'business_stable_id': shop,
        'business_title': shops
            .firstWhere((s) => s['business_stable_id'] == shop)['title'],
        'items': items[shop],
      });
    }
    return _json({'detail': 'not found'}, 404);
  }

  ResponseBody _json(Object body, [int status = 200]) => ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

void main() {
  late _Server server;

  setUp(() async {
    await configureDependencies(_config);
    getIt<LocaleController>().setLocale(const Locale('en'));
    server = _Server();
    getIt<ApiClient>().dio.httpClientAdapter = server;
  });
  tearDown(getIt.reset);

  Future<void> open(WidgetTester tester, [String? path]) async {
    tester.view.physicalSize = const Size(500, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const QoshniApp());
    if (path != null) {
      getIt<AppRouter>().router.go(path);
    }
    await tester.pumpAndSettle();
    // The page under an opened one still waits for its own answers.
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('from the home page to the checkout with a real item',
      (tester) async {
    await open(tester);
    expect(find.text('Dairy'), findsOneWidget);
    expect(find.text('Closed. Opens tomorrow at 09:00'), findsOneWidget);

    await tap(tester, find.text('Bakery'));
    expect(find.text('Sold out'), findsOneWidget);
    await tap(tester, find.text('Bread'));
    expect(find.text('About Bread'), findsOneWidget);
    await tap(tester, find.byKey(const ValueKey('add-to-cart')));

    final line = getIt<QoshniCartService>().cart.linesInOrder.single;
    expect(line.reference.businessStableId, 'business:1');
    expect(line.reference.catalogItemStableId, 'bread');
    expect(line.product.businessTitle, 'Bakery');

    getIt<AppRouter>().router.go(RoutePaths.checkout);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('checkout-sign-in')), findsOneWidget);
  });

  testWidgets("another shop's item replaces the cart only after a yes",
      (tester) async {
    final cart = getIt<QoshniCartService>();
    await open(tester, '/business/business:1/catalog/bread');
    await tap(tester, find.byKey(const ValueKey('add-to-cart')));

    getIt<AppRouter>().router.go('/business/business:2/catalog/milk');
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(const ValueKey('add-to-cart')));
    expect(find.textContaining('“Bakery”'), findsOneWidget);
    await tap(tester, find.text('Cancel'));
    expect(cart.cart.businessStableId, 'business:1');

    await tap(tester, find.byKey(const ValueKey('add-to-cart')));
    await tap(tester, find.text('Replace'));
    expect(cart.cart.linesInOrder.single.product.title, 'Milk');
  });

  testWidgets('a sold out item cannot be added', (tester) async {
    await open(tester, '/business/business:1/catalog/cake');
    final button = tester.widget<FilledButton>(
      find.byKey(const ValueKey('add-to-cart')),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('an unknown shop is told apart from a lost connection',
      (tester) async {
    await open(tester, '/business/business:9');
    expect(find.text('Could not load the shops'), findsNothing);
    expect(find.byIcon(Icons.store_mall_directory_outlined), findsOneWidget);

    server.down = true;
    getIt<AppRouter>().router.go('/business/business:1');
    await tester.pumpAndSettle();
    expect(find.text('Could not load the shops'), findsOneWidget);
    server.down = false;
    await tap(tester, find.text('Try again'));
    expect(find.text('Bread'), findsOneWidget);
  });

  testWidgets('search asks once the typing stops', (tester) async {
    await open(tester, RoutePaths.search);
    server.listQueries.clear();
    await tester.enterText(find.byType(TextField), 'da');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField), 'dairy');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect([for (final query in server.listQueries) query['q']], [
      ['dairy'],
    ]);
    expect(find.text('Dairy'), findsOneWidget);
    expect(find.text('Bakery'), findsNothing);
  });

  testWidgets('a favourite shop is listed on its own page', (tester) async {
    await open(tester);
    await tap(
      tester,
      find.descendant(
        of: find.byKey(const ValueKey('shop-business:2')),
        matching: find.byIcon(Icons.favorite_border),
      ),
    );
    getIt<AppRouter>().router.go(RoutePaths.favorites);
    await tester.pumpAndSettle();
    expect(server.listQueries.last['business_id'], ['business:2']);
    expect(find.text('Dairy'), findsOneWidget);
    expect(find.text('Bakery'), findsNothing);
  });

  testWidgets('a category page asks for its own shops', (tester) async {
    await open(tester, '/category/groceries');
    expect(server.listQueries.last['category'], ['groceries']);
    expect(find.text('Bakery'), findsOneWidget);
    server.listQueries.clear();
    getIt<AppRouter>().router.go('/category/pharmacy');
    await tester.pumpAndSettle();
    expect(find.text('Bakery'), findsNothing);
  });
}
