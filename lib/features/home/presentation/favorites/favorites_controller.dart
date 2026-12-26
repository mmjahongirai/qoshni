import 'package:flutter/foundation.dart';

/// Shops the buyer marked, by server id. Kept until the app is closed.
class FavoritesController extends ChangeNotifier {
  final List<String> _shopIds = [];

  List<String> get shopIds => List.unmodifiable(_shopIds);

  bool isFavorite(String shopId) => _shopIds.contains(shopId);

  void toggleFavorite(String shopId) {
    if (!_shopIds.remove(shopId)) {
      _shopIds.add(shopId);
    }
    notifyListeners();
  }
}
