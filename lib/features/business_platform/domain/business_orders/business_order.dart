import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';

/// Server status of a consumer order, as the owner inbox sees it.
enum BusinessOrderStatus {
  pendingAcceptance('pending_acceptance'),
  accepted('accepted'),
  rejected('rejected'),
  cancelled('cancelled'),
  expired('expired'),
  unknown('unknown');

  const BusinessOrderStatus(this.wireValue);

  final String wireValue;

  static BusinessOrderStatus fromWire(Object? value) {
    for (final status in values) {
      if (status.wireValue == value) {
        return status;
      }
    }
    return unknown;
  }

  /// Only waiting orders can still be accepted or rejected.
  bool get awaitsDecision => this == pendingAcceptance;
}

class BusinessOrderLine {
  const BusinessOrderLine({
    required this.catalogItemStableId,
    required this.title,
    required this.quantity,
    required this.unitPriceMinor,
    required this.lineSubtotalMinor,
  });

  factory BusinessOrderLine.fromJson(Map<String, dynamic> json) {
    return BusinessOrderLine(
      catalogItemStableId: json['catalog_item_stable_id'] as String? ?? '',
      title: json['title_snapshot'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      unitPriceMinor: (json['unit_price_minor'] as num?)?.toInt() ?? 0,
      lineSubtotalMinor: (json['line_subtotal_minor'] as num?)?.toInt() ?? 0,
    );
  }

  final String catalogItemStableId;
  final String title;
  final int quantity;
  final int unitPriceMinor;
  final int lineSubtotalMinor;
}

/// One order in the owner's inbox. Amounts are whole UZS (som).
class BusinessOrder {
  const BusinessOrder({
    required this.orderId,
    required this.status,
    required this.totalMinor,
    required this.currencyCode,
    required this.createdAt,
    required this.lines,
    this.branchName,
    this.discountMinor = 0,
    this.deliveryFeeMinor = 0,
    this.fulfillment = OrderFulfillment.notStarted,
    this.type = QoshniCheckoutFulfillmentType.pickup,
    this.deliveryAddress,
    this.deliveryDistanceM,
    this.payment = OrderPayment.unpaid,
  });

  factory BusinessOrder.fromJson(Map<String, dynamic> json) {
    final rawLines = json['lines'];
    return BusinessOrder(
      orderId: json['order_id'] as String? ?? '',
      status: BusinessOrderStatus.fromWire(json['status']),
      fulfillment: OrderFulfillment.fromWire(json['fulfillment_status']),
      type: QoshniCheckoutFulfillmentTypeCodec.tryParse(
            json['fulfillment_type'] as String?,
          ) ??
          QoshniCheckoutFulfillmentType.pickup,
      deliveryAddress: OrderDeliveryAddress.tryParse(json['delivery_address']),
      deliveryDistanceM: (json['delivery_distance_m'] as num?)?.toInt(),
      payment: OrderPayment.fromWire(json['payment_status']),
      discountMinor: (json['discount_minor'] as num?)?.toInt() ?? 0,
      deliveryFeeMinor: (json['delivery_fee_minor'] as num?)?.toInt() ?? 0,
      totalMinor: (json['total_minor'] as num?)?.toInt() ?? 0,
      currencyCode: json['currency_code'] as String? ?? 'UZS',
      branchName: json['branch_name'] as String?,
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '')?.toLocal() ??
              DateTime.fromMillisecondsSinceEpoch(0),
      lines: rawLines is List
          ? rawLines
              .whereType<Map<String, dynamic>>()
              .map(BusinessOrderLine.fromJson)
              .toList(growable: false)
          : const [],
    );
  }

  final String orderId;
  final BusinessOrderStatus status;
  final OrderFulfillment fulfillment;
  final QoshniCheckoutFulfillmentType type;

  /// Null for pickup, and once the order no longer needs it.
  final OrderDeliveryAddress? deliveryAddress;
  final int? deliveryDistanceM;
  final OrderPayment payment;

  /// Already taken off [totalMinor].
  final int discountMinor;
  final int deliveryFeeMinor;
  final int totalMinor;
  final String currencyCode;
  final DateTime createdAt;
  final List<BusinessOrderLine> lines;

  /// The branch serving the order; null when it has none.
  final String? branchName;

  /// An accepted order the shop can say is waiting for pickup.
  bool get canMarkReady =>
      status == BusinessOrderStatus.accepted && fulfillment.canMarkReady;

  /// An accepted order the shop can say is on its way to the buyer.
  bool get canSendOut =>
      type.needsAddress &&
      status == BusinessOrderStatus.accepted &&
      fulfillment.canSendOut;

  /// Not while the buyer is paying online, and not after a refund.
  bool get canTakeCash =>
      status == BusinessOrderStatus.accepted && payment == OrderPayment.unpaid;

  /// This order after a decision; the server's answer carries only the states.
  BusinessOrder afterUpdate(BusinessOrder updated) => BusinessOrder(
        orderId: orderId,
        status: updated.status,
        fulfillment: updated.fulfillment,
        payment: updated.payment,
        totalMinor: updated.totalMinor,
        currencyCode: updated.currencyCode,
        createdAt: createdAt,
        lines: updated.lines.isEmpty ? lines : updated.lines,
        branchName: branchName,
        discountMinor: discountMinor,
        deliveryFeeMinor: deliveryFeeMinor,
        type: type,
        deliveryAddress: updated.status == BusinessOrderStatus.accepted &&
                updated.fulfillment != OrderFulfillment.fulfilled
            ? deliveryAddress
            : null,
        deliveryDistanceM: deliveryDistanceM,
      );

  /// An accepted order the shop can say was handed to the buyer.
  bool get canHandOver =>
      status == BusinessOrderStatus.accepted && fulfillment.canHandOver;
}
