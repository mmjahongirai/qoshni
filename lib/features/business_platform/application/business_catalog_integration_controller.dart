import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/business_onboarding/domain/onboarding_failure.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog_repository.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';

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

/// One verified business the signed-in person owns or works for.
class VerifiedApplicationSummary {
  const VerifiedApplicationSummary({
    required this.id,
    required this.title,
    this.role = BusinessMemberRole.owner,
  });

  final String id;

  /// Trade name, else legal name, else the id.
  final String title;
  final BusinessMemberRole role;
}

/// Reads verified businesses. Local business profile ids are not
/// accepted.
abstract class VerifiedApplicationLookup {
  Future<List<VerifiedApplicationSummary>> verifiedApplications({
    required String accessToken,
  });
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

/// Links the signed-in owner or staff member to one verified onboarding application.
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

  /// The person's role in the linked business, or null when none is linked.
  BusinessMemberRole? get role {
    for (final summary in available) {
      if (summary.id == applicationId) {
        return summary.role;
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
      if (phase == BusinessCatalogLinkPhase.loading) {
        phase = BusinessCatalogLinkPhase.unavailable;
        blocker = BusinessCatalogLinkBlocker.lookupFailed;
      }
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

  Future<List<LiveCatalogCategory>?> listCategories() {
    return _live((token, applicationId) {
      return catalog.listCategories(
        accessToken: token,
        applicationId: applicationId,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> addImage({
    required String catalogItemId,
    required List<int> bytes,
  }) {
    return _live((token, applicationId) {
      return catalog.addImage(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        bytes: bytes,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> removeImage({
    required String catalogItemId,
    required String mediaId,
  }) {
    return _live((token, applicationId) {
      return catalog.removeImage(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        mediaId: mediaId,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> updateCategory({
    required String catalogItemId,
    required String? categoryId,
  }) {
    return _live((token, applicationId) {
      return catalog.updateCategory(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        categoryId: categoryId,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> createItem({
    required String catalogItemStableId,
    required AuthoritativeOfferingKind offeringKind,
    required String title,
    required int unitPriceMinor,
    String? categoryId,
  }) {
    return _live((token, applicationId) {
      return catalog.createItem(
        accessToken: token,
        applicationId: applicationId,
        catalogItemStableId: catalogItemStableId,
        offeringKind: offeringKind,
        title: title,
        unitPriceMinor: unitPriceMinor,
        categoryId: categoryId,
      );
    });
  }

  Future<AuthoritativeCatalogItem?> updateText({
    required String catalogItemId,
    required String title,
    required String description,
  }) {
    return _live((token, applicationId) {
      return catalog.updateText(
        accessToken: token,
        applicationId: applicationId,
        catalogItemId: catalogItemId,
        title: title,
        description: description,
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
      case AuthoritativeCatalogErrorCode.catalogUnavailable
          when failure.serverCode == 'image_storage_unavailable':
        // Only photos are down; the rest of the catalog still works.
        break;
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
