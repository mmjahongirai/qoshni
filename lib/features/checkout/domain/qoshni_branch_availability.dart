/// A branch the buyer can choose, as the server sees it right now.
class QoshniBranchOption {
  const QoshniBranchOption({
    required this.branchId,
    required this.name,
    required this.address,
    required this.acceptsOrders,
    this.landmark,
    this.isOpenNow,
    this.nextOpenDay,
    this.nextOpenTime,
    this.nextOpenInDays,
  });

  factory QoshniBranchOption.fromJson(Map<String, dynamic> json) {
    final city = json['city'] as String? ?? '';
    final address = json['address_text'] as String? ?? '';
    return QoshniBranchOption(
      branchId: json['branch_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      address: [city, address].where((part) => part.isNotEmpty).join(', '),
      landmark: json['landmark'] as String?,
      isOpenNow: json['is_open_now'] as bool?,
      acceptsOrders: json['accepts_orders'] == true,
      nextOpenDay: DateTime.tryParse(json['next_open_day'] as String? ?? ''),
      nextOpenTime: json['next_open_time'] as String?,
      nextOpenInDays: (json['next_open_in_days'] as num?)?.toInt(),
    );
  }

  final String branchId;
  final String name;
  final String address;
  final String? landmark;

  /// Null when the branch has no opening hours; such a branch takes orders.
  final bool? isOpenNow;
  final bool acceptsOrders;

  /// Next opening in the branch's own time zone; null when open or not known.
  final DateTime? nextOpenDay;
  final String? nextOpenTime;
  final int? nextOpenInDays;
}

class QoshniBranchAvailability {
  const QoshniBranchAvailability({
    required this.acceptsOrders,
    required this.branches,
  });

  factory QoshniBranchAvailability.fromJson(Map<String, dynamic> json) {
    final raw = json['branches'];
    return QoshniBranchAvailability(
      acceptsOrders: json['accepts_orders'] == true,
      branches: raw is List
          ? raw
              .whereType<Map<String, dynamic>>()
              .map(QoshniBranchOption.fromJson)
              .toList(growable: false)
          : const [],
    );
  }

  /// True for a business that has not entered any branch.
  final bool acceptsOrders;
  final List<QoshniBranchOption> branches;
}
