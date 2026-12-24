import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';

/// "Navoiy 12, Chilonzor · Kirish 2 · Mo‘ljal: …", or null when nothing is known.
String? addressText(
  AppLocalizations l10n,
  AddressParts parts, {
  String? description,
}) {
  String joined(Iterable<AddressPart> wanted, String separator) => [
        for (final part in wanted)
          if (parts[part] case final value?) value,
      ].join(separator);

  final street = joined([AddressPart.street, AddressPart.house], ' ');
  final area = joined(
    [AddressPart.mahalla, AddressPart.district, AddressPart.region],
    ', ',
  );
  final pieces = [
    [street, area].where((text) => text.isNotEmpty).join(', '),
    if (parts[AddressPart.entrance] case final value?)
      l10n.addressEntranceValue(value),
    if (parts[AddressPart.floor] case final value?) l10n.addressFloorValue(value),
    if (parts[AddressPart.apartment] case final value?)
      l10n.addressApartmentValue(value),
    if (parts[AddressPart.landmark] case final value?)
      l10n.addressLandmarkValue(value),
    description?.trim() ?? '',
  ].where((text) => text.isNotEmpty);
  return pieces.isEmpty ? null : pieces.join(' · ');
}
