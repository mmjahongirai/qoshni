import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/features/home/presentation/widgets/cart_line_tile.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/app_price_text.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/routing/route_paths.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cartService = getIt<QoshniCartService>();

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.cartTitle),
        actions: [
          ListenableBuilder(
            listenable: cartService,
            builder: (context, _) {
              if (cartService.isEmpty) {
                return const SizedBox.shrink();
              }
              return TextButton(
                onPressed: () => _confirmClearCart(context, l10n, cartService),
                child: Text(l10n.cartClearAction),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: cartService,
          builder: (context, _) {
            return ResponsiveLayout(
              phone: _CartBody(
                maxWidth: 520,
                l10n: l10n,
                cartService: cartService,
              ),
              tablet: _CartBody(
                maxWidth: 760,
                l10n: l10n,
                cartService: cartService,
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _confirmClearCart(
    BuildContext context,
    AppLocalizations l10n,
    QoshniCartService cartService,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.cartClearConfirmTitle),
          content: Text(l10n.cartClearConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cartClearConfirmCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.cartClearConfirmYes),
            ),
          ],
        );
      },
    );
    if (confirmed == true) {
      cartService.clear();
    }
  }
}

class _CartBody extends StatelessWidget {
  const _CartBody({
    required this.maxWidth,
    required this.l10n,
    required this.cartService,
  });

  final double maxWidth;
  final AppLocalizations l10n;
  final QoshniCartService cartService;

  @override
  Widget build(BuildContext context) {
    final lines = cartService.cart.linesInOrder;

    if (lines.isEmpty) {
      return _CartEmptyState(l10n: l10n);
    }

    return Align(
      alignment: Alignment.topCenter,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.md),
            child: Text(
              lines.first.product.businessTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: responsivePagePadding(context),
              itemCount: lines.length,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final line = lines[index];
                return CartLineTile(
                  line: line,
                  actions: _QuantityButtons(
                    quantity: line.quantity,
                    onIncrement: () =>
                        cartService.incrementQuantity(line.reference),
                    onDecrement: () =>
                        cartService.decrementQuantity(line.reference),
                    onRemove: () => cartService.removeLine(line.reference),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: responsivePagePadding(context),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppPriceText(
                          label: l10n.cartEstimatedTotalLabel(
                            formatSom(l10n, cartService.cart.totalSom),
                          ),
                          emphasis: PriceEmphasis.total,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.cartTotalNote,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.pushNamed(RouteNames.checkout),
                    child: Text(l10n.cartProceedCheckout),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityButtons extends StatelessWidget {
  const _QuantityButtons({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: l10n.cartQuantityDecrease,
          onPressed: onDecrement,
          icon: const Icon(Icons.remove_circle_outline),
        ),
        Text('$quantity', style: Theme.of(context).textTheme.titleMedium),
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: l10n.cartQuantityIncrease,
          onPressed: onIncrement,
          icon: const Icon(Icons.add_circle_outline),
        ),
        const Spacer(),
        IconButton(
          tooltip: l10n.cartRemoveItem,
          onPressed: onRemove,
          icon: Icon(
            Icons.delete_outline,
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    );
  }
}

class _CartEmptyState extends StatelessWidget {
  const _CartEmptyState({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppEmptyState(
        icon: Icons.shopping_cart_outlined,
        title: l10n.cartEmptyTitle,
        message: l10n.cartEmptyBody,
        action: FilledButton(
          onPressed: () => context.go(RoutePaths.home),
          child: Text(l10n.cartBrowseHome),
        ),
      ),
    );
  }
}
