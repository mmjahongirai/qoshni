/// Server catalog and inventory values. Prices are integer UZS minor units.
library;

enum AuthoritativeOfferingKind {
  product('product'),
  service('service');

  const AuthoritativeOfferingKind(this.wireValue);
  final String wireValue;

  static AuthoritativeOfferingKind parse(String raw) {
    for (final kind in AuthoritativeOfferingKind.values) {
      if (kind.wireValue == raw) {
        return kind;
      }
    }
    throw const AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.malformedResponse,
      message: 'Unexpected offering kind.',
    );
  }
}

enum AuthoritativeCatalogItemStatus {
  active('active'),
  inactive('inactive'),
  archived('archived');

  const AuthoritativeCatalogItemStatus(this.wireValue);
  final String wireValue;

  static AuthoritativeCatalogItemStatus parse(String raw) {
    for (final status in AuthoritativeCatalogItemStatus.values) {
      if (status.wireValue == raw) {
        return status;
      }
    }
    throw const AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.malformedResponse,
      message: 'Unexpected catalog status.',
    );
  }
}

enum AuthoritativeInventoryEventKind {
  opened('opened'),
  replenished('replenished'),
  countCorrected('count_corrected');

  const AuthoritativeInventoryEventKind(this.wireValue);
  final String wireValue;

  static AuthoritativeInventoryEventKind parse(String raw) {
    for (final kind in AuthoritativeInventoryEventKind.values) {
      if (kind.wireValue == raw) {
        return kind;
      }
    }
    throw const AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.malformedResponse,
      message: 'Unexpected inventory event kind.',
    );
  }
}

enum AuthoritativeCatalogErrorCode {
  authenticationRequired,
  forbidden,
  notFound,
  conflict,
  validationFailed,
  catalogUnavailable,
  apiNotConfigured,
  invalidApplicationId,
  network,
  malformedResponse,
  unknown,
}

class AuthoritativeCatalogFailure implements Exception {
  const AuthoritativeCatalogFailure({
    required this.code,
    required this.message,
    this.serverCode,
  });

  final AuthoritativeCatalogErrorCode code;
  final String message;
  final String? serverCode;

  bool get isSessionExpired =>
      code == AuthoritativeCatalogErrorCode.authenticationRequired;

  @override
  String toString() => 'AuthoritativeCatalogFailure(${code.name})';
}

final RegExp authoritativeApplicationIdPattern = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

void requireAuthoritativeApplicationId(String applicationId) {
  if (!authoritativeApplicationIdPattern.hasMatch(applicationId)) {
    throw const AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.invalidApplicationId,
      message: 'A verified onboarding application id is required.',
    );
  }
}

/// A platform category. Top ones hold [children]; there are two levels.
class LiveCatalogCategory {
  const LiveCatalogCategory({
    required this.categoryId,
    required this.nameUz,
    required this.nameRu,
    required this.nameEn,
    this.children = const [],
  });

  factory LiveCatalogCategory.fromJson(Map<String, dynamic> json) {
    return LiveCatalogCategory(
      categoryId: _string(json, 'category_id'),
      nameUz: _string(json, 'name_uz'),
      nameRu: _string(json, 'name_ru'),
      nameEn: _string(json, 'name_en'),
      children: [
        for (final child in json['children'] as List? ?? const [])
          if (child is Map<String, dynamic>) LiveCatalogCategory.fromJson(child),
      ],
    );
  }

  final String categoryId;
  final String nameUz;
  final String nameRu;
  final String nameEn;
  final List<LiveCatalogCategory> children;

  String name(String languageCode) => switch (languageCode) {
        'ru' => nameRu,
        'en' => nameEn,
        _ => nameUz,
      };
}

/// One photo of an offering, with full addresses.
class LiveCatalogImage {
  const LiveCatalogImage({
    required this.mediaId,
    required this.thumbnailUrl,
    required this.mediumUrl,
  });

  final String mediaId;
  final String thumbnailUrl;
  final String mediumUrl;
}

class AuthoritativeCatalogItem {
  const AuthoritativeCatalogItem({
    required this.catalogItemId,
    required this.businessApplicationId,
    required this.catalogItemStableId,
    required this.offeringKind,
    required this.title,
    required this.unitPriceMinor,
    required this.currencyCode,
    required this.pricingRevision,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.description = '',
    this.categoryId,
    this.images = const [],
  });

