import 'package:qoshni/features/checkout/domain/qoshni_server_price.dart';

/// Credentials returned by `POST /api/v1/checkout/quotes` — not a demo quote.
class QoshniServerCheckoutQuote {
  const QoshniServerCheckoutQuote({
    required this.quoteId,
    required this.pricingRevision,
    this.price,
  });

  /// Server-issued UUID string (`quote_id` in API JSON).
  final String quoteId;

  /// Authoritative pricing revision (`pricing_revision` in API JSON).
  final int pricingRevision;

  /// What the order will cost if it is placed with this quote.
  final QoshniServerPrice? price;
}
