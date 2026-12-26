import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  /// Application display name
  ///
  /// In en, this message translates to:
  /// **'QO\'SHNI'**
  String get appTitle;

  /// Temporary home subtitle
  ///
  /// In en, this message translates to:
  /// **'Shops and services near you.'**
  String get homeSubtitle;

  /// No description provided for @homeMainHeading.
  ///
  /// In en, this message translates to:
  /// **'What do you need right now?'**
  String get homeMainHeading;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a service or store'**
  String get homeSearchHint;

  /// No description provided for @homeNearbyTitle.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get homeNearbyTitle;

  /// No description provided for @mapPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore on the map'**
  String get mapPreviewTitle;

  /// No description provided for @mapPreviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Services and stores around you'**
  String get mapPreviewSubtitle;

  /// No description provided for @openMap.
  ///
  /// In en, this message translates to:
  /// **'Open map'**
  String get openMap;

  /// No description provided for @homeMapPreviewStatusNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Mapbox map preview — add MAPBOX_ACCESS_TOKEN to enable the live map.'**
  String get homeMapPreviewStatusNotConfigured;

  /// No description provided for @homeMapPreviewStatusConfigured.
  ///
  /// In en, this message translates to:
  /// **'Interactive Mapbox map — default Uzbekistan view (not your location).'**
  String get homeMapPreviewStatusConfigured;

  /// No description provided for @homeMapPreviewStatusLocated.
  ///
  /// In en, this message translates to:
  /// **'Approximate device location shown on the map — not a saved address.'**
  String get homeMapPreviewStatusLocated;

  /// No description provided for @mapNearbyLoadingVerified.
  ///
  /// In en, this message translates to:
  /// **'Loading shops…'**
  String get mapNearbyLoadingVerified;

  /// No description provided for @mapNearbyNoVerifiedBranches.
  ///
  /// In en, this message translates to:
  /// **'No shops on the map yet.'**
  String get mapNearbyNoVerifiedBranches;

  /// No description provided for @mapPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapPlaceholderTitle;

  /// No description provided for @mapboxConfigRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Mapbox access token required'**
  String get mapboxConfigRequiredTitle;

  /// No description provided for @mapboxConfigRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Pass a public pk token at build or run time using --dart-define=MAPBOX_ACCESS_TOKEN=…. Nearby markers and GPS are not part of this preview.'**
  String get mapboxConfigRequiredBody;

  /// No description provided for @mapboxDefaultViewNotYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Default map view — not your location'**
  String get mapboxDefaultViewNotYourLocation;

  /// No description provided for @mapLocationMyLocationAction.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get mapLocationMyLocationAction;

  /// No description provided for @mapLocationAcquiring.
  ///
  /// In en, this message translates to:
  /// **'Getting your approximate location…'**
  String get mapLocationAcquiring;

  /// No description provided for @mapLocationDeviceFixLabel.
  ///
  /// In en, this message translates to:
  /// **'Approximate device location — not a saved address'**
  String get mapLocationDeviceFixLabel;

  /// No description provided for @mapLocationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission is off. The map stays on the default view. You can try again after allowing access.'**
  String get mapLocationPermissionDenied;

  /// No description provided for @mapLocationPermissionDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked for Qoshni. Open settings to allow access, or keep using the default map view.'**
  String get mapLocationPermissionDeniedForever;

  /// No description provided for @mapLocationServicesDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off on this device. Enable them in system settings or continue with the default map view.'**
  String get mapLocationServicesDisabled;

  /// No description provided for @mapLocationTimeout.
  ///
  /// In en, this message translates to:
  /// **'Could not get a location fix in time. Check signal and try again.'**
  String get mapLocationTimeout;

  /// No description provided for @mapLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location is unavailable right now. Try again later.'**
  String get mapLocationUnavailable;

  /// No description provided for @mapLocationRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get mapLocationRetry;

  /// No description provided for @mapLocationOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get mapLocationOpenSettings;

  /// No description provided for @geocodingSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search address'**
  String get geocodingSearchTitle;

  /// No description provided for @geocodingSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Street, district, or place name'**
  String get geocodingSearchHint;

  /// No description provided for @geocodingUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Address search needs a Mapbox public token. You can still pick a point on the map.'**
  String get geocodingUnavailableBody;

  /// No description provided for @geocodingSuggestionDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Provider suggestion — confirm before saving'**
  String get geocodingSuggestionDisclaimer;

  /// No description provided for @savedPlaceConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Save place'**
  String get savedPlaceConfirmTitle;

  /// No description provided for @savedPlaceLabelField.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get savedPlaceLabelField;

  /// No description provided for @savedPlaceSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save place'**
  String get savedPlaceSaveAction;

  /// No description provided for @savedPlacesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} saved places'**
  String savedPlacesCountLabel(int count);

  /// No description provided for @searchNearbyEnableLabel.
  ///
  /// In en, this message translates to:
  /// **'Nearby search'**
  String get searchNearbyEnableLabel;

  /// No description provided for @searchNearbyOriginNone.
  ///
  /// In en, this message translates to:
  /// **'Choose device location or a saved place'**
  String get searchNearbyOriginNone;

  /// No description provided for @searchNearbyOriginDevice.
  ///
  /// In en, this message translates to:
  /// **'Approximate device location'**
  String get searchNearbyOriginDevice;

  /// No description provided for @searchNearbyOriginSavedPlacePrefix.
  ///
  /// In en, this message translates to:
  /// **'Saved place:'**
  String get searchNearbyOriginSavedPlacePrefix;

  /// No description provided for @searchNearbyOriginManual.
  ///
  /// In en, this message translates to:
  /// **'Manual map point'**
  String get searchNearbyOriginManual;

  /// No description provided for @searchNearbySavedPlaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved place'**
  String get searchNearbySavedPlaceLabel;

  /// No description provided for @searchNearbyUseDeviceAction.
  ///
  /// In en, this message translates to:
  /// **'Use device location'**
  String get searchNearbyUseDeviceAction;

  /// No description provided for @searchShowOnMapAction.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get searchShowOnMapAction;

  /// No description provided for @searchMapVerifiedBranchFocusLabel.
  ///
  /// In en, this message translates to:
  /// **'Verified branch: {title} — not your GPS'**
  String searchMapVerifiedBranchFocusLabel(String title);

  /// No description provided for @mapboxLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The map could not load. Check your Mapbox token and network, then try again.'**
  String get mapboxLoadErrorBody;

  /// No description provided for @categoryGroceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get categoryGroceries;

  /// No description provided for @categoryRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get categoryRestaurants;

  /// No description provided for @categoryShops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get categoryShops;

  /// No description provided for @categoryMasters.
  ///
  /// In en, this message translates to:
  /// **'Masters'**
  String get categoryMasters;

  /// No description provided for @categoryRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get categoryRent;

  /// No description provided for @businessDetailSectionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get businessDetailSectionLocation;

  /// No description provided for @businessDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Business not found'**
  String get businessDetailNotFoundTitle;

  /// No description provided for @businessDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Go back and choose another listing from search or categories.'**
  String get businessDetailNotFoundBody;

  /// No description provided for @categoryListingEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No listings yet'**
  String get categoryListingEmptyTitle;

  /// No description provided for @categoryListingEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'New partners in this category will appear here soon.'**
  String get categoryListingEmptyBody;

  /// No description provided for @categoryListingUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Category not found'**
  String get categoryListingUnknownTitle;

  /// No description provided for @categoryListingUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'Go back and choose a category from the home screen.'**
  String get categoryListingUnknownBody;

  /// No description provided for @toggleThemeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get toggleThemeTooltip;

  /// No description provided for @languageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTooltip;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @searchClearQuery.
  ///
  /// In en, this message translates to:
  /// **'Clear query'**
  String get searchClearQuery;

  /// No description provided for @searchInitialTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get searchInitialTitle;

  /// No description provided for @searchInitialBody.
  ///
  /// In en, this message translates to:
  /// **'Type the name of a shop, product or service.'**
  String get searchInitialBody;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get searchEmptyBody;

  /// No description provided for @searchLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more results'**
  String get searchLoadMore;

  /// No description provided for @searchRemoteRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get searchRemoteRetry;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesAddTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save to favorites'**
  String get favoritesAddTooltip;

  /// No description provided for @favoritesRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get favoritesRemoveTooltip;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved businesses yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a business page to save it here for quick access.'**
  String get favoritesEmptyBody;

  /// No description provided for @favoritesGoHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get favoritesGoHome;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Guest user'**
  String get profileGuestTitle;

  /// No description provided for @profileGuestBody.
  ///
  /// In en, this message translates to:
  /// **'You can browse shops without signing in. To order, sign in with your phone number.'**
  String get profileGuestBody;

  /// No description provided for @profileSectionShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get profileSectionShortcuts;

  /// No description provided for @profileFavoritesSavedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String profileFavoritesSavedCount(int count);

  /// No description provided for @profileSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profileSectionAppearance;

  /// No description provided for @profileThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get profileThemeSystem;

  /// No description provided for @profileThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profileThemeLight;

  /// No description provided for @profileThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profileThemeDark;

  /// No description provided for @profileSectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileSectionLanguage;

  /// No description provided for @profileLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get profileLanguageSystem;

  /// No description provided for @profileLanguageUz.
  ///
  /// In en, this message translates to:
  /// **'O‘zbekcha'**
  String get profileLanguageUz;

  /// No description provided for @profileLanguageRu.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get profileLanguageRu;

  /// No description provided for @profileLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get profileLanguageEn;

  /// No description provided for @profileAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get profileAboutTitle;

  /// No description provided for @profileAboutGuestNote.
  ///
  /// In en, this message translates to:
  /// **'Guest mode preview — no personal data is stored on this device beyond the current session.'**
  String get profileAboutGuestNote;

  /// No description provided for @businessDetailSectionCatalog.
  ///
  /// In en, this message translates to:
  /// **'Products & services'**
  String get businessDetailSectionCatalog;

  /// No description provided for @businessDetailCatalogEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No products or services yet'**
  String get businessDetailCatalogEmptyTitle;

  /// No description provided for @catalogItemTypeProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get catalogItemTypeProduct;

  /// No description provided for @catalogItemTypeService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get catalogItemTypeService;

  /// No description provided for @catalogItemDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Offering not found'**
  String get catalogItemDetailNotFoundTitle;

  /// No description provided for @catalogItemDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This product or service is no longer on sale.'**
  String get catalogItemDetailNotFoundBody;

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartTitle;

  /// No description provided for @cartOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartOpenTooltip;

  /// No description provided for @cartAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get cartAddToCart;

  /// No description provided for @cartAddedSnackBar.
  ///
  /// In en, this message translates to:
  /// **'{itemName} added to the cart'**
  String cartAddedSnackBar(String itemName);

  /// No description provided for @cartEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Open a shop and add the product or service you need.'**
  String get cartEmptyBody;

  /// No description provided for @cartBrowseHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get cartBrowseHome;

  /// No description provided for @cartQuantityIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get cartQuantityIncrease;

  /// No description provided for @cartQuantityDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get cartQuantityDecrease;

  /// No description provided for @cartRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove from cart'**
  String get cartRemoveItem;

  /// No description provided for @cartClearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get cartClearAction;

  /// No description provided for @cartClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear cart?'**
  String get cartClearConfirmTitle;

  /// No description provided for @cartClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Everything will be removed from the cart.'**
  String get cartClearConfirmBody;

  /// No description provided for @cartClearConfirmYes.
  ///
  /// In en, this message translates to:
  /// **'Clear cart'**
  String get cartClearConfirmYes;

  /// No description provided for @cartClearConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cartClearConfirmCancel;

  /// No description provided for @cartLineSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount}'**
  String cartLineSubtotal(String amount);

  /// No description provided for @cartEstimatedTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount}'**
  String cartEstimatedTotalLabel(String amount);

  /// No description provided for @cartProceedCheckout.
  ///
  /// In en, this message translates to:
  /// **'Proceed to checkout'**
  String get cartProceedCheckout;

  /// No description provided for @checkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkoutTitle;

  /// No description provided for @checkoutQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Qty: {quantity}'**
  String checkoutQuantityLabel(int quantity);

  /// No description provided for @checkoutEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to check out'**
  String get checkoutEmptyTitle;

  /// No description provided for @checkoutEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'The cart is empty. Add something first.'**
  String get checkoutEmptyBody;

  /// No description provided for @checkoutFulfillmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Fulfillment'**
  String get checkoutFulfillmentLabel;

  /// No description provided for @checkoutFulfillmentPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get checkoutFulfillmentPickup;

  /// No description provided for @checkoutFulfillmentDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get checkoutFulfillmentDelivery;

  /// No description provided for @checkoutFulfillmentServiceAtLocation.
  ///
  /// In en, this message translates to:
  /// **'Service at location'**
  String get checkoutFulfillmentServiceAtLocation;

  /// No description provided for @checkoutRecalculateAction.
  ///
  /// In en, this message translates to:
  /// **'Update quote'**
  String get checkoutRecalculateAction;

  /// No description provided for @checkoutQuoteStaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Cart changed'**
  String get checkoutQuoteStaleTitle;

  /// No description provided for @checkoutQuoteStaleBody.
  ///
  /// In en, this message translates to:
  /// **'The cart has changed. Update the total before ordering.'**
  String get checkoutQuoteStaleBody;

  /// No description provided for @checkoutPricingErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing unavailable'**
  String get checkoutPricingErrorTitle;

  /// No description provided for @checkoutPricingErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The order could not be worked out. Check the cart and try again.'**
  String get checkoutPricingErrorBody;

  /// No description provided for @checkoutUnsupportedFulfillmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Fulfillment not supported'**
  String get checkoutUnsupportedFulfillmentTitle;

  /// No description provided for @checkoutUnsupportedFulfillmentBody.
  ///
  /// In en, this message translates to:
  /// **'This fulfillment choice is not supported for the items in your cart.'**
  String get checkoutUnsupportedFulfillmentBody;

  /// No description provided for @checkoutServerOrderTryAction.
  ///
  /// In en, this message translates to:
  /// **'Place the order'**
  String get checkoutServerOrderTryAction;

  /// No description provided for @checkoutServerOrderCatalogUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Shops are not taking orders right now. Try again later.'**
  String get checkoutServerOrderCatalogUnavailable;

  /// No description provided for @checkoutServerOrderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order number: {orderId}'**
  String checkoutServerOrderSuccess(String orderId);

  /// No description provided for @checkoutServerOrderNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'The server cannot be reached.'**
  String get checkoutServerOrderNotConfigured;

  /// No description provided for @checkoutServerOrderSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your phone number to order.'**
  String get checkoutServerOrderSignInRequired;

  /// No description provided for @businessCenterTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Center'**
  String get businessCenterTitle;

  /// No description provided for @profileBusinessCenterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Business registration and application tracking'**
  String get profileBusinessCenterSubtitle;

  /// No description provided for @authSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignInAction;

  /// No description provided for @authSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignInTitle;

  /// No description provided for @authSignOutAction.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authSignOutAction;

  /// No description provided for @authPhonePrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number in international format. We will send a one-time code when sign-in is available.'**
  String get authPhonePrompt;

  /// No description provided for @authPhoneFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get authPhoneFieldLabel;

  /// No description provided for @authPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'+998901234567'**
  String get authPhoneHint;

  /// No description provided for @authPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid international phone number, for example +998901234567.'**
  String get authPhoneInvalid;

  /// No description provided for @authRequestOtpAction.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get authRequestOtpAction;

  /// No description provided for @authOtpPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code sent to your phone when delivery is configured.'**
  String get authOtpPrompt;

  /// No description provided for @authOtpFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get authOtpFieldLabel;

  /// No description provided for @authVerifyAction.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get authVerifyAction;

  /// No description provided for @authChangePhoneAction.
  ///
  /// In en, this message translates to:
  /// **'Use a different number'**
  String get authChangePhoneAction;

  /// No description provided for @authContinueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get authContinueAsGuest;

  /// No description provided for @authApiNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Sign-in server is not configured for this build. Set QOSHNI_API_BASE_URL at compile time.'**
  String get authApiNotConfigured;

  /// No description provided for @authErrorServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is temporarily unavailable. SMS delivery may not be configured yet.'**
  String get authErrorServiceUnavailable;

  /// No description provided for @authErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait and try again.'**
  String get authErrorRateLimited;

  /// No description provided for @authErrorCodeIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect verification code.'**
  String get authErrorCodeIncorrect;

  /// No description provided for @authErrorChallengeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Request a new one.'**
  String get authErrorChallengeExpired;

  /// No description provided for @authErrorChallengeLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many incorrect attempts. Request a new code.'**
  String get authErrorChallengeLocked;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. It may be waking up — wait about a minute and try again.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get authErrorGeneric;

  /// No description provided for @authSignedInBody.
  ///
  /// In en, this message translates to:
  /// **'Your phone identity is verified for this session.'**
  String get authSignedInBody;

  /// No description provided for @authSessionsAction.
  ///
  /// In en, this message translates to:
  /// **'Manage sessions'**
  String get authSessionsAction;

  /// No description provided for @authSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your sessions'**
  String get authSessionsTitle;

  /// No description provided for @authSessionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sessions to show.'**
  String get authSessionsEmpty;

  /// No description provided for @authSessionUnknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get authSessionUnknownDevice;

  /// No description provided for @authSessionStateActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get authSessionStateActive;

  /// No description provided for @authSessionStateExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get authSessionStateExpired;

  /// No description provided for @authSessionStateRevoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get authSessionStateRevoked;

  /// No description provided for @authSessionCurrentBadge.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get authSessionCurrentBadge;

  /// No description provided for @authSessionExpiredNotice.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. You can sign in again when the service is available.'**
  String get authSessionExpiredNotice;

  /// No description provided for @userProfileDisplayNameHint.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get userProfileDisplayNameHint;

  /// No description provided for @userProfileDisplayNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'No display name yet'**
  String get userProfileDisplayNameEmpty;

  /// No description provided for @userProfileEditDisplayNameAction.
  ///
  /// In en, this message translates to:
  /// **'Edit display name'**
  String get userProfileEditDisplayNameAction;

  /// No description provided for @userProfileClearDisplayNameAction.
  ///
  /// In en, this message translates to:
  /// **'Clear display name'**
  String get userProfileClearDisplayNameAction;

  /// No description provided for @userProfileSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get userProfileSaveAction;

  /// No description provided for @userProfileCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get userProfileCancelAction;

  /// No description provided for @userProfileRetryAction.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get userProfileRetryAction;

  /// No description provided for @userProfileSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get userProfileSaveSuccess;

  /// No description provided for @userProfilePreferencesSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Preferences saved.'**
  String get userProfilePreferencesSaveSuccess;

  /// No description provided for @userProfileApiNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Account server is not configured for this build. Set QOSHNI_API_BASE_URL at compile time.'**
  String get userProfileApiNotConfigured;

  /// No description provided for @userProfileErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. It may be waking up — wait about a minute and try again.'**
  String get userProfileErrorNetwork;

  /// No description provided for @userProfileErrorServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Profile service is temporarily unavailable.'**
  String get userProfileErrorServiceUnavailable;

  /// No description provided for @userProfileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Your profile is not available yet. Try again or sign in again.'**
  String get userProfileNotFound;

  /// No description provided for @userProfilePreferencesNotFound.
  ///
  /// In en, this message translates to:
  /// **'Your preferences are not available yet. Try again or sign in again.'**
  String get userProfilePreferencesNotFound;

  /// No description provided for @userProfileErrorValidation.
  ///
  /// In en, this message translates to:
  /// **'That value is not allowed. Check the display name or language and try again.'**
  String get userProfileErrorValidation;

  /// No description provided for @userProfileErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get userProfileErrorGeneric;

  /// No description provided for @userProfileSectionPersonalization.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get userProfileSectionPersonalization;

  /// No description provided for @userProfilePersonalizationTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalized suggestions'**
  String get userProfilePersonalizationTitle;

  /// No description provided for @userProfilePersonalizationBody.
  ///
  /// In en, this message translates to:
  /// **'When enabled, QO‘SHNI may use your explicit preferences to tailor suggestions. This stays off until you turn it on.'**
  String get userProfilePersonalizationBody;

  /// No description provided for @userProfileSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get userProfileSaving;

  /// No description provided for @businessCenterOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Business registration'**
  String get businessCenterOnboardingTitle;

  /// No description provided for @businessCenterOnboardingBody.
  ///
  /// In en, this message translates to:
  /// **'Submit a verification application, upload documents, and track review status with your signed-in account.'**
  String get businessCenterOnboardingBody;

  /// No description provided for @businessLiveCatalogTitle.
  ///
  /// In en, this message translates to:
  /// **'Live catalog'**
  String get businessLiveCatalogTitle;

  /// No description provided for @businessLiveCatalogLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking your shop…'**
  String get businessLiveCatalogLoading;

  /// No description provided for @businessLiveCatalogApiOff.
  ///
  /// In en, this message translates to:
  /// **'The server cannot be reached.'**
  String get businessLiveCatalogApiOff;

  /// No description provided for @businessLiveCatalogSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your catalog.'**
  String get businessLiveCatalogSignedOut;

  /// No description provided for @businessLiveCatalogSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again to manage the live catalog.'**
  String get businessLiveCatalogSessionEnded;

  /// No description provided for @businessLiveCatalogNoApplication.
  ///
  /// In en, this message translates to:
  /// **'The catalog opens once your shop application is verified.'**
  String get businessLiveCatalogNoApplication;

  /// No description provided for @businessLiveCatalogAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'You have several verified businesses. Choose one below to manage its catalog and orders.'**
  String get businessLiveCatalogAmbiguous;

  /// No description provided for @businessLiveCatalogLinkedTo.
  ///
  /// In en, this message translates to:
  /// **'Linked business: {title}'**
  String businessLiveCatalogLinkedTo(String title);

  /// No description provided for @businessPickerLabel.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get businessPickerLabel;

  /// No description provided for @businessOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get businessOrdersTitle;

  /// No description provided for @businessOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No orders yet.'**
  String get businessOrdersEmpty;

  /// No description provided for @businessOrdersRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get businessOrdersRefresh;

  /// No description provided for @businessOrdersAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get businessOrdersAccept;

  /// No description provided for @businessOrdersReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get businessOrdersReject;

  /// No description provided for @businessOrdersTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount} so‘m'**
  String businessOrdersTotal(String amount);

  /// No description provided for @businessOrdersLine.
  ///
  /// In en, this message translates to:
  /// **'{title} × {quantity}'**
  String businessOrdersLine(String title, int quantity);

  /// No description provided for @businessOrdersStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you'**
  String get businessOrdersStatusPending;

  /// No description provided for @businessOrdersStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get businessOrdersStatusAccepted;

  /// No description provided for @businessOrdersStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get businessOrdersStatusReady;

  /// No description provided for @businessOrdersStatusFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Handed over'**
  String get businessOrdersStatusFulfilled;

  /// No description provided for @businessOrdersMarkReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get businessOrdersMarkReady;

  /// No description provided for @businessOrdersMarkHandedOver.
  ///
  /// In en, this message translates to:
  /// **'Handed over'**
  String get businessOrdersMarkHandedOver;

  /// No description provided for @businessOrdersStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get businessOrdersStatusRejected;

  /// No description provided for @businessOrdersStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by buyer'**
  String get businessOrdersStatusCancelled;

  /// No description provided for @businessOrdersStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired — not accepted in time'**
  String get businessOrdersStatusExpired;

  /// No description provided for @businessOrdersStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown status'**
  String get businessOrdersStatusUnknown;

  /// No description provided for @businessOrdersExpiryHint.
  ///
  /// In en, this message translates to:
  /// **'Accept or reject within 15 minutes. After that the order expires and the stock is released.'**
  String get businessOrdersExpiryHint;

  /// No description provided for @businessOrdersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load orders. Try again.'**
  String get businessOrdersLoadFailed;

  /// No description provided for @businessOrdersDecisionFailed.
  ///
  /// In en, this message translates to:
  /// **'The order could not be updated. The list shows its current status.'**
  String get businessOrdersDecisionFailed;

  /// No description provided for @checkoutServerOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order sent to the store. It now waits for the store to accept it.'**
  String get checkoutServerOrderPlaced;

  /// No description provided for @businessLiveCatalogForbidden.
  ///
  /// In en, this message translates to:
  /// **'This account cannot manage that business catalog.'**
  String get businessLiveCatalogForbidden;

  /// No description provided for @businessLiveCatalogSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Catalog items'**
  String get businessLiveCatalogSectionTitle;

  /// No description provided for @businessLiveCatalogClosed.
  ///
  /// In en, this message translates to:
  /// **'The catalog cannot be managed right now.'**
  String get businessLiveCatalogClosed;

  /// No description provided for @businessLiveCatalogEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'The live catalog is empty'**
  String get businessLiveCatalogEmptyTitle;

  /// No description provided for @businessLiveCatalogEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No products or services added yet.'**
  String get businessLiveCatalogEmptyBody;

  /// No description provided for @businessLiveCatalogAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add catalog item'**
  String get businessLiveCatalogAddItem;

  /// No description provided for @businessLiveCatalogFieldStableId.
  ///
  /// In en, this message translates to:
  /// **'Stable ID'**
  String get businessLiveCatalogFieldStableId;

  /// No description provided for @businessLiveCatalogFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get businessLiveCatalogFieldTitle;

  /// No description provided for @businessLiveCatalogFieldKind.
  ///
  /// In en, this message translates to:
  /// **'Offering kind'**
  String get businessLiveCatalogFieldKind;

  /// No description provided for @businessLiveCatalogKindProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get businessLiveCatalogKindProduct;

  /// No description provided for @businessLiveCatalogKindService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get businessLiveCatalogKindService;

  /// No description provided for @businessLiveCatalogFieldPrice.
  ///
  /// In en, this message translates to:
  /// **'Price in UZS'**
  String get businessLiveCatalogFieldPrice;

  /// No description provided for @businessLiveCatalogPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole UZS amount from 0 up to 1000000000.'**
  String get businessLiveCatalogPriceInvalid;

  /// No description provided for @businessLiveCatalogFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill in every field before saving.'**
  String get businessLiveCatalogFieldRequired;

  /// No description provided for @businessLiveCatalogFieldTooLong.
  ///
  /// In en, this message translates to:
  /// **'That value is too long.'**
  String get businessLiveCatalogFieldTooLong;

  /// No description provided for @businessLiveCatalogSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get businessLiveCatalogSave;

  /// No description provided for @businessLiveCatalogCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get businessLiveCatalogCancel;

  /// No description provided for @businessLiveCatalogChangePrice.
  ///
  /// In en, this message translates to:
  /// **'Change price'**
  String get businessLiveCatalogChangePrice;

  /// No description provided for @businessLiveCatalogStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get businessLiveCatalogStatusLabel;

  /// No description provided for @businessLiveCatalogStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get businessLiveCatalogStatusActive;

  /// No description provided for @businessLiveCatalogStatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get businessLiveCatalogStatusInactive;

  /// No description provided for @businessLiveCatalogStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get businessLiveCatalogStatusArchived;

  /// No description provided for @businessLiveCatalogRevision.
  ///
  /// In en, this message translates to:
  /// **'Pricing revision {revision}'**
  String businessLiveCatalogRevision(int revision);

  /// No description provided for @businessLiveCatalogStableId.
  ///
  /// In en, this message translates to:
  /// **'Stable ID: {stableId}'**
  String businessLiveCatalogStableId(String stableId);

  /// No description provided for @businessLiveCatalogCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency: {currency}'**
  String businessLiveCatalogCurrency(String currency);

  /// No description provided for @businessLiveCatalogErrorSession.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again before managing the live catalog.'**
  String get businessLiveCatalogErrorSession;

  /// No description provided for @businessLiveCatalogErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'This business is not verified, or this account does not have permission.'**
  String get businessLiveCatalogErrorForbidden;

  /// No description provided for @businessLiveCatalogErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'That business or catalog item was not found.'**
  String get businessLiveCatalogErrorNotFound;

  /// No description provided for @businessLiveCatalogErrorConflict.
  ///
  /// In en, this message translates to:
  /// **'The server rejected this change ({serverCode}). The previous values stay in place.'**
  String businessLiveCatalogErrorConflict(String serverCode);

  /// No description provided for @businessLiveCatalogErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The live catalog is not available on the server right now.'**
  String get businessLiveCatalogErrorUnavailable;

  /// No description provided for @businessLiveCatalogErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'The catalog request failed. Try again.'**
  String get businessLiveCatalogErrorGeneric;

  /// No description provided for @businessLiveCatalogErrorInvalidApplication.
  ///
  /// In en, this message translates to:
  /// **'The onboarding application id is not valid, so no catalog request was sent.'**
  String get businessLiveCatalogErrorInvalidApplication;

  /// No description provided for @businessLiveInventoryNotOpen.
  ///
  /// In en, this message translates to:
  /// **'No stock record exists for this item yet.'**
  String get businessLiveInventoryNotOpen;

  /// No description provided for @businessLiveInventoryOpen.
  ///
  /// In en, this message translates to:
  /// **'Open stock'**
  String get businessLiveInventoryOpen;

  /// No description provided for @businessLiveInventoryOpenQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity on hand'**
  String get businessLiveInventoryOpenQuantity;

  /// No description provided for @businessLiveInventoryOpenQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole quantity of zero or more.'**
  String get businessLiveInventoryOpenQuantityInvalid;

  /// No description provided for @businessLiveInventoryOnHand.
  ///
  /// In en, this message translates to:
  /// **'On hand: {quantity}'**
  String businessLiveInventoryOnHand(int quantity);

  /// No description provided for @businessLiveInventoryReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved: {quantity}'**
  String businessLiveInventoryReserved(int quantity);

  /// No description provided for @businessLiveInventoryAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available: {quantity}'**
  String businessLiveInventoryAvailable(int quantity);

  /// No description provided for @businessLiveInventoryReplenish.
  ///
  /// In en, this message translates to:
  /// **'Add stock'**
  String get businessLiveInventoryReplenish;

  /// No description provided for @businessLiveInventoryCount.
  ///
  /// In en, this message translates to:
  /// **'Record count'**
  String get businessLiveInventoryCount;

  /// No description provided for @businessLiveInventoryQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get businessLiveInventoryQuantity;

  /// No description provided for @businessLiveInventoryCounted.
  ///
  /// In en, this message translates to:
  /// **'Counted quantity'**
  String get businessLiveInventoryCounted;

  /// No description provided for @businessLiveInventoryReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get businessLiveInventoryReason;

  /// No description provided for @businessLiveInventorySubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get businessLiveInventorySubmit;

  /// No description provided for @businessLiveInventoryQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole quantity greater than zero.'**
  String get businessLiveInventoryQuantityInvalid;

  /// No description provided for @businessLiveInventoryCountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole counted quantity of zero or more.'**
  String get businessLiveInventoryCountInvalid;

  /// No description provided for @businessLiveInventoryReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a reason before submitting.'**
  String get businessLiveInventoryReasonRequired;

  /// No description provided for @businessLiveInventorySaved.
  ///
  /// In en, this message translates to:
  /// **'Stock was updated from the server.'**
  String get businessLiveInventorySaved;

  /// No description provided for @businessLiveInventoryEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock history'**
  String get businessLiveInventoryEventsTitle;

  /// No description provided for @businessLiveInventoryEventsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stock events have been recorded.'**
  String get businessLiveInventoryEventsEmpty;

  /// No description provided for @businessLiveInventoryKindOpened.
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get businessLiveInventoryKindOpened;

  /// No description provided for @businessLiveInventoryKindReplenished.
  ///
  /// In en, this message translates to:
  /// **'Replenished'**
  String get businessLiveInventoryKindReplenished;

  /// No description provided for @businessLiveInventoryKindCountCorrected.
  ///
  /// In en, this message translates to:
  /// **'Count corrected'**
  String get businessLiveInventoryKindCountCorrected;

  /// No description provided for @businessLiveInventoryEventDelta.
  ///
  /// In en, this message translates to:
  /// **'Delta: {delta}'**
  String businessLiveInventoryEventDelta(int delta);

  /// No description provided for @businessLiveInventoryEventOnHand.
  ///
  /// In en, this message translates to:
  /// **'On hand after: {quantity}'**
  String businessLiveInventoryEventOnHand(int quantity);

  /// No description provided for @businessLiveInventoryEventReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved after: {quantity}'**
  String businessLiveInventoryEventReserved(int quantity);

  /// No description provided for @businessLiveInventoryActor.
  ///
  /// In en, this message translates to:
  /// **'Actor: {actor}'**
  String businessLiveInventoryActor(String actor);

  /// No description provided for @businessLiveInventoryErrorSession.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again before changing live stock.'**
  String get businessLiveInventoryErrorSession;

  /// No description provided for @businessLiveInventoryErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'This business is not verified, or this account cannot change stock.'**
  String get businessLiveInventoryErrorForbidden;

  /// No description provided for @businessLiveInventoryErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'That business or catalog item was not found.'**
  String get businessLiveInventoryErrorNotFound;

  /// No description provided for @businessLiveInventoryErrorConflict.
  ///
  /// In en, this message translates to:
  /// **'The server rejected the stock change ({serverCode}).'**
  String businessLiveInventoryErrorConflict(String serverCode);

  /// No description provided for @businessLiveInventoryErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Authoritative stock is not available on the server right now.'**
  String get businessLiveInventoryErrorUnavailable;

  /// No description provided for @businessLiveInventoryErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'The stock request could not reach the server.'**
  String get businessLiveInventoryErrorNetwork;

  /// No description provided for @businessLiveInventoryErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'The stock request failed. Try again.'**
  String get businessLiveInventoryErrorGeneric;

  /// No description provided for @onboardingHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Business registration'**
  String get onboardingHubTitle;

  /// No description provided for @onboardingHubIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Register your business'**
  String get onboardingHubIntroTitle;

  /// No description provided for @onboardingHubIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Create an application, complete the form, upload required documents, and submit for review. Status updates come from the server.'**
  String get onboardingHubIntroBody;

  /// No description provided for @onboardingHubEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No applications yet'**
  String get onboardingHubEmptyTitle;

  /// No description provided for @onboardingHubEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Start a new application to register your business for verification.'**
  String get onboardingHubEmptyBody;

  /// No description provided for @onboardingCreateApplication.
  ///
  /// In en, this message translates to:
  /// **'New application'**
  String get onboardingCreateApplication;

  /// No description provided for @onboardingUntitledApplication.
  ///
  /// In en, this message translates to:
  /// **'Untitled application'**
  String get onboardingUntitledApplication;

  /// No description provided for @onboardingSignInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view and manage your business registration applications.'**
  String get onboardingSignInPrompt;

  /// No description provided for @onboardingApplicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get onboardingApplicationTitle;

  /// No description provided for @onboardingTabForm.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get onboardingTabForm;

  /// No description provided for @onboardingTabDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get onboardingTabDocuments;

  /// No description provided for @onboardingTabStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get onboardingTabStatus;

  /// No description provided for @onboardingFormReadOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'This application is no longer a draft. Details are read-only while review is in progress or complete.'**
  String get onboardingFormReadOnlyNotice;

  /// No description provided for @onboardingFieldLegalName.
  ///
  /// In en, this message translates to:
  /// **'Legal business name'**
  String get onboardingFieldLegalName;

  /// No description provided for @onboardingFieldTradeName.
  ///
  /// In en, this message translates to:
  /// **'Trade / display name (optional)'**
  String get onboardingFieldTradeName;

  /// No description provided for @onboardingFieldServiceCategory.
  ///
  /// In en, this message translates to:
  /// **'Service category'**
  String get onboardingFieldServiceCategory;

  /// No description provided for @onboardingFieldJurisdiction.
  ///
  /// In en, this message translates to:
  /// **'Registration jurisdiction (ISO code)'**
  String get onboardingFieldJurisdiction;

  /// No description provided for @onboardingFieldRegistrationId.
  ///
  /// In en, this message translates to:
  /// **'Registration identifier (optional)'**
  String get onboardingFieldRegistrationId;

  /// No description provided for @onboardingFieldTaxIdOptional.
  ///
  /// In en, this message translates to:
  /// **'Tax identifier (optional)'**
  String get onboardingFieldTaxIdOptional;

  /// No description provided for @onboardingFieldContactEmailOptional.
  ///
  /// In en, this message translates to:
  /// **'Business contact email (optional)'**
  String get onboardingFieldContactEmailOptional;

  /// No description provided for @onboardingValidationLegalNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the legal business name'**
  String get onboardingValidationLegalNameRequired;

  /// No description provided for @onboardingValidationCategoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a service category'**
  String get onboardingValidationCategoryRequired;

  /// No description provided for @onboardingValidationJurisdictionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a two-letter jurisdiction code (e.g. UZ)'**
  String get onboardingValidationJurisdictionInvalid;

  /// No description provided for @onboardingValidationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get onboardingValidationEmailInvalid;

  /// No description provided for @onboardingSaveDraftAction.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get onboardingSaveDraftAction;

  /// No description provided for @onboardingSubmitAction.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get onboardingSubmitAction;

  /// No description provided for @onboardingDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved.'**
  String get onboardingDraftSaved;

  /// No description provided for @onboardingSubmitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Application submitted for review.'**
  String get onboardingSubmitSuccess;

  /// No description provided for @onboardingCategoryGroceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get onboardingCategoryGroceries;

  /// No description provided for @onboardingCategoryRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get onboardingCategoryRestaurants;

  /// No description provided for @onboardingCategoryPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get onboardingCategoryPharmacy;

  /// No description provided for @onboardingCategoryShops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get onboardingCategoryShops;

  /// No description provided for @onboardingCategoryMasters.
  ///
  /// In en, this message translates to:
  /// **'Masters & services'**
  String get onboardingCategoryMasters;

  /// No description provided for @onboardingCategoryRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get onboardingCategoryRent;

  /// No description provided for @onboardingDocumentsIntro.
  ///
  /// In en, this message translates to:
  /// **'Register each document type, then upload PDF, JPEG, or PNG files up to 10 MiB.'**
  String get onboardingDocumentsIntro;

  /// No description provided for @onboardingDocumentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents registered yet. Add a document type below.'**
  String get onboardingDocumentsEmpty;

  /// No description provided for @onboardingRegisterDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'Add document'**
  String get onboardingRegisterDocumentTitle;

  /// No description provided for @onboardingUploadAction.
  ///
  /// In en, this message translates to:
  /// **'Choose file & upload'**
  String get onboardingUploadAction;

  /// No description provided for @onboardingUploadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File is larger than 10 MiB. Choose a smaller file.'**
  String get onboardingUploadTooLarge;

  /// No description provided for @onboardingUploadReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the selected file.'**
  String get onboardingUploadReadFailed;

  /// No description provided for @onboardingUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Upload completed.'**
  String get onboardingUploadSuccess;

  /// No description provided for @onboardingDocTypeRegistrationCertificate.
  ///
  /// In en, this message translates to:
  /// **'Registration certificate'**
  String get onboardingDocTypeRegistrationCertificate;

  /// No description provided for @onboardingDocTypeTaxRegistration.
  ///
  /// In en, this message translates to:
  /// **'Tax registration'**
  String get onboardingDocTypeTaxRegistration;

  /// No description provided for @onboardingDocTypeRepresentativeId.
  ///
  /// In en, this message translates to:
  /// **'Authorized representative ID'**
  String get onboardingDocTypeRepresentativeId;

  /// No description provided for @onboardingDocTypeOtherSupporting.
  ///
  /// In en, this message translates to:
  /// **'Other supporting document'**
  String get onboardingDocTypeOtherSupporting;

  /// No description provided for @onboardingVerificationCurrentStatus.
  ///
  /// In en, this message translates to:
  /// **'Current status'**
  String get onboardingVerificationCurrentStatus;

  /// No description provided for @onboardingVerificationSubmittedAt.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get onboardingVerificationSubmittedAt;

  /// No description provided for @onboardingVerificationReviewedAt.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get onboardingVerificationReviewedAt;

  /// No description provided for @onboardingVerificationRejectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Rejection reason'**
  String get onboardingVerificationRejectionTitle;

  /// No description provided for @onboardingNextStepsDraft.
  ///
  /// In en, this message translates to:
  /// **'Complete the form, upload documents, then submit when ready.'**
  String get onboardingNextStepsDraft;

  /// No description provided for @onboardingNextStepsSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Your application was submitted. You will be notified when review starts.'**
  String get onboardingNextStepsSubmitted;

  /// No description provided for @onboardingNextStepsUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Our team is reviewing your application. You may be asked for additional documents.'**
  String get onboardingNextStepsUnderReview;

  /// No description provided for @onboardingNextStepsVerified.
  ///
  /// In en, this message translates to:
  /// **'Your business is verified. Further product features will arrive in later phases.'**
  String get onboardingNextStepsVerified;

  /// No description provided for @onboardingNextStepsRejected.
  ///
  /// In en, this message translates to:
  /// **'Your application was rejected. Review the reason, update your draft if allowed, or contact support.'**
  String get onboardingNextStepsRejected;

  /// No description provided for @onboardingNextStepsSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your application is suspended. Contact support for next steps.'**
  String get onboardingNextStepsSuspended;

  /// No description provided for @onboardingNextStepsGeneric.
  ///
  /// In en, this message translates to:
  /// **'Check back later for updates.'**
  String get onboardingNextStepsGeneric;

  /// No description provided for @onboardingErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Application not found.'**
  String get onboardingErrorNotFound;

  /// No description provided for @onboardingErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this application.'**
  String get onboardingErrorForbidden;

  /// No description provided for @onboardingErrorInvalidTransition.
  ///
  /// In en, this message translates to:
  /// **'This action is not allowed for the current status.'**
  String get onboardingErrorInvalidTransition;

  /// No description provided for @onboardingErrorValidation.
  ///
  /// In en, this message translates to:
  /// **'Some fields are invalid. Check the form and try again.'**
  String get onboardingErrorValidation;

  /// No description provided for @onboardingErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Service temporarily unavailable. Try again later.'**
  String get onboardingErrorUnavailable;

  /// No description provided for @onboardingErrorScanUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Document scanning is temporarily unavailable.'**
  String get onboardingErrorScanUnavailable;

  /// No description provided for @onboardingErrorDocumentRejected.
  ///
  /// In en, this message translates to:
  /// **'The document was rejected. Register a new document and upload again.'**
  String get onboardingErrorDocumentRejected;

  /// No description provided for @onboardingErrorSuspended.
  ///
  /// In en, this message translates to:
  /// **'This application is suspended.'**
  String get onboardingErrorSuspended;

  /// No description provided for @onboardingErrorSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue.'**
  String get onboardingErrorSignInRequired;

  /// No description provided for @onboardingErrorApiNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Registration server is not configured for this build. Set QOSHNI_API_BASE_URL at compile time.'**
  String get onboardingErrorApiNotConfigured;

  /// No description provided for @onboardingErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. It may be waking up — wait about a minute and try again.'**
  String get onboardingErrorNetwork;

  /// No description provided for @onboardingErrorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get onboardingErrorUnexpected;

  /// No description provided for @onboardingStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get onboardingStatusDraft;

  /// No description provided for @onboardingStatusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get onboardingStatusSubmitted;

  /// No description provided for @onboardingStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get onboardingStatusUnderReview;

  /// No description provided for @onboardingStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get onboardingStatusVerified;

  /// No description provided for @onboardingStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get onboardingStatusRejected;

  /// No description provided for @onboardingStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get onboardingStatusSuspended;

  /// No description provided for @onboardingDocAwaitingUpload.
  ///
  /// In en, this message translates to:
  /// **'Awaiting upload'**
  String get onboardingDocAwaitingUpload;

  /// No description provided for @onboardingDocUploadedPending.
  ///
  /// In en, this message translates to:
  /// **'Uploaded — pending validation'**
  String get onboardingDocUploadedPending;

  /// No description provided for @onboardingDocQuarantined.
  ///
  /// In en, this message translates to:
  /// **'Quarantined'**
  String get onboardingDocQuarantined;

  /// No description provided for @onboardingDocRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get onboardingDocRejected;

  /// No description provided for @onboardingDocAcceptedForReview.
  ///
  /// In en, this message translates to:
  /// **'Accepted for review'**
  String get onboardingDocAcceptedForReview;

  /// No description provided for @onboardingDocDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get onboardingDocDeleted;

  /// No description provided for @onboardingRejectionIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete information'**
  String get onboardingRejectionIncomplete;

  /// No description provided for @onboardingRejectionMismatch.
  ///
  /// In en, this message translates to:
  /// **'Registration mismatch'**
  String get onboardingRejectionMismatch;

  /// No description provided for @onboardingRejectionJurisdiction.
  ///
  /// In en, this message translates to:
  /// **'Unsupported jurisdiction'**
  String get onboardingRejectionJurisdiction;

  /// No description provided for @onboardingRejectionPolicy.
  ///
  /// In en, this message translates to:
  /// **'Policy violation'**
  String get onboardingRejectionPolicy;

  /// No description provided for @onboardingRejectionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get onboardingRejectionOther;

  /// No description provided for @branchWeekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get branchWeekdayMonday;

  /// No description provided for @branchWeekdayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get branchWeekdayTuesday;

  /// No description provided for @branchWeekdayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get branchWeekdayWednesday;

  /// No description provided for @branchWeekdayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get branchWeekdayThursday;

  /// No description provided for @branchWeekdayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get branchWeekdayFriday;

  /// No description provided for @branchWeekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get branchWeekdaySaturday;

  /// No description provided for @branchWeekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get branchWeekdaySunday;

  /// No description provided for @staffCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your sign-in'**
  String get staffCodeTitle;

  /// No description provided for @staffCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your authenticator app.'**
  String get staffCodeHint;

  /// No description provided for @staffCodeConnectHint.
  ///
  /// In en, this message translates to:
  /// **'The staff page needs Google Authenticator or a similar app on your phone. Install it, then connect it.'**
  String get staffCodeConnectHint;

  /// No description provided for @staffCodeKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Type this key into the app and show it to nobody. It is visible only now. Then enter the code the app shows.'**
  String get staffCodeKeyHint;

  /// No description provided for @staffCodeCopyKey.
  ///
  /// In en, this message translates to:
  /// **'Copy the key'**
  String get staffCodeCopyKey;

  /// No description provided for @staffCodeField.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get staffCodeField;

  /// No description provided for @staffConfirmCode.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get staffConfirmCode;

  /// No description provided for @staffCodeConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect the app'**
  String get staffCodeConnect;

  /// No description provided for @staffCodeWrong.
  ///
  /// In en, this message translates to:
  /// **'The code is wrong or out of date. Enter the new code from the app.'**
  String get staffCodeWrong;

  /// No description provided for @staffCodeLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong codes. Try again in 15 minutes.'**
  String get staffCodeLocked;

  /// No description provided for @businessCenterReviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reviews & ratings'**
  String get businessCenterReviewsTitle;

  /// No description provided for @businessCenterReviewsBody.
  ///
  /// In en, this message translates to:
  /// **'What buyers said about received orders, and your answers.'**
  String get businessCenterReviewsBody;

  /// No description provided for @businessReviewListTitle.
  ///
  /// In en, this message translates to:
  /// **'Reviews & ratings'**
  String get businessReviewListTitle;

  /// No description provided for @notificationInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationInboxTitle;

  /// No description provided for @notificationInboxOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open notifications'**
  String get notificationInboxOpenTooltip;

  /// No description provided for @profileNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotificationsTitle;

  /// No description provided for @profileNotificationsUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String profileNotificationsUnreadCount(int count);

  /// No description provided for @platformAdminRolesTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform admin roles'**
  String get platformAdminRolesTitle;

  /// No description provided for @platformAdminGovernanceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo admin governance only — roles and permissions are in memory; no production authorization is enforced.'**
  String get platformAdminGovernanceDisclaimer;

  /// No description provided for @platformAdminHighRiskBoundaryNotice.
  ///
  /// In en, this message translates to:
  /// **'Financial, wallet, secret, and unrestricted private-content permissions are intentionally absent in this demo catalog.'**
  String get platformAdminHighRiskBoundaryNotice;

  /// No description provided for @platformAdminIdentitiesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo admin identities'**
  String get platformAdminIdentitiesSectionTitle;

  /// No description provided for @platformAdminIdentitiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No demo admin identities are loaded.'**
  String get platformAdminIdentitiesEmpty;

  /// No description provided for @platformAdminRolesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Roles and permissions'**
  String get platformAdminRolesSectionTitle;

  /// No description provided for @platformAdminRolesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No platform roles are defined.'**
  String get platformAdminRolesEmpty;

  /// No description provided for @platformAdminRoleDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Role permissions'**
  String get platformAdminRoleDetailTitle;

  /// No description provided for @platformAdminPermissionCountLabel.
  ///
  /// In en, this message translates to:
  /// **'permissions'**
  String get platformAdminPermissionCountLabel;

  /// No description provided for @platformAdminAuthPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Authorization preview (read-only)'**
  String get platformAdminAuthPreviewTitle;

  /// No description provided for @platformAdminAuthPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Evaluates the demo policy only — does not perform actions or persist audit records.'**
  String get platformAdminAuthPreviewHint;

  /// No description provided for @platformAdminAuthPreviewPermissionLabel.
  ///
  /// In en, this message translates to:
  /// **'Required permission'**
  String get platformAdminAuthPreviewPermissionLabel;

  /// No description provided for @platformAdminAuthPreviewScopeKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Resource scope'**
  String get platformAdminAuthPreviewScopeKindLabel;

  /// No description provided for @platformAdminAuthPreviewBusinessRefLabel.
  ///
  /// In en, this message translates to:
  /// **'Business reference'**
  String get platformAdminAuthPreviewBusinessRefLabel;

  /// No description provided for @platformAdminAuthPreviewBranchRefLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch reference'**
  String get platformAdminAuthPreviewBranchRefLabel;

  /// No description provided for @platformAdminAuthPreviewActionLabel.
  ///
  /// In en, this message translates to:
  /// **'Action label'**
  String get platformAdminAuthPreviewActionLabel;

  /// No description provided for @platformAdminAuthPreviewSelectAdmin.
  ///
  /// In en, this message translates to:
  /// **'Select an admin identity to preview authorization.'**
  String get platformAdminAuthPreviewSelectAdmin;

  /// No description provided for @platformAdminAuthPreviewError.
  ///
  /// In en, this message translates to:
  /// **'Unable to evaluate authorization for the current selection.'**
  String get platformAdminAuthPreviewError;

  /// No description provided for @platformAdminAuthDecisionAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed (demo policy)'**
  String get platformAdminAuthDecisionAllowed;

  /// No description provided for @platformAdminAuthDecisionDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied (demo policy)'**
  String get platformAdminAuthDecisionDenied;

  /// No description provided for @platformAdminAuthMatchedRole.
  ///
  /// In en, this message translates to:
  /// **'Matched role: {roleId}'**
  String platformAdminAuthMatchedRole(String roleId);

  /// No description provided for @platformAdminSuspendedNotice.
  ///
  /// In en, this message translates to:
  /// **'Suspended admins are denied regardless of role assignments.'**
  String get platformAdminSuspendedNotice;

  /// No description provided for @platformAdminStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get platformAdminStatusActive;

  /// No description provided for @platformAdminStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get platformAdminStatusSuspended;

  /// No description provided for @platformRoleStatusEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get platformRoleStatusEnabled;

  /// No description provided for @platformRoleStatusDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get platformRoleStatusDisabled;

  /// No description provided for @platformScopeKindPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform-wide'**
  String get platformScopeKindPlatform;

  /// No description provided for @platformScopeKindBusiness.
  ///
  /// In en, this message translates to:
  /// **'Assigned business'**
  String get platformScopeKindBusiness;

  /// No description provided for @platformScopeKindBranch.
  ///
  /// In en, this message translates to:
  /// **'Assigned branch'**
  String get platformScopeKindBranch;

  /// No description provided for @platformRoleViewerName.
  ///
  /// In en, this message translates to:
  /// **'Platform Viewer'**
  String get platformRoleViewerName;

  /// No description provided for @platformRoleViewerPurpose.
  ///
  /// In en, this message translates to:
  /// **'Read-only visibility into the demo admin dashboard and audit records.'**
  String get platformRoleViewerPurpose;

  /// No description provided for @platformRoleVerificationReviewerName.
  ///
  /// In en, this message translates to:
  /// **'Business Verification Reviewer'**
  String get platformRoleVerificationReviewerName;

  /// No description provided for @platformRoleVerificationReviewerPurpose.
  ///
  /// In en, this message translates to:
  /// **'Review synthetic business verification submissions within assigned scope.'**
  String get platformRoleVerificationReviewerPurpose;

  /// No description provided for @platformRoleModeratorName.
  ///
  /// In en, this message translates to:
  /// **'Content Moderator'**
  String get platformRoleModeratorName;

  /// No description provided for @platformRoleModeratorPurpose.
  ///
  /// In en, this message translates to:
  /// **'Inspect moderation queues and perform permitted demo moderation actions.'**
  String get platformRoleModeratorPurpose;

  /// No description provided for @platformRoleSupportAgentName.
  ///
  /// In en, this message translates to:
  /// **'Support Agent'**
  String get platformRoleSupportAgentName;

  /// No description provided for @platformRoleSupportAgentPurpose.
  ///
  /// In en, this message translates to:
  /// **'View and respond to demo support cases within assigned business or branch scope.'**
  String get platformRoleSupportAgentPurpose;

  /// No description provided for @platformRoleOperationsAdminName.
  ///
  /// In en, this message translates to:
  /// **'Platform Operations Admin'**
  String get platformRoleOperationsAdminName;

  /// No description provided for @platformRoleOperationsAdminPurpose.
  ///
  /// In en, this message translates to:
  /// **'View platform configuration and manage low-risk demo settings only.'**
  String get platformRoleOperationsAdminPurpose;

  /// No description provided for @platformRoleDisabledAuditName.
  ///
  /// In en, this message translates to:
  /// **'Disabled Audit Role (demo)'**
  String get platformRoleDisabledAuditName;

  /// No description provided for @platformRoleDisabledAuditPurpose.
  ///
  /// In en, this message translates to:
  /// **'Seed role kept disabled to validate denial when roles are not enabled.'**
  String get platformRoleDisabledAuditPurpose;

  /// No description provided for @platformPermissionViewDashboard.
  ///
  /// In en, this message translates to:
  /// **'View platform admin dashboard'**
  String get platformPermissionViewDashboard;

  /// No description provided for @platformPermissionViewVerificationQueue.
  ///
  /// In en, this message translates to:
  /// **'View business verification queue'**
  String get platformPermissionViewVerificationQueue;

  /// No description provided for @platformPermissionReviewVerification.
  ///
  /// In en, this message translates to:
  /// **'Review business verification submissions'**
  String get platformPermissionReviewVerification;

  /// No description provided for @platformPermissionViewModerationQueue.
  ///
  /// In en, this message translates to:
  /// **'View moderation queue'**
  String get platformPermissionViewModerationQueue;

  /// No description provided for @platformPermissionPerformModeration.
  ///
  /// In en, this message translates to:
  /// **'Perform permitted moderation actions'**
  String get platformPermissionPerformModeration;

  /// No description provided for @platformPermissionViewSupportCases.
  ///
  /// In en, this message translates to:
  /// **'View support cases'**
  String get platformPermissionViewSupportCases;

  /// No description provided for @platformPermissionRespondSupportCases.
  ///
  /// In en, this message translates to:
  /// **'Respond to support cases'**
  String get platformPermissionRespondSupportCases;

  /// No description provided for @platformPermissionViewConfiguration.
  ///
  /// In en, this message translates to:
  /// **'View platform configuration'**
  String get platformPermissionViewConfiguration;

  /// No description provided for @platformPermissionManageLowRiskConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Manage low-risk platform configuration'**
  String get platformPermissionManageLowRiskConfiguration;

  /// No description provided for @platformPermissionViewAuditRecords.
  ///
  /// In en, this message translates to:
  /// **'View audit records'**
  String get platformPermissionViewAuditRecords;

  /// No description provided for @platformAuthReasonAllowedExplicitGrant.
  ///
  /// In en, this message translates to:
  /// **'Allowed by an explicit permission grant on an enabled role.'**
  String get platformAuthReasonAllowedExplicitGrant;

  /// No description provided for @platformAuthReasonDeniedInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Denied — invalid authorization input.'**
  String get platformAuthReasonDeniedInvalidInput;

  /// No description provided for @platformAuthReasonDeniedAdminSuspended.
  ///
  /// In en, this message translates to:
  /// **'Denied — admin identity is suspended.'**
  String get platformAuthReasonDeniedAdminSuspended;

  /// No description provided for @platformAuthReasonDeniedAdminNotFound.
  ///
  /// In en, this message translates to:
  /// **'Denied — admin identity was not found.'**
  String get platformAuthReasonDeniedAdminNotFound;

  /// No description provided for @platformAuthReasonDeniedNoEnabledRoles.
  ///
  /// In en, this message translates to:
  /// **'Denied — no enabled roles are assigned.'**
  String get platformAuthReasonDeniedNoEnabledRoles;

  /// No description provided for @platformAuthReasonDeniedRoleDisabled.
  ///
  /// In en, this message translates to:
  /// **'Denied — assigned role is disabled.'**
  String get platformAuthReasonDeniedRoleDisabled;

  /// No description provided for @platformAuthReasonDeniedPermissionNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Denied — permission is not granted to any enabled role.'**
  String get platformAuthReasonDeniedPermissionNotGranted;

  /// No description provided for @platformAuthReasonDeniedScopePlatformWideRequired.
  ///
  /// In en, this message translates to:
  /// **'Denied — this permission requires an explicit platform-wide scope.'**
  String get platformAuthReasonDeniedScopePlatformWideRequired;

  /// No description provided for @platformAuthReasonDeniedScopeBusinessReferenceRequired.
  ///
  /// In en, this message translates to:
  /// **'Denied — business scope requires a business reference.'**
  String get platformAuthReasonDeniedScopeBusinessReferenceRequired;

  /// No description provided for @platformAuthReasonDeniedScopeBranchReferenceRequired.
  ///
  /// In en, this message translates to:
  /// **'Denied — branch scope requires a branch reference.'**
  String get platformAuthReasonDeniedScopeBranchReferenceRequired;

  /// No description provided for @platformAuthReasonDeniedCrossBusinessAccess.
  ///
  /// In en, this message translates to:
  /// **'Denied — cross-business access is not allowed for this admin.'**
  String get platformAuthReasonDeniedCrossBusinessAccess;

  /// No description provided for @platformAuthReasonDeniedCrossBranchAccess.
  ///
  /// In en, this message translates to:
  /// **'Denied — cross-branch access is not allowed for this admin.'**
  String get platformAuthReasonDeniedCrossBranchAccess;

  /// No description provided for @platformAuthReasonDeniedBusinessAssignmentRequired.
  ///
  /// In en, this message translates to:
  /// **'Denied — business-scoped action requires business assignments on the admin.'**
  String get platformAuthReasonDeniedBusinessAssignmentRequired;

  /// No description provided for @platformAuthReasonDeniedBranchAssignmentRequired.
  ///
  /// In en, this message translates to:
  /// **'Denied — branch-scoped action requires branch assignments on the admin.'**
  String get platformAuthReasonDeniedBranchAssignmentRequired;

  /// No description provided for @platformGovernanceWorkflowDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo governance workflows only — no real business verification, moderation decision or customer support action is executed.'**
  String get platformGovernanceWorkflowDisclaimer;

  /// No description provided for @platformBusinessVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Business verification queue'**
  String get platformBusinessVerificationTitle;

  /// No description provided for @platformModerationTitle.
  ///
  /// In en, this message translates to:
  /// **'Moderation queue'**
  String get platformModerationTitle;

  /// No description provided for @platformSupportCasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Support cases'**
  String get platformSupportCasesTitle;

  /// No description provided for @platformWorkflowActiveAdminLabel.
  ///
  /// In en, this message translates to:
  /// **'Acting demo admin'**
  String get platformWorkflowActiveAdminLabel;

  /// No description provided for @platformWorkflowHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get platformWorkflowHistoryTitle;

  /// No description provided for @platformWorkflowOutcomeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Demo action recorded in memory.'**
  String get platformWorkflowOutcomeSuccess;

  /// No description provided for @platformWorkflowOutcomeAuthorizationDenied.
  ///
  /// In en, this message translates to:
  /// **'Action denied by demo authorization policy.'**
  String get platformWorkflowOutcomeAuthorizationDenied;

  /// No description provided for @platformWorkflowOutcomeInvalidTransition.
  ///
  /// In en, this message translates to:
  /// **'Invalid status transition.'**
  String get platformWorkflowOutcomeInvalidTransition;

  /// No description provided for @platformWorkflowOutcomeInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid input.'**
  String get platformWorkflowOutcomeInvalidInput;

  /// No description provided for @platformWorkflowOutcomeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Record not found.'**
  String get platformWorkflowOutcomeNotFound;

  /// No description provided for @platformWorkflowOutcomeFailure.
  ///
  /// In en, this message translates to:
  /// **'Demo repository failure — no changes saved.'**
  String get platformWorkflowOutcomeFailure;

  /// No description provided for @platformAdminNavBusinessVerification.
  ///
  /// In en, this message translates to:
  /// **'Business verification queue'**
  String get platformAdminNavBusinessVerification;

  /// No description provided for @platformAdminNavModeration.
  ///
  /// In en, this message translates to:
  /// **'Moderation queue'**
  String get platformAdminNavModeration;

  /// No description provided for @platformAdminNavSupportCases.
  ///
  /// In en, this message translates to:
  /// **'Support cases'**
  String get platformAdminNavSupportCases;

  /// No description provided for @platformBverStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get platformBverStatusPending;

  /// No description provided for @platformBverStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get platformBverStatusUnderReview;

  /// No description provided for @platformBverStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved (demo)'**
  String get platformBverStatusApproved;

  /// No description provided for @platformBverStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected (demo)'**
  String get platformBverStatusRejected;

  /// No description provided for @platformBverStatusNeedsInfo.
  ///
  /// In en, this message translates to:
  /// **'Needs more information'**
  String get platformBverStatusNeedsInfo;

  /// No description provided for @platformBverActionBeginReview.
  ///
  /// In en, this message translates to:
  /// **'Begin review'**
  String get platformBverActionBeginReview;

  /// No description provided for @platformBverActionApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve (demo)'**
  String get platformBverActionApprove;

  /// No description provided for @platformBverActionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject (demo)'**
  String get platformBverActionReject;

  /// No description provided for @platformModStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get platformModStatusPending;

  /// No description provided for @platformModStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get platformModStatusUnderReview;

  /// No description provided for @platformModStatusActionProposed.
  ///
  /// In en, this message translates to:
  /// **'Action proposed'**
  String get platformModStatusActionProposed;

  /// No description provided for @platformModStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved (demo)'**
  String get platformModStatusResolved;

  /// No description provided for @platformModStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed (demo)'**
  String get platformModStatusDismissed;

  /// No description provided for @platformModActionBeginReview.
  ///
  /// In en, this message translates to:
  /// **'Begin review'**
  String get platformModActionBeginReview;

  /// No description provided for @platformSupportStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get platformSupportStatusOpen;

  /// No description provided for @platformSupportStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get platformSupportStatusAssigned;

  /// No description provided for @platformSupportStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get platformSupportStatusInProgress;

  /// No description provided for @platformSupportStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get platformSupportStatusResolved;

  /// No description provided for @platformSupportStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get platformSupportStatusClosed;

  /// No description provided for @platformSupportNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Internal note (plain text)'**
  String get platformSupportNoteHint;

  /// No description provided for @platformSupportAddNoteAction.
  ///
  /// In en, this message translates to:
  /// **'Add internal note (demo)'**
  String get platformSupportAddNoteAction;

  /// No description provided for @platformSupportAssignAction.
  ///
  /// In en, this message translates to:
  /// **'Assign support role (demo)'**
  String get platformSupportAssignAction;

  /// No description provided for @platformGovernancePhase15Disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo platform governance only — configuration, audit and approvals are in memory; no production platform action is executed.'**
  String get platformGovernancePhase15Disclaimer;

  /// No description provided for @platformGovernanceAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform audit trail'**
  String get platformGovernanceAuditTitle;

  /// No description provided for @platformGovernanceConfigurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform configuration'**
  String get platformGovernanceConfigurationTitle;

  /// No description provided for @platformGovernanceApprovalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Approval requests'**
  String get platformGovernanceApprovalsTitle;

  /// No description provided for @platformGovernanceOperationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Operations dashboard'**
  String get platformGovernanceOperationsTitle;

  /// No description provided for @platformGovernanceAuditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No audit events match the current filters.'**
  String get platformGovernanceAuditEmpty;

  /// No description provided for @platformGovernanceAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Access denied by demo authorization policy.'**
  String get platformGovernanceAccessDenied;

  /// No description provided for @platformGovernanceSeedBadge.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get platformGovernanceSeedBadge;

  /// No description provided for @platformConfigRestrictedNotice.
  ///
  /// In en, this message translates to:
  /// **'Restricted — maker-checker approval required; not editable in this demo.'**
  String get platformConfigRestrictedNotice;

  /// No description provided for @platformConfigRevisionLabel.
  ///
  /// In en, this message translates to:
  /// **'Revision {revision}'**
  String platformConfigRevisionLabel(int revision);

  /// No description provided for @platformGovernanceApprovalNoExecutionNotice.
  ///
  /// In en, this message translates to:
  /// **'Approving or rejecting a proposal updates the demo request only. No wallet, payment, or security operation runs.'**
  String get platformGovernanceApprovalNoExecutionNotice;

  /// No description provided for @platformGovernanceApprovalCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Submit demo proposal'**
  String get platformGovernanceApprovalCreateAction;

  /// No description provided for @platformGovernanceApprovalApproveAction.
  ///
  /// In en, this message translates to:
  /// **'Approve (demo lifecycle only)'**
  String get platformGovernanceApprovalApproveAction;

  /// No description provided for @platformGovernanceApprovalRejectAction.
  ///
  /// In en, this message translates to:
  /// **'Reject (demo lifecycle only)'**
  String get platformGovernanceApprovalRejectAction;

  /// No description provided for @platformGovernanceOperationsSyntheticNotice.
  ///
  /// In en, this message translates to:
  /// **'Counts below are derived from in-memory demo repositories — not production KPIs.'**
  String get platformGovernanceOperationsSyntheticNotice;

  /// No description provided for @platformGovernanceOperationsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh summary'**
  String get platformGovernanceOperationsRefresh;

  /// No description provided for @platformGovernanceOperationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No summary available.'**
  String get platformGovernanceOperationsEmpty;

  /// No description provided for @platformGovernanceOperationsAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of (UTC)'**
  String get platformGovernanceOperationsAsOf;

  /// No description provided for @platformGovernanceOperationsPendingApprovals.
  ///
  /// In en, this message translates to:
  /// **'Pending approval requests'**
  String get platformGovernanceOperationsPendingApprovals;

  /// No description provided for @platformGovernanceOperationsConfigRevisions.
  ///
  /// In en, this message translates to:
  /// **'Configuration revision entries'**
  String get platformGovernanceOperationsConfigRevisions;

  /// No description provided for @platformGovernanceOperationsVerificationSection.
  ///
  /// In en, this message translates to:
  /// **'Verification submissions'**
  String get platformGovernanceOperationsVerificationSection;

  /// No description provided for @platformGovernanceOperationsModerationSection.
  ///
  /// In en, this message translates to:
  /// **'Moderation cases'**
  String get platformGovernanceOperationsModerationSection;

  /// No description provided for @platformAdminNavAudit.
  ///
  /// In en, this message translates to:
  /// **'Audit trail'**
  String get platformAdminNavAudit;

  /// No description provided for @platformAdminNavConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Platform configuration'**
  String get platformAdminNavConfiguration;

  /// No description provided for @platformAdminNavApprovals.
  ///
  /// In en, this message translates to:
  /// **'Approval requests'**
  String get platformAdminNavApprovals;

  /// No description provided for @platformAdminNavOperations.
  ///
  /// In en, this message translates to:
  /// **'Operations dashboard'**
  String get platformAdminNavOperations;

  /// No description provided for @platformPermissionSubmitApprovalProposal.
  ///
  /// In en, this message translates to:
  /// **'Submit high-risk administrative proposal (demo)'**
  String get platformPermissionSubmitApprovalProposal;

  /// No description provided for @platformPermissionDecideApprovalProposal.
  ///
  /// In en, this message translates to:
  /// **'Decide high-risk administrative proposal (demo)'**
  String get platformPermissionDecideApprovalProposal;

  /// No description provided for @platformRoleGovernanceApproverName.
  ///
  /// In en, this message translates to:
  /// **'Governance Approver'**
  String get platformRoleGovernanceApproverName;

  /// No description provided for @platformRoleGovernanceApproverPurpose.
  ///
  /// In en, this message translates to:
  /// **'Second-party approval for hypothetical high-risk proposals — does not grant other platform privileges.'**
  String get platformRoleGovernanceApproverPurpose;

  /// No description provided for @platformWorkflowOutcomeAuditPersistFailure.
  ///
  /// In en, this message translates to:
  /// **'Domain change may have occurred, but audit append failed (in-memory demo limitation).'**
  String get platformWorkflowOutcomeAuditPersistFailure;

  /// No description provided for @paymentStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Payment is pending on the server.'**
  String get paymentStatusPending;

  /// No description provided for @paymentStatusHeld.
  ///
  /// In en, this message translates to:
  /// **'Payment is held on the server. This is not settlement.'**
  String get paymentStatusHeld;

  /// No description provided for @paymentStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed on the server.'**
  String get paymentStatusFailed;

  /// No description provided for @paymentStatusReleased.
  ///
  /// In en, this message translates to:
  /// **'The payment hold was released on the server.'**
  String get paymentStatusReleased;

  /// No description provided for @paymentStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'The server returned an unrecognized payment status.'**
  String get paymentStatusUnknown;

  /// No description provided for @walletTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get walletTitle;

  /// No description provided for @profileWalletSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Balance and payments'**
  String get profileWalletSubtitle;

  /// No description provided for @walletAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get walletAvailableBalance;

  /// No description provided for @walletHoldBalance.
  ///
  /// In en, this message translates to:
  /// **'Held balance'**
  String get walletHoldBalance;

  /// No description provided for @walletPendingBalance.
  ///
  /// In en, this message translates to:
  /// **'Pending balance'**
  String get walletPendingBalance;

  /// No description provided for @walletCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get walletCurrencyLabel;

  /// No description provided for @walletStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Wallet status'**
  String get walletStatusLabel;

  /// No description provided for @walletStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get walletStatusActive;

  /// No description provided for @walletStatusFrozen.
  ///
  /// In en, this message translates to:
  /// **'Frozen'**
  String get walletStatusFrozen;

  /// No description provided for @walletStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get walletStatusUnknown;

  /// No description provided for @walletAmountUzs.
  ///
  /// In en, this message translates to:
  /// **'{amount} so\'m'**
  String walletAmountUzs(String amount);

  /// No description provided for @walletRefreshAction.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get walletRefreshAction;

  /// No description provided for @walletRetryAction.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get walletRetryAction;

  /// No description provided for @walletSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your wallet'**
  String get walletSignInTitle;

  /// No description provided for @walletSignInMessage.
  ///
  /// In en, this message translates to:
  /// **'Your balance is private and loads only for your signed-in account.'**
  String get walletSignInMessage;

  /// No description provided for @walletNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'No wallet yet'**
  String get walletNotFoundTitle;

  /// No description provided for @walletNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'There is no wallet linked to this account yet.'**
  String get walletNotFoundMessage;

  /// No description provided for @walletUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet is temporarily unavailable'**
  String get walletUnavailableTitle;

  /// No description provided for @walletUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'We could not load your wallet right now. Please try again later.'**
  String get walletUnavailableMessage;

  /// No description provided for @walletApiNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Wallet server is not configured for this build.'**
  String get walletApiNotConfigured;

  /// No description provided for @walletServerValuesNote.
  ///
  /// In en, this message translates to:
  /// **'Balances are shown exactly as the server reports them. Top-ups and withdrawals are not available yet.'**
  String get walletServerValuesNote;

  /// No description provided for @accountNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order updates'**
  String get accountNotificationsTitle;

  /// No description provided for @accountNotificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No order updates yet.'**
  String get accountNotificationsEmpty;

  /// No description provided for @accountNotificationsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load order updates. Try again.'**
  String get accountNotificationsLoadFailed;

  /// No description provided for @accountNotificationsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get accountNotificationsRefresh;

  /// No description provided for @accountNotificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get accountNotificationsMarkAllRead;

  /// No description provided for @accountNotificationOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get accountNotificationOrderPlaced;

  /// No description provided for @accountNotificationOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'The buyer cancelled the order'**
  String get accountNotificationOrderCancelled;

  /// No description provided for @accountNotificationOrderAccepted.
  ///
  /// In en, this message translates to:
  /// **'Your order was accepted'**
  String get accountNotificationOrderAccepted;

  /// No description provided for @accountNotificationOrderRejected.
  ///
  /// In en, this message translates to:
  /// **'Your order was declined'**
  String get accountNotificationOrderRejected;

  /// No description provided for @accountNotificationOrderExpired.
  ///
  /// In en, this message translates to:
  /// **'Your order expired — the store did not answer in time'**
  String get accountNotificationOrderExpired;

  /// No description provided for @accountNotificationOrderReady.
  ///
  /// In en, this message translates to:
  /// **'Your order is ready — you can pick it up'**
  String get accountNotificationOrderReady;

  /// No description provided for @accountNotificationOrderFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Your order was handed over. Thank you!'**
  String get accountNotificationOrderFulfilled;

  /// No description provided for @accountNotificationOrderUpdated.
  ///
  /// In en, this message translates to:
  /// **'Order update'**
  String get accountNotificationOrderUpdated;

  /// No description provided for @accountNotificationStoreFallback.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get accountNotificationStoreFallback;

  /// No description provided for @accountNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'{store} · {amount} so‘m'**
  String accountNotificationBody(String store, String amount);

  /// No description provided for @myOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get myOrdersTitle;

  /// No description provided for @myOrdersProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Orders you sent to stores'**
  String get myOrdersProfileSubtitle;

  /// No description provided for @myOrdersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No orders yet'**
  String get myOrdersEmptyTitle;

  /// No description provided for @myOrdersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Orders you place appear here with their status.'**
  String get myOrdersEmptyBody;

  /// No description provided for @myOrdersSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your orders.'**
  String get myOrdersSignInRequired;

  /// No description provided for @myOrdersSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get myOrdersSignIn;

  /// No description provided for @myOrdersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your orders. Try again.'**
  String get myOrdersLoadFailed;

  /// No description provided for @myOrdersRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get myOrdersRefresh;

  /// No description provided for @myOrdersReference.
  ///
  /// In en, this message translates to:
  /// **'Order #{ref}'**
  String myOrdersReference(String ref);

  /// No description provided for @myOrdersUnits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String myOrdersUnits(int count);

  /// No description provided for @myOrdersStoreFallback.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get myOrdersStoreFallback;

  /// No description provided for @myOrdersStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the store'**
  String get myOrdersStatusPending;

  /// No description provided for @myOrdersStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted by the store'**
  String get myOrdersStatusAccepted;

  /// No description provided for @myOrdersStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready — you can pick it up'**
  String get myOrdersStatusReady;

  /// No description provided for @myOrdersStatusFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get myOrdersStatusFulfilled;

  /// No description provided for @myOrdersStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected by the store'**
  String get myOrdersStatusRejected;

  /// No description provided for @myOrdersStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get myOrdersStatusCancelled;

  /// No description provided for @myOrdersStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired — the store did not answer in time'**
  String get myOrdersStatusExpired;

  /// No description provided for @myOrdersStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown status'**
  String get myOrdersStatusUnknown;

  /// No description provided for @myOrdersCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get myOrdersCancel;

  /// No description provided for @myOrdersCancelConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order?'**
  String get myOrdersCancelConfirmTitle;

  /// No description provided for @myOrdersCancelConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The store will be told, and the items go back to its stock.'**
  String get myOrdersCancelConfirmBody;

  /// No description provided for @myOrdersCancelKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep order'**
  String get myOrdersCancelKeep;

  /// No description provided for @myOrdersCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'The order could not be cancelled. The list shows its current status.'**
  String get myOrdersCancelFailed;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove your phone number, profile and saved places'**
  String get accountDeleteSubtitle;

  /// No description provided for @accountDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get accountDeleteConfirmTitle;

  /// No description provided for @accountDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Your phone number, profile, saved places and notifications are deleted, every device is signed out, and orders still waiting for a store are cancelled. Stores keep their record of completed orders without your number. You can sign up again with the same number later as a new account.'**
  String get accountDeleteConfirmBody;

  /// No description provided for @accountDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteConfirmAction;

  /// No description provided for @accountDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get accountDeleteCancel;

  /// No description provided for @accountDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'Your account was deleted.'**
  String get accountDeleteDone;

  /// No description provided for @accountDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'The account could not be deleted. Try again.'**
  String get accountDeleteFailed;

  /// No description provided for @accountDeleteOwnsBusiness.
  ///
  /// In en, this message translates to:
  /// **'This account owns a business. Contact support to close it.'**
  String get accountDeleteOwnsBusiness;

  /// No description provided for @accountDeleteWalletNotEmpty.
  ///
  /// In en, this message translates to:
  /// **'This account still has money in its wallet. Contact support to close it.'**
  String get accountDeleteWalletNotEmpty;

  /// No description provided for @businessLiveBranchesTitle.
  ///
  /// In en, this message translates to:
  /// **'Branches and opening hours'**
  String get businessLiveBranchesTitle;

  /// No description provided for @businessLiveBranchesHint.
  ///
  /// In en, this message translates to:
  /// **'Buyers see these addresses and hours.'**
  String get businessLiveBranchesHint;

  /// No description provided for @businessLiveBranchesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No branches yet. Add your first branch.'**
  String get businessLiveBranchesEmpty;

  /// No description provided for @businessLiveBranchesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add branch'**
  String get businessLiveBranchesAdd;

  /// No description provided for @businessLiveBranchesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh branches'**
  String get businessLiveBranchesRefresh;

  /// No description provided for @businessLiveBranchesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Branches could not be loaded.'**
  String get businessLiveBranchesLoadFailed;

  /// No description provided for @businessLiveBranchesSuspended.
  ///
  /// In en, this message translates to:
  /// **'The business is suspended, so branches cannot be changed.'**
  String get businessLiveBranchesSuspended;

  /// No description provided for @businessLiveBranchOpenNow.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get businessLiveBranchOpenNow;

  /// No description provided for @businessLiveBranchClosedNow.
  ///
  /// In en, this message translates to:
  /// **'Closed now'**
  String get businessLiveBranchClosedNow;

  /// No description provided for @businessLiveBranchNoHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours not set'**
  String get businessLiveBranchNoHours;

  /// No description provided for @businessLiveBranchStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get businessLiveBranchStatusActive;

  /// No description provided for @businessLiveBranchStatusTemporarilyClosed.
  ///
  /// In en, this message translates to:
  /// **'Temporarily closed'**
  String get businessLiveBranchStatusTemporarilyClosed;

  /// No description provided for @businessLiveBranchStatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Not active'**
  String get businessLiveBranchStatusInactive;

  /// No description provided for @businessLiveBranchNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get businessLiveBranchNewTitle;

  /// No description provided for @businessLiveBranchEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit branch'**
  String get businessLiveBranchEditTitle;

  /// No description provided for @businessLiveBranchNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get businessLiveBranchNameLabel;

  /// No description provided for @businessLiveBranchCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get businessLiveBranchCityLabel;

  /// No description provided for @businessLiveBranchAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get businessLiveBranchAddressLabel;

  /// No description provided for @businessLiveBranchLandmarkLabel.
  ///
  /// In en, this message translates to:
  /// **'Landmark (optional)'**
  String get businessLiveBranchLandmarkLabel;

  /// No description provided for @businessLiveBranchPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get businessLiveBranchPhoneLabel;

  /// No description provided for @businessLiveBranchStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get businessLiveBranchStatusLabel;

  /// No description provided for @businessLiveBranchHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get businessLiveBranchHoursTitle;

  /// No description provided for @businessLiveBranchHoursHint.
  ///
  /// In en, this message translates to:
  /// **'A closing time earlier than the opening time means it closes after midnight.'**
  String get businessLiveBranchHoursHint;

  /// No description provided for @businessLiveBranchDayOff.
  ///
  /// In en, this message translates to:
  /// **'Day off'**
  String get businessLiveBranchDayOff;

  /// No description provided for @businessLiveBranchSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get businessLiveBranchSave;

  /// No description provided for @businessLiveBranchRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill this in'**
  String get businessLiveBranchRequired;

  /// No description provided for @businessLiveBranchPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter +998 and 9 digits'**
  String get businessLiveBranchPhoneInvalid;

  /// No description provided for @businessLiveBranchSameTimes.
  ///
  /// In en, this message translates to:
  /// **'Opening and closing times must differ'**
  String get businessLiveBranchSameTimes;

  /// No description provided for @businessLiveBranchSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get businessLiveBranchSaveFailed;

  /// No description provided for @businessLiveBranchSaved.
  ///
  /// In en, this message translates to:
  /// **'Branch saved'**
  String get businessLiveBranchSaved;

  /// No description provided for @businessLiveStaffTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get businessLiveStaffTitle;

  /// No description provided for @businessLiveStaffHint.
  ///
  /// In en, this message translates to:
  /// **'Invite people by phone number. Their role decides what they can do.'**
  String get businessLiveStaffHint;

  /// No description provided for @businessLiveStaffEmpty.
  ///
  /// In en, this message translates to:
  /// **'No staff yet.'**
  String get businessLiveStaffEmpty;

  /// No description provided for @businessLiveStaffAdd.
  ///
  /// In en, this message translates to:
  /// **'Add staff'**
  String get businessLiveStaffAdd;

  /// No description provided for @businessLiveStaffRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh staff'**
  String get businessLiveStaffRefresh;

  /// No description provided for @businessLiveStaffLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load staff.'**
  String get businessLiveStaffLoadFailed;

  /// No description provided for @businessLiveStaffRoleOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get businessLiveStaffRoleOwner;

  /// No description provided for @businessLiveStaffRoleManager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get businessLiveStaffRoleManager;

  /// No description provided for @businessLiveStaffRoleOperator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get businessLiveStaffRoleOperator;

  /// No description provided for @businessLiveStaffRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get businessLiveStaffRoleLabel;

  /// No description provided for @businessLiveStaffManagerHint.
  ///
  /// In en, this message translates to:
  /// **'Manages orders, the catalog, opening hours and branch details.'**
  String get businessLiveStaffManagerHint;

  /// No description provided for @businessLiveStaffOperatorHint.
  ///
  /// In en, this message translates to:
  /// **'Works with orders only.'**
  String get businessLiveStaffOperatorHint;

  /// No description provided for @businessLiveStaffAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get businessLiveStaffAllBranches;

  /// No description provided for @businessLiveStaffBranchHint.
  ///
  /// In en, this message translates to:
  /// **'They see orders of the selected branches only. Orders without a branch stay hidden.'**
  String get businessLiveStaffBranchHint;

  /// No description provided for @businessLiveStaffPickBranch.
  ///
  /// In en, this message translates to:
  /// **'Select at least one branch'**
  String get businessLiveStaffPickBranch;

  /// No description provided for @businessLiveStaffInvited.
  ///
  /// In en, this message translates to:
  /// **'Invited, waiting for an answer'**
  String get businessLiveStaffInvited;

  /// No description provided for @businessLiveStaffInviteExpired.
  ///
  /// In en, this message translates to:
  /// **'The invitation expired. Invite this number again.'**
  String get businessLiveStaffInviteExpired;

  /// No description provided for @businessLiveStaffEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit staff member'**
  String get businessLiveStaffEditTitle;

  /// No description provided for @businessLiveStaffPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get businessLiveStaffPhoneLabel;

  /// No description provided for @businessLiveStaffPhoneHelp.
  ///
  /// In en, this message translates to:
  /// **'No SMS is sent. They sign in to the app with this number and accept.'**
  String get businessLiveStaffPhoneHelp;

  /// No description provided for @businessLiveStaffInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get businessLiveStaffInvite;

  /// No description provided for @businessLiveStaffInviteSaved.
  ///
  /// In en, this message translates to:
  /// **'Invitation created'**
  String get businessLiveStaffInviteSaved;

  /// No description provided for @businessLiveStaffSaved.
  ///
  /// In en, this message translates to:
  /// **'Staff member saved'**
  String get businessLiveStaffSaved;

  /// No description provided for @businessLiveStaffSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Try again.'**
  String get businessLiveStaffSaveFailed;

  /// No description provided for @businessLiveStaffExists.
  ///
  /// In en, this message translates to:
  /// **'This number is already on your staff.'**
  String get businessLiveStaffExists;

  /// No description provided for @businessLiveStaffIsOwner.
  ///
  /// In en, this message translates to:
  /// **'This is your number. The owner cannot be added as staff.'**
  String get businessLiveStaffIsOwner;

  /// No description provided for @businessLiveStaffLimit.
  ///
  /// In en, this message translates to:
  /// **'The staff limit is reached.'**
  String get businessLiveStaffLimit;

  /// No description provided for @businessLiveStaffRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from staff'**
  String get businessLiveStaffRemove;

  /// No description provided for @businessLiveStaffWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw invitation'**
  String get businessLiveStaffWithdraw;

  /// No description provided for @businessLiveStaffRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove?'**
  String get businessLiveStaffRemoveTitle;

  /// No description provided for @businessLiveStaffRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'{phone} loses access to this business at once.'**
  String businessLiveStaffRemoveBody(String phone);

  /// No description provided for @businessLiveStaffRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from staff'**
  String get businessLiveStaffRemoved;

  /// No description provided for @businessLiveStaffCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get businessLiveStaffCancel;

  /// No description provided for @staffInvitationTitle.
  ///
  /// In en, this message translates to:
  /// **'{business} invites you to join its staff'**
  String staffInvitationTitle(String business);

  /// No description provided for @staffInvitationRole.
  ///
  /// In en, this message translates to:
  /// **'Your role: {role}'**
  String staffInvitationRole(String role);

  /// No description provided for @staffInvitationAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get staffInvitationAccept;

  /// No description provided for @staffInvitationDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get staffInvitationDecline;

  /// No description provided for @staffInvitationFailed.
  ///
  /// In en, this message translates to:
  /// **'Your answer was not saved. Try again.'**
  String get staffInvitationFailed;

  /// No description provided for @checkoutBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get checkoutBranchTitle;

  /// No description provided for @checkoutBranchOpen.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get checkoutBranchOpen;

  /// No description provided for @checkoutBranchPaused.
  ///
  /// In en, this message translates to:
  /// **'Temporarily closed'**
  String get checkoutBranchPaused;

  /// No description provided for @checkoutBranchOpensToday.
  ///
  /// In en, this message translates to:
  /// **'Closed. Opens today at {time}'**
  String checkoutBranchOpensToday(String time);

  /// No description provided for @checkoutBranchOpensTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Closed. Opens tomorrow at {time}'**
  String checkoutBranchOpensTomorrow(String time);

  /// No description provided for @checkoutBranchOpensOn.
  ///
  /// In en, this message translates to:
  /// **'Closed. Opens {date} at {time}'**
  String checkoutBranchOpensOn(String date, String time);

  /// No description provided for @checkoutBranchChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose the branch to order from.'**
  String get checkoutBranchChoose;

  /// No description provided for @checkoutBranchClosed.
  ///
  /// In en, this message translates to:
  /// **'This branch is closed now and takes no orders.'**
  String get checkoutBranchClosed;

  /// No description provided for @checkoutBranchAllClosed.
  ///
  /// In en, this message translates to:
  /// **'The shop is closed now and takes no orders.'**
  String get checkoutBranchAllClosed;

  /// No description provided for @checkoutBranchNoneAvailable.
  ///
  /// In en, this message translates to:
  /// **'The shop has no working branch.'**
  String get checkoutBranchNoneAvailable;

  /// No description provided for @checkoutBranchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This branch no longer takes orders. Choose another one.'**
  String get checkoutBranchUnavailable;

  /// No description provided for @tradeRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Selling rules'**
  String get tradeRulesTitle;

  /// No description provided for @tradeRulesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get tradeRulesRefresh;

  /// No description provided for @tradeRulesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Selling rules did not load. Try refreshing.'**
  String get tradeRulesLoadFailed;

  /// No description provided for @tradeRulesAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} so‘m'**
  String tradeRulesAmount(String amount);

  /// No description provided for @tradeRulesMinimumTitle.
  ///
  /// In en, this message translates to:
  /// **'Minimum order amount'**
  String get tradeRulesMinimumTitle;

  /// No description provided for @tradeRulesMinimumNone.
  ///
  /// In en, this message translates to:
  /// **'No minimum'**
  String get tradeRulesMinimumNone;

  /// No description provided for @tradeRulesMinimumHelp.
  ///
  /// In en, this message translates to:
  /// **'Counted before discounts. Leave empty for no minimum.'**
  String get tradeRulesMinimumHelp;

  /// No description provided for @tradeRulesDiscounts.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get tradeRulesDiscounts;

  /// No description provided for @tradeRulesNoDiscounts.
  ///
  /// In en, this message translates to:
  /// **'No discounts yet.'**
  String get tradeRulesNoDiscounts;

  /// No description provided for @tradeRulesAddDiscount.
  ///
  /// In en, this message translates to:
  /// **'Add discount'**
  String get tradeRulesAddDiscount;

  /// No description provided for @tradeRulesAllItems.
  ///
  /// In en, this message translates to:
  /// **'All products and services'**
  String get tradeRulesAllItems;

  /// No description provided for @tradeRulesStateEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get tradeRulesStateEnded;

  /// No description provided for @tradeRulesStateNoEnd.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get tradeRulesStateNoEnd;

  /// No description provided for @tradeRulesStateFrom.
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String tradeRulesStateFrom(String date);

  /// No description provided for @tradeRulesStateUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String tradeRulesStateUntil(String date);

  /// No description provided for @tradeRulesEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get tradeRulesEnd;

  /// No description provided for @tradeRulesEndTitle.
  ///
  /// In en, this message translates to:
  /// **'End this discount?'**
  String get tradeRulesEndTitle;

  /// No description provided for @tradeRulesEndBody.
  ///
  /// In en, this message translates to:
  /// **'New orders are charged without it. An ended discount cannot be turned on again.'**
  String get tradeRulesEndBody;

  /// No description provided for @tradeRulesEnded.
  ///
  /// In en, this message translates to:
  /// **'Discount ended'**
  String get tradeRulesEnded;

  /// No description provided for @tradeRulesSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get tradeRulesSaved;

  /// No description provided for @tradeRulesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Not saved. Try again.'**
  String get tradeRulesSaveFailed;

  /// No description provided for @tradeRulesKindPercent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get tradeRulesKindPercent;

  /// No description provided for @tradeRulesKindAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get tradeRulesKindAmount;

  /// No description provided for @tradeRulesPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount, %'**
  String get tradeRulesPercentLabel;

  /// No description provided for @tradeRulesAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount, so‘m'**
  String get tradeRulesAmountLabel;

  /// No description provided for @tradeRulesPercentInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 1 to {max}'**
  String tradeRulesPercentInvalid(int max);

  /// No description provided for @tradeRulesAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number, for example 50 000'**
  String get tradeRulesAmountInvalid;

  /// No description provided for @tradeRulesAmountAbovePrice.
  ///
  /// In en, this message translates to:
  /// **'The discount must be less than the item price'**
  String get tradeRulesAmountAbovePrice;

  /// No description provided for @tradeRulesAppliesTo.
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get tradeRulesAppliesTo;

  /// No description provided for @tradeRulesItemsFailed.
  ///
  /// In en, this message translates to:
  /// **'The item list did not load.'**
  String get tradeRulesItemsFailed;

  /// No description provided for @tradeRulesAmountWholeOrder.
  ///
  /// In en, this message translates to:
  /// **'Taken once off the whole order.'**
  String get tradeRulesAmountWholeOrder;

  /// No description provided for @tradeRulesAmountPerUnit.
  ///
  /// In en, this message translates to:
  /// **'Taken off each unit.'**
  String get tradeRulesAmountPerUnit;

  /// No description provided for @tradeRulesLastDay.
  ///
  /// In en, this message translates to:
  /// **'Last day'**
  String get tradeRulesLastDay;

  /// No description provided for @tradeRulesClearLastDay.
  ///
  /// In en, this message translates to:
  /// **'Clear the date'**
  String get tradeRulesClearLastDay;

  /// No description provided for @tradeRulesNoStacking.
  ///
  /// In en, this message translates to:
  /// **'Discounts do not add up: the buyer gets the best one.'**
  String get tradeRulesNoStacking;

  /// No description provided for @tradeRulesDiscountLimit.
  ///
  /// In en, this message translates to:
  /// **'You have the most discounts allowed. End one first.'**
  String get tradeRulesDiscountLimit;

  /// No description provided for @checkoutPriceSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get checkoutPriceSubtotal;

  /// No description provided for @checkoutPriceDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get checkoutPriceDiscount;

  /// No description provided for @checkoutPriceTotal.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get checkoutPriceTotal;

  /// No description provided for @checkoutBelowMinimum.
  ///
  /// In en, this message translates to:
  /// **'This shop takes orders from {amount}.'**
  String checkoutBelowMinimum(String amount);

  /// No description provided for @checkoutBelowMinimumShort.
  ///
  /// In en, this message translates to:
  /// **'The order is below the shop’s minimum amount.'**
  String get checkoutBelowMinimumShort;

  /// No description provided for @checkoutPriceChanged.
  ///
  /// In en, this message translates to:
  /// **'The price was updated. Check the total and send again.'**
  String get checkoutPriceChanged;

  /// No description provided for @orderDiscountLine.
  ///
  /// In en, this message translates to:
  /// **'Discount: −{amount} so‘m'**
  String orderDiscountLine(String amount);

  /// No description provided for @tradeRulesDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get tradeRulesDeliveryTitle;

  /// No description provided for @tradeRulesDeliveryOff.
  ///
  /// In en, this message translates to:
  /// **'No delivery'**
  String get tradeRulesDeliveryOff;

  /// No description provided for @tradeRulesDeliveryFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get tradeRulesDeliveryFree;

  /// No description provided for @tradeRulesDeliveryFreeOver.
  ///
  /// In en, this message translates to:
  /// **'{fee}, free from {amount}'**
  String tradeRulesDeliveryFreeOver(String fee, String amount);

  /// No description provided for @tradeRulesDeliveryOffer.
  ///
  /// In en, this message translates to:
  /// **'We deliver orders'**
  String get tradeRulesDeliveryOffer;

  /// No description provided for @tradeRulesDeliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee, so‘m'**
  String get tradeRulesDeliveryFee;

  /// No description provided for @tradeRulesDeliveryFeeHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 if delivery is free.'**
  String get tradeRulesDeliveryFeeHelp;

  /// No description provided for @tradeRulesDeliveryFreeOverLabel.
  ///
  /// In en, this message translates to:
  /// **'Free from this amount, so‘m'**
  String get tradeRulesDeliveryFreeOverLabel;

  /// No description provided for @tradeRulesDeliveryFreeOverHelp.
  ///
  /// In en, this message translates to:
  /// **'Counted before discounts. Leave empty if not needed.'**
  String get tradeRulesDeliveryFreeOverHelp;

  /// No description provided for @checkoutPriceDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get checkoutPriceDelivery;

  /// No description provided for @checkoutDeliveryFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get checkoutDeliveryFree;

  /// No description provided for @checkoutDeliveryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This shop does not deliver. Choose pickup.'**
  String get checkoutDeliveryUnavailable;

  /// No description provided for @orderDeliveryLine.
  ///
  /// In en, this message translates to:
  /// **'Delivery: {amount} so‘m'**
  String orderDeliveryLine(String amount);

  /// No description provided for @businessLiveCatalogCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get businessLiveCatalogCategory;

  /// No description provided for @businessLiveCatalogCategoryNone.
  ///
  /// In en, this message translates to:
  /// **'Not chosen'**
  String get businessLiveCatalogCategoryNone;

  /// No description provided for @businessLiveCatalogCategoriesFailed.
  ///
  /// In en, this message translates to:
  /// **'Categories did not load.'**
  String get businessLiveCatalogCategoriesFailed;

  /// No description provided for @businessLiveCatalogPhotoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get businessLiveCatalogPhotoAdd;

  /// No description provided for @businessLiveCatalogPhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get businessLiveCatalogPhotoRemove;

  /// No description provided for @businessLiveCatalogPhotoRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this photo?'**
  String get businessLiveCatalogPhotoRemoveTitle;

  /// No description provided for @businessLiveCatalogPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'{title}, photo {number}'**
  String businessLiveCatalogPhotoLabel(String title, int number);

  /// No description provided for @businessLiveCatalogPhotoInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPEG, PNG or WebP photo.'**
  String get businessLiveCatalogPhotoInvalid;

  /// No description provided for @businessLiveCatalogPhotoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The photo is larger than 10 MB. Choose a smaller one.'**
  String get businessLiveCatalogPhotoTooLarge;

  /// No description provided for @businessLiveCatalogPhotoLimit.
  ///
  /// In en, this message translates to:
  /// **'An offering can have up to {count} photos.'**
  String businessLiveCatalogPhotoLimit(int count);

  /// No description provided for @businessLiveCatalogPhotoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Photos cannot be saved right now. Try again later.'**
  String get businessLiveCatalogPhotoUnavailable;

  /// No description provided for @mapPointLabel.
  ///
  /// In en, this message translates to:
  /// **'Point on the map'**
  String get mapPointLabel;

  /// No description provided for @mapPointHelp.
  ///
  /// In en, this message translates to:
  /// **'Use the button below, or paste coordinates copied from a map app.'**
  String get mapPointHelp;

  /// No description provided for @mapPointRequired.
  ///
  /// In en, this message translates to:
  /// **'A point on the map is needed'**
  String get mapPointRequired;

  /// No description provided for @mapPointInvalid.
  ///
  /// In en, this message translates to:
  /// **'For example: 41.311081, 69.240562'**
  String get mapPointInvalid;

  /// No description provided for @mapPointUseDevice.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get mapPointUseDevice;

  /// No description provided for @mapPointDeviceFailed.
  ///
  /// In en, this message translates to:
  /// **'Your location could not be read. Allow it in the browser or phone, or type the coordinates.'**
  String get mapPointDeviceFailed;

  /// No description provided for @addressNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an address'**
  String get addressNewTitle;

  /// No description provided for @addressEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit address'**
  String get addressEditTitle;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Name of the address'**
  String get addressLabel;

  /// No description provided for @addressDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get addressDefaultLabel;

  /// No description provided for @addressRegion.
  ///
  /// In en, this message translates to:
  /// **'Region or city'**
  String get addressRegion;

  /// No description provided for @addressDistrict.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get addressDistrict;

  /// No description provided for @addressMahalla.
  ///
  /// In en, this message translates to:
  /// **'Neighbourhood'**
  String get addressMahalla;

  /// No description provided for @addressStreet.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get addressStreet;

  /// No description provided for @addressHouse.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get addressHouse;

  /// No description provided for @addressEntrance.
  ///
  /// In en, this message translates to:
  /// **'Entrance'**
  String get addressEntrance;

  /// No description provided for @addressFloor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get addressFloor;

  /// No description provided for @addressApartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get addressApartment;

  /// No description provided for @addressLandmark.
  ///
  /// In en, this message translates to:
  /// **'Landmark'**
  String get addressLandmark;

  /// No description provided for @addressContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone to call'**
  String get addressContactPhone;

  /// No description provided for @addressContactPhoneHelp.
  ///
  /// In en, this message translates to:
  /// **'The shop will call this number about the delivery.'**
  String get addressContactPhoneHelp;

  /// No description provided for @addressContactPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number'**
  String get addressContactPhoneInvalid;

  /// No description provided for @addressStreetOrLandmark.
  ///
  /// In en, this message translates to:
  /// **'Enter a street or a landmark'**
  String get addressStreetOrLandmark;

  /// No description provided for @addressSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The change was not saved. Try again.'**
  String get addressSaveFailed;

  /// No description provided for @addressEntranceValue.
  ///
  /// In en, this message translates to:
  /// **'entrance {value}'**
  String addressEntranceValue(String value);

  /// No description provided for @addressFloorValue.
  ///
  /// In en, this message translates to:
  /// **'floor {value}'**
  String addressFloorValue(String value);

  /// No description provided for @addressApartmentValue.
  ///
  /// In en, this message translates to:
  /// **'apt. {value}'**
  String addressApartmentValue(String value);

  /// No description provided for @addressLandmarkValue.
  ///
  /// In en, this message translates to:
  /// **'Landmark: {value}'**
  String addressLandmarkValue(String value);

  /// No description provided for @checkoutAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to deliver'**
  String get checkoutAddressTitle;

  /// No description provided for @checkoutAddressSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to choose an address.'**
  String get checkoutAddressSignIn;

  /// No description provided for @checkoutAddressLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your addresses were not loaded.'**
  String get checkoutAddressLoadFailed;

  /// No description provided for @checkoutAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Add or choose a delivery address.'**
  String get checkoutAddressRequired;

  /// No description provided for @checkoutOutOfDeliveryArea.
  ///
  /// In en, this message translates to:
  /// **'The shop does not deliver this far. Choose another address or pickup.'**
  String get checkoutOutOfDeliveryArea;

  /// No description provided for @checkoutTooManyOpenOrders.
  ///
  /// In en, this message translates to:
  /// **'Wait until your open orders are finished. After you receive your first order there is no limit.'**
  String get checkoutTooManyOpenOrders;

  /// No description provided for @checkoutPaymentCash.
  ///
  /// In en, this message translates to:
  /// **'Payment: cash to the shop when you get the order.'**
  String get checkoutPaymentCash;

  /// No description provided for @myOrdersStatusPacked.
  ///
  /// In en, this message translates to:
  /// **'Ready — it will leave soon'**
  String get myOrdersStatusPacked;

  /// No description provided for @myOrdersStatusOut.
  ///
  /// In en, this message translates to:
  /// **'On its way'**
  String get myOrdersStatusOut;

  /// No description provided for @accountNotificationOrderOut.
  ///
  /// In en, this message translates to:
  /// **'Your order is on its way'**
  String get accountNotificationOrderOut;

  /// No description provided for @businessOrdersStatusPacked.
  ///
  /// In en, this message translates to:
  /// **'Ready, not sent yet'**
  String get businessOrdersStatusPacked;

  /// No description provided for @businessOrdersStatusOut.
  ///
  /// In en, this message translates to:
  /// **'On its way'**
  String get businessOrdersStatusOut;

  /// No description provided for @businessOrdersMarkOut.
  ///
  /// In en, this message translates to:
  /// **'Sent out'**
  String get businessOrdersMarkOut;

  /// No description provided for @businessOrdersPaid.
  ///
  /// In en, this message translates to:
  /// **'Money received'**
  String get businessOrdersPaid;

  /// No description provided for @businessOrdersTakeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash received'**
  String get businessOrdersTakeCash;

  /// No description provided for @businessOrdersPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone: {phone}'**
  String businessOrdersPhone(String phone);

  /// No description provided for @businessOrdersPoint.
  ///
  /// In en, this message translates to:
  /// **'On the map: {point}'**
  String businessOrdersPoint(String point);

  /// No description provided for @businessOrdersDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance: {km} km (straight line)'**
  String businessOrdersDistance(String km);

  /// No description provided for @tradeRulesDeliveryPerKm.
  ///
  /// In en, this message translates to:
  /// **'{fee} + {perKm} per km'**
  String tradeRulesDeliveryPerKm(String fee, String perKm);

  /// No description provided for @tradeRulesDeliveryRadius.
  ///
  /// In en, this message translates to:
  /// **'up to {km} km'**
  String tradeRulesDeliveryRadius(String km);

  /// No description provided for @tradeRulesDeliveryStartFee.
  ///
  /// In en, this message translates to:
  /// **'Starting fee, so‘m'**
  String get tradeRulesDeliveryStartFee;

  /// No description provided for @tradeRulesDeliveryByDistance.
  ///
  /// In en, this message translates to:
  /// **'The fee grows with distance'**
  String get tradeRulesDeliveryByDistance;

  /// No description provided for @tradeRulesPerKm.
  ///
  /// In en, this message translates to:
  /// **'For each km, so‘m'**
  String get tradeRulesPerKm;

  /// No description provided for @tradeRulesPerKmHelp.
  ///
  /// In en, this message translates to:
  /// **'Measured in a straight line from the branch and rounded up to a whole km.'**
  String get tradeRulesPerKmHelp;

  /// No description provided for @tradeRulesRadius.
  ///
  /// In en, this message translates to:
  /// **'Furthest distance, km'**
  String get tradeRulesRadius;

  /// No description provided for @tradeRulesRadiusHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for no limit.'**
  String get tradeRulesRadiusHelp;

  /// No description provided for @tradeRulesRadiusHelpDistance.
  ///
  /// In en, this message translates to:
  /// **'Orders from further away are not taken.'**
  String get tradeRulesRadiusHelpDistance;

  /// No description provided for @tradeRulesRadiusInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 1 to {max}'**
  String tradeRulesRadiusInvalid(int max);

  /// No description provided for @tradeRulesBranchPointNeeded.
  ///
  /// In en, this message translates to:
  /// **'First set a point on the map for every branch.'**
  String get tradeRulesBranchPointNeeded;

  /// No description provided for @addressDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get addressDelete;

  /// No description provided for @addressDeleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this address?'**
  String get addressDeleteQuestion;

  /// No description provided for @addressDeleteKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get addressDeleteKeep;

  /// No description provided for @tradeRulesDeliveryStartFeeHelp.
  ///
  /// In en, this message translates to:
  /// **'The fee for distance is added to this.'**
  String get tradeRulesDeliveryStartFeeHelp;

  /// No description provided for @myOrdersPayWith.
  ///
  /// In en, this message translates to:
  /// **'Pay with {provider}'**
  String myOrdersPayWith(String provider);

  /// No description provided for @myOrdersPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get myOrdersPaid;

  /// No description provided for @myOrdersPaymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment is in progress'**
  String get myOrdersPaymentPending;

  /// No description provided for @myOrdersRefunded.
  ///
  /// In en, this message translates to:
  /// **'The money was returned'**
  String get myOrdersRefunded;

  /// No description provided for @myOrdersPayFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the payment page. The list shows the order as it is now.'**
  String get myOrdersPayFailed;

  /// No description provided for @myOrdersPayLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Payment link copied. Open it in your browser.'**
  String get myOrdersPayLinkCopied;

  /// No description provided for @reviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'Buyer reviews'**
  String get reviewsTitle;

  /// No description provided for @reviewsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet.'**
  String get reviewsEmpty;

  /// No description provided for @reviewsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the reviews.'**
  String get reviewsLoadFailed;

  /// No description provided for @reviewsRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get reviewsRetry;

  /// No description provided for @reviewsShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get reviewsShowMore;

  /// No description provided for @reviewStars.
  ///
  /// In en, this message translates to:
  /// **'{count} out of 5'**
  String reviewStars(int count);

  /// No description provided for @reviewSummary.
  ///
  /// In en, this message translates to:
  /// **'{average} · reviews: {count}'**
  String reviewSummary(String average, int count);

  /// No description provided for @reviewHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden by a moderator. Buyers do not see it.'**
  String get reviewHidden;

  /// No description provided for @reviewShopReply.
  ///
  /// In en, this message translates to:
  /// **'Store’s answer: {text}'**
  String reviewShopReply(String text);

  /// No description provided for @reviewReply.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get reviewReply;

  /// No description provided for @reviewReplyChange.
  ///
  /// In en, this message translates to:
  /// **'Change the answer'**
  String get reviewReplyChange;

  /// No description provided for @reviewReplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Answer to the review'**
  String get reviewReplyTitle;

  /// No description provided for @reviewReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Everyone will see it.'**
  String get reviewReplyHint;

  /// No description provided for @reviewReplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the answer.'**
  String get reviewReplyFailed;

  /// No description provided for @reviewReport.
  ///
  /// In en, this message translates to:
  /// **'Report this review'**
  String get reviewReport;

  /// No description provided for @reviewDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'How was your order?'**
  String get reviewDialogTitle;

  /// No description provided for @reviewTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment (optional)'**
  String get reviewTextLabel;

  /// No description provided for @reviewCancel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get reviewCancel;

  /// No description provided for @reviewSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get reviewSend;

  /// No description provided for @reportShop.
  ///
  /// In en, this message translates to:
  /// **'Report this store'**
  String get reportShop;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'What is wrong?'**
  String get reportTitle;

  /// No description provided for @reportReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reportReasonLabel;

  /// No description provided for @reportTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get reportTextLabel;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or advertising'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Insults or threats'**
  String get reportReasonAbuse;

  /// No description provided for @reportReasonFalse.
  ///
  /// In en, this message translates to:
  /// **'False information'**
  String get reportReasonFalse;

  /// No description provided for @reportReasonProhibited.
  ///
  /// In en, this message translates to:
  /// **'Prohibited goods'**
  String get reportReasonProhibited;

  /// No description provided for @reportReasonFraud.
  ///
  /// In en, this message translates to:
  /// **'Fraud'**
  String get reportReasonFraud;

  /// No description provided for @reportReasonPersonalData.
  ///
  /// In en, this message translates to:
  /// **'Someone’s personal data'**
  String get reportReasonPersonalData;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportReasonOther;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent. Moderators will look at it.'**
  String get reportSent;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report.'**
  String get reportFailed;

  /// No description provided for @reportTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many reports today. Try again tomorrow.'**
  String get reportTooMany;

  /// No description provided for @reportSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to send a report.'**
  String get reportSignIn;

  /// No description provided for @myOrdersReview.
  ///
  /// In en, this message translates to:
  /// **'Rate the order'**
  String get myOrdersReview;

  /// No description provided for @myOrdersMyRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating: {count} out of 5'**
  String myOrdersMyRating(int count);

  /// No description provided for @myOrdersReviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the review. The list shows the order as it is now.'**
  String get myOrdersReviewFailed;

  /// No description provided for @accountNotificationReviewReceived.
  ///
  /// In en, this message translates to:
  /// **'New review of your store'**
  String get accountNotificationReviewReceived;

  /// No description provided for @accountNotificationReviewReplied.
  ///
  /// In en, this message translates to:
  /// **'The store answered your review'**
  String get accountNotificationReviewReplied;

  /// No description provided for @businessReviewsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Reviews appear here once your verified business is connected.'**
  String get businessReviewsUnavailable;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTitle;

  /// No description provided for @helpProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Common questions and support'**
  String get helpProfileSubtitle;

  /// No description provided for @helpCancelQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do I cancel an order?'**
  String get helpCancelQuestion;

  /// No description provided for @helpCancelAnswer.
  ///
  /// In en, this message translates to:
  /// **'Open “My orders” and press “Cancel order”. This works until the store accepts it. After that, write to us.'**
  String get helpCancelAnswer;

  /// No description provided for @helpPayQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do I pay?'**
  String get helpPayQuestion;

  /// No description provided for @helpPayAnswer.
  ///
  /// In en, this message translates to:
  /// **'In cash, when you get the order. If the store takes online payment, a button appears on the accepted order.'**
  String get helpPayAnswer;

  /// No description provided for @helpDeliveryQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much is delivery?'**
  String get helpDeliveryQuestion;

  /// No description provided for @helpDeliveryAnswer.
  ///
  /// In en, this message translates to:
  /// **'Each store sets its own price. You see it before you order.'**
  String get helpDeliveryAnswer;

  /// No description provided for @helpExpiredQuestion.
  ///
  /// In en, this message translates to:
  /// **'What if the store does not answer?'**
  String get helpExpiredQuestion;

  /// No description provided for @helpExpiredAnswer.
  ///
  /// In en, this message translates to:
  /// **'The order closes by itself after a while and you pay nothing.'**
  String get helpExpiredAnswer;

  /// No description provided for @supportAsk.
  ///
  /// In en, this message translates to:
  /// **'Write to support'**
  String get supportAsk;

  /// No description provided for @supportCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get supportCategoryLabel;

  /// No description provided for @supportCategoryOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get supportCategoryOrder;

  /// No description provided for @supportCategoryPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get supportCategoryPayment;

  /// No description provided for @supportCategoryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get supportCategoryDelivery;

  /// No description provided for @supportCategoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'My business'**
  String get supportCategoryBusiness;

  /// No description provided for @supportCategoryAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get supportCategoryAccount;

  /// No description provided for @supportCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get supportCategoryOther;

  /// No description provided for @supportTextLabel.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get supportTextLabel;

  /// No description provided for @supportSent.
  ///
  /// In en, this message translates to:
  /// **'Sent. The answer will appear in Help.'**
  String get supportSent;

  /// No description provided for @supportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send it. Try again.'**
  String get supportFailed;

  /// No description provided for @supportTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many questions today. Try again tomorrow.'**
  String get supportTooMany;

  /// No description provided for @supportSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to write to support.'**
  String get supportSignIn;

  /// No description provided for @supportLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your questions.'**
  String get supportLoadFailed;

  /// No description provided for @supportMine.
  ///
  /// In en, this message translates to:
  /// **'My questions'**
  String get supportMine;

  /// No description provided for @supportWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an answer'**
  String get supportWaiting;

  /// No description provided for @supportAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer: {text}'**
  String supportAnswer(String text);

  /// No description provided for @myOrdersProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get myOrdersProblem;

  /// No description provided for @accountNotificationSupportAnswered.
  ///
  /// In en, this message translates to:
  /// **'Support answered you'**
  String get accountNotificationSupportAnswered;

  /// No description provided for @accountNotificationSupportBody.
  ///
  /// In en, this message translates to:
  /// **'Read it in Profile → Help'**
  String get accountNotificationSupportBody;

  /// No description provided for @staffTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staffTitle;

  /// No description provided for @staffTabApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get staffTabApplications;

  /// No description provided for @staffTabReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get staffTabReports;

  /// No description provided for @staffTabAudit.
  ///
  /// In en, this message translates to:
  /// **'Action log'**
  String get staffTabAudit;

  /// No description provided for @staffTabTickets.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get staffTabTickets;

  /// No description provided for @staffTabSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get staffTabSearch;

  /// No description provided for @staffNoRole.
  ///
  /// In en, this message translates to:
  /// **'Your account has no staff role.'**
  String get staffNoRole;

  /// No description provided for @staffSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in first.'**
  String get staffSignIn;

  /// No description provided for @staffLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load.'**
  String get staffLoadFailed;

  /// No description provided for @staffActionFailed.
  ///
  /// In en, this message translates to:
  /// **'It did not work. The list shows how things are now.'**
  String get staffActionFailed;

  /// No description provided for @staffEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here.'**
  String get staffEmpty;

  /// No description provided for @staffFirstRows.
  ///
  /// In en, this message translates to:
  /// **'Only {count} rows are shown.'**
  String staffFirstRows(int count);

  /// No description provided for @staffNothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found.'**
  String get staffNothingFound;

  /// No description provided for @staffConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get staffConfirm;

  /// No description provided for @staffLegalName.
  ///
  /// In en, this message translates to:
  /// **'Legal name'**
  String get staffLegalName;

  /// No description provided for @staffRegistrationId.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get staffRegistrationId;

  /// No description provided for @staffTaxId.
  ///
  /// In en, this message translates to:
  /// **'Tax number'**
  String get staffTaxId;

  /// No description provided for @staffEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get staffEmail;

  /// No description provided for @staffStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get staffStatusDraft;

  /// No description provided for @staffStatusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get staffStatusSubmitted;

  /// No description provided for @staffStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get staffStatusUnderReview;

  /// No description provided for @staffStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get staffStatusVerified;

  /// No description provided for @staffStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get staffStatusRejected;

  /// No description provided for @staffStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get staffStatusSuspended;

  /// No description provided for @staffBeginReview.
  ///
  /// In en, this message translates to:
  /// **'Start the check'**
  String get staffBeginReview;

  /// No description provided for @staffVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get staffVerify;

  /// No description provided for @staffReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get staffReject;

  /// No description provided for @staffSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get staffSuspend;

  /// No description provided for @staffReinstate.
  ///
  /// In en, this message translates to:
  /// **'Return to review'**
  String get staffReinstate;

  /// No description provided for @staffRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Why reject it?'**
  String get staffRejectReason;

  /// No description provided for @staffRejectIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Information is incomplete'**
  String get staffRejectIncomplete;

  /// No description provided for @staffRejectMismatch.
  ///
  /// In en, this message translates to:
  /// **'Registration data does not match'**
  String get staffRejectMismatch;

  /// No description provided for @staffRejectJurisdiction.
  ///
  /// In en, this message translates to:
  /// **'Country is not supported'**
  String get staffRejectJurisdiction;

  /// No description provided for @staffRejectPolicy.
  ///
  /// In en, this message translates to:
  /// **'Breaks the rules'**
  String get staffRejectPolicy;

  /// No description provided for @staffDecisionReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for the decision'**
  String get staffDecisionReason;

  /// No description provided for @staffHideReview.
  ///
  /// In en, this message translates to:
  /// **'Hide the review'**
  String get staffHideReview;

  /// No description provided for @staffReportJustified.
  ///
  /// In en, this message translates to:
  /// **'Report is right'**
  String get staffReportJustified;

  /// No description provided for @staffReportDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss the report'**
  String get staffReportDismiss;

  /// No description provided for @staffAnswerTitle.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get staffAnswerTitle;

  /// No description provided for @staffAnswerHint.
  ///
  /// In en, this message translates to:
  /// **'The person will get a notification.'**
  String get staffAnswerHint;

  /// No description provided for @staffOrderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order: {id}'**
  String staffOrderNumber(String id);

  /// No description provided for @staffOrderCount.
  ///
  /// In en, this message translates to:
  /// **'orders: {count}'**
  String staffOrderCount(int count);

  /// No description provided for @staffShowOrders.
  ///
  /// In en, this message translates to:
  /// **'Show orders'**
  String get staffShowOrders;

  /// No description provided for @staffSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone, order number or business name'**
  String get staffSearchLabel;

  /// No description provided for @staffSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Write the whole phone number, starting with +998. Each phone search is recorded.'**
  String get staffSearchHint;

  /// No description provided for @legalTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get legalTerms;

  /// No description provided for @legalPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get legalPrivacy;

  /// No description provided for @shopsTitle.
  ///
  /// In en, this message translates to:
  /// **'All shops'**
  String get shopsTitle;

  /// No description provided for @shopsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No shops yet'**
  String get shopsEmptyTitle;

  /// No description provided for @shopsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'The first shops will appear here soon.'**
  String get shopsEmptyBody;

  /// No description provided for @shopsLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load the shops'**
  String get shopsLoadFailedTitle;

  /// No description provided for @shopsLoadFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get shopsLoadFailedBody;

  /// No description provided for @shopDistanceMeters.
  ///
  /// In en, this message translates to:
  /// **'{meters} m'**
  String shopDistanceMeters(String meters);

  /// No description provided for @shopDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String shopDistanceKm(String km);

  /// No description provided for @shopNoAddress.
  ///
  /// In en, this message translates to:
  /// **'The shop has not added an address yet.'**
  String get shopNoAddress;

  /// No description provided for @shopItemSoldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get shopItemSoldOut;

  /// No description provided for @shopItemNotOrderable.
  ///
  /// In en, this message translates to:
  /// **'Cannot be ordered yet'**
  String get shopItemNotOrderable;

  /// No description provided for @cartOtherShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace the cart?'**
  String get cartOtherShopTitle;

  /// No description provided for @cartOtherShopBody.
  ///
  /// In en, this message translates to:
  /// **'Your cart has items from “{shop}”. One order can only be from one shop. If you continue, the old cart is cleared.'**
  String cartOtherShopBody(String shop);

  /// No description provided for @cartOtherShopConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get cartOtherShopConfirm;

  /// No description provided for @cartLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You cannot add more to the cart.'**
  String get cartLimitReached;

  /// No description provided for @cartTotalNote.
  ///
  /// In en, this message translates to:
  /// **'Discounts and delivery are worked out on the next page.'**
  String get cartTotalNote;

  /// No description provided for @checkoutSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get checkoutSignInAction;

  /// No description provided for @notificationsSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account'**
  String get notificationsSignInTitle;

  /// No description provided for @notificationsSignInBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see updates about your orders.'**
  String get notificationsSignInBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
