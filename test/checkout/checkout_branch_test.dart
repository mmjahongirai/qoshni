import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/localization/generated/app_localizations_uz.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_branch_controller.dart';
import 'package:qoshni/features/checkout/data/checkout_quote_dtos.dart';
import 'package:qoshni/features/checkout/domain/qoshni_branch_availability.dart';
import 'package:qoshni/features/checkout/domain/qoshni_delivery_target.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_checkout_quote.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_branch_section.dart';

Map<String, dynamic> _branch(
  String id, {
  bool? open,
  bool accepts = true,
  String? day,
  String? time,
  int? inDays,
}) =>
    {
      'branch_id': id,
      'name': 'Filial $id',
      'city': 'Toshkent',
      'address_text': 'Chilonzor 9',
      'landmark': null,
      'is_open_now': open,
      'accepts_orders': accepts,
      'next_open_day': day,
      'next_open_time': time,
      'next_open_in_days': inDays,
    };

QoshniBranchAvailability _available(
  List<Map<String, dynamic>> branches, {
  bool accepts = true,
}) =>
    QoshniBranchAvailability.fromJson({
      'accepts_orders': accepts,
      'branches': branches,
    });

QoshniCheckoutBranchController _controller(QoshniBranchAvailability? result) =>
    QoshniCheckoutBranchController(fetch: (_) async => result);

void main() {
  final l10n = AppLocalizationsUz();

  test('a shop without branches takes orders with no choice', () async {
    final controller = _controller(_available([]));
    await controller.load(['shop']);
    expect(controller.canOrder, isTrue);
    expect(controller.selected, isNull);
    expect(checkoutBranchBlocker(l10n, controller), isNull);
  });

  test('a single branch is chosen by itself', () async {
    final controller = _controller(_available([_branch('a', open: true)]));
    await controller.load(['shop', 'shop']);
    expect(controller.selected?.branchId, 'a');
    expect(controller.canOrder, isTrue);
  });

  test('several branches wait for a choice, which survives a refresh',
      () async {
    final controller = _controller(_available([_branch('a'), _branch('b')]));
    await controller.load(['shop']);
    expect(controller.canOrder, isFalse);
    expect(
      checkoutBranchBlocker(l10n, controller),
      l10n.checkoutBranchChoose,
    );
    controller.select('b');
    expect(controller.canOrder, isTrue);
    await controller.load(['shop']);
    expect(controller.selected?.branchId, 'b');
  });

  test('a closed shop blocks the order', () async {
    final controller = _controller(
      _available([_branch('a', open: false, accepts: false)], accepts: false),
    );
    await controller.load(['shop']);
    expect(controller.canOrder, isFalse);
    expect(
      checkoutBranchBlocker(l10n, controller),
      l10n.checkoutBranchAllClosed,
    );
  });

  test('unknown branches leave the decision to the server', () async {
    final controller = _controller(null);
    await controller.load(['shop']);
    expect(controller.canOrder, isTrue);
  });

  test('another shop forgets the choice and ignores a late answer', () async {
    final slow = Completer<QoshniBranchAvailability?>();
    final controller = QoshniCheckoutBranchController(
      fetch: (id) => id == 'slow'
          ? slow.future
          : Future.value(_available([_branch('fast')])),
    );
    final first = controller.load(['slow']);
    await controller.load(['fast-shop']);
    slow.complete(_available([_branch('late')]));
    await first;
    expect(controller.selected?.branchId, 'fast');
    await controller.load(['one', 'two']);
    expect(controller.availability, isNull);
    expect(controller.canOrder, isTrue);
  });

  test('the closed label says when the branch opens', () async {
    await initializeDateFormatting('uz');
    String? label(String? day, String? time, int? inDays) =>
        checkoutBranchStatusLabel(
          l10n,
          QoshniBranchOption.fromJson(
            _branch('a',
                open: false,
                accepts: false,
                day: day,
                time: time,
                inDays: inDays),
          ),
        );
    expect(label('2027-01-04', '09:00', 0), contains('Bugun soat 09:00'));
    expect(label('2027-01-05', '09:00', 1), contains('Ertaga soat 09:00'));
    expect(label('2027-01-08', '09:00', 4), contains('8'));
    expect(label(null, null, null), 'Vaqtincha yopiq');
  });

  test('the chosen branch is sent only when there is one', () {
    Map<String, dynamic> body(String? branchId) =>
        placeOrderRequestFromServerQuote(
          serverQuote:
              const QoshniServerCheckoutQuote(quoteId: 'q', pricingRevision: 1),
          fulfillmentType: 'pickup',
          checkoutCorrelationId: 'c',
          lines: const [],
          target: QoshniDeliveryTarget(branchId: branchId, savedPlaceId: 'home'),
        ).toJson();
    expect(body('b')['branch_id'], 'b');
    expect(body('b')['saved_place_id'], 'home');
    expect(body(null).containsKey('branch_id'), isFalse);
  });

  testWidgets('the buyer picks an open branch; a closed one cannot be tapped',
      (tester) async {
    final controller = _controller(
      _available([
        _branch('a', open: true),
        _branch('b',
            open: false,
            accepts: false,
            day: '2027-01-05',
            time: '09:00',
            inDays: 1),
      ]),
    );
    await controller.load(['shop']);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('uz'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Scaffold(
          body: SingleChildScrollView(
            child: ListenableBuilder(
              listenable: controller,
              builder: (_, _) => CheckoutBranchSection(controller: controller),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Hozir ochiq'), findsOneWidget);
    expect(find.text('Yopiq. Ertaga soat 09:00 da ochiladi'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('checkout-branch-b')));
    await tester.pumpAndSettle();
    expect(controller.selected, isNull);
    await tester.tap(find.byKey(const ValueKey('checkout-branch-a')));
    await tester.pumpAndSettle();
    expect(controller.selected?.branchId, 'a');
    expect(find.byIcon(Icons.radio_button_checked), findsOneWidget);
  });
}
