import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';

/// Highest integer UZS price accepted by the owner catalog API.
const int liveCatalogMaxUnitPriceMinor = 1000000000;

const int liveCatalogStableIdMaxLength = 128;

const int liveCatalogTitleMaxLength = 256;
const int liveCatalogDescriptionMaxLength = 2000;

/// Limits of the photo upload API.
const int liveCatalogMaxImages = 5;
const int liveCatalogMaxImageBytes = 10 * 1024 * 1024;

/// Live catalog list and edits. Values shown after a write come from the
/// server response.
class BusinessLiveCatalogController extends ChangeNotifier {
  BusinessLiveCatalogController(this.integration);

  final BusinessCatalogIntegrationController integration;

  bool loading = false;
  bool saving = false;
  bool listFailed = false;
  List<AuthoritativeCatalogItem> items = const [];

  /// Null when the categories could not be read.
  List<LiveCatalogCategory>? categories = const [];
  AuthoritativeCatalogFailure? failure;

  /// Operators do not work with the catalog, so it is not requested for them.
  bool get isAllowed => integration.role?.managesCatalog ?? true;

  Future<void> open() async {
    await integration.refresh();
    await load();
  }

  Future<void> load() async {
    loading = true;
    listFailed = false;
    failure = null;
    notifyListeners();

    final applicationId = integration.applicationId;
    if (applicationId != null &&
        !authoritativeApplicationIdPattern.hasMatch(applicationId)) {
      items = const [];
      loading = false;
      listFailed = true;
      failure = const AuthoritativeCatalogFailure(
        code: AuthoritativeCatalogErrorCode.invalidApplicationId,
        message: 'A verified onboarding application id is required.',
      );
      notifyListeners();
      return;
    }
    if (!integration.isLiveCatalogReady || !isAllowed) {
      items = const [];
      loading = false;
      notifyListeners();
      return;
    }

    final listed = await integration.listItems();
    final listFailure = integration.lastFailure;
    // The catalog still works when only the categories cannot be read.
    categories = listed == null ? null : await integration.listCategories();
    loading = false;
    if (listed == null) {
      items = const [];
      listFailed = true;
      failure = listFailure;
    } else {
      items = listed;
      listFailed = false;
      failure = null;
    }
    notifyListeners();
  }

  Future<bool> createItem({
    required String catalogItemStableId,
    required AuthoritativeOfferingKind offeringKind,
    required String title,
    required int unitPriceMinor,
    String? categoryId,
  }) {
    final stableId = catalogItemStableId.trim();
    final trimmedTitle = title.trim();
    if (!_priceAllowed(unitPriceMinor) ||
        stableId.isEmpty ||
        stableId.length > liveCatalogStableIdMaxLength ||
        trimmedTitle.isEmpty ||
        trimmedTitle.length > liveCatalogTitleMaxLength) {
      return _rejectInput();
    }
    return _write(() {
      return integration.createItem(
        catalogItemStableId: stableId,
        offeringKind: offeringKind,
        title: trimmedTitle,
        unitPriceMinor: unitPriceMinor,
        categoryId: categoryId,
      );
    });
  }

  Future<bool> updateText({
    required String catalogItemId,
    required String title,
    required String description,
  }) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return _rejectInput();
    }
    return _write(() {
      return integration.updateText(
        catalogItemId: catalogItemId,
        title: trimmedTitle,
        description: description.trim(),
      );
    });
  }

  Future<bool> updatePrice({
    required String catalogItemId,
    required int unitPriceMinor,
  }) {
    if (!_priceAllowed(unitPriceMinor)) {
      return _rejectInput();
    }
    return _write(() {
      return integration.updatePrice(
        catalogItemId: catalogItemId,
        unitPriceMinor: unitPriceMinor,
      );
    });
  }

  Future<bool> addImage({
    required String catalogItemId,
    required List<int> bytes,
  }) {
    if (bytes.length > liveCatalogMaxImageBytes) {
      return _rejectInput(serverCode: 'image_too_large');
    }
    return _write(() {
      return integration.addImage(catalogItemId: catalogItemId, bytes: bytes);
    });
  }

  Future<bool> removeImage({
    required String catalogItemId,
    required String mediaId,
  }) {
    return _write(() {
      return integration.removeImage(
        catalogItemId: catalogItemId,
        mediaId: mediaId,
      );
    });
  }

  Future<bool> updateCategory({
    required String catalogItemId,
    required String? categoryId,
  }) {
    return _write(() {
      return integration.updateCategory(
        catalogItemId: catalogItemId,
        categoryId: categoryId,
      );
    });
  }

  Future<bool> updateStatus({
    required String catalogItemId,
    required AuthoritativeCatalogItemStatus status,
  }) {
    return _write(() {
      return integration.updateStatus(
        catalogItemId: catalogItemId,
        status: status,
      );
    });
  }

  bool _priceAllowed(int unitPriceMinor) {
    return unitPriceMinor >= 0 &&
        unitPriceMinor <= liveCatalogMaxUnitPriceMinor;
  }

  Future<bool> _rejectInput({String? serverCode}) async {
    failure = AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.validationFailed,
      message: 'Catalog input was rejected before a request was sent.',
      serverCode: serverCode,
    );
    notifyListeners();
    return false;
  }

  Future<bool> _write(
    Future<AuthoritativeCatalogItem?> Function() action,
  ) async {
    if (!integration.isLiveCatalogReady || saving) {
      return false;
    }
    saving = true;
    failure = null;
    notifyListeners();
    final saved = await action();
    saving = false;
    if (saved == null) {
      failure = integration.lastFailure;
      notifyListeners();
      return false;
    }
    items = [
      for (final item in items)
        item.catalogItemId == saved.catalogItemId ? saved : item,
      if (!items.any((item) => item.catalogItemId == saved.catalogItemId))
        saved,
    ];
    failure = null;
    listFailed = false;
    notifyListeners();
    return true;
  }
}
