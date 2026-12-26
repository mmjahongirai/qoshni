import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_pricing_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_limits.dart';
import 'package:qoshni/features/checkout/domain/qoshni_universal_cart.dart';

import 'cart_fixtures.dart';

void main() {
  final pricing = QoshniCheckoutPricingService();
  final cartService = QoshniCartService();

  test('integer line subtotals and total in UZS som', () {
    cartService.put(bread);
    cartService.setQuantity(
      cartService.lineOrder.single,
      3,
    );

    final result = pricing.quoteCart(
      cart: cartService.cart,
    );
    expect(result.quote, isNotNull);
    expect(result.quote!.currencyCode, kQoshniCheckoutCurrencyUzs);
    expect(result.quote!.lines.single.lineSubtotalSom, 8000 * 3);
    expect(result.quote!.totalSom, 8000 * 3);
    expect(result.quote!.discountSom, 0);
    expect(result.quote!.taxSom, 0);
    expect(result.quote!.deliveryFeeSom, 0);
  });

  test('client submitted total is not authoritative', () {
    cartService.clear();
    cartService.put(bread);
    final result = pricing.quoteCart(
      cart: cartService.cart,
      clientSubmittedTotalSom: 1,
    );
    expect(result.quote!.totalSom, 8000);
    expect(
      pricing.clientTotalMatchesQuote(
        clientTotalSom: 1,
        quote: result.quote!,
      ),
      isFalse,
    );
  });

  test('rejects negative client total', () {
    final result = pricing.quoteCart(
      cart: QoshniUniversalCart.empty(),
      clientSubmittedTotalSom: -1,
    );
    expect(result.kind.name, 'invalidClientTotalIgnored');
  });

  test('snapshot stable when cart revision captured', () {
    cartService.clear();
    cartService.put(bread);
    final first = pricing.quoteCart(
      cart: cartService.cart,
    ).quote!;
    cartService.incrementQuantity(cartService.lineOrder.single);
    final second = pricing.quoteCart(
      cart: cartService.cart,
    ).quote!;
    expect(first.cartRevision, isNot(second.cartRevision));
    expect(first.totalSom, 8000);
    expect(second.totalSom, 16000);
  });
}
