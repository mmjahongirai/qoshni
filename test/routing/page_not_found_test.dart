import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/app/app.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/locale_controller.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/pages/home_page.dart';
import 'package:qoshni/routing/app_router.dart';

void main() {
  tearDown(getIt.reset);

  testWidgets('an unknown address explains itself and leads home',
      (tester) async {
    await configureDependencies(
      AppConfig.forEnvironment(AppEnvironment.development),
    );
    getIt<LocaleController>().setLocale(const Locale('en'));
    await tester.pumpWidget(const QoshniApp());
    await tester.pumpAndSettle();

    getIt<AppRouter>().router.go('/business-center/catalog');
    await tester.pumpAndSettle();
    expect(find.text('This page does not exist'), findsOneWidget);
    expect(find.textContaining('GoException'), findsNothing);

    await tester.tap(find.text('Go to the home page'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
  });
}
