import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/features/shops/shop.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_list_controller.dart';

Shop _shop(String id) => Shop(stableId: id, title: id);

void main() {
  test('pages are added once and a failed page can be tried again', () async {
    final offsets = <int>[];
    var fail = false;
    final list = ShopListController(
      (query, {limit = 20, offset = 0}) async {
        offsets.add(offset);
        if (fail) {
          throw const ApiFailure('offline');
        }
        return offset == 0
            ? ShopPage(shops: [_shop('a'), _shop('b')], hasMore: true)
            : ShopPage(shops: [_shop('b'), _shop('c')], hasMore: false);
      },
      pageSize: 2,
    );
    await list.load(const ShopQuery());
    fail = true;
    await list.loadMore();
    expect((list.failed, list.shops.length), (true, 2));
    fail = false;
    await list.retry();
    expect([for (final shop in list.shops) shop.stableId], ['a', 'b', 'c']);
    expect((list.failed, list.hasMore), (false, false));
    expect(offsets, [0, 2, 2]);
  });

  test('a late answer to an older question is ignored', () async {
    final answers = <String, Completer<ShopPage>>{};
    final list = ShopListController(
      (query, {limit = 20, offset = 0}) =>
          (answers[query.text] = Completer()).future,
    );
    final first = list.load(const ShopQuery(text: 'br'));
    final second = list.load(const ShopQuery(text: 'bread'));
    answers['bread']!.complete(ShopPage(shops: [_shop('new')], hasMore: false));
    await second;
    answers['br']!.complete(ShopPage(shops: [_shop('old')], hasMore: false));
    await first;
    expect(list.shops.single.stableId, 'new');
  });
}
