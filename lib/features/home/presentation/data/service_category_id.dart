import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';

/// Stable category identifiers for routing and filtering (not localized).
///
/// Pharmacies are left out: medicines need a licence the platform does not
/// check yet, and the server does not show such shops either.
enum ServiceCategoryId {
  groceries,
  restaurants,
  shops,
  masters,
  rent,
}

ServiceCategoryId? tryParseServiceCategoryId(String? raw) =>
    ServiceCategoryId.values.asNameMap()[raw];

String serviceCategoryLabel(ServiceCategoryId id, AppLocalizations l10n) {
  return switch (id) {
    ServiceCategoryId.groceries => l10n.categoryGroceries,
    ServiceCategoryId.restaurants => l10n.categoryRestaurants,
    ServiceCategoryId.shops => l10n.categoryShops,
    ServiceCategoryId.masters => l10n.categoryMasters,
    ServiceCategoryId.rent => l10n.categoryRent,
  };
}

IconData serviceCategoryIcon(ServiceCategoryId? id) {
  return switch (id) {
    ServiceCategoryId.groceries => Icons.shopping_basket_outlined,
    ServiceCategoryId.restaurants => Icons.restaurant_outlined,
    ServiceCategoryId.shops || null => Icons.storefront_outlined,
    ServiceCategoryId.masters => Icons.handyman_outlined,
    ServiceCategoryId.rent => Icons.key_outlined,
  };
}
