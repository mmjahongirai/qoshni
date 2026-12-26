import 'package:flutter/foundation.dart';

/// Shops the buyer marked, by server id. Oldest first.
class FavoritesController extends ChangeNotifier {
  final List<String> _shopIds = [];

  List<String> get shopIds => List.unmodifiable(_shopIds);

  bool isFavorite(String shopId) => _shopIds.contains(shopId);

  /// Puts shops marked in an earlier run before the ones marked in this one.
  void restore(List<String> shopIds) {
    final saved = {...shopIds}..removeAll(_shopIds);
    if (saved.isEmpty) {
      return;
    }
    _shopIds.insertAll(0, saved);
    notifyListeners();
  }

  void toggleFavorite(String shopId) {
    if (!_shopIds.remove(shopId)) {
      _shopIds.add(shopId);
    }
    notifyListeners();
  }
}
