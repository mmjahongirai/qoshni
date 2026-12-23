import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/location/domain/qoshni_geo_coordinates.dart';

/// User-owned named place — separate from transient [QoshniCurrentLocationSnapshot].
class QoshniSavedPlace {
  const QoshniSavedPlace({
    required this.id,
    required this.ownerUserId,
    required this.label,
    required this.coordinates,
    this.addressDescription,
    this.address = const AddressParts(),
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String ownerUserId;
  final String label;
  final QoshniGeoCoordinates coordinates;
  final String? addressDescription;
  final AddressParts address;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
