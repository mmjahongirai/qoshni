import 'package:qoshni/features/checkout/domain/qoshni_checkout_limits.dart';
import 'package:qoshni/features/checkout/domain/qoshni_price_quote.dart';
import 'package:qoshni/features/checkout/domain/qoshni_universal_cart.dart';

enum QoshniCheckoutPricingResultKind {
  success,
  emptyCart,
  invalidClientTotalIgnored,
  subtotalOverflow,
  negativeUnitPrice,
}

class QoshniCheckoutPricingResult {
  const QoshniCheckoutPricingResult.success(this.quote)
      : kind = QoshniCheckoutPricingResultKind.success,
        clientTotalIgnored = null;

  const QoshniCheckoutPricingResult.failure(
    this.kind, {
    this.clientTotalIgnored,
  }) : quote = null;

  final QoshniCheckoutPricingResultKind kind;
  final QoshniPriceQuote? quote;
  final int? clientTotalIgnored;
}

/// Adds up the cart from the prices the buyer saw. The server decides the
/// final price.
class QoshniCheckoutPricingService {
  QoshniCheckoutPricingResult quoteCart({
    required QoshniUniversalCart cart,
    int? clientSubmittedTotalSom,
  }) {
    if (clientSubmittedTotalSom != null && clientSubmittedTotalSom < 0) {
      return const QoshniCheckoutPricingResult.failure(
        QoshniCheckoutPricingResultKind.invalidClientTotalIgnored,
      );
    }

    final linesInOrder = cart.linesInOrder;
    if (linesInOrder.isEmpty) {
      return const QoshniCheckoutPricingResult.failure(
        QoshniCheckoutPricingResultKind.emptyCart,
      );
    }

    final snapshots = <QoshniPriceLineSnapshot>[];
    for (final item in linesInOrder) {
      final line = item.product;
      if (line.unitPriceSom < 0) {
        return const QoshniCheckoutPricingResult.failure(
          QoshniCheckoutPricingResultKind.negativeUnitPrice,
        );
      }
      final subtotal = item.subtotalSom;
      if (subtotal < 0 || subtotal > kQoshniCheckoutMaxLineSubtotalSom) {
        return const QoshniCheckoutPricingResult.failure(
          QoshniCheckoutPricingResultKind.subtotalOverflow,
        );
      }
      snapshots.add(
        QoshniPriceLineSnapshot(
          businessStableId: item.reference.businessStableId,
          catalogItemStableId: item.reference.catalogItemStableId,
          titleSnapshot: line.title,
          businessTitleSnapshot: line.businessTitle,
          quantity: item.quantity,
          unitPriceSom: line.unitPriceSom,
          lineSubtotalSom: subtotal,
          currencyCode: kQoshniCheckoutCurrencyUzs,
        ),
      );
    }

    final subtotalSom = sumLineSubtotalsSom(snapshots);
    const discountSom = 0;
    const deliveryFeeSom = 0;
    const taxSom = 0;
    final totalSom = subtotalSom - discountSom + deliveryFeeSom + taxSom;
    if (totalSom < 0 || totalSom > kQoshniCheckoutMaxCartTotalSom) {
      return const QoshniCheckoutPricingResult.failure(
        QoshniCheckoutPricingResultKind.subtotalOverflow,
      );
    }

    final quotedAt = DateTime.now().toUtc();
    final quote = QoshniPriceQuote(
      quoteId: 'quote-${quotedAt.microsecondsSinceEpoch}',
      cartRevision: cart.revision,
      quotedAt: quotedAt,
      currencyCode: kQoshniCheckoutCurrencyUzs,
      lines: List.unmodifiable(snapshots),
      subtotalSom: subtotalSom,
      discountSom: discountSom,
      deliveryFeeSom: deliveryFeeSom,
      taxSom: taxSom,
      totalSom: totalSom,
    );

    return QoshniCheckoutPricingResult.success(quote);
  }

  /// Demonstrates that client totals are never authoritative.
  bool clientTotalMatchesQuote({
    required int clientTotalSom,
    required QoshniPriceQuote quote,
  }) {
    return clientTotalSom == quote.totalSom;
  }
}
