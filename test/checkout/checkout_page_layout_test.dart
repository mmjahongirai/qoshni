import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/cart/cart_controller.dart';
import 'package:qoshni/features/home/presentation/data/mock_business_id.dart';
import 'package:qoshni/features/home/presentation/data/mock_catalog_item_id.dart';
import 'package:qoshni/features/home/presentation/pages/checkout_page.dart';

void main() {
  testWidgets('on a phone the address is visible once delivery is chosen',
      (tester) async {
    tester.view.physicalSize = const Size(390, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await configureDependencies(
      AppConfig.forEnvironment(AppEnvironment.development),
    );
    addTearDown(getIt.reset);
    getIt<CartController>().addCatalogItem(
      l10n: lookupAppLocalizations(const Locale('en')),
      businessId: MockBusinessId.barakaMarket,
      catalogItemId: MockCatalogItemId.barakaFreshBread,
    );

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale('en'),
        home: CheckoutPage(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delivery'));
    await tester.pumpAndSettle();
    expect(find.text('Where to deliver').hitTestable(), findsOneWidget);

    final order = find.byKey(const ValueKey('checkout-server-order-send'));
    await tester.scrollUntilVisible(
      order,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(order, findsOneWidget);
  });
}
