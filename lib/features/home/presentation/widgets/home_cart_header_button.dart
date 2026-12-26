import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/routing/route_paths.dart';

class HomeCartHeaderButton extends StatelessWidget {
  const HomeCartHeaderButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cartService = getIt<QoshniCartService>();

    return ListenableBuilder(
      listenable: cartService,
      builder: (context, _) {
        final count = cartService.cart.totalUnitCount;
        return Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          child: IconButton(
            tooltip: l10n.cartOpenTooltip,
            visualDensity: VisualDensity.compact,
            onPressed: () => context.pushNamed(RouteNames.cart),
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        );
      },
    );
  }
}
