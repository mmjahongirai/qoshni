/// Why the server cannot bring the order to the buyer.
enum QoshniDeliveryProblem {
  unavailable('delivery_unavailable'),
  addressRequired('address_required'),
  branchRequired('branch_required'),
  outOfArea('out_of_delivery_area');

  const QoshniDeliveryProblem(this.wire);

  final String wire;

  static QoshniDeliveryProblem? fromWire(Object? value) {
    for (final problem in values) {
      if (problem.wire == value) {
        return problem;
      }
    }
    return null;
  }
}

/// What the server charges for the cart, in whole so'm.
class QoshniServerPrice {
  const QoshniServerPrice({
    required this.subtotalMinor,
    required this.discountMinor,
    required this.totalMinor,
    this.deliveryFeeMinor = 0,
    this.deliveryProblem,
    this.minimumOrderMinor,
    this.meetsMinimum = true,
  });

  factory QoshniServerPrice.fromJson(Map<String, dynamic> json) {
    final total = (json['total_minor'] as num).toInt();
    return QoshniServerPrice(
      subtotalMinor: (json['subtotal_minor'] as num?)?.toInt() ?? total,
      discountMinor: (json['discount_minor'] as num?)?.toInt() ?? 0,
      totalMinor: total,
      deliveryFeeMinor: (json['delivery_fee_minor'] as num?)?.toInt() ?? 0,
      deliveryProblem: json['delivery_available'] == false
          ? QoshniDeliveryProblem.fromWire(json['delivery_problem']) ??
              QoshniDeliveryProblem.unavailable
          : null,
      minimumOrderMinor: (json['minimum_order_minor'] as num?)?.toInt(),
      meetsMinimum: json['meets_minimum'] as bool? ?? true,
    );
  }

  final int subtotalMinor;
  final int discountMinor;
  final int totalMinor;
  final int deliveryFeeMinor;

  /// Set when the order was to be brought to the buyer and cannot be.
  final QoshniDeliveryProblem? deliveryProblem;
  bool get deliveryAvailable => deliveryProblem == null;

  /// Smallest order the shop takes, before discounts; null means any.
  final int? minimumOrderMinor;
  final bool meetsMinimum;
}
