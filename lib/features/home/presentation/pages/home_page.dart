import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/localization/locale_controller.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/theme/theme_controller.dart';
import 'package:qoshni/core/widgets/primary_navigation_shell.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/home/presentation/widgets/home_header.dart';
import 'package:qoshni/features/home/presentation/widgets/home_search_field.dart';
import 'package:qoshni/features/home/presentation/widgets/home_section_title.dart';
import 'package:qoshni/features/home/presentation/widgets/map_preview_card.dart';
import 'package:qoshni/features/home/presentation/widgets/service_category_grid.dart';
import 'package:qoshni/features/location/application/qoshni_map_location_controller.dart';
import 'package:qoshni/features/search/domain/qoshni_search_location.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_list_controller.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';
import 'package:qoshni/routing/route_paths.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _location = getIt<QoshniMapLocationController>();
  final _shops = ShopListController(getIt<ShopApi>().list, pageSize: 10);
  QoshniSearchLocation? _near;

  @override
  void initState() {
    super.initState();
    _near = _location.devicePlace;
    _location.addListener(_onLocation);
    _shops.load(ShopQuery(near: _near));
  }

  @override
  void dispose() {
    _location.removeListener(_onLocation);
    _shops.dispose();
    super.dispose();
  }

  void _onLocation() {
    final place = _location.devicePlace;
    if (place == null || place == _near) {
      return;
    }
    setState(() => _near = place);
    _shops.load(ShopQuery(near: place));
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryNavigationShell(
      destination: PrimaryNavDestination.home,
      body: SafeArea(
        child: ResponsiveLayout(
          phone: _content(context, 520),
          tablet: _content(context, 760),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, double maxWidth) {
    final l10n = AppLocalizations.of(context);
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        padding: responsivePagePadding(context),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                themeController: getIt<ThemeController>(),
                localeController: getIt<LocaleController>(),
              ),
              const SizedBox(height: AppSpacing.lg),
              HomeSearchField(
                hintText: l10n.homeSearchHint,
                onTap: () => context.pushNamed(RouteNames.search),
              ),
              const SizedBox(height: AppSpacing.lg),
              MapPreviewCard(
                l10n: l10n,
                onOpenMap: (intent) => context.pushNamed(
                  RouteNames.map,
                  extra: intent,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              HomeSectionTitle(title: l10n.homeMainHeading),
              const SizedBox(height: AppSpacing.md),
              ServiceCategoryGrid(
                categories: ServiceCategoryId.values,
                onCategorySelected: (categoryId) => context.pushNamed(
                  RouteNames.categoryListing,
                  pathParameters: {'categoryId': categoryId.name},
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              HomeSectionTitle(
                title: _near == null ? l10n.shopsTitle : l10n.homeNearbyTitle,
              ),
              const SizedBox(height: AppSpacing.md),
              ShopList(
                controller: _shops,
                emptyTitle: l10n.shopsEmptyTitle,
                emptyBody: l10n.shopsEmptyBody,
                scrollable: false,
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
