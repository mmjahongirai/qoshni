import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/app_image_placeholder.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/home/presentation/favorites/favorites_controller.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_branch_section.dart';
import 'package:qoshni/features/shops/shop.dart';
import 'package:qoshni/features/shops/shop_list_controller.dart';
import 'package:qoshni/routing/route_paths.dart';

void openShop(BuildContext context, String shopId) {
  context.pushNamed(
    RouteNames.businessDetail,
    pathParameters: {'businessId': shopId},
  );
}

/// "Closed. Opens tomorrow at 09:00", or null while the shop takes orders.
String? shopClosedLabel(AppLocalizations l10n, Shop shop) => shop.acceptsOrders
    ? null
    : nextOpeningLabel(
        l10n,
        time: shop.nextOpenTime,
        inDays: shop.nextOpenInDays,
      );

String shopDistanceLabel(AppLocalizations l10n, int meters) => meters < 1000
    ? l10n.shopDistanceMeters('$meters')
    : l10n.shopDistanceKm(
        NumberFormat('0.0', l10n.localeName).format(meters / 1000),
      );

/// A photo from the server, or an icon when there is none or it fails.
class ShopPhotoView extends StatelessWidget {
  const ShopPhotoView({
    required this.url,
    required this.icon,
    required this.height,
    this.width = double.infinity,
    this.fit = BoxFit.cover,
    super.key,
  });

  final String? url;
  final IconData icon;
  final double height;
  final double width;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final placeholder = AppImagePlaceholder(icon: icon, height: height);
    return SizedBox(
      width: width,
      height: height,
      child: url == null
          ? placeholder
          : ClipRRect(
              borderRadius: AppRadius.mdAll,
              child: Image.network(
                url!,
                fit: fit,
                errorBuilder: (_, _, _) => placeholder,
              ),
            ),
    );
  }
}

class ShopFavoriteButton extends StatelessWidget {
  const ShopFavoriteButton({required this.shopId, super.key});

  final String shopId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final favorites = getIt<FavoritesController>();
    final colorScheme = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: favorites,
      builder: (context, _) {
        final isFavorite = favorites.isFavorite(shopId);
        return IconButton(
          tooltip: isFavorite
              ? l10n.favoritesRemoveTooltip
              : l10n.favoritesAddTooltip,
          onPressed: () => favorites.toggleFavorite(shopId),
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
        );
      },
    );
  }
}

/// Category, rating and distance, whichever are known.
class ShopFacts extends StatelessWidget {
  const ShopFacts({required this.shop, super.key});

  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.bodySmall;
    final rating = shop.averageRating;
    final parts = [
      if (shop.category case final category?)
        serviceCategoryLabel(category, l10n),
      if (shop.distanceMeters case final meters?)
        shopDistanceLabel(l10n, meters),
    ];
    return Wrap(
      spacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (rating != null)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star_rounded, size: 16, color: scheme.primary),
              Text('$rating (${shop.reviewCount})', style: style),
            ],
          ),
        if (parts.isNotEmpty) Text(parts.join(' · '), style: style),
      ],
    );
  }
}

class ShopTile extends StatelessWidget {
  const ShopTile({required this.shop, super.key});

  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final closed = shopClosedLabel(l10n, shop);
    final detail =
        shop.matchedItems.isEmpty ? shop.address : shop.matchedItems.join(', ');

    return AppSurfaceCard(
      key: ValueKey('shop-${shop.stableId}'),
      padding: const EdgeInsets.all(AppSpacing.sm),
      onTap: () => openShop(context, shop.stableId),
      child: Row(
        children: [
          ShopPhotoView(
            url: shop.cover?.thumbnailUrl,
            icon: serviceCategoryIcon(shop.category),
            width: 64,
            height: 64,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shop.title,
                  style: textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                ShopFacts(shop: shop),
                if (detail != null)
                  Text(
                    detail,
                    style: textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (closed != null)
                  Text(
                    closed,
                    style: textTheme.bodySmall?.copyWith(
                      color: scheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          ShopFavoriteButton(shopId: shop.stableId),
        ],
      ),
    );
  }
}

/// The shops of [controller], with its loading, failed and empty states.
class ShopList extends StatelessWidget {
  const ShopList({
    required this.controller,
    required this.emptyTitle,
    required this.emptyBody,
    this.emptyIcon = Icons.storefront_outlined,
    this.scrollable = true,
    super.key,
  });

  final ShopListController controller;
  final String emptyTitle;
  final String emptyBody;
  final IconData emptyIcon;

  /// False inside a page that already scrolls.
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final shops = controller.shops;
        final Widget? message;
        if (shops.isNotEmpty) {
          message = null;
        } else if (controller.failed) {
          message = ShopLoadFailed(onRetry: controller.retry);
        } else if (!controller.loaded) {
          message = const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          );
        } else {
          message = AppEmptyState(
            icon: emptyIcon,
            title: emptyTitle,
            message: emptyBody,
          );
        }
        if (message != null) {
          return scrollable
              ? Center(child: SingleChildScrollView(child: message))
              : message;
        }
        final children = [
          for (final shop in shops)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ShopTile(shop: shop),
            ),
          if (controller.failed)
            ShopLoadFailed(onRetry: controller.retry)
          else if (controller.loading)
            const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (controller.hasMore)
            TextButton(
              onPressed: controller.loadMore,
              child: Text(l10n.searchLoadMore),
            ),
        ];
        return scrollable
            ? ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: children,
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              );
      },
    );
  }
}

class ShopLoadFailed extends StatelessWidget {
  const ShopLoadFailed({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppEmptyState(
      icon: Icons.cloud_off_outlined,
      title: l10n.shopsLoadFailedTitle,
      message: l10n.shopsLoadFailedBody,
      action: TextButton(
        onPressed: onRetry,
        child: Text(l10n.searchRemoteRetry),
      ),
    );
  }
}

/// Centres a page's content and keeps it from getting too wide.
class ShopPageWidth extends StatelessWidget {
  const ShopPageWidth({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      phone: _box(context, 520),
      tablet: _box(context, 760),
    );
  }

  Widget _box(BuildContext context, double maxWidth) => Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: responsivePagePadding(context),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        ),
      );
}

IconData shopItemIcon(ShopItemKind kind) => switch (kind) {
      ShopItemKind.product => Icons.shopping_bag_outlined,
      ShopItemKind.service => Icons.handyman_outlined,
    };

String shopItemUnavailableLabel(AppLocalizations l10n, ShopItem item) =>
    item.availableQuantity == null
        ? l10n.shopItemNotOrderable
        : l10n.shopItemSoldOut;
