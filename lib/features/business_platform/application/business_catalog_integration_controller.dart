import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/business_onboarding/domain/onboarding_failure.dart';
import 'package:qoshni/features/business_onboarding/domain/onboarding_repository.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';

/// The signed-in access token. [ApiClient] does not attach this itself.
abstract class AccessTokenReader {
  String? get accessToken;
}

class AuthAccessTokenReader implements AccessTokenReader {
  AuthAccessTokenReader(this._authController);

  final AuthController _authController;

  @override
  String? get accessToken => _authController.accessToken;
}

/// One verified business the signed-in owner can manage.
class VerifiedApplicationSummary {
  const VerifiedApplicationSummary({required this.id, required this.title});

  final String id;

  /// Trade name, else legal name, else the id.
  final String title;
}

/// Reads verified onboarding applications. Local business profile ids are not
/// accepted.
abstract class VerifiedApplicationLookup {
  Future<List<VerifiedApplicationSummary>> verifiedApplications({
    required String accessToken,
  });
}

class OnboardingVerifiedApplicationLookup implements VerifiedApplicationLookup {
  OnboardingVerifiedApplicationLookup(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<List<VerifiedApplicationSummary>> verifiedApplications({
    required String accessToken,
  }) async {
    final applications = await _repository.listApplications(
      accessToken: accessToken,
    );
    return [
      for (final application in applications)
        if (application.verificationStatus == 'verified' &&
            authoritativeApplicationIdPattern.hasMatch(
              application.applicationId,
            ))
          VerifiedApplicationSummary(
            id: application.applicationId,
            title: _titleOf(
              application.tradeDisplayName,
              application.legalBusinessName,
              application.applicationId,
            ),
          ),
    ];
  }

  static String _titleOf(String? trade, String? legal, String id) {
    for (final candidate in [trade, legal]) {
      final trimmed = candidate?.trim() ?? '';
      if (trimmed.isNotEmpty) {
        return trimmed;
      }
    }
    return id;
  }
}

enum BusinessCatalogLinkPhase { idle, loading, ready, unavailable }

enum BusinessCatalogLinkBlocker {
  apiNotConfigured,
  signedOut,
  sessionExpired,
  noVerifiedApplication,

  /// Several verified businesses; the owner must pick one with [select].
  ambiguousApplication,
  forbidden,
  lookupFailed,
}

/// Links the signed-in owner to one verified onboarding application.
///
/// Demo catalogs stay on their own repositories. A failed live call returns
/// null and never substitutes sample offerings.
class BusinessCatalogIntegrationController extends ChangeNotifier {
  BusinessCatalogIntegrationController({
    required this.config,
    required this.accessTokenReader,
    required this.applications,
    required this.catalog,
  });

  final AppConfig config;
  final AccessTokenReader accessTokenReader;
  final VerifiedApplicationLookup applications;
  final AuthoritativeCatalogRepository catalog;

  BusinessCatalogLinkPhase phase = BusinessCatalogLinkPhase.idle;
  BusinessCatalogLinkBlocker? blocker;
  AuthoritativeCatalogFailure? lastFailure;
  String? applicationId;

  /// Every verified business of the signed-in owner, in server order.
  List<VerifiedApplicationSummary> available = const [];

  /// Survives [refresh], so a picked business stays picked.
  String? _preferredApplicationId;

  /// Title of the linked business, or null when none is linked.
  String? get applicationTitle {
    final id = applicationId;
    if (id == null) {
      return null;
    }
    for (final summary in available) {
      if (summary.id == id) {
        return summary.title;
      }
    }
    return null;
  }

  /// Links one of [available]. Ignored for ids that are not listed.
  void select(String id) {
    if (!available.any((summary) => summary.id == id)) {
      return;
    }
    _preferredApplicationId = id;
    applicationId = id;
    phase = BusinessCatalogLinkPhase.ready;
    blocker = null;
    notifyListeners();
  }

  bool get isLiveCatalogReady =>
      phase == BusinessCatalogLinkPhase.ready &&
      applicationId != null &&
      authoritativeApplicationIdPattern.hasMatch(applicationId!) &&
      (accessTokenReader.accessToken?.isNotEmpty ?? false);

  Future<void>? _linkRefresh;

  Future<void> refresh() {
    final existing = _linkRefresh;
    if (existing != null) {
      return existing;
    }
    final gate = Completer<void>();
    _linkRefresh = gate.future;
    _refreshUnlocked()
        .then(
          (_) {
            if (!gate.isCompleted) {
              gate.complete();
            }
          },
          onError: (Object error, StackTrace stackTrace) {
            if (!gate.isCompleted) {
              gate.completeError(error, stackTrace);
            }
          },
        )
        .whenComplete(() {
          if (identical(_linkRefresh, gate.future)) {
            _linkRefresh = null;
          }
        });
    return gate.future;
  }

