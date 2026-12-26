import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/home/presentation/pages/checkout_page.dart';

import 'cart_fixtures.dart';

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
    getIt<QoshniCartService>().put(bread);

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

    // Nobody is signed in, so the order button gives way to signing in.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('checkout-sign-in')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.byKey(const ValueKey('checkout-server-order-send')),
      findsNothing,
    );
  });
}
