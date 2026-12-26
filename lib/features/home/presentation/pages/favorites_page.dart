import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/primary_navigation_shell.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/favorites/favorites_controller.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_list_controller.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';
import 'package:qoshni/routing/route_paths.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final _favorites = getIt<FavoritesController>();
  final _shops = ShopListController(
    getIt<ShopApi>().list,
    pageSize: ShopApi.maxPageSize,
  );

  @override
  void initState() {
    super.initState();
    _favorites.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    _favorites.removeListener(_load);
    _shops.dispose();
    super.dispose();
  }

  void _load() {
    final ids = _favorites.shopIds;
    if (ids.isNotEmpty) {
      // The newest ones, as many as one request may name.
      _shops.load(
        ShopQuery(shopIds: ids.reversed.take(ShopApi.maxPageSize).toList()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PrimaryNavigationShell(
      destination: PrimaryNavDestination.favorites,
      body: Scaffold(
        appBar: AppBar(
          leading: primaryTabLeading(context),
          title: Text(l10n.favoritesTitle),
        ),
        body: SafeArea(
          child: ListenableBuilder(
            listenable: _favorites,
            builder: (context, _) => ShopPageWidth(
              child: _favorites.shopIds.isEmpty
                  ? Center(
                      child: AppEmptyState(
                        icon: Icons.favorite_border_rounded,
                        title: l10n.favoritesEmptyTitle,
                        message: l10n.favoritesEmptyBody,
                        action: FilledButton(
                          onPressed: () => context.go(RoutePaths.home),
                          child: Text(l10n.favoritesGoHome),
                        ),
                      ),
                    )
                  : ShopList(
                      controller: _shops,
                      emptyTitle: l10n.businessDetailNotFoundTitle,
                      emptyBody: l10n.businessDetailNotFoundBody,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
