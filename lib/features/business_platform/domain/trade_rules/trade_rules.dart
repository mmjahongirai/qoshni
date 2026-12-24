/// Highest amount the server accepts, in whole so'm.
const int tradeAmountMax = 1000000000;
const int discountPercentMax = 90;
const int deliveryPerKmMax = 1000000;
const int deliveryRadiusKmMax = 100;

/// What the shop charges for delivery, in whole so'm.
class DeliverySettings {
  const DeliverySettings({
    this.feeMinor,
    this.freeOverMinor,
    this.perKmMinor,
    this.radiusM,
  });

  factory DeliverySettings.fromJson(Map<String, dynamic> json) {
    return DeliverySettings(
      feeMinor: (json['flat_fee_minor'] as num?)?.toInt(),
      freeOverMinor: (json['free_over_minor'] as num?)?.toInt(),
      perKmMinor: (json['per_km_minor'] as num?)?.toInt(),
      radiusM: (json['radius_m'] as num?)?.toInt(),
    );
  }

  /// Null means the shop does not deliver. With [perKmMinor] this is only the
  /// starting fee.
  final int? feeMinor;

  /// Orders of at least this much are delivered free; null means none are.
  final int? freeOverMinor;

  /// Added for each started kilometre from the branch; null for a flat fee.
  final int? perKmMinor;

  /// Furthest address served, in a straight line; null means any.
  final int? radiusM;

  Map<String, dynamic> toJson() => {
        'mode': feeMinor == null
            ? 'off'
            : perKmMinor == null
                ? 'flat'
                : 'distance',
        'flat_fee_minor': feeMinor,
        'free_over_minor': freeOverMinor,
        'per_km_minor': perKmMinor,
        'radius_m': radiusM,
      };
}

enum LiveDiscountState {
  scheduled,
  running,
  ended;

  static LiveDiscountState parse(Object? value) => switch (value) {
        'scheduled' => scheduled,
        'running' => running,
        _ => ended,
      };
}

/// A discount as the server stored it. [percent] or [amountMinor] is set.
class LiveDiscount {
  const LiveDiscount({
    required this.discountId,
    required this.startsAt,
    required this.state,
    this.catalogItemId,
    this.itemTitle,
    this.percent,
    this.amountMinor,
    this.endsAt,
  });

  factory LiveDiscount.fromJson(Map<String, dynamic> json) {
    return LiveDiscount(
      discountId: json['discount_id'] as String,
      catalogItemId: json['catalog_item_id'] as String?,
      itemTitle: json['catalog_item_title'] as String?,
      percent: (json['percent'] as num?)?.toInt(),
      amountMinor: (json['amount_minor'] as num?)?.toInt(),
      startsAt: DateTime.parse(json['starts_at'] as String).toLocal(),
      endsAt: DateTime.tryParse(json['ends_at'] as String? ?? '')?.toLocal(),
      state: LiveDiscountState.parse(json['state']),
    );
  }

  final String discountId;

  /// Null means everything the business sells.
  final String? catalogItemId;
  final String? itemTitle;
  final int? percent;
  final int? amountMinor;
  final DateTime startsAt;
  final DateTime? endsAt;
  final LiveDiscountState state;
}

class LiveDiscountDraft {
  const LiveDiscountDraft({
    this.catalogItemId,
    this.percent,
    this.amountMinor,
    this.endsAt,
  });

  final String? catalogItemId;
  final int? percent;
  final int? amountMinor;
  final DateTime? endsAt;

  Map<String, dynamic> toJson() => {
        if (catalogItemId != null) 'catalog_item_id': catalogItemId,
        if (percent != null) 'percent': percent,
        if (amountMinor != null) 'amount_minor': amountMinor,
        if (endsAt != null) 'ends_at': endsAt!.toUtc().toIso8601String(),
      };
}

abstract class TradeRulesRepository {
  /// Null means the business takes orders of any size.
  Future<int?> minimumOrder({
    required String accessToken,
    required String businessId,
  });

  Future<int?> saveMinimumOrder({
    required String accessToken,
    required String businessId,
    required int? amountMinor,
  });

  Future<DeliverySettings> deliverySettings({
    required String accessToken,
    required String businessId,
  });

  Future<DeliverySettings> saveDeliverySettings({
    required String accessToken,
    required String businessId,
    required DeliverySettings settings,
  });

  Future<List<LiveDiscount>> listDiscounts({
    required String accessToken,
    required String businessId,
  });

  Future<LiveDiscount> createDiscount({
    required String accessToken,
    required String businessId,
    required LiveDiscountDraft draft,
  });

  Future<LiveDiscount> endDiscount({
    required String accessToken,
    required String businessId,
    required String discountId,
  });
}
