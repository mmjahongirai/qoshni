import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/features/location/application/qoshni_search_location_selection_controller.dart';
import 'package:qoshni/features/location/domain/qoshni_geo_coordinates.dart';
import 'package:qoshni/features/location/domain/qoshni_saved_place.dart';

void main() {
  test('a place counts only while nearby search is on', () {
    final selection = QoshniSearchLocationSelectionController();
    selection.enableNearbyWithoutOrigin();
    expect(selection.activeLocation, isNull);

    selection.useSavedPlace(
      QoshniSavedPlace(
        id: 'p1',
        ownerUserId: 'u1',
        label: 'Work',
        coordinates:
            QoshniGeoCoordinates.create(latitude: 41.31, longitude: 69.28),
      ),
    );
    expect(selection.activeLocation?.latitude, 41.31);
  });
}
