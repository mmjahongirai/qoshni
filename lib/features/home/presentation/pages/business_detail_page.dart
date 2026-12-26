import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/app_price_text.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/checkout/data/branch_availability_api.dart';
import 'package:qoshni/features/checkout/domain/qoshni_branch_availability.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_branch_section.dart';
import 'package:qoshni/features/home/presentation/widgets/home_cart_header_button.dart';
import 'package:qoshni/features/location/application/qoshni_map_location_controller.dart';
import 'package:qoshni/features/reviews/presentation/shop_reviews_section.dart';
import 'package:qoshni/features/search/application/qoshni_search_map_focus_controller.dart';
import 'package:qoshni/features/search/domain/qoshni_search_location.dart';
import 'package:qoshni/features/shops/shop.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';
import 'package:qoshni/routing/route_paths.dart';

/// One shop: where it is, when it is open, what it sells, what buyers say.
class BusinessDetailPage extends StatefulWidget {
  const BusinessDetailPage({
    required this.businessId,
    super.key,
  });

  final String businessId;

  @override
  State<BusinessDetailPage> createState() => _BusinessDetailPageState();
}

class _BusinessDetailPageState extends State<BusinessDetailPage> {
  bool _loading = true;
  bool _failed = false;

  /// Null when the shop is not open to buyers.
  ShopCatalog? _catalog;
  Shop? _shop;
  QoshniBranchAvailability? _branches;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final api = getIt<ShopApi>();
    final id = widget.businessId;
    final near = getIt<QoshniMapLocationController>().devicePlace;
    try {
      final results = await Future.wait<Object?>([
        api.catalog(id),
        api.list(ShopQuery(shopIds: [id], near: near)),
        getIt<BranchAvailabilityApi>().fetch(id),
      ]);
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _catalog = results[0] as ShopCatalog?;
        // Missing when the shop has nothing on sale.
        _shop = (results[1]! as ShopPage).shops.firstOrNull;
        _branches = results[2] as QoshniBranchAvailability?;
      });
    } on ApiFailure {
      if (mounted) {
        setState(() {
          _loading = false;
          _failed = true;
        });
      }
    }
  }

  void _retry() {
    setState(() {
      _loading = true;
      _failed = false;
    });
    _load();
  }

  void _showOnMap(Shop shop) {
    getIt<QoshniSearchMapFocusController>().focusOn(
      resultTitle: shop.title,
      searchLocation: QoshniSearchLocation(
        latitude: shop.latitude!,
        longitude: shop.longitude!,
      ),
    );
    context.push(RoutePaths.map);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final catalog = _catalog;
    final Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_failed) {
      body = Center(child: ShopLoadFailed(onRetry: _retry));
    } else if (catalog == null) {
      body = Center(
        child: AppEmptyState(
          icon: Icons.store_mall_directory_outlined,
          title: l10n.businessDetailNotFoundTitle,
          message: l10n.businessDetailNotFoundBody,
        ),
      );
    } else {
      body = _details(l10n, catalog);
    }
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(
          catalog?.title ??
              (_loading || _failed ? '' : l10n.businessDetailNotFoundTitle),
        ),
        actions: [
          if (catalog != null) ShopFavoriteButton(shopId: widget.businessId),
          const HomeCartHeaderButton(),
        ],
      ),
      body: SafeArea(child: body),
    );
  }

  Widget _details(AppLocalizations l10n, ShopCatalog catalog) {
    final shop = _shop;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final closed = shop == null ? null : shopClosedLabel(l10n, shop);
    final branches = _branches?.branches ?? const <QoshniBranchOption>[];

    return ShopPageWidth(
      child: ListView(
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShopPhotoView(
                  url: shop?.cover?.mediumUrl,
                  icon: serviceCategoryIcon(shop?.category),
                  height: 160,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(catalog.title, style: textTheme.headlineSmall),
                if (shop != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  ShopFacts(shop: shop),
                ],
                if (closed != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    closed,
                    key: const ValueKey('shop-closed'),
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _Section(
            title: l10n.businessDetailSectionCatalog,
            icon: Icons.inventory_2_outlined,
            children: [
              if (catalog.items.isEmpty)
                Text(
                  l10n.businessDetailCatalogEmptyTitle,
                  style: textTheme.bodyMedium,
                ),
                for (final item in catalog.items)
                  _ItemTile(shopId: widget.businessId, item: item),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          _Section(
            title: l10n.businessDetailSectionLocation,
            icon: Icons.place_outlined,
            children: [
              if (branches.isEmpty)
                Text(
                  shop?.address ?? l10n.shopNoAddress,
                  style: textTheme.bodyMedium,
                ),
              for (final branch in branches) _BranchTile(branch: branch),
              if (shop?.latitude != null && shop?.longitude != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => _showOnMap(shop!),
                    icon: const Icon(Icons.map_outlined),
                    label: Text(l10n.searchShowOnMapAction),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ShopReviewsSection(businessStableId: widget.businessId),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: AppSpacing.xs),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          ...children,
        ],
      ),
    );
  }
}

class _BranchTile extends StatelessWidget {
  const _BranchTile({required this.branch});

  final QoshniBranchOption branch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = checkoutBranchStatusLabel(l10n, branch);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(branch.name, style: textTheme.titleSmall),
          Text(
            [branch.address, branch.landmark]
                .whereType<String>()
                .where((part) => part.isNotEmpty)
                .join(' · '),
            style: textTheme.bodyMedium,
          ),
          if (status != null)
            Text(
              status,
              style: textTheme.bodySmall?.copyWith(
                color: branch.acceptsOrders ? scheme.primary : scheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.shopId, required this.item});

  final String shopId;
  final ShopItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return ListTile(
      key: ValueKey('shop-item-${item.stableId}'),
      contentPadding: EdgeInsets.zero,
      leading: ShopPhotoView(
        url: item.photos.firstOrNull?.thumbnailUrl,
        icon: shopItemIcon(item.kind),
        width: 56,
        height: 56,
      ),
      title: Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppPriceText(
            label: formatSom(l10n, item.priceSom),
            emphasis: PriceEmphasis.primary,
          ),
          if (!item.inStock)
            Text(
              shopItemUnavailableLabel(l10n, item),
              style: textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
        ],
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.pushNamed(
        RouteNames.catalogItemDetail,
        pathParameters: {'businessId': shopId, 'catalogItemId': item.stableId},
      ),
    );
  }
}
