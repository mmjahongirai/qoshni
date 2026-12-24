import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';

/// Server status of one of the buyer's own orders.
enum BuyerOrderStatus {
  pendingAcceptance('pending_acceptance'),
  accepted('accepted'),
  rejected('rejected'),
  cancelled('cancelled'),
  expired('expired'),
  unknown('unknown');

  const BuyerOrderStatus(this.wireValue);

  final String wireValue;

  static BuyerOrderStatus fromWire(Object? value) {
    for (final status in values) {
      if (status.wireValue == value) {
        return status;
      }
    }
    return unknown;
  }

  /// Only an order the shop has not answered yet can be cancelled by the buyer.
  bool get canCancel => this == pendingAcceptance;
}

class BuyerOrderLine {
  const BuyerOrderLine({
    required this.title,
    required this.quantity,
    required this.unitPriceMinor,
    required this.lineSubtotalMinor,
  });

  factory BuyerOrderLine.fromJson(Map<String, dynamic> json) {
    return BuyerOrderLine(
      title: json['title_snapshot'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      unitPriceMinor: (json['unit_price_minor'] as num?)?.toInt() ?? 0,
      lineSubtotalMinor: (json['line_subtotal_minor'] as num?)?.toInt() ?? 0,
    );
  }

  final String title;
  final int quantity;
  final int unitPriceMinor;
  final int lineSubtotalMinor;
}

/// One order as the server stored it. Amounts are whole UZS (so'm), taken
/// from the price snapshot at order time, not from today's catalog.
class BuyerOrder {
  const BuyerOrder({
    required this.orderId,
    required this.status,
    required this.totalMinor,
    required this.currencyCode,
    required this.createdAt,
    required this.lines,
    this.businessName,
    this.branchName,
    this.branchAddress,
    this.discountMinor = 0,
    this.deliveryFeeMinor = 0,
    this.fulfillment = OrderFulfillment.notStarted,
    this.type = QoshniCheckoutFulfillmentType.pickup,
    this.deliveryAddress,
    this.payment = OrderPayment.unpaid,
    this.onlineProviders = const [],
    this.canReview = false,
    this.myRating,
  });

  factory BuyerOrder.fromJson(Map<String, dynamic> json) {
    final rawLines = json['lines'];
    return BuyerOrder(
      orderId: json['order_id'] as String? ?? '',
      status: BuyerOrderStatus.fromWire(json['status']),
      fulfillment: OrderFulfillment.fromWire(json['fulfillment_status']),
      type: QoshniCheckoutFulfillmentTypeCodec.tryParse(
            json['fulfillment_type'] as String?,
          ) ??
          QoshniCheckoutFulfillmentType.pickup,
      deliveryAddress: OrderDeliveryAddress.tryParse(json['delivery_address']),
      payment: OrderPayment.fromWire(json['payment_status']),
      onlineProviders: OnlinePaymentProvider.listFromWire(
        json['online_payment_providers'],
      ),
      canReview: json['can_review'] == true,
      myRating: (json['my_rating'] as num?)?.toInt(),
      discountMinor: (json['discount_minor'] as num?)?.toInt() ?? 0,
      deliveryFeeMinor: (json['delivery_fee_minor'] as num?)?.toInt() ?? 0,
      totalMinor: (json['total_minor'] as num?)?.toInt() ?? 0,
      currencyCode: json['currency_code'] as String? ?? 'UZS',
      businessName: json['business_display_name'] as String?,
      branchName: json['branch_name'] as String?,
      branchAddress: json['branch_address'] as String?,
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '')?.toLocal() ??
              DateTime.fromMillisecondsSinceEpoch(0),
      lines: rawLines is List
          ? rawLines
              .whereType<Map<String, dynamic>>()
              .map(BuyerOrderLine.fromJson)
              .toList(growable: false)
          : const [],
    );
  }

  final String orderId;
  final BuyerOrderStatus status;
  final OrderFulfillment fulfillment;
  final QoshniCheckoutFulfillmentType type;

  /// Null for pickup.
  final OrderDeliveryAddress? deliveryAddress;

  final OrderPayment payment;

  /// Ways to pay online now; empty when the server offers none.
  final List<OnlinePaymentProvider> onlineProviders;

  /// Received and not reviewed yet, as the server sees it.
  final bool canReview;

  /// Stars this buyer gave the order.
  final int? myRating;

  /// Already taken off [totalMinor].
  final int discountMinor;
  final int deliveryFeeMinor;
  final int totalMinor;
  final String currencyCode;
  final String? businessName;

  /// The branch serving the order; null when it has none.
  final String? branchName;
  final String? branchAddress;
  final DateTime createdAt;
  final List<BuyerOrderLine> lines;

  int get totalUnits => lines.fold(0, (sum, line) => sum + line.quantity);

  /// Short reference shown to people (first 8 characters of the id).
  String get shortReference =>
      orderId.length <= 8 ? orderId.toUpperCase() : orderId.substring(0, 8).toUpperCase();
}

class BuyerOrderFailure implements Exception {
  const BuyerOrderFailure(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'BuyerOrderFailure($statusCode): $message';
}

abstract class BuyerOrderRepository {
  Future<List<BuyerOrder>> listOrders({required String accessToken});

  /// Returns the order after cancelling (status ``cancelled`` on success).
  Future<BuyerOrder> cancelOrder({
    required String accessToken,
    required String orderId,
  });

  /// The provider's payment page for this order.
  Future<Uri> onlinePaymentLink({
    required String accessToken,
    required String orderId,
    required OnlinePaymentProvider provider,
  });

  /// Reviews a received order; the server takes one review per order.
  Future<void> reviewOrder({
    required String accessToken,
    required String orderId,
    required int rating,
    String? text,
  });
}
