import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_price_text.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_item.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/features/shops/shop.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';

/// One cart line; [actions] sits between the unit price and the line total.
class CartLineTile extends StatelessWidget {
  const CartLineTile({required this.line, required this.actions, super.key});

  final QoshniCartItem line;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final product = line.product;
    return AppSurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShopPhotoView(
            url: product.photoUrl,
            icon: shopItemIcon(
              product.isService ? ShopItemKind.service : ShopItemKind.product,
            ),
            width: 56,
            height: 56,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppPriceText(
                  label: formatSom(l10n, product.unitPriceSom),
                  emphasis: PriceEmphasis.secondary,
                ),
                const SizedBox(height: AppSpacing.xs),
                actions,
                AppPriceText(
                  label: l10n.cartLineSubtotal(
                    formatSom(l10n, line.subtotalSom),
                  ),
                  emphasis: PriceEmphasis.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
