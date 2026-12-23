import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/location/application/qoshni_location_service.dart';
import 'package:qoshni/features/location/domain/qoshni_geo_coordinates.dart';

/// Where the device is now, or null when it cannot be known.
typedef DevicePointReader = Future<QoshniGeoCoordinates?> Function();

Future<QoshniGeoCoordinates?> _devicePoint() async {
  final result = await getIt<QoshniLocationService>()
      .acquireDeviceLocation(allowPermissionRequest: true);
  return result.snapshot?.coordinates;
}

/// "41.311081, 69.240562", as map apps copy it. Null when it is not a point.
QoshniGeoCoordinates? parseMapPoint(String text) {
  final match = RegExp(r'^\s*(-?\d+(?:\.\d+)?)\s*[,;\s]\s*(-?\d+(?:\.\d+)?)\s*$')
      .firstMatch(text);
  if (match == null) {
    return null;
  }
  return QoshniGeoCoordinates.tryCreate(
    latitude: double.parse(match.group(1)!),
    longitude: double.parse(match.group(2)!),
  );
}

String formatMapPoint(double latitude, double longitude) =>
    '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}';

/// A point on the map: taken from the device, or pasted from a map app.
class MapPointField extends StatefulWidget {
  const MapPointField({
    super.key,
    required this.controller,
    required this.required,
    this.readDevice,
  });

  final TextEditingController controller;
  final bool required;
  final DevicePointReader? readDevice;

  @override
  State<MapPointField> createState() => _MapPointFieldState();
}

class _MapPointFieldState extends State<MapPointField> {
  bool _reading = false;
  bool _failed = false;

  Future<void> _useDevice() async {
    setState(() {
      _reading = true;
      _failed = false;
    });
    QoshniGeoCoordinates? point;
    try {
      point = await (widget.readDevice ?? _devicePoint)();
    } on Object {
      point = null;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _reading = false;
      _failed = point == null;
      if (point != null) {
        widget.controller.text = formatMapPoint(point.latitude, point.longitude);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          key: const ValueKey('map-point'),
          controller: widget.controller,
          decoration: InputDecoration(
            labelText: l10n.mapPointLabel,
            hintText: '41.311081, 69.240562',
            helperText: l10n.mapPointHelp,
            helperMaxLines: 3,
            errorMaxLines: 3,
          ),
          validator: (value) {
            final text = value ?? '';
            if (text.trim().isEmpty) {
              return widget.required ? l10n.mapPointRequired : null;
            }
            return parseMapPoint(text) == null ? l10n.mapPointInvalid : null;
          },
        ),
        TextButton.icon(
          key: const ValueKey('map-point-device'),
          onPressed: _reading ? null : _useDevice,
          icon: _reading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.my_location),
          label: Text(l10n.mapPointUseDevice),
        ),
        if (_failed)
          Text(
            l10n.mapPointDeviceFailed,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
          ),
      ],
    );
  }
}
