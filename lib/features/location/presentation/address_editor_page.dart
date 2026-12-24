import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/location/application/qoshni_saved_places_controller.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/location/domain/qoshni_saved_place.dart';
import 'package:qoshni/features/location/presentation/map_point_field.dart';

/// Adds a delivery address, or edits a saved one.
class AddressEditorPage extends StatefulWidget {
  const AddressEditorPage({
    super.key,
    required this.controller,
    this.place,
    this.readDevice,
  });

  final QoshniSavedPlacesController controller;
  final QoshniSavedPlace? place;
  final DevicePointReader? readDevice;

  @override
  State<AddressEditorPage> createState() => _AddressEditorPageState();
}

class _AddressEditorPageState extends State<AddressEditorPage> {
  final _formKey = GlobalKey<FormState>();
  late final _label = TextEditingController(text: widget.place?.label ?? '');
  late final _point = TextEditingController(
    text: switch (widget.place?.coordinates) {
      final point? => formatMapPoint(point.latitude, point.longitude),
      null => '',
    },
  );
  late final Map<AddressPart, TextEditingController> _parts = {
    for (final part in AddressPart.values)
      part: TextEditingController(text: widget.place?.address[part] ?? ''),
  };
  bool _saving = false;
  bool _failed = false;

  @override
  void dispose() {
    _label.dispose();
    _point.dispose();
    for (final controller in _parts.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    setState(() {
      _saving = true;
      _failed = false;
    });
    final label = _label.text.trim();
    final saved = await widget.controller.saveAddress(
      placeId: widget.place?.id,
      label: label.isEmpty ? l10n.addressDefaultLabel : label,
      coordinates: parseMapPoint(_point.text)!,
      address: AddressParts.of(
        {for (final entry in _parts.entries) entry.key: entry.value.text},
      ),
    );
    if (!mounted) {
      return;
    }
    if (saved) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _saving = false;
      _failed = true;
    });
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.addressDeleteQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.addressDeleteKeep),
          ),
          FilledButton(
            key: const ValueKey('address-delete-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.addressDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() {
      _saving = true;
      _failed = false;
    });
    try {
      await widget.controller.deletePlace(widget.place!.id);
    } on Object {
      if (mounted) {
        setState(() {
          _saving = false;
          _failed = true;
        });
      }
      return;
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  String _partLabel(AppLocalizations l10n, AddressPart part) => switch (part) {
        AddressPart.region => l10n.addressRegion,
        AddressPart.district => l10n.addressDistrict,
        AddressPart.mahalla => l10n.addressMahalla,
        AddressPart.street => l10n.addressStreet,
        AddressPart.house => l10n.addressHouse,
        AddressPart.entrance => l10n.addressEntrance,
        AddressPart.floor => l10n.addressFloor,
        AddressPart.apartment => l10n.addressApartment,
        AddressPart.landmark => l10n.addressLandmark,
        AddressPart.contactPhone => l10n.addressContactPhone,
      };

  String? _validate(AppLocalizations l10n, AddressPart part, String? value) {
    final text = (value ?? '').trim();
    if (part == AddressPart.contactPhone &&
        !RegExp(r'^\+?[0-9][0-9 ()-]{6,}$').hasMatch(text)) {
      return l10n.addressContactPhoneInvalid;
    }
    // A courier has to find the door from the street or from a landmark.
    if (part == AddressPart.street &&
        text.isEmpty &&
        _parts[AddressPart.landmark]!.text.trim().isEmpty) {
      return l10n.addressStreetOrLandmark;
    }
    return null;
  }

  Widget _field(AppLocalizations l10n, AddressPart part) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: TextFormField(
          key: ValueKey('address-${part.wire}'),
          controller: _parts[part],
          maxLength: part.maxLength,
          keyboardType: part == AddressPart.contactPhone
              ? TextInputType.phone
              : TextInputType.text,
          decoration: InputDecoration(
            labelText: _partLabel(l10n, part),
            hintText: part == AddressPart.contactPhone ? '+998 90 123 45 67' : null,
            helperText: part == AddressPart.contactPhone
                ? l10n.addressContactPhoneHelp
                : null,
            helperMaxLines: 2,
            errorMaxLines: 2,
            counterText: '',
          ),
          validator: (value) => _validate(l10n, part, value),
        ),
      );

  Widget _row(AppLocalizations l10n, List<AddressPart> parts) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (index, part) in parts.indexed) ...[
            if (index > 0) const SizedBox(width: AppSpacing.sm),
            Expanded(child: _field(l10n, part)),
          ],
        ],
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.place == null ? l10n.addressNewTitle : l10n.addressEditTitle,
        ),
        actions: [
          if (widget.place != null)
            IconButton(
              key: const ValueKey('address-delete'),
              tooltip: l10n.addressDelete,
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MapPointField(
                  controller: _point,
                  required: true,
                  readDevice: widget.readDevice,
                ),
                const SizedBox(height: AppSpacing.sm),
                _field(l10n, AddressPart.street),
                _row(l10n, const [AddressPart.house, AddressPart.apartment]),
                _row(l10n, const [AddressPart.entrance, AddressPart.floor]),
                _field(l10n, AddressPart.landmark),
                _field(l10n, AddressPart.contactPhone),
                _field(l10n, AddressPart.mahalla),
                _row(l10n, const [AddressPart.district, AddressPart.region]),
                TextFormField(
                  key: const ValueKey('address-label'),
                  controller: _label,
                  maxLength: 80,
                  decoration: InputDecoration(
                    labelText: l10n.addressLabel,
                    hintText: l10n.addressDefaultLabel,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                if (_failed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(
                      l10n.addressSaveFailed,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                FilledButton(
                  key: const ValueKey('address-save'),
                  onPressed: _saving ? null : _save,
                  child: Text(l10n.savedPlaceSaveAction),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