  final String catalogItemId;
  final String businessApplicationId;
  final String catalogItemStableId;
  final AuthoritativeOfferingKind offeringKind;
  final String title;
  final String description;
  final int unitPriceMinor;
  final String currencyCode;
  final int pricingRevision;
  final AuthoritativeCatalogItemStatus status;

  /// Null when the item is not in a category.
  final String? categoryId;

  /// The first one is the cover.
  final List<LiveCatalogImage> images;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// The server sends photo paths; [baseUrl] makes them full addresses.
  factory AuthoritativeCatalogItem.fromJson(
    Map<String, dynamic> json, {
    String baseUrl = '',
  }) {
    return AuthoritativeCatalogItem(
      catalogItemId: _string(json, 'catalog_item_id'),
      businessApplicationId: _string(json, 'business_application_id'),
      catalogItemStableId: _string(json, 'catalog_item_stable_id'),
      offeringKind: AuthoritativeOfferingKind.parse(
        _string(json, 'offering_kind'),
      ),
      title: _string(json, 'title'),
      // A server without descriptions does not send the field.
      description: json['description'] as String? ?? '',
      unitPriceMinor: _int(json, 'unit_price_minor'),
      currencyCode: _string(json, 'currency_code'),
      pricingRevision: _int(json, 'pricing_revision'),
      status: AuthoritativeCatalogItemStatus.parse(_string(json, 'status')),
      categoryId: json['category_id'] as String?,
      images: [
        for (final image
            in (json['images'] as List? ?? const [])
                .whereType<Map<String, dynamic>>())
          LiveCatalogImage(
            mediaId: _string(image, 'media_id'),
            thumbnailUrl: '$baseUrl${_string(image, 'thumbnail_path')}',
            mediumUrl: '$baseUrl${_string(image, 'medium_path')}',
          ),
      ],
      createdAt: DateTime.parse(_string(json, 'created_at')),
      updatedAt: DateTime.parse(_string(json, 'updated_at')),
    );
  }
}

class AuthoritativeInventoryBalance {
  const AuthoritativeInventoryBalance({
    required this.catalogItemId,
    required this.quantityOnHand,
    required this.reservedQuantity,
    required this.availableQuantity,
    required this.updatedAt,
  });

  final String catalogItemId;
  final int quantityOnHand;
  final int reservedQuantity;
  final int availableQuantity;
  final DateTime updatedAt;

  factory AuthoritativeInventoryBalance.fromJson(Map<String, dynamic> json) {
    return AuthoritativeInventoryBalance(
      catalogItemId: _string(json, 'catalog_item_id'),
      quantityOnHand: _int(json, 'quantity_on_hand'),
      reservedQuantity: _int(json, 'reserved_quantity'),
      availableQuantity: _int(json, 'available_quantity'),
      updatedAt: DateTime.parse(_string(json, 'updated_at')),
    );
  }
}

class AuthoritativeInventoryEvent {
  const AuthoritativeInventoryEvent({
    required this.eventId,
    required this.catalogItemId,
    required this.actorUserId,
    required this.kind,
    required this.quantityDelta,
    required this.quantityOnHandAfter,
    required this.reservedQuantityAfter,
    required this.reason,
    required this.createdAt,
  });

  final String eventId;
  final String catalogItemId;
  final String actorUserId;
  final AuthoritativeInventoryEventKind kind;
  final int quantityDelta;
  final int quantityOnHandAfter;
  final int reservedQuantityAfter;
  final String reason;
  final DateTime createdAt;

  factory AuthoritativeInventoryEvent.fromJson(Map<String, dynamic> json) {
    return AuthoritativeInventoryEvent(
      eventId: _string(json, 'event_id'),
      catalogItemId: _string(json, 'catalog_item_id'),
      actorUserId: _string(json, 'actor_user_id'),
      kind: AuthoritativeInventoryEventKind.parse(_string(json, 'kind')),
      quantityDelta: _int(json, 'quantity_delta'),
      quantityOnHandAfter: _int(json, 'quantity_on_hand_after'),
      reservedQuantityAfter: _int(json, 'reserved_quantity_after'),
      reason: _string(json, 'reason'),
      createdAt: DateTime.parse(_string(json, 'created_at')),
    );
  }
}

String _string(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! String || value.isEmpty) {
    throw AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.malformedResponse,
      message: 'Missing $key.',
    );
  }
  return value;
}

int _int(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! int) {
    throw AuthoritativeCatalogFailure(
      code: AuthoritativeCatalogErrorCode.malformedResponse,
      message: 'Missing $key.',
    );
  }
  return value;
}
