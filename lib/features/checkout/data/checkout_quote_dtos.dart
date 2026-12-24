import 'package:qoshni/features/checkout/data/order_placement_dtos.dart';
import 'package:qoshni/features/checkout/domain/qoshni_delivery_target.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_checkout_quote.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_price.dart';

class CheckoutQuoteIssueRequestDto {
  const CheckoutQuoteIssueRequestDto({
    required this.fulfillmentType,
    required this.lines,
    this.cartRevision,
    this.target = const QoshniDeliveryTarget(),
  });

  final String fulfillmentType;
  final List<PlaceOrderLineRequestDto> lines;
  final int? cartRevision;
  final QoshniDeliveryTarget target;

  Map<String, dynamic> toJson() => {
        'fulfillment_type': fulfillmentType,
        'lines': lines.map((l) => l.toJson()).toList(),
        if (cartRevision != null) 'cart_revision': cartRevision,
        ...target.toJson(),
      };
}

/// Matches backend `CheckoutQuoteIssueResponse`.
class CheckoutQuoteIssueResponseDto {
  const CheckoutQuoteIssueResponseDto({
    required this.quoteId,
    required this.pricingRevision,
    required this.expiresAt,
    required this.currencyCode,
    required this.totalMinor,
    this.price,
  });

  factory CheckoutQuoteIssueResponseDto.fromJson(Map<String, dynamic> json) {
    return CheckoutQuoteIssueResponseDto(
      quoteId: json['quote_id']?.toString() ?? '',
      pricingRevision: (json['pricing_revision'] as num?)?.toInt() ?? 0,
      expiresAt: DateTime.parse(json['expires_at'] as String),
      currencyCode: json['currency_code']?.toString() ?? '',
      totalMinor: (json['total_minor'] as num?)?.toInt() ?? 0,
      price: json['total_minor'] is num ? QoshniServerPrice.fromJson(json) : null,
    );
  }

  final String quoteId;
  final int pricingRevision;
  final DateTime expiresAt;
  final String currencyCode;
  final int totalMinor;
  final QoshniServerPrice? price;

  QoshniServerCheckoutQuote toServerCheckoutQuote() {
    return QoshniServerCheckoutQuote(
      quoteId: quoteId,
      pricingRevision: pricingRevision,
      price: price,
    );
  }
}

/// Maps server quote credentials into the place-order wire contract.
PlaceOrderRequestDto placeOrderRequestFromServerQuote({
  required QoshniServerCheckoutQuote serverQuote,
  required String fulfillmentType,
  required String checkoutCorrelationId,
  required List<PlaceOrderLineRequestDto> lines,
  int? clientSubmittedTotalMinor,
  QoshniDeliveryTarget target = const QoshniDeliveryTarget(),
}) {
  return PlaceOrderRequestDto(
    fulfillmentType: fulfillmentType,
    checkoutCorrelationId: checkoutCorrelationId,
    serverQuoteId: serverQuote.quoteId,
    serverQuoteRevision: serverQuote.pricingRevision,
    lines: lines,
    clientSubmittedTotalMinor: clientSubmittedTotalMinor,
    target: target,
  );
}