  Future<void> _refreshUnlocked() async {
    phase = BusinessCatalogLinkPhase.loading;
    blocker = null;
    applicationId = null;
    available = const [];
    lastFailure = null;
    notifyListeners();

    if (!config.apiConfigured) {
      phase = BusinessCatalogLinkPhase.unavailable;
      blocker = BusinessCatalogLinkBlocker.apiNotConfigured;
      notifyListeners();
      return;
    }
    final token = accessTokenReader.accessToken;
    if (token == null || token.isEmpty) {
      phase = BusinessCatalogLinkPhase.unavailable;
      blocker = BusinessCatalogLinkBlocker.signedOut;
      notifyListeners();
      return;
    }
    try {
      final listed = await applications.verifiedApplications(
        accessToken: token,
      );
      available = List.unmodifiable(listed);
      final preferred = _preferredApplicationId;
      if (listed.length == 1) {
        applicationId = listed.single.id;
        phase = BusinessCatalogLinkPhase.ready;
      } else if (preferred != null &&
          listed.any((summary) => summary.id == preferred)) {
        applicationId = preferred;
        phase = BusinessCatalogLinkPhase.ready;
      } else {
        phase = BusinessCatalogLinkPhase.unavailable;
        blocker = listed.isEmpty
            ? BusinessCatalogLinkBlocker.noVerifiedApplication
            : BusinessCatalogLinkBlocker.ambiguousApplication;
      }
    } on OnboardingFailure catch (failure) {
      phase = BusinessCatalogLinkPhase.unavailable;
      blocker = switch (failure.code) {
        OnboardingErrorCode.authenticationRequired =>
          BusinessCatalogLinkBlocker.sessionExpired,
        OnboardingErrorCode.forbidden => BusinessCatalogLinkBlocker.forbidden,
        _ => BusinessCatalogLinkBlocker.lookupFailed,
      };
    } on AuthoritativeCatalogFailure catch (failure) {
      _capture(failure);
    }
    notifyListeners();
  }

  Future<List<AuthoritativeCatalogItem>?> listItems() {
    return _live((token, applicationId) {
      return catalog.listItems(
        accessToken: token,
        applicationId: applicationId,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> createItem({
    required String catalogItemStableId,
    required AuthoritativeOfferingKind offeringKind,
    required String title,
    required int unitPriceMinor,
  }) {
    return _live((token, applicationId) {
      return catalog.createItem(
        accessToken: token,
        applicationId: applicationId,
        catalogItemStableId: catalogItemStableId,
        offeringKind: offeringKind,
        title: title,
        unitPriceMinor: unitPriceMinor,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> updatePrice({
    required String catalogItemId,
    required int unitPriceMinor,
  }) {
    return _live((token, applicationId) {
      return catalog.updatePrice(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        unitPriceMinor: unitPriceMinor,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> updateStatus({
    required String catalogItemId,
    required AuthoritativeCatalogItemStatus status,
  }) {
    return _live((token, applicationId) {
      return catalog.updateStatus(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        status: status,
      );
    });
  }

  Future<AuthoritativeInventoryBalance?> getInventory({
    required String catalogItemId,
  }) {
    return _live((token, applicationId) {
      return catalog.getInventory(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
      );
    });
  }

  Future<AuthoritativeInventoryBalance?> openInventory({
    required String catalogItemId,
    required int quantityOnHand,
    required String reason,
  }) {
    return _live((token, applicationId) {
      return catalog.openInventory(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        quantityOnHand: quantityOnHand,
        reason: reason,
      );
    });
  }

  Future<AuthoritativeInventoryBalance?> replenishInventory({
    required String catalogItemId,
    required int quantity,
    required String reason,
  }) {
    return _live((token, applicationId) {
      return catalog.replenishInventory(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        quantity: quantity,
        reason: reason,
      );
    });
  }

  Future<AuthoritativeInventoryBalance?> correctInventoryCount({
    required String catalogItemId,
    required int quantityOnHand,
    required String reason,
  }) {
    return _live((token, applicationId) {
      return catalog.correctInventoryCount(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        quantityOnHand: quantityOnHand,
        reason: reason,
      );
    });
  }

  Future<List<AuthoritativeInventoryEvent>?> listInventoryEvents({
    required String catalogItemId,
  }) {
    return _live((token, applicationId) {
      return catalog.listInventoryEvents(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
      );
    });
  }

  Future<T?> _live<T>(
    Future<T> Function(String token, String applicationId) action,
  ) async {
    if (!isLiveCatalogReady) {
      return null;
    }
    try {
      final value = await action(
        accessTokenReader.accessToken!,
        applicationId!,
      );
      lastFailure = null;
      notifyListeners();
      return value;
    } on AuthoritativeCatalogFailure catch (failure) {
      _capture(failure);
      notifyListeners();
      return null;
    }
  }

  void _capture(AuthoritativeCatalogFailure failure) {
    lastFailure = failure;
    switch (failure.code) {
      case AuthoritativeCatalogErrorCode.authenticationRequired:
        phase = BusinessCatalogLinkPhase.unavailable;
        applicationId = null;
        blocker = BusinessCatalogLinkBlocker.sessionExpired;
      case AuthoritativeCatalogErrorCode.forbidden:
        phase = BusinessCatalogLinkPhase.unavailable;
        blocker = BusinessCatalogLinkBlocker.forbidden;
      case AuthoritativeCatalogErrorCode.apiNotConfigured:
        phase = BusinessCatalogLinkPhase.unavailable;
        blocker = BusinessCatalogLinkBlocker.apiNotConfigured;
      case AuthoritativeCatalogErrorCode.catalogUnavailable:
        phase = BusinessCatalogLinkPhase.unavailable;
        blocker = BusinessCatalogLinkBlocker.lookupFailed;
      case AuthoritativeCatalogErrorCode.notFound:
      case AuthoritativeCatalogErrorCode.conflict:
      case AuthoritativeCatalogErrorCode.validationFailed:
      case AuthoritativeCatalogErrorCode.invalidApplicationId:
      case AuthoritativeCatalogErrorCode.network:
      case AuthoritativeCatalogErrorCode.malformedResponse:
      case AuthoritativeCatalogErrorCode.unknown:
        break;
    }
  }
}
