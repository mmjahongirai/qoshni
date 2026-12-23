/// What the server charges for the cart, in whole so'm.
class QoshniServerPrice {
  const QoshniServerPrice({
    required this.subtotalMinor,
    required this.discountMinor,
    required this.totalMinor,
    this.minimumOrderMinor,
    this.meetsMinimum = true,
  });

  factory QoshniServerPrice.fromJson(Map<String, dynamic> json) {
    final total = (json['total_minor'] as num).toInt();
    return QoshniServerPrice(
      subtotalMinor: (json['subtotal_minor'] as num?)?.toInt() ?? total,
      discountMinor: (json['discount_minor'] as num?)?.toInt() ?? 0,
      totalMinor: total,
      minimumOrderMinor: (json['minimum_order_minor'] as num?)?.toInt(),
      meetsMinimum: json['meets_minimum'] as bool? ?? true,
    );
  }

  final int subtotalMinor;
  final int discountMinor;
  final int totalMinor;

  /// Smallest order the shop takes, before discounts; null means any.
  final int? minimumOrderMinor;
  final bool meetsMinimum;
}
