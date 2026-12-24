import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_price_controller.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_price.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';

String checkoutDeliveryProblemLabel(
  AppLocalizations l10n,
  QoshniDeliveryProblem problem,
) =>
    switch (problem) {
      QoshniDeliveryProblem.unavailable => l10n.checkoutDeliveryUnavailable,
      QoshniDeliveryProblem.addressRequired => l10n.checkoutAddressRequired,
      QoshniDeliveryProblem.branchRequired => l10n.checkoutBranchChoose,
      QoshniDeliveryProblem.outOfArea => l10n.checkoutOutOfDeliveryArea,
    };

/// Price, discount, delivery and total the server charges. Hidden until it is known.
class CheckoutPriceSummary extends StatelessWidget {
  const CheckoutPriceSummary({super.key, required this.controller});

  final QoshniCheckoutPriceController controller;

  @override
  Widget build(BuildContext context) {
    final price = controller.price;
    if (price == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    String money(int amount) =>
        l10n.tradeRulesAmount(formatUzsGrouped(amount, l10n.localeName));
    final minimum = price.minimumOrderMinor;
    final delivers = controller.isDelivery && price.deliveryAvailable;

    Widget row(String label, String value, TextStyle? style) => Row(
          children: [
            Expanded(child: Text(label, style: style)),
            Text(value, style: style),
          ],
        );

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        key: const ValueKey('checkout-server-price'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (price.discountMinor > 0 || delivers)
            row(
              l10n.checkoutPriceSubtotal,
              money(price.subtotalMinor),
              textTheme.bodyMedium,
            ),
          if (price.discountMinor > 0)
            row(
              l10n.checkoutPriceDiscount,
              '−${money(price.discountMinor)}',
              textTheme.bodyMedium?.copyWith(color: scheme.primary),
            ),
          if (delivers)
            row(
              l10n.checkoutPriceDelivery,
              price.deliveryFeeMinor == 0
                  ? l10n.checkoutDeliveryFree
                  : money(price.deliveryFeeMinor),
              textTheme.bodyMedium,
            ),
          row(
            l10n.checkoutPriceTotal,
            money(price.totalMinor),
            textTheme.titleSmall,
          ),
          if (price.deliveryProblem case final problem?)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Text(
                checkoutDeliveryProblemLabel(l10n, problem),
                key: const ValueKey('checkout-delivery-unavailable'),
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          if (minimum != null && !price.meetsMinimum)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Text(
                l10n.checkoutBelowMinimum(money(minimum)),
                key: const ValueKey('checkout-below-minimum'),
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
