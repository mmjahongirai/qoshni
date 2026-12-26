import 'package:flutter/foundation.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/features/shops/shop.dart';
import 'package:qoshni/features/shops/shop_api.dart';

typedef ShopListFetch = Future<ShopPage> Function(
  ShopQuery query, {
  int limit,
  int offset,
});

/// One list of shops on the screen, loaded page by page.
class ShopListController extends ChangeNotifier {
  ShopListController(this._fetch, {this.pageSize = 20});

  final ShopListFetch _fetch;
  final int pageSize;

  ShopQuery _query = const ShopQuery();
  List<Shop> _shops = const [];
  bool _loaded = false;
  bool _loading = false;
  bool _failed = false;
  bool _hasMore = false;
  bool _disposed = false;
  int _request = 0;

  List<Shop> get shops => _shops;

  /// False until the server has answered once for the current query.
  bool get loaded => _loaded;
  bool get loading => _loading;
  bool get failed => _failed;
  bool get hasMore => _hasMore;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Starts over with [query]; the shops of the old one are dropped.
  Future<void> load(ShopQuery query) {
    _query = query;
    _shops = const [];
    _loaded = false;
    _hasMore = false;
    return _next();
  }

  Future<void> retry() => _next();

  Future<void> loadMore() async {
    if (_hasMore && !_loading) {
      await _next();
    }
  }

  Future<void> _next() async {
    final request = ++_request;
    _loading = true;
    _failed = false;
    notifyListeners();
    ShopPage? page;
    try {
      page = await _fetch(_query, limit: pageSize, offset: _shops.length);
    } on ApiFailure {
      page = null;
    }
    // A newer query has taken over.
    if (_disposed || request != _request) {
      return;
    }
    _loading = false;
    _failed = page == null;
    if (page != null) {
      _loaded = true;
      _hasMore = page.hasMore;
      final known = {for (final shop in _shops) shop.stableId};
      _shops = [
        ..._shops,
        for (final shop in page.shops)
          if (known.add(shop.stableId)) shop,
      ];
    }
    notifyListeners();
  }
}
