/// One optional part of a delivery address, with the server's length limit.
enum AddressPart {
  region('region', 80),
  district('district', 80),
  mahalla('mahalla', 80),
  street('street', 120),
  house('house', 24),
  entrance('entrance', 16),
  floor('floor', 16),
  apartment('apartment', 16),
  landmark('landmark', 160),

  /// The number the shop may call about a delivery.
  contactPhone('contact_phone', 24);

  const AddressPart(this.wire, this.maxLength);

  final String wire;
  final int maxLength;
}

/// The filled-in parts of an address. Blank parts are left out.
class AddressParts {
  const AddressParts([this._values = const {}]);

  factory AddressParts.of(Map<AddressPart, String> values) => AddressParts({
        for (final entry in values.entries)
          if (entry.value.trim().isNotEmpty) entry.key: entry.value.trim(),
      });

  factory AddressParts.fromJson(Map<String, dynamic> json) => AddressParts.of({
        for (final part in AddressPart.values)
          if (json[part.wire] case final String value) part: value,
      });

  final Map<AddressPart, String> _values;

  String? operator [](AddressPart part) => _values[part];

  /// Missing parts are sent as null, so an edit can clear them.
  Map<String, dynamic> toJson() => {
        for (final part in AddressPart.values) part.wire: _values[part],
      };
}

/// The address kept with an order, as it was when the order was placed.
class OrderDeliveryAddress {
  const OrderDeliveryAddress({
    required this.parts,
    required this.latitude,
    required this.longitude,
    this.description,
  });

  static OrderDeliveryAddress? tryParse(Object? json) {
    if (json is! Map<String, dynamic>) {
      return null;
    }
    final latitude = json['latitude'];
    final longitude = json['longitude'];
    if (latitude is! num || longitude is! num) {
      return null;
    }
    return OrderDeliveryAddress(
      parts: AddressParts.fromJson(json),
      latitude: latitude.toDouble(),
      longitude: longitude.toDouble(),
      description: json['description'] as String?,
    );
  }

  final AddressParts parts;
  final double latitude;
  final double longitude;
  final String? description;
}
