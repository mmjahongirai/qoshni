import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_price_controller.dart';
import 'package:qoshni/features/checkout/data/checkout_quote_dtos.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/checkout/domain/qoshni_delivery_target.dart';
import 'package:qoshni/features/checkout/domain/qoshni_price_quote.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_price.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_price_summary.dart';

const _pickup = QoshniCheckoutFulfillmentType.pickup;

const _line = QoshniPriceLineSnapshot(
  businessStableId: 'shop',
  catalogItemStableId: 'bread',
  titleSnapshot: 'Bread',
  businessTitleSnapshot: 'Shop',
  quantity: 1,
  unitPriceSom: 8000,
  lineSubtotalSom: 8000,
  currencyCode: 'UZS',
  isDemoPricing: true,
);

QoshniServerPrice _price(int total, {int discount = 0, int? minimum, bool meets = true}) =>
    QoshniServerPrice(
      subtotalMinor: total + discount,
      discountMinor: discount,
      totalMinor: total,
      minimumOrderMinor: minimum,
      meetsMinimum: meets,
    );

void main() {
  test('an answer without the new fields still has a price', () {
    final price = QoshniServerPrice.fromJson({'total_minor': 8000});
    expect(price.subtotalMinor, 8000);
    expect(price.discountMinor, 0);
    expect(price.meetsMinimum, isTrue);
  });

  test('the quote carries its price', () {
    final quote = CheckoutQuoteIssueResponseDto.fromJson({
      'quote_id': 'q',
      'pricing_revision': 1,
      'expires_at': '2027-01-01T00:00:00Z',
      'currency_code': 'UZS',
      'subtotal_minor': 8000,
      'discount_minor': 800,
      'total_minor': 7200,
    }).toServerCheckoutQuote();
    expect(quote.price?.discountMinor, 800);
    expect(quote.price?.totalMinor, 7200);
  });

  test('a total the buyer has not seen needs another tap', () async {
    final controller =
        QoshniCheckoutPriceController(fetch: (_, _, _) async => _price(8000));
    await controller.load([_line], _pickup);
    expect(controller.confirmSeen(_price(8000)), isTrue);
    expect(controller.confirmSeen(_price(7200, discount: 800)), isFalse);
    expect(controller.price?.totalMinor, 7200);
    expect(controller.confirmSeen(_price(7200, discount: 800)), isTrue);
  });

  test('an unknown price leaves the decision to the server', () async {
    final controller =
        QoshniCheckoutPriceController(fetch: (_, _, _) async => null);
    await controller.load([_line], _pickup);
    expect(controller.canOrder, isTrue);
    expect(controller.confirmSeen(_price(8000)), isFalse);
    expect(controller.confirmSeen(_price(8000)), isTrue);
  });

  test('a late answer for an older cart is ignored', () async {
    final slow = Completer<QoshniServerPrice?>();
    var calls = 0;
    final controller = QoshniCheckoutPriceController(
      fetch: (_, _, _) =>
          calls++ == 0 ? slow.future : Future.value(_price(2)),
    );
    final first = controller.load([_line], _pickup);
    expect(controller.canOrder, isFalse);
    await controller.load([_line], _pickup);
    slow.complete(_price(1));
    await first;
    expect(controller.price?.totalMinor, 2);
    await controller.load([], _pickup);
    expect(controller.price, isNull);
    expect(controller.loading, isFalse);
  });

  test('the price is asked for the chosen address and branch', () async {
    QoshniDeliveryTarget? asked;
    final controller = QoshniCheckoutPriceController(
      fetch: (_, _, target) async {
        asked = target;
        return _price(1);
      },
    );
    await controller.load(
      [_line],
      QoshniCheckoutFulfillmentType.delivery,
      const QoshniDeliveryTarget(savedPlaceId: 'home', branchId: 'b'),
    );
    expect(asked?.toJson(), {'saved_place_id': 'home', 'branch_id': 'b'});
  });

  testWidgets('each delivery problem is named and stops the order',
      (tester) async {
    for (final (code, text) in [
      ('address_required', 'Add or choose a delivery address.'),
      (
        'out_of_delivery_area',
        'The shop does not deliver this far. Choose another address or pickup.',
      ),
    ]) {
      final controller = QoshniCheckoutPriceController(
        fetch: (_, _, _) async => QoshniServerPrice.fromJson({
          'total_minor': 8000,
          'delivery_available': false,
          'delivery_problem': code,
        }),
      );
      await controller.load([_line], QoshniCheckoutFulfillmentType.delivery);
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(code),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: Scaffold(body: CheckoutPriceSummary(controller: controller)),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(text), findsOneWidget);
      expect(controller.canOrder, isFalse);
    }
  });

  testWidgets('shows the discount and why a small order is refused',
      (tester) async {
    final controller = QoshniCheckoutPriceController(
      fetch: (_, _, _) async =>
          _price(7200, discount: 800, minimum: 50000, meets: false),
    );
    await controller.load([_line], _pickup);
    expect(controller.canOrder, isFalse);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: CheckoutPriceSummary(controller: controller)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('8,000 so‘m'), findsOneWidget);
    expect(find.text('−800 so‘m'), findsOneWidget);
    expect(find.text('7,200 so‘m'), findsOneWidget);
    expect(
      find.text('This shop takes orders from 50,000 so‘m.'),
      findsOneWidget,
    );
  });

  Future<QoshniCheckoutPriceController> pumpDelivery(
    WidgetTester tester,
    Map<String, dynamic> answer,
  ) async {
    final controller = QoshniCheckoutPriceController(
      fetch: (_, _, _) async => QoshniServerPrice.fromJson(answer),
    );
    await controller.load([_line], QoshniCheckoutFulfillmentType.delivery);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: CheckoutPriceSummary(controller: controller)),
      ),
    );
    await tester.pumpAndSettle();
    return controller;
  }

  testWidgets('shows the delivery fee', (tester) async {
    final controller = await pumpDelivery(tester, {
      'subtotal_minor': 8000,
      'delivery_fee_minor': 1500,
      'total_minor': 9500,
    });
    expect(controller.canOrder, isTrue);
    expect(find.text('8,000 so‘m'), findsOneWidget);
    expect(find.text('1,500 so‘m'), findsOneWidget);
    expect(find.text('9,500 so‘m'), findsOneWidget);
  });

  testWidgets('free delivery is said in words', (tester) async {
    await pumpDelivery(tester, {'total_minor': 8000});
    expect(find.text('Free'), findsOneWidget);
  });

  testWidgets('a shop that does not deliver cannot be ordered from',
      (tester) async {
    final controller = await pumpDelivery(
      tester,
      {'total_minor': 8000, 'delivery_available': false},
    );
    expect(controller.canOrder, isFalse);
    expect(
      find.byKey(const ValueKey('checkout-delivery-unavailable')),
      findsOneWidget,
    );
    expect(find.text('Free'), findsNothing);
  });
}
