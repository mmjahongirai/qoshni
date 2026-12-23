import 'package:flutter/foundation.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/location/data/in_memory_qoshni_saved_place_repository.dart';
import 'package:qoshni/features/location/data/remote_qoshni_saved_place_repository.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/location/domain/qoshni_geo_coordinates.dart';
import 'package:qoshni/features/location/domain/qoshni_geocoding_suggestion.dart';
import 'package:qoshni/features/location/domain/qoshni_saved_place.dart';
import 'package:qoshni/features/location/domain/repositories/qoshni_saved_place_repository.dart';
import 'package:qoshni/core/network/api_client.dart';

enum QoshniSavedPlacesPhase {
  idle,
  loading,
  ready,
  error,
}

/// User-initiated saved-place CRUD — never fed by silent GPS.
class QoshniSavedPlacesController extends ChangeNotifier {
  QoshniSavedPlacesController({
    required AppConfig config,
    required AuthController authController,
    required ApiClient apiClient,
  })  : _config = config,
        _authController = authController,
        _apiClient = apiClient;

  final AppConfig _config;
  final AuthController _authController;
  final ApiClient _apiClient;

  QoshniSavedPlacesPhase phase = QoshniSavedPlacesPhase.idle;
  List<QoshniSavedPlace> places = const [];
  String? lastErrorMessage;

  QoshniSavedPlaceRepository? _repository;
  String? _repositoryOwner;
  String? _selectedId;

  /// The address for the next delivery: the chosen one, else the newest.
  QoshniSavedPlace? get selected {
    for (final place in places) {
      if (place.id == _selectedId) {
        return place;
      }
    }
    return places.isEmpty ? null : places.first;
  }

  void select(String placeId) {
    _selectedId = placeId;
    notifyListeners();
  }

  bool get canUseRemote =>
      _config.apiConfigured &&
      _authController.accessToken != null &&
      _authController.userId != null;

  Future<void> refresh() async {
    phase = QoshniSavedPlacesPhase.loading;
    lastErrorMessage = null;
    notifyListeners();
    try {
      final repo = _repositoryForSession();
      places = await repo.listForCurrentUser();
      phase = QoshniSavedPlacesPhase.ready;
    } catch (_) {
      phase = QoshniSavedPlacesPhase.error;
      lastErrorMessage = 'saved_places_load_failed';
    }
    notifyListeners();
  }

  Future<QoshniSavedPlace?> saveFromUserConfirmation({
    required String label,
    required QoshniGeoCoordinates coordinates,
    String? addressDescription,
    QoshniGeocodingSuggestion? fromSuggestion,
  }) async {
    final description = addressDescription ??
        (fromSuggestion != null ? fromSuggestion.displayLabel : null);
    final repo = _repositoryForSession();
    final created = await repo.create(
      label: label,
      coordinates: coordinates,
      addressDescription: description,
    );
    places = [...places, created];
    notifyListeners();
    return created;
  }

  /// Adds an address, or changes [placeId], and chooses it. False on failure.
  Future<bool> saveAddress({
    String? placeId,
    required String label,
    required QoshniGeoCoordinates coordinates,
    required AddressParts address,
  }) async {
    try {
      final repo = _repositoryForSession();
      final saved = placeId == null
          ? await repo.create(
              label: label,
              coordinates: coordinates,
              address: address,
            )
          : await repo.update(
              placeId: placeId,
              label: label,
              coordinates: coordinates,
              address: address,
            );
      places = [
        saved,
        for (final place in places)
          if (place.id != saved.id) place,
      ];
      _selectedId = saved.id;
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> deletePlace(String placeId) async {
    final repo = _repositoryForSession();
    await repo.delete(placeId: placeId);
    places = places.where((p) => p.id != placeId).toList(growable: false);
    notifyListeners();
  }

  QoshniSavedPlaceRepository _repositoryForSession() {
    final userId = _authController.userId;
    // Places belong to one account: never show them after a change of user.
    final owner = canUseRemote ? userId : null;
    final cached = _repository;
    if (cached != null && _repositoryOwner == owner) {
      return cached;
    }
    if (cached != null) {
      places = const [];
      _selectedId = null;
    }
    _repositoryOwner = owner;
    if (canUseRemote && userId != null) {
      _repository = RemoteQoshniSavedPlaceRepository(
        apiClient: _apiClient,
        ownerUserId: userId,
        accessTokenProvider: () async => _authController.accessToken,
      );
    } else {
      _repository = InMemoryQoshniSavedPlaceRepository(
        ownerUserId: userId ?? 'guest',
      );
    }
    return _repository!;
  }

}
