import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/logging/app_logger.dart';
import 'package:qoshni/core/network/api_client.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_address_section.dart';
import 'package:qoshni/features/location/application/qoshni_saved_places_controller.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/location/domain/qoshni_geo_coordinates.dart';
import 'package:qoshni/features/location/presentation/address_editor_page.dart';
import 'package:qoshni/features/location/presentation/map_point_field.dart';

const _config = AppConfig(
  environment: AppEnvironment.development,
  appName: 'test',
  apiBaseUrl: 'https://api.example.test',
  enableLogging: false,
  enableBusinessProfileSamples: false,
  enableBusinessOfferingSamples: false,
  enableRemoteSearchDiscovery: false,
);

class _Auth extends ChangeNotifier implements AuthController {
  _Auth(this.userId);

  @override
  String? userId;

  @override
  String? get accessToken => userId == null ? null : 'token-$userId';

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// Keeps places per access token, like the server.
class _Server extends Interceptor {
  final Map<String, List<Map<String, dynamic>>> places = {};
  final List<String> calls = [];
  bool fails = false;
  int _next = 1;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    calls.add('${options.method} ${options.path}');
    if (fails) {
      handler.reject(DioException(requestOptions: options));
      return;
    }
    final mine =
        places.putIfAbsent('${options.headers['Authorization']}', () => []);
    final id = options.path.split('/').last;
    Object? answer;
    switch (options.method) {
      case 'GET':
        answer = [...mine];
      case 'POST':
        final place = {
          ...options.data as Map<String, dynamic>,
          'place_id': 'p$_next',
          'id': 'p${_next++}',
        };
        mine.insert(0, place);
        answer = place;
      case 'PATCH':
        final place = mine.firstWhere((place) => place['id'] == id)
          ..addAll(options.data as Map<String, dynamic>);
        answer = place;
      case 'DELETE':
        mine.removeWhere((place) => place['id'] == id);
    }
    handler.resolve(
      Response(requestOptions: options, statusCode: 200, data: answer),
    );
  }
}

(QoshniSavedPlacesController, _Server) _setUp(_Auth auth) {
  final server = _Server();
  final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
    ..interceptors.add(server);
  return (
    QoshniSavedPlacesController(
      config: _config,
      authController: auth,
      apiClient:
          ApiClient(config: _config, logger: AppLogger(_config), dio: dio),
    ),
    server,
  );
}

Widget _app(Widget home) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: home,
    );

Future<void> _type(WidgetTester tester, String key, String text) async {
  await tester.enterText(find.byKey(ValueKey(key)), text);
}

Future<void> _tap(WidgetTester tester, String key) async {
  final target = find.byKey(ValueKey(key));
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

void main() {
  final point = QoshniGeoCoordinates.create(latitude: 41.3, longitude: 69.2);

  test('a pasted point is read, anything else is refused', () {
    expect(parseMapPoint(' 41.311081, 69.240562 ')?.latitude, 41.311081);
    expect(parseMapPoint('41.3 69.2')?.longitude, 69.2);
    for (final text in ['', '41.3', '141.3, 69.2', 'Navoiy 12', '1,2,3']) {
      expect(parseMapPoint(text), isNull, reason: text);
    }
  });

  test('blank parts are sent as null so an edit clears them', () {
    final json = AddressParts.of({
      AddressPart.street: ' Navoiy ',
      AddressPart.house: '  ',
    }).toJson();
    expect(json['street'], 'Navoiy');
    expect(json.containsKey('house'), isTrue);
    expect(json['house'], isNull);
  });

  test('places of one account are not kept for the next', () async {
    final auth = _Auth('a');
    final (controller, _) = _setUp(auth);
    expect(
      await controller.saveAddress(
        label: 'Home',
        coordinates: point,
        address: const AddressParts(),
      ),
      isTrue,
    );
    expect(controller.selected?.label, 'Home');
    auth.userId = 'b';
    await controller.refresh();
    expect(controller.selected, isNull);
    auth.userId = 'a';
    await controller.refresh();
    expect(controller.selected?.label, 'Home');
  });

  testWidgets('a guest is asked to sign in instead', (tester) async {
    final (controller, _) = _setUp(_Auth(null));
    await tester.pumpWidget(
      _app(Scaffold(body: CheckoutAddressSection(controller: controller))),
    );
    expect(find.text('Sign in to choose an address.'), findsOneWidget);
    expect(find.byKey(const ValueKey('checkout-address-add')), findsNothing);
  });

  testWidgets('an address is added, changed, chosen and deleted',
      (tester) async {
    final (controller, server) = _setUp(_Auth('a'));
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: ListenableBuilder(
            listenable: controller,
            builder: (_, _) => SingleChildScrollView(
              child: CheckoutAddressSection(controller: controller),
            ),
          ),
        ),
      ),
    );
    await _tap(tester, 'checkout-address-add');
    await _tap(tester, 'address-save');
    expect(find.text('A point on the map is needed'), findsOneWidget);
    expect(find.text('Enter a street or a landmark'), findsOneWidget);
    expect(find.text('Enter a phone number'), findsOneWidget);
    expect(server.calls, isEmpty);

    await _type(tester, 'map-point', '41.311081, 69.240562');
    await _type(tester, 'address-street', 'Navoiy');
    await _type(tester, 'address-house', '12');
    await _type(tester, 'address-contact_phone', '+998 90 000 00 00');
    server.fails = true;
    await _tap(tester, 'address-save');
    expect(find.text('The change was not saved. Try again.'), findsOneWidget);
    server.fails = false;
    await _tap(tester, 'address-save');
    expect(find.text('Navoiy 12'), findsOneWidget);
    expect(controller.selected?.address[AddressPart.contactPhone],
        '+998 90 000 00 00');

    await tester.tap(find.byTooltip('Edit address'));
    await tester.pumpAndSettle();
    await _type(tester, 'address-house', '');
    await _type(tester, 'address-entrance', '3');
    await _tap(tester, 'address-save');
    expect(find.text('Navoiy · entrance 3'), findsOneWidget);

    unawaited(
      controller.saveAddress(
        label: 'Work',
        coordinates: point,
        address: const AddressParts(),
      ),
    );
    await tester.pumpAndSettle();
    expect(controller.selected?.label, 'Work');
    await _tap(tester, 'checkout-address-p1');
    expect(controller.selected?.label, 'Home');

    await tester.tap(find.byTooltip('Edit address').last);
    await tester.pumpAndSettle();
    await _tap(tester, 'address-delete');
    await _tap(tester, 'address-delete-confirm');
    expect(find.byKey(const ValueKey('checkout-address-p1')), findsNothing);
    expect(controller.selected?.label, 'Work');
  });

  testWidgets('the point comes from the device, or says why not',
      (tester) async {
    QoshniGeoCoordinates? device;
    final (controller, _) = _setUp(_Auth('a'));
    await tester.pumpWidget(
      _app(
        AddressEditorPage(
          controller: controller,
          readDevice: () async => device,
        ),
      ),
    );
    await _tap(tester, 'map-point-device');
    expect(find.textContaining('could not be read'), findsOneWidget);
    device = point;
    await _tap(tester, 'map-point-device');
    expect(find.text('41.300000, 69.200000'), findsOneWidget);
    expect(find.textContaining('could not be read'), findsNothing);
  });
}
