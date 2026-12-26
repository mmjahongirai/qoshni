import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_limits.dart';
import 'package:qoshni/features/checkout/domain/qoshni_universal_cart.dart';

import 'cart_fixtures.dart';

void main() {
  late QoshniCartService cart;

  setUp(() {
    cart = QoshniCartService();
  });

  test('add update remove lines', () {
    final result = cart.put(bread);
    expect(result, QoshniCartMutationResult.success);
    expect(cart.cart.totalUnitCount, 1);
    cart.incrementQuantity(cart.lineOrder.single);
    expect(cart.cart.totalUnitCount, 2);
    cart.decrementQuantity(cart.lineOrder.single);
    expect(cart.cart.totalUnitCount, 1);
    cart.removeLine(cart.lineOrder.single);
    expect(cart.isEmpty, isTrue);
  });

  test('rejects invalid quantity', () {
    cart.put(bread);
    final key = cart.lineOrder.single;
    final result = cart.setQuantity(key, kQoshniCartMaxLineQuantity + 1);
    expect(result, QoshniCartMutationResult.invalidQuantity);
  });

  test('cart revision increments and is distinct from order state', () {
    expect(cart.cart.revision, 0);
    cart.put(bread);
    expect(cart.revision, greaterThan(0));
  });

  test("another shop's item waits until the cart is emptied", () {
    cart.put(bread);
    expect(
      cart.put(plumbing, shop: 'shop-2'),
      QoshniCartMutationResult.otherBusiness,
    );
    expect(cart.cart.totalSom, 8000);
    cart.clear();
    expect(cart.put(plumbing, shop: 'shop-2'), QoshniCartMutationResult.success);
    expect(cart.cart.businessStableId, 'shop-2');
  });
}
