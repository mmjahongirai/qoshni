import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/location/application/qoshni_map_location_controller.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_list_controller.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';

class CategoryListingPage extends StatefulWidget {
  const CategoryListingPage({
    required this.categoryId,
    super.key,
  });

  /// Null for a link to a category that does not exist.
  final ServiceCategoryId? categoryId;

  @override
  State<CategoryListingPage> createState() => _CategoryListingPageState();
}

class _CategoryListingPageState extends State<CategoryListingPage> {
  final _shops = ShopListController(getIt<ShopApi>().list);

  @override
  void initState() {
    super.initState();
    if (widget.categoryId case final category?) {
      _shops.load(
        ShopQuery(
          category: category,
          near: getIt<QoshniMapLocationController>().devicePlace,
        ),
      );
    }
  }

  @override
  void dispose() {
    _shops.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final category = widget.categoryId;
    final body = category == null
        ? Center(
            child: AppEmptyState(
              icon: Icons.storefront_outlined,
              title: l10n.categoryListingUnknownTitle,
              message: l10n.categoryListingUnknownBody,
            ),
          )
        : ShopList(
            controller: _shops,
            emptyTitle: l10n.categoryListingEmptyTitle,
            emptyBody: l10n.categoryListingEmptyBody,
          );
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(
          category == null
              ? l10n.categoryListingUnknownTitle
              : serviceCategoryLabel(category, l10n),
        ),
      ),
      body: SafeArea(child: ShopPageWidth(child: body)),
    );
  }
}
