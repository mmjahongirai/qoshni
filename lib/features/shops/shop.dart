import 'package:qoshni/features/home/presentation/data/service_category_id.dart';

/// Photo addresses; they open without signing in.
class ShopPhoto {
  const ShopPhoto({required this.thumbnailUrl, required this.mediumUrl});

  factory ShopPhoto.fromJson(
    Map<String, dynamic> json, {
    required String baseUrl,
  }) =>
      ShopPhoto(
        thumbnailUrl: '$baseUrl${json['thumbnail_path'] as String}',
        mediumUrl: '$baseUrl${json['medium_path'] as String}',
      );

  final String thumbnailUrl;
  final String mediumUrl;
}

/// A verified business a buyer can order from.
class Shop {
  const Shop({
    required this.stableId,
    required this.title,
    this.category,
    this.itemCount = 0,
    this.matchedItems = const [],
    this.cover,
    this.reviewCount = 0,
    this.averageRating,
    this.acceptsOrders = true,
    this.nextOpenTime,
    this.nextOpenInDays,
    this.branchCount = 0,
    this.address,
    this.latitude,
    this.longitude,
    this.distanceMeters,
  });

  factory Shop.fromJson(Map<String, dynamic> json, {required String baseUrl}) {
    final cover = json['cover'];
    final address = [json['city'], json['address_text']]
        .whereType<String>()
        .where((part) => part.isNotEmpty)
        .join(', ');
    return Shop(
      stableId: json['business_stable_id'] as String,
      title: json['title'] as String,
      category: tryParseServiceCategoryId(json['service_category'] as String?),
      itemCount: (json['item_count'] as num).toInt(),
      matchedItems: (json['matched_items'] as List).cast<String>(),
      cover: cover is Map<String, dynamic>
          ? ShopPhoto.fromJson(cover, baseUrl: baseUrl)
          : null,
      reviewCount: (json['review_count'] as num).toInt(),
      averageRating: (json['average_rating'] as num?)?.toDouble(),
      acceptsOrders: json['accepts_orders'] as bool,
      nextOpenTime: json['next_open_time'] as String?,
      nextOpenInDays: (json['next_open_in_days'] as num?)?.toInt(),
      branchCount: (json['branch_count'] as num).toInt(),
      address: address.isEmpty ? null : address,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      distanceMeters: (json['distance_m'] as num?)?.toInt(),
    );
  }

  final String stableId;
  final String title;

  /// Null for a category this version of the app does not know.
  final ServiceCategoryId? category;
  final int itemCount;

  /// A few item names that match the search.
  final List<String> matchedItems;
  final ShopPhoto? cover;
  final int reviewCount;
  final double? averageRating;
  final bool acceptsOrders;

  /// Set only when the shop is closed and its next opening is known.
  final String? nextOpenTime;
  final int? nextOpenInDays;
  final int branchCount;

  /// Of the nearest branch when the buyer's place is known, else the first.
  final String? address;
  final double? latitude;
  final double? longitude;
  final int? distanceMeters;
}

class ShopPage {
  const ShopPage({required this.shops, required this.hasMore});

  final List<Shop> shops;
  final bool hasMore;
}

enum ShopItemKind { product, service }

class ShopItem {
  const ShopItem({
    required this.stableId,
    required this.title,
    required this.kind,
    required this.priceSom,
    this.description = '',
    this.availableQuantity,
    this.photos = const [],
  });

  factory ShopItem.fromJson(
    Map<String, dynamic> json, {
    required String baseUrl,
  }) =>
      ShopItem(
        stableId: json['catalog_item_stable_id'] as String,
        title: json['title'] as String,
        // A server without descriptions does not send the field.
        description: json['description'] as String? ?? '',
        kind: json['offering_kind'] == 'service'
            ? ShopItemKind.service
            : ShopItemKind.product,
        priceSom: (json['unit_price_minor'] as num).toInt(),
        availableQuantity: (json['available_quantity'] as num?)?.toInt(),
        photos: [
          for (final photo in json['images'] as List)
            ShopPhoto.fromJson(photo as Map<String, dynamic>, baseUrl: baseUrl),
        ],
      );

  final String stableId;
  final String title;
  final String description;
  final ShopItemKind kind;
  final int priceSom;

  /// Null when the shop has not entered its stock; the server then refuses
  /// the order.
  final int? availableQuantity;
  final List<ShopPhoto> photos;

  bool get inStock => (availableQuantity ?? 0) > 0;
}

class ShopCatalog {
  const ShopCatalog({required this.title, required this.items});

  final String title;
  final List<ShopItem> items;
}
