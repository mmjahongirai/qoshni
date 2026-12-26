import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/home/presentation/widgets/service_category_grid.dart';

void main() {
  const categories = ServiceCategoryId.values;

  test('serviceCategoryCrossAxisCount uses two columns on narrow widths', () {
    expect(serviceCategoryCrossAxisCount(400), 2);
    expect(serviceCategoryCrossAxisCount(519), 2);
    expect(serviceCategoryCrossAxisCount(520), 3);
    expect(serviceCategoryCrossAxisCount(760), 3);
  });

  testWidgets('ServiceCategoryGrid renders every category label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: MediaQuery(
          data: const MediaQueryData(size: Size(390, 844)),
          child: Scaffold(
            body: ServiceCategoryGrid(
              categories: categories,
              onCategorySelected: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = lookupAppLocalizations(const Locale('en'));
    for (final category in categories) {
      expect(find.text(serviceCategoryLabel(category, l10n)), findsOneWidget);
    }
  });

  testWidgets('ServiceCategoryGrid uses compact tile height on phone width', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: MediaQuery(
          data: const MediaQueryData(size: Size(390, 844)),
          child: Scaffold(
            body: ServiceCategoryGrid(
              categories: categories,
              onCategorySelected: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final firstTile = tester.getSize(find.text('Groceries'));
    expect(firstTile.height, lessThan(96));
  });
}
