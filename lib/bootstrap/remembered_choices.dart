import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/localization/locale_controller.dart';
import 'package:qoshni/core/theme/theme_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_item.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_line_reference.dart';
import 'package:qoshni/features/home/presentation/favorites/favorites_controller.dart';

/// Keeps the cart, favourite shops, language and theme on this device.
///
/// Nothing here is sent anywhere. A storage error never stops the app: the
/// choices then last until it is closed.
class RememberedChoices {
  RememberedChoices({
    required this._cart,
    required this._favorites,
    required this._locale,
    required this._theme,
    this._storage = const FlutterSecureStorage(),
  });

  static const storageKey = 'qoshni.choices';

  final QoshniCartService _cart;
  final FavoritesController _favorites;
  final LocaleController _locale;
  final ThemeController _theme;
  final FlutterSecureStorage _storage;

  bool _changed = false;
  bool _writing = false;

  /// Brings the choices back, then saves every change to them.
  ///
  /// What the person chose while this was still reading wins.
  Future<void> restore() async {
    try {
      final saved = await _storage.read(key: storageKey);
      if (saved != null) {
        _apply(jsonDecode(saved) as Map<String, dynamic>);
      }
    } on Object catch (error) {
      debugPrint('Choices not restored: ${error.runtimeType}');
    }
    Listenable.merge([_cart, _favorites, _locale, _theme]).addListener(_save);
  }

  void _apply(Map<String, dynamic> saved) {
    final language = saved['language'];
    if (_locale.locale == null &&
        AppLocalizations.supportedLocales.any((l) => l.languageCode == language)) {
      _locale.setLocale(Locale(language as String));
    }
    final theme = ThemeMode.values.asNameMap()[saved['theme']];
    if (_theme.themeMode == ThemeMode.system && theme != null) {
      _theme.setThemeMode(theme);
    }
    _favorites.restore((saved['favorites'] as List).cast<String>().toList());
    for (final line in (saved['cart'] as List).cast<Map<String, dynamic>>()) {
      final reference = QoshniCartLineReference(
        businessStableId: line['business'] as String,
        catalogItemStableId: line['item'] as String,
      );
      if (_cart.quantityFor(reference) > 0) {
        continue;
      }
      // The cart refuses a bad quantity or a second shop itself.
      _cart.addLine(
        reference: reference,
        product: QoshniCartProduct(
          title: line['title'] as String,
          businessTitle: line['business_title'] as String,
          unitPriceSom: line['price'] as int,
          isService: line['service'] as bool,
          photoUrl: line['photo'] as String?,
        ),
        quantityDelta: line['quantity'] as int,
      );
    }
  }

  Map<String, dynamic> _snapshot() => {
        'language': _locale.locale?.languageCode,
        'theme': _theme.themeMode.name,
        'favorites': _favorites.shopIds,
        'cart': [
          for (final line in _cart.cart.linesInOrder)
            {
              'business': line.reference.businessStableId,
              'item': line.reference.catalogItemStableId,
              'title': line.product.title,
              'business_title': line.product.businessTitle,
              'price': line.product.unitPriceSom,
              'service': line.product.isService,
              'photo': line.product.photoUrl,
              'quantity': line.quantity,
            },
        ],
      };

  /// One write at a time, so an older one never lands last.
  Future<void> _save() async {
    _changed = true;
    if (_writing) {
      return;
    }
    _writing = true;
    try {
      while (_changed) {
        _changed = false;
        await _storage.write(key: storageKey, value: jsonEncode(_snapshot()));
      }
    } on Object catch (error) {
      debugPrint('Choices not saved: ${error.runtimeType}');
    } finally {
      _writing = false;
    }
  }
}
