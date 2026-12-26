import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/bootstrap/remembered_choices.dart';
import 'package:qoshni/core/localization/locale_controller.dart';
import 'package:qoshni/core/theme/theme_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_item.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_line_reference.dart';
import 'package:qoshni/features/home/presentation/favorites/favorites_controller.dart';

const _bread = QoshniCartLineReference(
  businessStableId: 'shop-1',
  catalogItemStableId: 'bread',
);
const _breadProduct = QoshniCartProduct(
  title: 'Bread',
  businessTitle: 'Bakery',
  unitPriceSom: 8000,
  photoUrl: 'https://example.test/bread.jpg',
);

/// One run of the app.
class _Run {
  final cart = QoshniCartService();
  final favorites = FavoritesController();
  final locale = LocaleController();
  final theme = ThemeController();

  Future<void> start() => RememberedChoices(
        cart: cart,
        favorites: favorites,
        locale: locale,
        theme: theme,
      ).restore();
}

void _saved(Object? value) => FlutterSecureStorage.setMockInitialValues({
      if (value != null)
        RememberedChoices.storageKey: value is String ? value : jsonEncode(value),
    });

Map<String, dynamic> _line(String shop, String item, {Object quantity = 1}) => {
      'business': shop,
      'item': item,
      'title': item,
      'business_title': shop,
      'price': 1000,
      'service': false,
      'photo': null,
      'quantity': quantity,
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('everything chosen is there after a restart', () async {
    _saved(null);
    final first = _Run();
    await first.start();
    first.cart.addLine(reference: _bread, product: _breadProduct, quantityDelta: 2);
    first.cart.incrementQuantity(_bread);
    first.favorites
      ..toggleFavorite('shop-1')
      ..toggleFavorite('shop-2')
      ..toggleFavorite('shop-1');
    first.locale.setLocale(const Locale('ru'));
    first.theme.setThemeMode(ThemeMode.dark);
    await pumpEventQueue();

    final second = _Run();
    await second.start();
    final line = second.cart.cart.linesInOrder.single;
    expect(line.reference, _bread);
    expect(line.quantity, 3);
    expect(line.product.title, 'Bread');
    expect(line.product.businessTitle, 'Bakery');
    expect(line.product.unitPriceSom, 8000);
    expect(line.product.photoUrl, _breadProduct.photoUrl);
    expect(second.favorites.shopIds, ['shop-2']);
    expect(second.locale.locale, const Locale('ru'));
    expect(second.theme.themeMode, ThemeMode.dark);

    // An ordered cart does not come back.
    second.cart.clear();
    await pumpEventQueue();
    final third = _Run();
    await third.start();
    expect(third.cart.isEmpty, isTrue);
    expect(third.favorites.shopIds, ['shop-2']);
  });

  test('a choice made while the storage was read wins', () async {
    _saved({
      'language': 'ru',
      'theme': 'dark',
      'favorites': ['old', 'new'],
      'cart': [_line('shop-9', 'milk')],
    });
    final run = _Run();
    final reading = run.start();
    run.cart.addLine(reference: _bread, product: _breadProduct);
    run.favorites.toggleFavorite('new');
    run.locale.setLocale(const Locale('en'));
    run.theme.setThemeMode(ThemeMode.light);
    await reading;
    expect(run.cart.cart.linesInOrder.single.reference, _bread);
    expect(run.favorites.shopIds, ['old', 'new']);
    expect(run.locale.locale, const Locale('en'));
    expect(run.theme.themeMode, ThemeMode.light);
  });

  test('saved data the cart would refuse is left out', () async {
    _saved({
      'language': 'fr',
      'theme': 'pink',
      'favorites': <String>[],
      'cart': [
        _line('shop-1', 'a'),
        _line('shop-1', 'b', quantity: 100000),
        _line('shop-1', 'c', quantity: -1),
        _line('shop-2', 'd'),
      ],
    });
    final run = _Run();
    await run.start();
    expect(
      [for (final l in run.cart.cart.linesInOrder) l.reference.catalogItemStableId],
      ['a'],
    );
    expect(run.locale.locale, isNull);
    expect(run.theme.themeMode, ThemeMode.system);
  });

  for (final broken in ['not json', '[]', '{"favorites": 1}']) {
    test('unreadable data does not stop the app: $broken', () async {
      _saved(broken);
      final run = _Run();
      await run.start();
      run.favorites.toggleFavorite('shop-1');
      await pumpEventQueue();
      final next = _Run();
      await next.start();
      expect(next.favorites.shopIds, ['shop-1']);
    });
  }
}
