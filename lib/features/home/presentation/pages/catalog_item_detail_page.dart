import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/app_price_text.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_item.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_line_reference.dart';
import 'package:qoshni/features/checkout/domain/qoshni_universal_cart.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/features/home/presentation/widgets/home_cart_header_button.dart';
import 'package:qoshni/features/shops/shop.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';

/// One item of a shop, with the button that puts it in the cart.
class CatalogItemDetailPage extends StatefulWidget {
  const CatalogItemDetailPage({
    required this.businessId,
    required this.catalogItemId,
    super.key,
  });

  final String businessId;
  final String catalogItemId;

  @override
  State<CatalogItemDetailPage> createState() => _CatalogItemDetailPageState();
}

class _CatalogItemDetailPageState extends State<CatalogItemDetailPage> {
  bool _loading = true;
  bool _failed = false;
  ShopCatalog? _shop;
  ShopItem? _item;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    ShopCatalog? shop;
    var failed = false;
    try {
      shop = await getIt<ShopApi>().catalog(widget.businessId);
    } on ApiFailure {
      failed = true;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _loading = false;
      _failed = failed;
      _shop = shop;
      _item = shop?.items
          .where((item) => item.stableId == widget.catalogItemId)
          .firstOrNull;
    });
  }

  void _retry() {
    setState(() => _loading = true);
    _load();
  }

  Future<void> _addToCart(ShopCatalog shop, ShopItem item) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final cart = getIt<QoshniCartService>();
    QoshniCartMutationResult add() => cart.addLine(
          reference: QoshniCartLineReference(
            businessStableId: widget.businessId,
            catalogItemStableId: item.stableId,
          ),
          product: QoshniCartProduct(
            title: item.title,
            businessTitle: shop.title,
            unitPriceSom: item.priceSom,
            isService: item.kind == ShopItemKind.service,
            photoUrl: item.photos.firstOrNull?.thumbnailUrl,
          ),
        );

    var result = add();
    if (result == QoshniCartMutationResult.otherBusiness) {
      if (!await _confirmReplace(cart.cart)) {
        return;
      }
      cart.clear();
      result = add();
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            result == QoshniCartMutationResult.success
                ? l10n.cartAddedSnackBar(item.title)
                : l10n.cartLimitReached,
          ),
        ),
      );
  }

  /// One order is served by one shop.
  Future<bool> _confirmReplace(QoshniUniversalCart cart) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.cartOtherShopTitle),
        content: Text(
          l10n.cartOtherShopBody(cart.linesInOrder.first.product.businessTitle),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cartClearConfirmCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.cartOtherShopConfirm),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shop = _shop;
    final item = _item;
    final Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_failed) {
      body = Center(child: ShopLoadFailed(onRetry: _retry));
    } else if (shop == null || item == null) {
      body = Center(
        child: AppEmptyState(
          icon: Icons.inventory_2_outlined,
          title: l10n.catalogItemDetailNotFoundTitle,
          message: l10n.catalogItemDetailNotFoundBody,
        ),
      );
    } else {
      body = _details(l10n, shop, item);
    }
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(item?.title ?? ''),
        actions: const [HomeCartHeaderButton()],
      ),
      body: SafeArea(child: body),
    );
  }

  Widget _details(AppLocalizations l10n, ShopCatalog shop, ShopItem item) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return ShopPageWidth(
      child: ListView(
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.photos.length < 2)
                  ShopPhotoView(
                    url: item.photos.firstOrNull?.mediumUrl,
                    icon: shopItemIcon(item.kind),
                    height: 260,
                    fit: BoxFit.contain,
                  )
                else
                  SizedBox(
                    height: 260,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: item.photos.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.xs),
                      itemBuilder: (_, index) => ShopPhotoView(
                        url: item.photos[index].mediumUrl,
                        icon: shopItemIcon(item.kind),
                        width: 260,
                        height: 260,
                      ),
                    ),
                  ),
                const SizedBox(height: AppSpacing.md),
                Text(item.title, style: textTheme.headlineSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.kind == ShopItemKind.service
                      ? l10n.catalogItemTypeService
                      : l10n.catalogItemTypeProduct,
                  style: textTheme.titleSmall?.copyWith(color: scheme.primary),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppPriceText(
                  label: formatSom(l10n, item.priceSom),
                  emphasis: PriceEmphasis.total,
                ),
                if (item.description.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(item.description, style: textTheme.bodyMedium),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppSurfaceCard(
            onTap: () => openShop(context, widget.businessId),
            child: Row(
              children: [
                Icon(Icons.storefront_outlined, color: scheme.primary),
                const SizedBox(width: AppSpacing.xs),
                Expanded(child: Text(shop.title)),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (!item.inStock)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Text(
                shopItemUnavailableLabel(l10n, item),
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(color: scheme.error),
              ),
            ),
          FilledButton.icon(
            key: const ValueKey('add-to-cart'),
            onPressed: item.inStock ? () => _addToCart(shop, item) : null,
            icon: const Icon(Icons.add_shopping_cart_outlined),
            label: Text(l10n.cartAddToCart),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}
