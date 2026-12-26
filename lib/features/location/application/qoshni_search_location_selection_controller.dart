import 'package:flutter/foundation.dart';
import 'package:qoshni/features/location/application/qoshni_map_location_controller.dart';
import 'package:qoshni/features/location/domain/qoshni_saved_place.dart';
import 'package:qoshni/features/location/domain/qoshni_search_location_origin.dart';
import 'package:qoshni/features/search/domain/qoshni_search_location.dart';

/// Explicit nearby-search anchor for Search — not persisted server-side.
class QoshniSearchLocationSelectionController extends ChangeNotifier {
  QoshniSearchLocationOrigin origin = const QoshniSearchLocationOrigin.none();
  bool nearbySearchEnabled = false;

  void clear() {
    origin = const QoshniSearchLocationOrigin.none();
    nearbySearchEnabled = false;
    notifyListeners();
  }

  void enableNearbyWithoutOrigin() {
    nearbySearchEnabled = true;
    notifyListeners();
  }

  void useDeviceFix(QoshniMapLocationController mapController) {
    final place = mapController.devicePlace;
    if (place == null) {
      return;
    }
    origin = QoshniSearchLocationOrigin.deviceFix(place);
    nearbySearchEnabled = true;
    notifyListeners();
  }

  void useSavedPlace(QoshniSavedPlace place) {
    origin = QoshniSearchLocationOrigin.savedPlace(place);
    nearbySearchEnabled = true;
    notifyListeners();
  }

  /// Where to look for the nearest shops from; null when not asked for.
  QoshniSearchLocation? get activeLocation =>
      nearbySearchEnabled ? origin.location : null;
}
