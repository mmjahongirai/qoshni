// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'QO\'SHNI';

  @override
  String get homeHeadline => 'Foundation ready';

  @override
  String get homeSubtitle => 'Shops and services near you.';

  @override
  String environmentLabel(String env) {
    return 'Environment: $env';
  }

  @override
  String get homeMainHeading => 'What do you need right now?';

  @override
  String get homeSearchHint => 'Search for a service or store';

  @override
  String get homeNearbyTitle => 'Near you';

  @override
  String get mapPreviewTitle => 'Explore on the map';

  @override
  String get mapPreviewSubtitle => 'Services and stores around you';

  @override
  String get openMap => 'Open map';

  @override
  String get homeMapPreviewStatusNotConfigured =>
      'Mapbox map preview — add MAPBOX_ACCESS_TOKEN to enable the live map.';

  @override
  String get homeMapPreviewStatusConfigured =>
      'Interactive Mapbox map — default Uzbekistan view (not your location).';

  @override
  String get homeMapPreviewStatusLocated =>
      'Approximate device location shown on the map — not a saved address.';

  @override
  String get mapNearbyLoadingVerified => 'Loading verified nearby branches…';

  @override
  String get mapNearbyNoVerifiedBranches =>
      'No verified branch coordinates nearby from search. Demo catalog pins are not shown on the map.';

  @override
  String get homeNearbyChainsTitle => 'Nearby chains & essentials';

  @override
  String get homeNearbyChainsSubtitle =>
      'Find branches and everyday places quickly.';

  @override
  String get homeEssentialSupermarkets => 'Supermarkets';

  @override
  String get homeEssentialPharmacies => 'Pharmacies';

  @override
  String get homeEssentialHospitals => 'Hospitals & clinics';

  @override
  String get homeEssentialRestaurants => 'Cafes & restaurants';

  @override
  String get homeEssentialPlaceTypeHint => 'Demo category shortcut';

  @override
  String get homeMapLegendMarkets => 'Markets';

  @override
  String get homeMapLegendPharmacy => 'Pharmacy';

  @override
  String get homeMapLegendHealth => 'Health';

  @override
  String get homeMapLegendFood => 'Food';

  @override
  String get mapPlaceholderTitle => 'Map';

  @override
  String get mapPlaceholderBody =>
      'Interactive map will connect in a later release.';

  @override
  String get mapboxConfigRequiredTitle => 'Mapbox access token required';

  @override
  String get mapboxConfigRequiredBody =>
      'Pass a public pk token at build or run time using --dart-define=MAPBOX_ACCESS_TOKEN=…. Nearby markers and GPS are not part of this preview.';

  @override
  String get mapboxDefaultViewLabel => 'Default map view — Uzbekistan';

  @override
  String get mapboxDefaultViewNotYourLocation =>
      'Default map view — not your location';

  @override
  String get mapLocationMyLocationAction => 'My location';

  @override
  String get mapLocationAcquiring => 'Getting your approximate location…';

  @override
  String get mapLocationDeviceFixLabel =>
      'Approximate device location — not a saved address';

  @override
  String get mapLocationPermissionDenied =>
      'Location permission is off. The map stays on the default view. You can try again after allowing access.';

  @override
  String get mapLocationPermissionDeniedForever =>
      'Location permission is blocked for Qoshni. Open settings to allow access, or keep using the default map view.';

  @override
  String get mapLocationServicesDisabled =>
      'Location services are turned off on this device. Enable them in system settings or continue with the default map view.';

  @override
  String get mapLocationTimeout =>
      'Could not get a location fix in time. Check signal and try again.';

  @override
  String get mapLocationUnavailable =>
      'Location is unavailable right now. Try again later.';

  @override
  String get mapLocationRetry => 'Try again';

  @override
  String get mapLocationOpenSettings => 'Open settings';

  @override
  String get geocodingSearchTitle => 'Search address';

  @override
  String get geocodingSearchHint => 'Street, district, or place name';

  @override
  String get geocodingUnavailableBody =>
      'Address search needs a Mapbox public token. You can still pick a point on the map.';

  @override
  String get geocodingSuggestionDisclaimer =>
      'Provider suggestion — confirm before saving';

  @override
  String get savedPlaceConfirmTitle => 'Save place';

  @override
  String get savedPlaceLabelField => 'Label';

  @override
  String get savedPlaceSaveAction => 'Save place';

  @override
  String savedPlacesCountLabel(int count) {
    return '$count saved places';
  }

  @override
  String get searchNearbyEnableLabel => 'Nearby search';

  @override
  String get searchNearbyOriginNone =>
      'Choose device location or a saved place';

  @override
  String get searchNearbyOriginDevice => 'Approximate device location';

  @override
  String get searchNearbyOriginSavedPlacePrefix => 'Saved place:';

  @override
  String get searchNearbyOriginManual => 'Manual map point';

  @override
  String get searchNearbySavedPlaceLabel => 'Saved place';

  @override
  String get searchNearbyRadiusPrefix => 'Radius:';

  @override
  String get searchNearbyUseDeviceAction => 'Use device location';

  @override
  String get searchShowOnMapAction => 'Show on map';

  @override
  String searchMapVerifiedBranchFocusLabel(String title) {
    return 'Verified branch: $title — not your GPS';
  }

  @override
  String get branchCoordinateProposedNotice =>
      'Coordinates here are proposed only. Public nearby search requires backend verification (onboarding branch record).';

  @override
  String get mapboxLoadErrorBody =>
      'The map could not load. Check your Mapbox token and network, then try again.';

  @override
  String get categoryGroceries => 'Groceries';

  @override
  String get categoryRestaurants => 'Restaurants';

  @override
  String get categoryPharmacy => 'Pharmacy';

  @override
  String get categoryShops => 'Shops';

  @override
  String get categoryMasters => 'Masters';

  @override
  String get categoryRent => 'Rent';

  @override
  String get nearbyMock1Name => 'Baraka Market';

  @override
  String get nearbyMock1Distance => '0.8 km';

  @override
  String get nearbyMock1Description =>
      'Fictional neighborhood grocery with fresh produce and everyday essentials (demo listing).';

  @override
  String get nearbyMock1Address => 'Sample District, Demo Street 12';

  @override
  String get nearbyMock1Hours => 'Daily, 8:00–22:00';

  @override
  String get nearbyMock2Name => 'Samarkand Cafe';

  @override
  String get nearbyMock2Distance => '1.2 km';

  @override
  String get nearbyMock2Description =>
      'Fictional cafe serving local-style dishes and drinks for this MVP preview.';

  @override
  String get nearbyMock2Address => 'Sample District, Demo Avenue 5';

  @override
  String get nearbyMock2Hours => 'Mon–Sun, 9:00–23:00';

  @override
  String get nearbyMock3Name => 'Shifo Plus';

  @override
  String get nearbyMock3Distance => '1.5 km';

  @override
  String get nearbyMock3Description =>
      'Fictional pharmacy mock entry for over-the-counter items in the demo catalog.';

  @override
  String get nearbyMock3Address => 'Sample District, Health Lane 3';

  @override
  String get nearbyMock3Hours => 'Daily, 8:00–20:00';

  @override
  String get listingMockShop1Name => 'Sample — Tech Corner';

  @override
  String get listingMockShop1Distance => '1.0 km';

  @override
  String get listingMockShop1Description =>
      'Fictional electronics shop used to preview category listings.';

  @override
  String get listingMockShop1Address => 'Demo Mall, Level 1, Unit 7';

  @override
  String get listingMockShop1Hours => 'Daily, 10:00–21:00';

  @override
  String get listingMockShop2Name => 'Sample — Style Shop';

  @override
  String get listingMockShop2Distance => '1.8 km';

  @override
  String get listingMockShop2Description =>
      'Fictional clothing boutique mock for the shops category.';

  @override
  String get listingMockShop2Address => 'Demo Bazaar, Row B, Shop 14';

  @override
  String get listingMockShop2Hours => 'Tue–Sun, 10:00–19:00';

  @override
  String get listingMockMaster1Name => 'Sample — Pipe Fix';

  @override
  String get listingMockMaster1Distance => '2.1 km';

  @override
  String get listingMockMaster1Description =>
      'Fictional plumbing service mock for home repairs preview.';

  @override
  String get listingMockMaster1Address => 'On-call — demo service area only';

  @override
  String get listingMockMaster1Hours => 'Mon–Sat, 9:00–18:00';

  @override
  String get listingMockMaster2Name => 'Sample — Electric Help';

  @override
  String get listingMockMaster2Distance => '2.6 km';

  @override
  String get listingMockMaster2Description =>
      'Fictional electrician mock entry for the masters category.';

  @override
  String get listingMockMaster2Address => 'On-call — demo service area only';

  @override
  String get listingMockMaster2Hours => 'Mon–Fri, 8:00–17:00';

  @override
  String get listingMockRent1Name => 'Sample — Apartment Hub';

  @override
  String get listingMockRent1Distance => '3.0 km';

  @override
  String get listingMockRent1Description =>
      'Fictional short-term apartment rental mock for the rent category.';

  @override
  String get listingMockRent1Address => 'Sample District, Demo Residence Block';

  @override
  String get listingMockRent1Hours => 'Office hours: Mon–Fri, 9:00–18:00';

  @override
  String get listingMockRent2Name => 'Sample — Car Rent';

  @override
  String get listingMockRent2Distance => '3.4 km';

  @override
  String get listingMockRent2Description =>
      'Fictional car rental mock entry for local mobility preview.';

  @override
  String get listingMockRent2Address => 'Demo Airport Road, Parking Lot C';

  @override
  String get listingMockRent2Hours => 'Daily, 7:00–22:00';

  @override
  String get businessDetailSectionAbout => 'About';

  @override
  String get businessDetailSectionLocation => 'Location';

  @override
  String get businessDetailSectionHours => 'Hours';

  @override
  String get businessDetailInfoNotAvailable =>
      'Not provided in this demo listing.';

  @override
  String get businessDetailNotFoundTitle => 'Business not found';

  @override
  String get businessDetailNotFoundBody =>
      'Go back and choose another listing from search or categories.';

  @override
  String get categoryListingEmptyTitle => 'No listings yet';

  @override
  String get categoryListingEmptyBody =>
      'New partners in this category will appear here soon.';

  @override
  String get categoryListingUnknownTitle => 'Category not found';

  @override
  String get categoryListingUnknownBody =>
      'Go back and choose a category from the home screen.';

  @override
  String get toggleThemeTooltip => 'Toggle theme';

  @override
  String get languageTooltip => 'Language';

  @override
  String get navHome => 'Home';

  @override
  String get demoContentBadge => 'Demo';

  @override
  String get searchTitle => 'Search';

  @override
  String get searchClearQuery => 'Clear query';

  @override
  String get searchInitialTitle => 'What are you looking for?';

  @override
  String get searchInitialBody => 'Type a service, store, or category name.';

  @override
  String get searchEmptyTitle => 'No results found';

  @override
  String get searchEmptyBody => 'Try a different search term.';

  @override
  String get searchSpellingSuggestionLabel => 'Did you mean';

  @override
  String get searchLoadMore => 'Load more results';

  @override
  String get searchSponsoredLabel => 'Sponsored';

  @override
  String get searchRemoteUnauthorizedTitle => 'Sign in to search';

  @override
  String get searchRemoteUnauthorizedBody =>
      'Remote search needs an active session. Sign in and try again.';

  @override
  String get searchRemoteUnavailableTitle =>
      'Search is temporarily unavailable';

  @override
  String get searchRemoteUnavailableBody =>
      'We could not reach the search service. Check your connection and try again.';

  @override
  String get searchRemoteRetry => 'Try again';

  @override
  String get searchCategoryEntrySubtitle => 'Category';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesAddTooltip => 'Save to favorites';

  @override
  String get favoritesRemoveTooltip => 'Remove from favorites';

  @override
  String get favoritesEmptyTitle => 'No saved businesses yet';

  @override
  String get favoritesEmptyBody =>
      'Tap the heart on a business page to save it here for quick access.';

  @override
  String get favoritesGoHome => 'Back to Home';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileOpenTooltip => 'Profile';

  @override
  String get profileGuestTitle => 'Guest user';

  @override
  String get profileGuestBody =>
      'You are using QO‘SHNI without signing in. Account features will arrive in a later release.';

  @override
  String get profileSectionShortcuts => 'Shortcuts';

  @override
  String profileFavoritesSavedCount(int count) {
    return '$count saved';
  }

  @override
  String get profileSectionAppearance => 'Appearance';

  @override
  String get profileThemeSystem => 'System';

  @override
  String get profileThemeLight => 'Light';

  @override
  String get profileThemeDark => 'Dark';

  @override
  String get profileSectionLanguage => 'Language';

  @override
  String get profileLanguageSystem => 'System default';

  @override
  String get profileLanguageUz => 'O‘zbekcha';

  @override
  String get profileLanguageRu => 'Русский';

  @override
  String get profileLanguageEn => 'English';

  @override
  String get profileAboutTitle => 'About';

  @override
  String get profileAboutGuestNote =>
      'Guest mode preview — no personal data is stored on this device beyond the current session.';

  @override
  String get businessDetailSectionCatalog => 'Products & services';

  @override
  String get businessDetailCatalogEmptyTitle => 'No demo offerings yet';

  @override
  String get businessDetailCatalogEmptyBody =>
      'Sample products and services for this business will appear here in future updates.';

  @override
  String get catalogItemTypeProduct => 'Product';

  @override
  String get catalogItemTypeService => 'Service';

  @override
  String catalogSamplePriceDemo(int amount) {
    return 'Demo price: $amount so\'m';
  }

  @override
  String get catalogItemDetailSectionDescription => 'Description';

  @override
  String get catalogItemDetailParentBusiness => 'Business';

  @override
  String get catalogItemDetailNotFoundTitle => 'Offering not found';

  @override
  String get catalogItemDetailNotFoundBody =>
      'This demo item does not exist or does not belong to the selected business.';

  @override
  String get catalogBarakaFreshBreadName => 'Sample — village bread';

  @override
  String get catalogBarakaFreshBreadDesc =>
      'Fictional daily bread listing for the demo grocery.';

  @override
  String get catalogBarakaDailyBasketName => 'Sample — essentials basket';

  @override
  String get catalogBarakaDailyBasketDesc =>
      'Fictional bundle of pantry staples (demo only).';

  @override
  String get catalogSamarkandPlovName => 'Sample — house plov';

  @override
  String get catalogSamarkandPlovDesc =>
      'Fictional single-portion plov for menu preview.';

  @override
  String get catalogSamarkandGreenTeaName => 'Sample — green tea';

  @override
  String get catalogSamarkandGreenTeaDesc =>
      'Fictional teapot serving for the demo cafe.';

  @override
  String get catalogShifoVitaminCName => 'Sample — vitamin C tablets';

  @override
  String get catalogShifoVitaminCDesc =>
      'Fictional OTC item; not a real pharmacy product.';

  @override
  String get catalogShifoFirstAidKitName => 'Sample — first aid kit';

  @override
  String get catalogShifoFirstAidKitDesc =>
      'Fictional basic kit for demonstration.';

  @override
  String get catalogTechUsbHubName => 'Sample — USB hub';

  @override
  String get catalogTechUsbHubDesc =>
      'Fictional accessory for the demo electronics shop.';

  @override
  String get catalogTechPhoneCaseName => 'Sample — phone case';

  @override
  String get catalogTechPhoneCaseDesc => 'Fictional universal case listing.';

  @override
  String get catalogStyleCottonTeeName => 'Sample — cotton T-shirt';

  @override
  String get catalogStyleCottonTeeDesc =>
      'Fictional apparel item for the demo boutique.';

  @override
  String get catalogPipeLeakVisitName => 'Sample — leak inspection';

  @override
  String get catalogPipeLeakVisitDesc =>
      'Fictional call-out plumbing service (demo).';

  @override
  String get catalogPipeTapInstallName => 'Sample — tap installation';

  @override
  String get catalogPipeTapInstallDesc =>
      'Fictional installation service with demo pricing.';

  @override
  String get catalogElectricSocketCheckName => 'Sample — socket safety check';

  @override
  String get catalogElectricSocketCheckDesc =>
      'Fictional electrician visit for the demo catalog.';

  @override
  String get catalogRentStudioNightName => 'Sample — studio (1 night)';

  @override
  String get catalogRentStudioNightDesc =>
      'Fictional short-stay listing; not a real rental.';

  @override
  String get catalogRentSedanDayName => 'Sample — sedan (1 day)';

  @override
  String get catalogRentSedanDayDesc =>
      'Fictional car hire listing for demo purposes.';

  @override
  String get cartTitle => 'Cart';

  @override
  String get cartOpenTooltip => 'Cart';

  @override
  String get cartAddToCart => 'Add to cart';

  @override
  String cartAddedSnackBar(String itemName) {
    return '$itemName added to cart (demo)';
  }

  @override
  String get cartCannotAddNoPrice =>
      'This demo item has no sample price and cannot be added to the cart total.';

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyBody =>
      'Browse businesses and add demo products or services from an offering page.';

  @override
  String get cartBrowseHome => 'Back to Home';

  @override
  String get cartQuantityIncrease => 'Increase quantity';

  @override
  String get cartQuantityDecrease => 'Decrease quantity';

  @override
  String get cartRemoveItem => 'Remove from cart';

  @override
  String get cartClearAction => 'Clear';

  @override
  String get cartClearConfirmTitle => 'Clear cart?';

  @override
  String get cartClearConfirmBody => 'Remove all demo items from your cart?';

  @override
  String get cartClearConfirmYes => 'Clear cart';

  @override
  String get cartClearConfirmCancel => 'Cancel';

  @override
  String cartDemoAmountUzs(String amount) {
    return '$amount so\'m (demo sample price)';
  }

  @override
  String cartLineSubtotal(String amount) {
    return 'Line subtotal (demo): $amount';
  }

  @override
  String cartEstimatedTotalLabel(String amount) {
    return 'Estimated demo total: $amount';
  }

  @override
  String get cartDemoEstimateDisclaimer =>
      'This is a local demo estimate only — not a quote, invoice, or payment.';

  @override
  String get cartProceedCheckout => 'Proceed to checkout';

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get checkoutReviewNotice =>
      'Review your demo cart. No payment or personal details are collected in this preview.';

  @override
  String get checkoutConfirmDemoOrder => 'Confirm demo order';

  @override
  String checkoutQuantityLabel(int quantity) {
    return 'Qty: $quantity';
  }

  @override
  String get checkoutEmptyTitle => 'Nothing to check out';

  @override
  String get checkoutEmptyBody =>
      'Your cart is empty. Add demo items before checkout.';

  @override
  String get checkoutPreparationNotice =>
      'Checkout preparation only — prices come from the demo catalog calculator. No order is placed until you explicitly confirm the separate demo step.';

  @override
  String get checkoutFulfillmentLabel => 'Fulfillment';

  @override
  String get checkoutFulfillmentPickup => 'Pickup';

  @override
  String get checkoutFulfillmentDelivery => 'Delivery';

  @override
  String get checkoutFulfillmentServiceAtLocation => 'Service at location';

  @override
  String get checkoutRecalculateAction => 'Update quote';

  @override
  String get checkoutQuoteStaleTitle => 'Cart changed';

  @override
  String get checkoutQuoteStaleBody =>
      'Your cart changed after this quote. Update the quote before confirming the demo order.';

  @override
  String get checkoutPricingErrorTitle => 'Pricing unavailable';

  @override
  String get checkoutPricingErrorBody =>
      'We could not price one or more cart lines from the demo catalog.';

  @override
  String get checkoutUnsupportedFulfillmentTitle => 'Fulfillment not supported';

  @override
  String get checkoutUnsupportedFulfillmentBody =>
      'This fulfillment choice is not supported for the items in your cart.';

  @override
  String get checkoutMultiBusinessNotice =>
      'Items from multiple demo businesses are grouped separately. One parent checkout may create multiple business orders in a future release.';

  @override
  String get checkoutServerOrderSectionTitle => 'Server order';

  @override
  String get checkoutServerOrderUnavailableBody =>
      'Price and stock come from the server catalog. Only “Namuna” sample businesses exist for now; online payment is not connected yet.';

  @override
  String get checkoutServerOrderTryAction => 'Place order on server';

  @override
  String get checkoutServerOrderCatalogUnavailable =>
      'The server catalog is not available right now. Try again later.';

  @override
  String checkoutServerOrderSuccess(String orderId) {
    return 'Server accepted placement (order $orderId). Payment and fulfilment are still separate.';
  }

  @override
  String get checkoutServerOrderNotConfigured =>
      'API base URL is not configured for server placement.';

  @override
  String get checkoutServerOrderSignInRequired =>
      'Sign in to check server placement.';

  @override
  String get checkoutDemoOrderSeparateNotice =>
      'Demo order confirmation below is local only and is not a server-confirmed purchase.';

  @override
  String checkoutSessionCorrelationLabel(String reference) {
    return 'Checkout reference: $reference';
  }

  @override
  String get demoOrderConfirmationTitle => 'Demo confirmation';

  @override
  String get demoOrderPreparedHeading => 'Demo order prepared';

  @override
  String demoOrderReferenceLabel(String referenceId) {
    return 'Demo reference: $referenceId';
  }

  @override
  String get demoOrderNoRealSubmissionNotice =>
      'No real order was sent to any business. No payment was taken and no delivery or booking was scheduled.';

  @override
  String get demoOrderReturnHome => 'Return to Home';

  @override
  String get demoOrderInvalidTitle => 'Confirmation unavailable';

  @override
  String get demoOrderInvalidBody =>
      'This demo confirmation is missing or expired. Start again from the cart.';

  @override
  String get demoOrdersTitle => 'Orders';

  @override
  String get demoOrdersEmptyTitle => 'No demo orders yet';

  @override
  String get demoOrdersEmptyBody =>
      'Confirm a demo checkout to see a local order preview here. Nothing is sent to businesses.';

  @override
  String demoOrdersListSummary(int lineCount, int unitCount) {
    String _temp0 = intl.Intl.pluralLogic(
      lineCount,
      locale: localeName,
      other: '$lineCount lines · $unitCount units',
      one: '1 line · $unitCount unit',
    );
    return '$_temp0';
  }

  @override
  String get demoOrderDetailTitle => 'Demo order';

  @override
  String get demoOrderDetailNotFoundTitle => 'Order not found';

  @override
  String get demoOrderDetailNotFoundBody =>
      'This demo order is not in your current session history. Confirm a new demo order or return home.';

  @override
  String get demoOrderStatusPreparedNotSent => 'Demo prepared — not sent';

  @override
  String get demoOrderStatusLocalOnlyNote =>
      'Status is stored only on this device for the demo. There is no business acceptance, payment, delivery, or booking progress.';

  @override
  String get demoOrderViewHistory => 'View order history';

  @override
  String profileDemoOrdersSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demo orders this session',
      one: '1 demo order this session',
      zero: 'No demo orders this session',
    );
    return '$_temp0';
  }

  @override
  String get businessCenterTitle => 'Business Center';

  @override
  String get profileBusinessCenterSubtitle =>
      'Business registration and application tracking';

  @override
  String get businessCenterIntroTitle => 'Manage your business (preview)';

  @override
  String get businessCenterIntroBody =>
      'This MVP demonstrates how a business owner might prepare a profile. Nothing here is published publicly or saved to a server.';

  @override
  String get businessCenterSessionNotice =>
      'Drafts exist only in this browser session and disappear after a refresh or restart.';

  @override
  String get businessCenterYourProfilesTitle => 'Your session drafts';

  @override
  String get businessCenterEmptyDraftsTitle => 'No drafts yet';

  @override
  String get businessCenterEmptyDraftsBody =>
      'Create a business profile to preview how your listing could look. It stays on this device only.';

  @override
  String get businessCenterCreateProfile => 'Create profile';

  @override
  String get businessCenterSampleSectionTitle => 'Example profile';

  @override
  String get businessCenterSampleSectionBody =>
      'Read-only fictional demo — not a verified business and not shown to customers in Search or Home.';

  @override
  String get businessProfileSampleBadge => 'Sample demo';

  @override
  String get businessPlannedSectionTitle => 'Coming in later phases';

  @override
  String get businessPlannedSectionBody =>
      'Planned business capabilities (not available in this MVP):';

  @override
  String get businessPlannedProducts => 'Products and services management';

  @override
  String get businessPlannedAvailability => 'Availability and inventory';

  @override
  String get businessPlannedOrders => 'Orders and bookings';

  @override
  String get businessPlannedRental => 'Rental scheduling and deposits';

  @override
  String get businessPlannedStaff => 'Staff and permissions';

  @override
  String get businessPlannedAnalytics => 'Business analytics';

  @override
  String get businessSampleRentalName => 'Sample — Perforator and tool rental';

  @override
  String get businessSampleRentalDescription =>
      'Fictional rental shop example for the Business Center demo. No real inventory, prices, or bookings.';

  @override
  String get businessSampleRentalAddress =>
      'Demo District, Sample Workshop Lane 3 (not a real address)';

  @override
  String get businessSampleRentalHours => 'Mon–Sat, 9:00–18:00 (demo hours)';

  @override
  String get businessSampleRentalPhone => '+998 00 000 00 00 (example)';

  @override
  String get businessProfileDetailTitle => 'Business profile';

  @override
  String get businessProfileEditAction => 'Edit';

  @override
  String get businessProfileSampleReadOnlyNotice =>
      'This is a read-only sample profile for demonstration. It is not published and cannot be edited directly.';

  @override
  String get businessProfileDraftLocalNotice =>
      'This is a local draft only. Saving does not publish your business or contact customers.';

  @override
  String get businessProfileCopySampleToDraft => 'Copy example into new draft';

  @override
  String get businessProfileNotFoundTitle => 'Profile not found';

  @override
  String get businessProfileNotFoundBody =>
      'This profile is not available in the current session. Return to Business Center and try again.';

  @override
  String get businessProfileFormCreateTitle => 'New business profile';

  @override
  String get businessProfileFormEditTitle => 'Edit business profile';

  @override
  String get businessProfileFormLocalSaveNotice =>
      'Changes are stored locally for this session only — not published online.';

  @override
  String get businessProfileFieldName => 'Business name';

  @override
  String get businessProfileFieldCategory => 'Category';

  @override
  String get businessProfileFieldDescription => 'Description';

  @override
  String get businessProfileFieldAddress => 'Address or location';

  @override
  String get businessProfileFieldHours => 'Working hours';

  @override
  String get businessProfileFieldPhone => 'Contact phone';

  @override
  String get businessProfileFieldPhoneOptional => 'Contact phone (optional)';

  @override
  String get businessProfileValidationNameRequired => 'Enter a business name';

  @override
  String get businessProfileValidationDescriptionRequired =>
      'Enter a description';

  @override
  String get businessProfileValidationAddressRequired =>
      'Enter an address or location';

  @override
  String get businessProfileValidationHoursRequired => 'Enter working hours';

  @override
  String get businessProfileSaveAction => 'Save draft';

  @override
  String get businessProfileCancelAction => 'Cancel';

  @override
  String get businessOfferingsSectionTitle => 'Products & services';

  @override
  String get businessOfferingAddAction => 'Add item';

  @override
  String get businessOfferingsOwnerNotice =>
      'Local demo catalog for your draft only — not visible to customers in Search or Home.';

  @override
  String get businessOfferingsSampleNotice =>
      'Demonstration listings only — not editable and not published.';

  @override
  String get businessOfferingsEmptyOwner =>
      'No offerings yet. Add a product, service, or rental item to preview your catalog.';

  @override
  String get businessOfferingsEmptySample =>
      'This sample profile has no demonstration items while samples are disabled.';

  @override
  String get businessOfferingKindProduct => 'Product';

  @override
  String get businessOfferingKindService => 'Service';

  @override
  String get businessOfferingKindRental => 'Rental item';

  @override
  String get businessPricingUnitPerItem => 'per item';

  @override
  String get businessPricingUnitPerHour => 'per hour';

  @override
  String get businessPricingUnitPerDay => 'per day';

  @override
  String get businessOfferingNoDemoPrice => 'No demo sample price';

  @override
  String businessOfferingDemoPriceLine(String amount, String unit) {
    return 'Demo sample: $amount ($unit)';
  }

  @override
  String businessOfferingDemoDepositLine(String amount) {
    return 'Demo deposit (not charged): $amount';
  }

  @override
  String get businessOfferingEditAction => 'Edit offering';

  @override
  String get businessOfferingDeleteAction => 'Remove offering';

  @override
  String get businessOfferingDeleteConfirmTitle => 'Remove offering?';

  @override
  String get businessOfferingDeleteConfirmBody =>
      'Remove this offering from your local draft? This cannot be undone after refresh.';

  @override
  String get businessOfferingDeleteConfirmYes => 'Remove';

  @override
  String get businessOfferingFormCreateTitle => 'New offering';

  @override
  String get businessOfferingFormEditTitle => 'Edit offering';

  @override
  String get businessOfferingFormLocalNotice =>
      'Offerings stay on this device for the session only — not published to customers.';

  @override
  String get businessOfferingFieldName => 'Offering name';

  @override
  String get businessOfferingFieldKind => 'Type';

  @override
  String get businessOfferingFieldDescription => 'Short description';

  @override
  String get businessOfferingFieldPricingUnit => 'Pricing unit';

  @override
  String get businessOfferingFieldDemoPriceOptional =>
      'Demo sample price (UZS, optional)';

  @override
  String get businessOfferingFieldDemoDepositOptional =>
      'Demo deposit (UZS, optional)';

  @override
  String get businessOfferingValidationNameRequired => 'Enter an offering name';

  @override
  String get businessOfferingValidationDescriptionRequired =>
      'Enter a description';

  @override
  String get businessOfferingValidationUzsInvalid =>
      'Enter a valid non-negative whole number in soums';

  @override
  String get businessOfferingSaveAction => 'Save offering';

  @override
  String get businessOfferingProfileNotEditable =>
      'Offerings can only be managed for your own session drafts.';

  @override
  String get businessOfferingNotFoundBody =>
      'This offering was not found or does not belong to this profile.';

  @override
  String get businessSampleOfferingPerforatorName =>
      'Sample — perforator (rental demo)';

  @override
  String get businessSampleOfferingPerforatorDesc =>
      'Fictional tool rental listing for demonstration. No calendar, availability, or real deposit.';

  @override
  String get businessInventorySummaryTitle => 'Inventory & availability';

  @override
  String businessInventorySummaryCounts(
    int configured,
    int total,
    int active,
    int paused,
  ) {
    return 'Configured $configured of $total offerings · Active $active · Paused $paused';
  }

  @override
  String get businessInventorySummaryNotice =>
      'Demo quantities and pause flags are manual and local — not synced to customers or reservations.';

  @override
  String get businessInventoryManageAction => 'Manage inventory & availability';

  @override
  String get businessInventoryPageTitle => 'Inventory & availability';

  @override
  String get businessInventoryPageIntro =>
      'Set demo stock or pause flags for your session offerings. This is not a live reservation system.';

  @override
  String get businessInventoryProfileNotEditable =>
      'Inventory can only be managed for your own session drafts.';

  @override
  String get businessInventoryNoOfferingsTitle => 'No offerings yet';

  @override
  String get businessInventoryNoOfferingsBody =>
      'Add products, services, or rental items on the profile page before configuring inventory.';

  @override
  String get businessInventoryBackToProfile => 'Back to profile';

  @override
  String get businessInventoryNotConfigured => 'Not configured';

  @override
  String get businessInventoryStateActive => 'Active';

  @override
  String get businessInventoryStatePaused => 'Paused';

  @override
  String businessInventoryServiceStatus(String state) {
    return 'Status: $state (demo — no appointment schedule)';
  }

  @override
  String businessInventoryProductStock(int available, int total, String state) {
    return '$available available of $total · $state';
  }

  @override
  String businessInventoryRentalUnits(int available, int total, String state) {
    return '$available available of $total units · $state (manual demo count)';
  }

  @override
  String get businessInventoryConfigureAction => 'Configure';

  @override
  String get businessInventoryEditAction => 'Edit inventory';

  @override
  String get businessInventoryEditTitle => 'Edit inventory';

  @override
  String get businessInventoryLocalNotice =>
      'Local demo settings only — not published to the consumer app.';

  @override
  String get businessInventoryRentalManualNotice =>
      'Available units are entered manually for demo. Reservations and returns do not update this count automatically.';

  @override
  String get businessInventoryAvailabilityToggle => 'Offering active';

  @override
  String get businessInventoryFieldStockTotal => 'Total stock (units)';

  @override
  String get businessInventoryFieldStockAvailable => 'Available stock (units)';

  @override
  String get businessInventoryFieldTotalUnits => 'Total equipment units';

  @override
  String get businessInventoryFieldAvailableUnits => 'Available units now';

  @override
  String get businessInventoryValidationQuantityRequired => 'Enter a quantity';

  @override
  String get businessInventoryValidationQuantityInvalid =>
      'Enter a valid non-negative whole number';

  @override
  String get businessInventoryValidationAvailableExceedsTotal =>
      'Available quantity cannot exceed total';

  @override
  String get businessInventorySaveAction => 'Save inventory';

  @override
  String get authSignInAction => 'Sign in';

  @override
  String get authSignInTitle => 'Sign in';

  @override
  String get authSignOutAction => 'Sign out';

  @override
  String get authPhonePrompt =>
      'Enter your phone number in international format. We will send a one-time code when sign-in is available.';

  @override
  String get authPhoneFieldLabel => 'Phone number';

  @override
  String get authPhoneHint => '+998901234567';

  @override
  String get authPhoneInvalid =>
      'Enter a valid international phone number, for example +998901234567.';

  @override
  String get authRequestOtpAction => 'Send code';

  @override
  String get authOtpPrompt =>
      'Enter the verification code sent to your phone when delivery is configured.';

  @override
  String get authOtpFieldLabel => 'Verification code';

  @override
  String get authVerifyAction => 'Verify';

  @override
  String get authChangePhoneAction => 'Use a different number';

  @override
  String get authContinueAsGuest => 'Continue as guest';

  @override
  String get authApiNotConfigured =>
      'Sign-in server is not configured for this build. Set QOSHNI_API_BASE_URL at compile time.';

  @override
  String get authErrorServiceUnavailable =>
      'Sign-in is temporarily unavailable. SMS delivery may not be configured yet.';

  @override
  String get authErrorRateLimited =>
      'Too many attempts. Please wait and try again.';

  @override
  String get authErrorCodeIncorrect => 'Incorrect verification code.';

  @override
  String get authErrorChallengeExpired =>
      'This code has expired. Request a new one.';

  @override
  String get authErrorChallengeLocked =>
      'Too many incorrect attempts. Request a new code.';

  @override
  String get authErrorNetwork =>
      'Could not reach the server. It may be waking up — wait about a minute and try again.';

  @override
  String get authErrorGeneric => 'Sign-in failed. Please try again.';

  @override
  String get authSignedInTitle => 'Signed in';

  @override
  String get authSignedInBody =>
      'Your phone identity is verified for this session.';

  @override
  String get authSessionsAction => 'Manage sessions';

  @override
  String get authSessionsTitle => 'Your sessions';

  @override
  String get authSessionsEmpty => 'No sessions to show.';

  @override
  String get authSessionUnknownDevice => 'Unknown device';

  @override
  String get authSessionStateActive => 'Active';

  @override
  String get authSessionStateExpired => 'Expired';

  @override
  String get authSessionStateRevoked => 'Revoked';

  @override
  String get authSessionCurrentBadge => 'Current';

  @override
  String get authSessionExpiredNotice =>
      'Your session ended. You can sign in again when the service is available.';

  @override
  String get userProfileDisplayNameHint => 'Display name';

  @override
  String get userProfileDisplayNameEmpty => 'No display name yet';

  @override
  String get userProfileEditDisplayNameAction => 'Edit display name';

  @override
  String get userProfileClearDisplayNameAction => 'Clear display name';

  @override
  String get userProfileSaveAction => 'Save';

  @override
  String get userProfileCancelAction => 'Cancel';

  @override
  String get userProfileRetryAction => 'Try again';

  @override
  String get userProfileLoadError => 'Could not load your profile.';

  @override
  String get userProfileSaveSuccess => 'Profile updated.';

  @override
  String get userProfilePreferencesSaveSuccess => 'Preferences saved.';

  @override
  String get userProfileApiNotConfigured =>
      'Account server is not configured for this build. Set QOSHNI_API_BASE_URL at compile time.';

  @override
  String get userProfileErrorNetwork =>
      'Could not reach the server. It may be waking up — wait about a minute and try again.';

  @override
  String get userProfileErrorServiceUnavailable =>
      'Profile service is temporarily unavailable.';

  @override
  String get userProfileNotFound =>
      'Your profile is not available yet. Try again or sign in again.';

  @override
  String get userProfilePreferencesNotFound =>
      'Your preferences are not available yet. Try again or sign in again.';

  @override
  String get userProfileErrorValidation =>
      'That value is not allowed. Check the display name or language and try again.';

  @override
  String get userProfileErrorGeneric =>
      'Something went wrong. Please try again.';

  @override
  String get userProfileSectionPersonalization => 'Personalization';

  @override
  String get userProfilePersonalizationTitle => 'Personalized suggestions';

  @override
  String get userProfilePersonalizationBody =>
      'When enabled, QO‘SHNI may use your explicit preferences to tailor suggestions. This stays off until you turn it on.';

  @override
  String get userProfileSaving => 'Saving…';

  @override
  String get businessCenterOnboardingTitle => 'Business registration';

  @override
  String get businessCenterOnboardingBody =>
      'Submit a verification application, upload documents, and track review status with your signed-in account.';

  @override
  String get businessCenterOnboardingAction => 'Open registration';

  @override
  String get businessLiveCatalogTitle => 'Live catalog';

  @override
  String get businessLiveCatalogLoading =>
      'Checking whether a verified business application is linked. Sample profiles on this screen are not the live catalog.';

  @override
  String get businessLiveCatalogApiOff =>
      'The live catalog API is not connected. Sample profiles on this screen are not your business catalog.';

  @override
  String get businessLiveCatalogSignedOut =>
      'Sign in to manage the live catalog. Sample profiles are not used in its place.';

  @override
  String get businessLiveCatalogSessionEnded =>
      'Your session ended. Sign in again to manage the live catalog.';

  @override
  String get businessLiveCatalogNoApplication =>
      'No verified business application is linked, so the live catalog is unavailable. Sample profiles are not used as that catalog.';

  @override
  String get businessLiveCatalogAmbiguous =>
      'You have several verified businesses. Choose one below to manage its catalog and orders.';

  @override
  String businessLiveCatalogLinkedTo(String title) {
    return 'Linked business: $title';
  }

  @override
  String get businessPickerLabel => 'Business';

  @override
  String get businessOrdersTitle => 'Orders';

  @override
  String get businessOrdersEmpty => 'No orders yet.';

  @override
  String get businessOrdersRefresh => 'Refresh';

  @override
  String get businessOrdersAccept => 'Accept';

  @override
  String get businessOrdersReject => 'Reject';

  @override
  String businessOrdersTotal(String amount) {
    return 'Total: $amount so‘m';
  }

  @override
  String businessOrdersLine(String title, int quantity) {
    return '$title × $quantity';
  }

  @override
  String get businessOrdersStatusPending => 'Waiting for you';

  @override
  String get businessOrdersStatusAccepted => 'Accepted';

  @override
  String get businessOrdersStatusReady => 'Ready for pickup';

  @override
  String get businessOrdersStatusFulfilled => 'Handed over';

  @override
  String get businessOrdersMarkReady => 'Ready';

  @override
  String get businessOrdersMarkHandedOver => 'Handed over';

  @override
  String get businessOrdersStatusRejected => 'Rejected';

  @override
  String get businessOrdersStatusCancelled => 'Cancelled by buyer';

  @override
  String get businessOrdersStatusExpired => 'Expired — not accepted in time';

  @override
  String get businessOrdersStatusUnknown => 'Unknown status';

  @override
  String get businessOrdersExpiryHint =>
      'Accept or reject within 15 minutes. After that the order expires and the stock is released.';

  @override
  String get businessOrdersLoadFailed => 'Could not load orders. Try again.';

  @override
  String get businessOrdersDecisionFailed =>
      'The order could not be updated. The list shows its current status.';

  @override
  String get checkoutServerOrderPlaced =>
      'Order sent to the store. It now waits for the store to accept it.';

  @override
  String get businessLiveCatalogForbidden =>
      'This account cannot manage that business catalog.';

  @override
  String businessLiveCatalogReady(String applicationId) {
    return 'Live catalog is linked to verified application $applicationId. Sample profiles on this screen stay separate.';
  }

  @override
  String get businessLiveCatalogSectionTitle => 'Catalog items';

  @override
  String get businessLiveCatalogClosed =>
      'Live catalog management is closed. Sample offerings are not shown here.';

  @override
  String get businessLiveCatalogEmptyTitle => 'The live catalog is empty';

  @override
  String get businessLiveCatalogEmptyBody =>
      'No catalog items have been saved on the server yet. Sample offerings are not added here.';

  @override
  String get businessLiveCatalogAddItem => 'Add catalog item';

  @override
  String get businessLiveCatalogFieldStableId => 'Stable ID';

  @override
  String get businessLiveCatalogFieldTitle => 'Title';

  @override
  String get businessLiveCatalogFieldKind => 'Offering kind';

  @override
  String get businessLiveCatalogKindProduct => 'Product';

  @override
  String get businessLiveCatalogKindService => 'Service';

  @override
  String get businessLiveCatalogFieldPrice => 'Price in UZS';

  @override
  String get businessLiveCatalogPriceInvalid =>
      'Enter a whole UZS amount from 0 up to 1000000000.';

  @override
  String get businessLiveCatalogFieldRequired =>
      'Fill in every field before saving.';

  @override
  String get businessLiveCatalogFieldTooLong => 'That value is too long.';

  @override
  String get businessLiveCatalogSave => 'Save';

  @override
  String get businessLiveCatalogCancel => 'Cancel';

  @override
  String get businessLiveCatalogChangePrice => 'Change price';

  @override
  String get businessLiveCatalogStatusLabel => 'Status';

  @override
  String get businessLiveCatalogStatusActive => 'Active';

  @override
  String get businessLiveCatalogStatusInactive => 'Inactive';

  @override
  String get businessLiveCatalogStatusArchived => 'Archived';

  @override
  String businessLiveCatalogRevision(int revision) {
    return 'Pricing revision $revision';
  }

  @override
  String businessLiveCatalogStableId(String stableId) {
    return 'Stable ID: $stableId';
  }

  @override
  String businessLiveCatalogCurrency(String currency) {
    return 'Currency: $currency';
  }

  @override
  String get businessLiveCatalogErrorSession =>
      'Your session ended. Sign in again before managing the live catalog.';

  @override
  String get businessLiveCatalogErrorForbidden =>
      'This business is not verified, or this account does not have permission.';

  @override
  String get businessLiveCatalogErrorNotFound =>
      'That business or catalog item was not found.';

  @override
  String businessLiveCatalogErrorConflict(String serverCode) {
    return 'The server rejected this change ($serverCode). The previous values stay in place.';
  }

  @override
  String get businessLiveCatalogErrorUnavailable =>
      'The live catalog is not available on the server right now.';

  @override
  String get businessLiveCatalogErrorGeneric =>
      'The catalog request failed. Try again.';

  @override
  String get businessLiveCatalogErrorInvalidApplication =>
      'The onboarding application id is not valid, so no catalog request was sent.';

  @override
  String get businessLiveInventoryNotOpen =>
      'No stock record exists for this item yet.';

  @override
  String get businessLiveInventoryOpen => 'Open stock';

  @override
  String get businessLiveInventoryOpenQuantity => 'Quantity on hand';

  @override
  String get businessLiveInventoryOpenQuantityInvalid =>
      'Enter a whole quantity of zero or more.';

  @override
  String businessLiveInventoryOnHand(int quantity) {
    return 'On hand: $quantity';
  }

  @override
  String businessLiveInventoryReserved(int quantity) {
    return 'Reserved: $quantity';
  }

  @override
  String businessLiveInventoryAvailable(int quantity) {
    return 'Available: $quantity';
  }

  @override
  String get businessLiveInventoryReplenish => 'Add stock';

  @override
  String get businessLiveInventoryCount => 'Record count';

  @override
  String get businessLiveInventoryQuantity => 'Quantity';

  @override
  String get businessLiveInventoryCounted => 'Counted quantity';

  @override
  String get businessLiveInventoryReason => 'Reason';

  @override
  String get businessLiveInventorySubmit => 'Submit';

  @override
  String get businessLiveInventoryQuantityInvalid =>
      'Enter a whole quantity greater than zero.';

  @override
  String get businessLiveInventoryCountInvalid =>
      'Enter a whole counted quantity of zero or more.';

  @override
  String get businessLiveInventoryReasonRequired =>
      'Enter a reason before submitting.';

  @override
  String get businessLiveInventorySaved => 'Stock was updated from the server.';

  @override
  String get businessLiveInventoryEventsTitle => 'Stock history';

  @override
  String get businessLiveInventoryEventsEmpty =>
      'No stock events have been recorded.';

  @override
  String get businessLiveInventoryKindOpened => 'Opened';

  @override
  String get businessLiveInventoryKindReplenished => 'Replenished';

  @override
  String get businessLiveInventoryKindCountCorrected => 'Count corrected';

  @override
  String businessLiveInventoryEventDelta(int delta) {
    return 'Delta: $delta';
  }

  @override
  String businessLiveInventoryEventOnHand(int quantity) {
    return 'On hand after: $quantity';
  }

  @override
  String businessLiveInventoryEventReserved(int quantity) {
    return 'Reserved after: $quantity';
  }

  @override
  String businessLiveInventoryActor(String actor) {
    return 'Actor: $actor';
  }

  @override
  String get businessLiveInventoryErrorSession =>
      'Your session ended. Sign in again before changing live stock.';

  @override
  String get businessLiveInventoryErrorForbidden =>
      'This business is not verified, or this account cannot change stock.';

  @override
  String get businessLiveInventoryErrorNotFound =>
      'That business or catalog item was not found.';

  @override
  String businessLiveInventoryErrorConflict(String serverCode) {
    return 'The server rejected the stock change ($serverCode).';
  }

  @override
  String get businessLiveInventoryErrorUnavailable =>
      'Authoritative stock is not available on the server right now.';

  @override
  String get businessLiveInventoryErrorNetwork =>
      'The stock request could not reach the server.';

  @override
  String get businessLiveInventoryErrorGeneric =>
      'The stock request failed. Try again.';

  @override
  String get onboardingHubTitle => 'Business registration';

  @override
  String get onboardingHubIntroTitle => 'Register your business';

  @override
  String get onboardingHubIntroBody =>
      'Create an application, complete the form, upload required documents, and submit for review. Status updates come from the server.';

  @override
  String get onboardingHubEmptyTitle => 'No applications yet';

  @override
  String get onboardingHubEmptyBody =>
      'Start a new application to register your business for verification.';

  @override
  String get onboardingCreateApplication => 'New application';

  @override
  String get onboardingUntitledApplication => 'Untitled application';

  @override
  String get onboardingSignInPrompt =>
      'Sign in to view and manage your business registration applications.';

  @override
  String get onboardingApplicationTitle => 'Application';

  @override
  String get onboardingTabForm => 'Details';

  @override
  String get onboardingTabDocuments => 'Documents';

  @override
  String get onboardingTabStatus => 'Status';

  @override
  String get onboardingFormReadOnlyNotice =>
      'This application is no longer a draft. Details are read-only while review is in progress or complete.';

  @override
  String get onboardingFieldLegalName => 'Legal business name';

  @override
  String get onboardingFieldTradeName => 'Trade / display name (optional)';

  @override
  String get onboardingFieldServiceCategory => 'Service category';

  @override
  String get onboardingFieldJurisdiction =>
      'Registration jurisdiction (ISO code)';

  @override
  String get onboardingFieldRegistrationId =>
      'Registration identifier (optional)';

  @override
  String get onboardingFieldTaxIdOptional => 'Tax identifier (optional)';

  @override
  String get onboardingFieldContactEmailOptional =>
      'Business contact email (optional)';

  @override
  String get onboardingValidationLegalNameRequired =>
      'Enter the legal business name';

  @override
  String get onboardingValidationCategoryRequired =>
      'Select a service category';

  @override
  String get onboardingValidationJurisdictionInvalid =>
      'Enter a two-letter jurisdiction code (e.g. UZ)';

  @override
  String get onboardingValidationEmailInvalid => 'Enter a valid email address';

  @override
  String get onboardingSaveDraftAction => 'Save draft';

  @override
  String get onboardingSubmitAction => 'Submit for review';

  @override
  String get onboardingDraftSaved => 'Draft saved.';

  @override
  String get onboardingSubmitSuccess => 'Application submitted for review.';

  @override
  String get onboardingCategoryGroceries => 'Groceries';

  @override
  String get onboardingCategoryRestaurants => 'Restaurants';

  @override
  String get onboardingCategoryPharmacy => 'Pharmacy';

  @override
  String get onboardingCategoryShops => 'Shops';

  @override
  String get onboardingCategoryMasters => 'Masters & services';

  @override
  String get onboardingCategoryRent => 'Rent';

  @override
  String get onboardingDocumentsIntro =>
      'Register each document type, then upload PDF, JPEG, or PNG files up to 10 MiB.';

  @override
  String get onboardingDocumentsEmpty =>
      'No documents registered yet. Add a document type below.';

  @override
  String get onboardingRegisterDocumentTitle => 'Add document';

  @override
  String get onboardingUploadAction => 'Choose file & upload';

  @override
  String get onboardingUploadTooLarge =>
      'File is larger than 10 MiB. Choose a smaller file.';

  @override
  String get onboardingUploadReadFailed => 'Could not read the selected file.';

  @override
  String get onboardingUploadSuccess => 'Upload completed.';

  @override
  String get onboardingDocTypeRegistrationCertificate =>
      'Registration certificate';

  @override
  String get onboardingDocTypeTaxRegistration => 'Tax registration';

  @override
  String get onboardingDocTypeRepresentativeId =>
      'Authorized representative ID';

  @override
  String get onboardingDocTypeOtherSupporting => 'Other supporting document';

  @override
  String get onboardingVerificationCurrentStatus => 'Current status';

  @override
  String get onboardingVerificationSubmittedAt => 'Submitted';

  @override
  String get onboardingVerificationReviewedAt => 'Reviewed';

  @override
  String get onboardingVerificationRejectionTitle => 'Rejection reason';

  @override
  String get onboardingNextStepsDraft =>
      'Complete the form, upload documents, then submit when ready.';

  @override
  String get onboardingNextStepsSubmitted =>
      'Your application was submitted. You will be notified when review starts.';

  @override
  String get onboardingNextStepsUnderReview =>
      'Our team is reviewing your application. You may be asked for additional documents.';

  @override
  String get onboardingNextStepsVerified =>
      'Your business is verified. Further product features will arrive in later phases.';

  @override
  String get onboardingNextStepsRejected =>
      'Your application was rejected. Review the reason, update your draft if allowed, or contact support.';

  @override
  String get onboardingNextStepsSuspended =>
      'Your application is suspended. Contact support for next steps.';

  @override
  String get onboardingNextStepsGeneric => 'Check back later for updates.';

  @override
  String get onboardingErrorNotFound => 'Application not found.';

  @override
  String get onboardingErrorForbidden =>
      'You do not have access to this application.';

  @override
  String get onboardingErrorInvalidTransition =>
      'This action is not allowed for the current status.';

  @override
  String get onboardingErrorValidation =>
      'Some fields are invalid. Check the form and try again.';

  @override
  String get onboardingErrorUnavailable =>
      'Service temporarily unavailable. Try again later.';

  @override
  String get onboardingErrorScanUnavailable =>
      'Document scanning is temporarily unavailable.';

  @override
  String get onboardingErrorDocumentRejected =>
      'The document was rejected. Register a new document and upload again.';

  @override
  String get onboardingErrorSuspended => 'This application is suspended.';

  @override
  String get onboardingErrorSignInRequired => 'Sign in to continue.';

  @override
  String get onboardingErrorApiNotConfigured =>
      'Registration server is not configured for this build. Set QOSHNI_API_BASE_URL at compile time.';

  @override
  String get onboardingErrorNetwork =>
      'Could not reach the server. It may be waking up — wait about a minute and try again.';

  @override
  String get onboardingErrorUnexpected =>
      'Something went wrong. Please try again.';

  @override
  String get onboardingStatusDraft => 'Draft';

  @override
  String get onboardingStatusSubmitted => 'Submitted';

  @override
  String get onboardingStatusUnderReview => 'Under review';

  @override
  String get onboardingStatusVerified => 'Verified';

  @override
  String get onboardingStatusRejected => 'Rejected';

  @override
  String get onboardingStatusSuspended => 'Suspended';

  @override
  String get onboardingDocAwaitingUpload => 'Awaiting upload';

  @override
  String get onboardingDocUploadedPending => 'Uploaded — pending validation';

  @override
  String get onboardingDocQuarantined => 'Quarantined';

  @override
  String get onboardingDocRejected => 'Rejected';

  @override
  String get onboardingDocAcceptedForReview => 'Accepted for review';

  @override
  String get onboardingDocDeleted => 'Deleted';

  @override
  String get onboardingRejectionIncomplete => 'Incomplete information';

  @override
  String get onboardingRejectionMismatch => 'Registration mismatch';

  @override
  String get onboardingRejectionJurisdiction => 'Unsupported jurisdiction';

  @override
  String get onboardingRejectionPolicy => 'Policy violation';

  @override
  String get onboardingRejectionOther => 'Other';

  @override
  String get businessCenterOwnerProfileTitle => 'Business profile';

  @override
  String get businessCenterOwnerProfileBody =>
      'Preview your business-level profile. Saved only in this session until backend sync arrives.';

  @override
  String get ownerProfileOverviewTitle => 'Business profile';

  @override
  String get ownerProfilePreviewNotice =>
      'Preview — saved only in this session. Not published or verified.';

  @override
  String get ownerProfileStatusLabel => 'Profile status';

  @override
  String get ownerProfileStatusPreview => 'Preview draft';

  @override
  String get ownerProfileCompletenessLabel => 'Profile completeness';

  @override
  String get ownerProfileEditAction => 'Edit profile';

  @override
  String get ownerProfileViewAction => 'View profile';

  @override
  String get ownerProfileSectionBasics => 'Basic information';

  @override
  String get ownerProfileSectionContact => 'Contact';

  @override
  String get ownerProfileSectionSettings => 'Preview settings';

  @override
  String get ownerProfileLegalName => 'Legal business name';

  @override
  String get ownerProfileDisplayName => 'Display name';

  @override
  String get ownerProfileDescription => 'Business description';

  @override
  String get ownerProfileCategory => 'Service category';

  @override
  String get ownerProfileContactPhone => 'Contact phone';

  @override
  String get ownerProfileContactEmail => 'Contact email';

  @override
  String get ownerProfileWebsite => 'Website (preview)';

  @override
  String get ownerProfileVisibility => 'Profile visibility (preview)';

  @override
  String get ownerProfileVisibilityHidden => 'Hidden in preview';

  @override
  String get ownerProfileVisibilityVisible => 'Visible in preview UI only';

  @override
  String get ownerProfileEditorTitle => 'Edit business profile';

  @override
  String get ownerProfileSaveAction => 'Save changes';

  @override
  String get ownerProfileCancelAction => 'Cancel';

  @override
  String get ownerProfileSaveSuccess => 'Profile saved for this session.';

  @override
  String get ownerProfileSaveFailed =>
      'Could not save. Your edits are still in the form.';

  @override
  String get ownerProfileDiscardConfirmTitle => 'Discard changes?';

  @override
  String get ownerProfileDiscardConfirmBody => 'Unsaved edits will be lost.';

  @override
  String get ownerProfileDiscardConfirmAction => 'Discard';

  @override
  String get ownerProfileValidationLegalName => 'Enter the legal business name';

  @override
  String get ownerProfileValidationDisplayName => 'Enter a display name';

  @override
  String get ownerProfileValidationDescription =>
      'Enter a business description';

  @override
  String get ownerProfileValidationEmail => 'Enter a valid email address';

  @override
  String get ownerProfileValidationWebsite => 'Enter a valid website URL';

  @override
  String get businessCenterBranchesTitle => 'Branches';

  @override
  String get businessCenterBranchesBody =>
      'Manage branch locations, hours, and contacts in preview mode.';

  @override
  String get branchListTitle => 'Branches';

  @override
  String get branchPreviewNotice =>
      'Preview — branches are saved only in this session. Not published to search or maps.';

  @override
  String get branchProfileIncompleteNotice =>
      'Complete your business profile preview before branches can sync to a real business later.';

  @override
  String get branchOpenBusinessProfileAction => 'Open business profile';

  @override
  String get branchAddAction => 'Add branch';

  @override
  String get branchEmptyTitle => 'No branches yet';

  @override
  String get branchEmptyBody =>
      'Add a preview branch to plan locations and opening hours.';

  @override
  String get branchStatusActive => 'Active';

  @override
  String get branchStatusInactive => 'Inactive';

  @override
  String get branchScheduleClosedAllWeek => 'Closed all week';

  @override
  String get branchDetailTitle => 'Branch details';

  @override
  String get branchEditAction => 'Edit branch';

  @override
  String get branchNotFoundTitle => 'Branch not found';

  @override
  String get branchNotFoundBody =>
      'This branch is not in your session preview.';

  @override
  String get branchBackToListAction => 'Back to branches';

  @override
  String get branchSectionBasics => 'Basic information';

  @override
  String get branchSectionHours => 'Opening hours';

  @override
  String get branchSectionLocation => 'Location (preview)';

  @override
  String get branchFieldName => 'Branch name';

  @override
  String get branchFieldCity => 'City';

  @override
  String get branchFieldAddress => 'Address';

  @override
  String get branchFieldPhone => 'Contact phone';

  @override
  String get branchFieldStatus => 'Branch status';

  @override
  String get branchFieldOpenTime => 'Opens';

  @override
  String get branchFieldCloseTime => 'Closes';

  @override
  String get branchFieldLatitude => 'Latitude (demo)';

  @override
  String get branchFieldLongitude => 'Longitude (demo)';

  @override
  String get branchDayClosed => 'Closed';

  @override
  String get branchLocationDemoHint =>
      'Demo coordinates only — no map or geocoding in this phase.';

  @override
  String get branchEditorCreateTitle => 'New branch';

  @override
  String get branchEditorEditTitle => 'Edit branch';

  @override
  String get branchSaveAction => 'Save branch';

  @override
  String get branchCancelAction => 'Cancel';

  @override
  String get branchSaveSuccess => 'Branch saved for this session.';

  @override
  String get branchSaveFailed =>
      'Could not save. Your edits are still in the form.';

  @override
  String get branchDiscardConfirmTitle => 'Discard changes?';

  @override
  String get branchDiscardConfirmBody => 'Unsaved branch edits will be lost.';

  @override
  String get branchDiscardConfirmAction => 'Discard';

  @override
  String get branchValidationName => 'Enter a branch name';

  @override
  String get branchValidationCity => 'Enter a city';

  @override
  String get branchValidationAddress => 'Enter an address';

  @override
  String get branchValidationPhone => 'Enter a valid phone number';

  @override
  String get branchValidationTime => 'Use HH:MM format for opening hours';

  @override
  String get branchValidationTimeOrder =>
      'Closing time must be after opening time';

  @override
  String get branchValidationCoordinates => 'Enter valid coordinates';

  @override
  String get branchWeekdayMonday => 'Monday';

  @override
  String get branchWeekdayTuesday => 'Tuesday';

  @override
  String get branchWeekdayWednesday => 'Wednesday';

  @override
  String get branchWeekdayThursday => 'Thursday';

  @override
  String get branchWeekdayFriday => 'Friday';

  @override
  String get branchWeekdaySaturday => 'Saturday';

  @override
  String get branchWeekdaySunday => 'Sunday';

  @override
  String get businessCenterStaffTitle => 'Staff & roles';

  @override
  String get businessCenterStaffBody =>
      'Preview team members, roles, and branch access for this session only.';

  @override
  String get staffCodeTitle => 'Confirm your sign-in';

  @override
  String get staffCodeHint =>
      'Enter the 6-digit code from your authenticator app.';

  @override
  String get staffCodeConnectHint =>
      'The staff page needs Google Authenticator or a similar app on your phone. Install it, then connect it.';

  @override
  String get staffCodeKeyHint =>
      'Type this key into the app and show it to nobody. It is visible only now. Then enter the code the app shows.';

  @override
  String get staffCodeCopyKey => 'Copy the key';

  @override
  String get staffCodeField => '6-digit code';

  @override
  String get staffConfirmCode => 'Confirm';

  @override
  String get staffCodeConnect => 'Connect the app';

  @override
  String get staffCodeWrong =>
      'The code is wrong or out of date. Enter the new code from the app.';

  @override
  String get staffCodeLocked =>
      'Too many wrong codes. Try again in 15 minutes.';

  @override
  String get staffListTitle => 'Staff & roles';

  @override
  String get staffPreviewNotice =>
      'Preview — no SMS, email, or real invites. Saved only in this session.';

  @override
  String get staffAddAction => 'Add staff member';

  @override
  String get staffEmptyTitle => 'No staff yet';

  @override
  String get staffEmptyBody => 'Add a preview team member and assign branches.';

  @override
  String get staffEditAction => 'Edit';

  @override
  String get staffDetailTitle => 'Staff member';

  @override
  String get staffNotFoundTitle => 'Staff member not found';

  @override
  String get staffNotFoundBody =>
      'This preview staff member is not in your session.';

  @override
  String get staffBackToListAction => 'Back to staff list';

  @override
  String get staffSectionBasics => 'Basic information';

  @override
  String get staffSectionRole => 'Business role';

  @override
  String get staffSectionBranches => 'Assigned branches';

  @override
  String get staffFieldFirstName => 'First name';

  @override
  String get staffFieldLastName => 'Last name';

  @override
  String get staffFieldPhone => 'Phone';

  @override
  String get staffFieldEmail => 'Email';

  @override
  String get staffFieldEmailOptional => 'Email (optional)';

  @override
  String get staffFieldRole => 'Role';

  @override
  String get staffFieldActive => 'Active in preview';

  @override
  String get staffFieldActiveHint =>
      'Inactive marks the member as removed in preview only.';

  @override
  String get staffBranchSelectionHint =>
      'Select at least one branch. Permissions apply only to assigned branches.';

  @override
  String get staffNoBranchesAvailable =>
      'Add a preview branch before assigning staff.';

  @override
  String get staffEditorCreateTitle => 'New staff member';

  @override
  String get staffEditorEditTitle => 'Edit staff member';

  @override
  String get staffSaveAction => 'Save staff member';

  @override
  String get staffCancelAction => 'Cancel';

  @override
  String get staffSaveSuccess => 'Staff member saved for this session.';

  @override
  String get staffSaveFailed =>
      'Could not save. Your edits are still in the form.';

  @override
  String get staffDiscardConfirmTitle => 'Discard changes?';

  @override
  String get staffDiscardConfirmBody => 'Unsaved staff edits will be lost.';

  @override
  String get staffDiscardConfirmAction => 'Discard';

  @override
  String get staffValidationFirstName => 'Enter a first name';

  @override
  String get staffValidationPhone => 'Enter a valid phone number';

  @override
  String get staffValidationEmail => 'Enter a valid email address';

  @override
  String get staffValidationRoleNotAssignable =>
      'This role cannot be assigned here.';

  @override
  String get staffValidationBranchRequired => 'Select at least one branch.';

  @override
  String get staffInvalidScopeMessage =>
      'One or more branches are not available in this preview scope.';

  @override
  String get staffOwnerNotEditableMessage =>
      'The preview business owner cannot be edited from this form.';

  @override
  String get staffRoleBusinessOwner => 'Business owner';

  @override
  String get staffRoleBusinessAdmin => 'Business admin';

  @override
  String get staffRoleBranchManager => 'Branch manager';

  @override
  String get staffRoleStaff => 'Staff';

  @override
  String get staffRoleReadOnly => 'Read-only';

  @override
  String get staffStatusActivePreview => 'Active (preview)';

  @override
  String get staffStatusInvitePendingPreview => 'Invite pending (preview only)';

  @override
  String get staffStatusRemovedPreview => 'Removed (preview)';

  @override
  String staffBranchesLabel(String names) {
    return 'Branches: $names';
  }

  @override
  String get staffPermissionPreviewTitle => 'Permission preview';

  @override
  String get staffPermissionPreviewDisclaimer =>
      'Demo UI only — backend authorization is not connected yet.';

  @override
  String get staffPermSummaryOwner =>
      'Full business control in preview (not assignable to new staff).';

  @override
  String get staffPermSummaryAdmin =>
      'Manage branches and staff across the business preview.';

  @override
  String get staffPermSummaryBranchManager =>
      'Operate within assigned branches only.';

  @override
  String get staffPermSummaryStaff =>
      'Day-to-day tasks within assigned branches.';

  @override
  String get staffPermSummaryReadOnly => 'View preview data without editing.';

  @override
  String get staffPermManageBusiness => 'Manage business preview settings';

  @override
  String get staffPermManageBranches => 'Manage branch preview records';

  @override
  String get staffPermManageStaff => 'Manage staff preview records';

  @override
  String get staffPermViewReports => 'View preview reports';

  @override
  String get staffPermManageAssignedBranches =>
      'Manage assigned branch preview data';

  @override
  String get staffPermViewBranchReports =>
      'View assigned branch preview reports';

  @override
  String get staffPermExecuteAssignedTasks =>
      'Execute tasks in assigned branches';

  @override
  String get staffPermViewAssignedBranch => 'View assigned branch preview data';

  @override
  String get staffPermViewBusinessPreview =>
      'View business preview data (read-only)';

  @override
  String get businessCenterBranchPermissionsTitle => 'Branch permissions';

  @override
  String get businessCenterBranchPermissionsBody =>
      'Preview staff access and actions per branch for this session only.';

  @override
  String get branchPermPageTitle => 'Branch permissions';

  @override
  String get branchPermPreviewNotice =>
      'Preview — permissions are saved only in this session. Real server permissions are not connected yet.';

  @override
  String get branchPermSelectStaff => 'Staff member';

  @override
  String get branchPermSelectBranch => 'Branch';

  @override
  String get branchPermAccessStatusTitle => 'Branch access';

  @override
  String get branchPermAccessGrantedPreview =>
      'Assigned to this branch (preview)';

  @override
  String get branchPermAccessNonePreview =>
      'No access — staff is not assigned to this branch';

  @override
  String get branchPermUnassignedBranchHint =>
      'Assign the staff member to this branch in Staff & roles before granting branch permissions.';

  @override
  String get branchPermOwnerNotEditable =>
      'The preview business owner permissions cannot be changed here.';

  @override
  String get branchPermRoleSuggestedHint =>
      'Role suggestions differ from explicit branch permissions you set below.';

  @override
  String get branchPermSuggestedVsExplicitNotice =>
      'Suggested role capabilities are guidance only — toggles below are explicit preview permissions for this branch.';

  @override
  String get branchPermGroupView => 'View';

  @override
  String get branchPermGroupEdit => 'Edit';

  @override
  String get branchPermGroupStaff => 'Staff management';

  @override
  String get branchPermViewBranch => 'View branch';

  @override
  String get branchPermEditBranchProfile => 'Edit branch profile';

  @override
  String get branchPermManageBranchHours => 'Manage branch hours';

  @override
  String get branchPermViewStaff => 'View staff';

  @override
  String get branchPermManageBranchStaff => 'Manage branch staff';

  @override
  String get branchPermViewBusinessProfile => 'View business profile';

  @override
  String get branchPermDescViewBranch => 'See branch details in preview.';

  @override
  String get branchPermDescEditBranchProfile =>
      'Edit branch name, address, and contacts in preview.';

  @override
  String get branchPermDescManageBranchHours =>
      'Edit opening hours in preview.';

  @override
  String get branchPermDescViewStaff =>
      'See staff linked to this branch in preview.';

  @override
  String get branchPermDescManageBranchStaff =>
      'Assign or remove staff for this branch in preview.';

  @override
  String get branchPermDescViewBusinessProfile =>
      'See business-level profile in preview.';

  @override
  String get branchPermSaveAction => 'Save permissions';

  @override
  String get branchPermCancelAction => 'Cancel';

  @override
  String get branchPermSaveSuccess =>
      'Branch permissions saved for this session.';

  @override
  String get branchPermSaveFailed =>
      'Could not save. Your changes are still on screen.';

  @override
  String get branchPermInvalidScopeMessage =>
      'Invalid staff or branch for this business preview scope.';

  @override
  String get branchPermDiscardConfirmTitle => 'Discard changes?';

  @override
  String get branchPermDiscardConfirmBody =>
      'Unsaved permission changes will be lost.';

  @override
  String get branchPermDiscardConfirmAction => 'Discard';

  @override
  String get businessCenterCatalogTitle => 'Catalog';

  @override
  String get businessCenterCatalogBody =>
      'Preview categories and catalog stats for this business session only.';

  @override
  String get catalogHomeTitle => 'Catalog';

  @override
  String get catalogPreviewNotice =>
      'Preview — catalog data is saved only in this session. Not connected to public search or customer orders.';

  @override
  String get catalogHomeIntro =>
      'Organize products and services for your business preview. Customer-facing catalog sync arrives in a later phase.';

  @override
  String get catalogStatCategories => 'Categories';

  @override
  String get catalogStatProducts => 'Products';

  @override
  String get catalogStatServices => 'Services';

  @override
  String get catalogStatActiveItems => 'Active items';

  @override
  String get catalogStatDraftItems => 'Draft items';

  @override
  String get catalogManageCategoriesTitle => 'Manage categories';

  @override
  String get catalogManageCategoriesBody =>
      'Create and edit multilingual categories for this business preview.';

  @override
  String get catalogProductsSectionTitle => 'Products';

  @override
  String get catalogProductsSectionBody =>
      'Manage preview products for this business session.';

  @override
  String get catalogServicesSectionTitle => 'Services';

  @override
  String get catalogServicesSectionBody =>
      'Manage preview services for this business session.';

  @override
  String get catalogComingSoonLabel => 'Next phase';

  @override
  String get catalogCategoryListTitle => 'Categories';

  @override
  String get catalogCategoryAddAction => 'Add category';

  @override
  String get catalogCategorySearchLabel => 'Search categories';

  @override
  String get catalogCategoryEmptyTitle => 'No categories yet';

  @override
  String get catalogCategoryEmptyBody =>
      'Add a category to organize your business catalog preview.';

  @override
  String get catalogCategoryDetailTitle => 'Category';

  @override
  String get catalogCategoryEditAction => 'Edit';

  @override
  String get catalogCategoryCreateTitle => 'New category';

  @override
  String get catalogCategoryEditTitle => 'Edit category';

  @override
  String get catalogCategoryNotFoundTitle => 'Category not found';

  @override
  String get catalogCategoryNotFoundBody =>
      'This category is not in the current business preview scope.';

  @override
  String get catalogCategoryBackToListAction => 'Back to categories';

  @override
  String get catalogCategoryNamesSection => 'Names';

  @override
  String get catalogCategoryDescriptionsSection => 'Descriptions';

  @override
  String get catalogCategoryFieldEmpty => '—';

  @override
  String get catalogLanguageUz => 'Uzbek';

  @override
  String get catalogLanguageRu => 'Russian';

  @override
  String get catalogLanguageEn => 'English';

  @override
  String catalogCategoryParentLabel(String name) {
    return 'Parent: $name';
  }

  @override
  String get catalogCategoryStatusActive => 'Active';

  @override
  String get catalogCategoryStatusDraft => 'Draft';

  @override
  String get catalogCategoryStatusArchived => 'Archived';

  @override
  String get catalogCategoryFormNameHint =>
      'Provide a name in at least one language (Uzbek, Russian, or English).';

  @override
  String get catalogCategoryNameRequiredHint =>
      'Enter a category name in at least one language.';

  @override
  String get catalogCategoryNameUzLabel => 'Name (Uzbek)';

  @override
  String get catalogCategoryNameRuLabel => 'Name (Russian)';

  @override
  String get catalogCategoryNameEnLabel => 'Name (English)';

  @override
  String get catalogCategoryDescUzLabel => 'Description (Uzbek, optional)';

  @override
  String get catalogCategoryDescRuLabel => 'Description (Russian, optional)';

  @override
  String get catalogCategoryDescEnLabel => 'Description (English, optional)';

  @override
  String get catalogCategoryStatusLabel => 'Status';

  @override
  String get catalogCategoryParentFieldLabel => 'Parent category (optional)';

  @override
  String get catalogCategoryNoParent => 'No parent';

  @override
  String get catalogCategorySaveAction => 'Save';

  @override
  String get catalogCategoryCancelAction => 'Cancel';

  @override
  String get catalogCategorySaveSuccess => 'Category saved for this session.';

  @override
  String get catalogCategorySaveFailed =>
      'Could not save. Your entries are still on screen.';

  @override
  String get catalogCategoryDuplicateNameError =>
      'A category with this name already exists in this preview scope.';

  @override
  String get catalogCategoryInvalidParentError =>
      'Choose a valid parent category without circular hierarchy.';

  @override
  String get catalogCategoryDiscardConfirmTitle => 'Discard changes?';

  @override
  String get catalogCategoryDiscardConfirmBody =>
      'Unsaved category changes will be lost.';

  @override
  String get catalogCategoryDiscardCancelAction => 'Keep editing';

  @override
  String get catalogCategoryDiscardConfirmAction => 'Discard';

  @override
  String get catalogListingStatusActive => 'Active';

  @override
  String get catalogListingStatusDraft => 'Draft';

  @override
  String get catalogListingStatusArchived => 'Archived';

  @override
  String get catalogStatArchivedItems => 'Archived items';

  @override
  String get catalogListingSearchLabel => 'Search by name';

  @override
  String get catalogListingCategoryFilter => 'Category filter';

  @override
  String get catalogListingStatusFilter => 'Status filter';

  @override
  String get catalogListingAllCategories => 'All categories';

  @override
  String get catalogListingAllStatuses => 'All statuses';

  @override
  String get catalogListingClearFilters => 'Clear filters';

  @override
  String catalogListingFilteredCount(int filtered, int total) {
    return 'Showing $filtered of $total';
  }

  @override
  String get catalogListingCategoryField => 'Category';

  @override
  String get catalogListingCategoryRequired => 'Select a category.';

  @override
  String get catalogListingInvalidCategory =>
      'Category is not in this business preview scope.';

  @override
  String catalogListingCategoryLabel(String name) {
    return 'Category: $name';
  }

  @override
  String catalogHomeFilteredCount(int filtered, int total) {
    return 'Showing $filtered of $total in preview';
  }

  @override
  String get catalogProductListTitle => 'Products';

  @override
  String get catalogProductAddAction => 'Add product';

  @override
  String get catalogProductEmptyBody => 'No products match your filters.';

  @override
  String get catalogProductDetailTitle => 'Product';

  @override
  String get catalogProductCreateTitle => 'New product';

  @override
  String get catalogProductEditTitle => 'Edit product';

  @override
  String get catalogProductNotFoundTitle => 'Product not found';

  @override
  String get catalogProductBackToListAction => 'Back to products';

  @override
  String get catalogProductSaveSuccess => 'Product saved for this session.';

  @override
  String get catalogProductSaveFailed =>
      'Could not save. Your entries are still on screen.';

  @override
  String get catalogProductAttributeKeyLabel => 'Attribute key (optional)';

  @override
  String get catalogProductAttributeValueLabel => 'Attribute value (optional)';

  @override
  String catalogProductVariantsTitle(int count) {
    return 'Variants ($count)';
  }

  @override
  String get catalogProductVariantsManageTitle => 'Product variants';

  @override
  String get catalogServiceListTitle => 'Services';

  @override
  String get catalogServiceAddAction => 'Add service';

  @override
  String get catalogServiceEmptyBody => 'No services match your filters.';

  @override
  String get catalogServiceDetailTitle => 'Service';

  @override
  String get catalogServiceCreateTitle => 'New service';

  @override
  String get catalogServiceEditTitle => 'Edit service';

  @override
  String get catalogServiceBackToListAction => 'Back to services';

  @override
  String get catalogServiceSaveSuccess => 'Service saved for this session.';

  @override
  String get catalogServiceSaveFailed =>
      'Could not save. Your entries are still on screen.';

  @override
  String get catalogServiceInvalidDuration =>
      'Duration must be a positive number of minutes.';

  @override
  String get catalogServiceDurationFieldOptional =>
      'Duration (minutes, optional)';

  @override
  String catalogServiceDurationLabel(int minutes) {
    return 'Duration: $minutes min';
  }

  @override
  String get catalogVariantAddAction => 'Add variant';

  @override
  String get catalogVariantEmptyBody => 'No variants yet for this product.';

  @override
  String get catalogVariantCreateTitle => 'New variant';

  @override
  String get catalogVariantEditTitle => 'Edit variant';

  @override
  String get catalogVariantLabelField => 'Variant label';

  @override
  String get catalogVariantSkuField => 'SKU';

  @override
  String get catalogVariantLabelRequired => 'Enter a variant label.';

  @override
  String get catalogVariantSkuRequired => 'Enter a SKU.';

  @override
  String get catalogVariantSaveSuccess => 'Variant saved for this session.';

  @override
  String get catalogVariantSaveFailed => 'Could not save variant.';

  @override
  String get catalogVariantDuplicateSku =>
      'This SKU already exists in the preview scope.';

  @override
  String get catalogOptionSelectionSingle => 'Single choice';

  @override
  String get catalogOptionSelectionMultiple => 'Multiple choice';

  @override
  String get catalogProductOptionsSectionTitle => 'Options & add-ons';

  @override
  String get catalogProductOptionsEmptyBody =>
      'No option groups yet for this product.';

  @override
  String get catalogProductOptionsRequiresSaveHint =>
      'Save the product first to manage options and media in this session.';

  @override
  String get catalogProductOptionGroupAddAction => 'Add option group';

  @override
  String get catalogProductOptionGroupCreateTitle => 'New option group';

  @override
  String get catalogProductOptionGroupEditTitle => 'Edit option group';

  @override
  String get catalogProductOptionGroupRequired => 'Required';

  @override
  String get catalogProductOptionGroupOptional => 'Optional';

  @override
  String get catalogProductOptionSelectionModeLabel => 'Selection mode';

  @override
  String get catalogProductOptionMinSelectionsLabel => 'Minimum selections';

  @override
  String get catalogProductOptionMaxSelectionsLabel => 'Maximum selections';

  @override
  String catalogProductOptionSelectionLimits(int min, int max) {
    return 'Select $min–$max';
  }

  @override
  String get catalogProductOptionGroupSaveSuccess =>
      'Option group saved for this session.';

  @override
  String get catalogProductOptionGroupSaveFailed =>
      'Could not save option group.';

  @override
  String get catalogProductOptionGroupInvalidInput =>
      'Check selection limits and names.';

  @override
  String get catalogProductOptionGroupArchiveTitle => 'Archive option group?';

  @override
  String get catalogProductOptionGroupArchiveBody =>
      'The group will be hidden from active preview lists. Existing options stay attached.';

  @override
  String get catalogProductOptionGroupArchiveConfirm => 'Archive';

  @override
  String get catalogProductOptionGroupArchiveSuccess =>
      'Option group archived.';

  @override
  String get catalogProductOptionAddAction => 'Add option';

  @override
  String get catalogProductOptionCreateTitle => 'New option';

  @override
  String get catalogProductOptionEditTitle => 'Edit option';

  @override
  String get catalogProductOptionActiveLabel => 'Active';

  @override
  String get catalogProductOptionInactiveLabel => 'Inactive';

  @override
  String get catalogProductOptionSaveSuccess =>
      'Option saved for this session.';

  @override
  String get catalogProductOptionSaveFailed => 'Could not save option.';

  @override
  String get catalogProductOptionInvalidInput =>
      'Enter a name in at least one language.';

  @override
  String get catalogProductMediaGalleryTitle => 'Media gallery';

  @override
  String get catalogProductMediaPreviewOnlyNotice =>
      'Preview only — upload comes in a later phase. Images stay in this session and are not sent to a server.';

  @override
  String get catalogProductMediaEmptyBody =>
      'No images yet. Add a local preview image for this session.';

  @override
  String get catalogProductMediaNoPrimary => 'No primary image selected';

  @override
  String get catalogProductMediaPrimaryBadge => 'Primary';

  @override
  String get catalogProductMediaAddAction => 'Add image';

  @override
  String get catalogProductMediaMakePrimaryAction => 'Make primary';

  @override
  String get catalogProductMediaPickFailed =>
      'Could not read the selected image for preview.';

  @override
  String get catalogProductMediaPreviewAdded =>
      'Preview image added for this session.';

  @override
  String get catalogProductMediaSaveFailed => 'Could not update media preview.';

  @override
  String get catalogAttributeValueKindText => 'Text';

  @override
  String get catalogAttributeValueKindNumber => 'Number';

  @override
  String get catalogAttributeValueKindChoice => 'Choice';

  @override
  String get catalogListingAttributesSectionTitle => 'Attributes';

  @override
  String get catalogListingAttributesEmptyBody =>
      'No attributes yet for this listing.';

  @override
  String get catalogListingAttributeAddAction => 'Add attribute';

  @override
  String get catalogListingAttributeCreateTitle => 'New attribute';

  @override
  String get catalogListingAttributeEditTitle => 'Edit attribute';

  @override
  String get catalogListingAttributeKeyLabel => 'Attribute key';

  @override
  String get catalogListingAttributeKeyHint =>
      'Lowercase letters, numbers, and underscores (e.g. unit).';

  @override
  String get catalogListingAttributeKeyRequired => 'Enter an attribute key.';

  @override
  String get catalogListingAttributeKeyInvalid =>
      'Use lowercase letters, numbers, and underscores only.';

  @override
  String get catalogListingAttributeValueKindLabel => 'Value type';

  @override
  String get catalogListingAttributeTextValueLabel => 'Text value';

  @override
  String get catalogListingAttributeNumberValueLabel => 'Number value';

  @override
  String get catalogListingAttributeChoiceValueLabel => 'Choice value';

  @override
  String get catalogListingAttributeSaveSuccess =>
      'Attribute saved for this session.';

  @override
  String get catalogListingAttributeSaveFailed => 'Could not save attribute.';

  @override
  String get catalogListingAttributeInvalidInput =>
      'Check the key, label, and value.';

  @override
  String get catalogListingAttributeDuplicateKey =>
      'This key already exists on this listing.';

  @override
  String get catalogListingAttributeDeleteTitle => 'Remove attribute?';

  @override
  String get catalogListingAttributeDeleteBody =>
      'This removes the attribute from the session preview.';

  @override
  String get catalogListingAttributeDeleteConfirm => 'Remove';

  @override
  String get catalogListingAttributeDeleteFailed =>
      'Could not remove attribute.';

  @override
  String get catalogInventorySectionTitle => 'Product inventory (preview)';

  @override
  String get catalogInventorySectionBody =>
      'Track on-hand and reserved quantities per branch for catalog products. Demo data only — not connected to live inventory.';

  @override
  String get catalogInventoryListTitle => 'Inventory';

  @override
  String get catalogInventoryDemoDisclaimer =>
      'Demo data — not connected to live inventory. Adjustments stay in this session preview only.';

  @override
  String get catalogInventoryBranchFilter => 'Branch';

  @override
  String get catalogInventoryAllBranches => 'All branches';

  @override
  String get catalogInventoryAvailabilityFilter => 'Availability';

  @override
  String get catalogInventoryAllAvailability => 'All availability states';

  @override
  String get catalogInventoryEmptyBody =>
      'No inventory rows match your filters.';

  @override
  String get catalogInventoryLoadFailed =>
      'Could not load inventory for this preview session.';

  @override
  String get catalogInventoryRetryAction => 'Try again';

  @override
  String catalogInventoryVariantLabel(String name) {
    return 'Variant: $name';
  }

  @override
  String catalogInventoryBranchLabel(String name) {
    return 'Branch: $name';
  }

  @override
  String catalogInventoryOnHandLabel(int qty) {
    return 'On hand: $qty';
  }

  @override
  String catalogInventoryReservedLabel(int qty) {
    return 'Reserved: $qty';
  }

  @override
  String catalogInventoryAvailableLabel(int qty) {
    return 'Available: $qty';
  }

  @override
  String catalogInventoryLowStockThresholdLabel(int qty) {
    return 'Low stock at: $qty';
  }

  @override
  String get catalogInventoryAvailabilityInStock => 'In stock';

  @override
  String get catalogInventoryAvailabilityLowStock => 'Low stock';

  @override
  String get catalogInventoryAvailabilityOutOfStock => 'Out of stock';

  @override
  String get catalogInventoryAvailabilityUnavailable => 'Unavailable';

  @override
  String get catalogInventoryAdjustAction => 'Adjust stock';

  @override
  String get catalogInventoryMarkUnavailableAction => 'Mark unavailable';

  @override
  String get catalogInventoryMarkAvailableAction => 'Mark available';

  @override
  String get catalogInventoryShowHistoryAction => 'Show history';

  @override
  String get catalogInventoryHideHistoryAction => 'Hide history';

  @override
  String get catalogInventoryHistoryEmpty =>
      'No adjustments recorded in this preview session yet.';

  @override
  String catalogInventoryHistoryLine(
    int delta,
    int before,
    int after,
    String reason,
  ) {
    return 'Δ $delta · on-hand $before → $after · $reason';
  }

  @override
  String get catalogInventoryAdjustTitle => 'Stock adjustment';

  @override
  String get catalogInventoryAdjustKindLabel => 'Adjustment type';

  @override
  String get catalogInventoryAdjustKindOnHand => 'On-hand quantity';

  @override
  String get catalogInventoryAdjustKindReserved => 'Reserved quantity';

  @override
  String get catalogInventoryAdjustDeltaLabel => 'Change (+/−)';

  @override
  String get catalogInventoryAdjustDeltaHint =>
      'Use negative numbers to decrease.';

  @override
  String get catalogInventoryAdjustReasonLabel => 'Reason';

  @override
  String get catalogInventoryAdjustConfirmAction => 'Apply';

  @override
  String get catalogInventoryAdjustReasonRequired => 'Enter a short reason.';

  @override
  String get catalogInventoryAdjustDeltaZero => 'Enter a non-zero change.';

  @override
  String get catalogInventoryAdjustDeltaInvalid => 'Enter a whole number.';

  @override
  String get catalogInventoryAdjustInvalidQuantities =>
      'This change would make quantities invalid.';

  @override
  String get catalogInventoryAdjustSaveFailed =>
      'Could not apply adjustment. Try again.';

  @override
  String get catalogInventoryAdjustSuccess =>
      'Stock updated for this preview session.';

  @override
  String get catalogInventoryReservationsNavAction => 'Reservations';

  @override
  String get catalogInventoryReservationsTitle => 'Inventory reservations';

  @override
  String get catalogInventoryReservationDemoDisclaimer =>
      'Demo reservations only — not connected to live checkout or inventory.';

  @override
  String get catalogInventoryReservationCreateAction => 'Reserve stock';

  @override
  String get catalogInventoryReservationCreateTitle =>
      'Create demo reservation';

  @override
  String get catalogInventoryReservationCreateConfirm => 'Reserve';

  @override
  String get catalogInventoryReservationCreateSuccess =>
      'Reservation created for this preview session.';

  @override
  String get catalogInventoryReservationItemLabel => 'Inventory row';

  @override
  String get catalogInventoryReservationItemRequired =>
      'Select an inventory row.';

  @override
  String get catalogInventoryReservationQuantityField => 'Quantity';

  @override
  String catalogInventoryReservationQuantityLabel(int qty) {
    return 'Quantity: $qty';
  }

  @override
  String get catalogInventoryReservationQuantityInvalid =>
      'Enter a positive quantity.';

  @override
  String get catalogInventoryReservationExpiryMinutesField =>
      'Expires in (minutes)';

  @override
  String get catalogInventoryReservationExpiryInvalid =>
      'Expiry must be in the future.';

  @override
  String get catalogInventoryReservationInsufficientStock =>
      'Not enough available stock for this preview row.';

  @override
  String get catalogInventoryReservationItemUnavailable =>
      'This inventory row is marked unavailable.';

  @override
  String get catalogInventoryReservationSaveFailed =>
      'Could not save reservation. Try again.';

  @override
  String get catalogInventoryReservationEmpty =>
      'No reservations in this preview session yet.';

  @override
  String get catalogInventoryReservationStatusFilter => 'Status';

  @override
  String get catalogInventoryReservationAllStatuses => 'All statuses';

  @override
  String get catalogInventoryReservationStatusReserved => 'Reserved';

  @override
  String get catalogInventoryReservationStatusConfirmed => 'Confirmed';

  @override
  String get catalogInventoryReservationStatusReleased => 'Released';

  @override
  String get catalogInventoryReservationStatusExpired => 'Expired';

  @override
  String catalogInventoryReservationCreatedLabel(String date) {
    return 'Created: $date';
  }

  @override
  String catalogInventoryReservationExpiresLabel(String date) {
    return 'Expires: $date';
  }

  @override
  String get catalogInventoryReservationReleaseAction => 'Release';

  @override
  String get catalogInventoryReservationConfirmAction => 'Confirm sale';

  @override
  String get catalogInventoryReservationExpireAction => 'Expire';

  @override
  String get catalogInventoryReservationExpireAllDue => 'Expire due';

  @override
  String catalogInventoryReservationExpireAllResult(int count) {
    return 'Expired $count due reservation(s) in preview.';
  }

  @override
  String get catalogInventoryReservationReleaseSuccess =>
      'Reservation released.';

  @override
  String get catalogInventoryReservationConfirmSuccess =>
      'Reservation confirmed as demo sale.';

  @override
  String get catalogInventoryReservationExpireSuccess => 'Reservation expired.';

  @override
  String get catalogInventoryReservationHistoryEmpty =>
      'No lifecycle events yet.';

  @override
  String catalogInventoryReservationHistoryLine(
    String action,
    String fromStatus,
    String toStatus,
    int quantity,
  ) {
    return '$action: $fromStatus → $toStatus · qty $quantity';
  }

  @override
  String get catalogInventoryReservationReconcileAction => 'Run audit';

  @override
  String get catalogInventoryReservationReconcileTitle =>
      'Reserved quantity audit (demo)';

  @override
  String get catalogInventoryReservationReconcileDemoNote =>
      'This audit compares active reservations to inventory reserved totals. It does not change stock.';

  @override
  String get catalogInventoryReservationReconcileClean =>
      'No discrepancies found.';

  @override
  String catalogInventoryReservationReconcileLine(
    String itemId,
    int expected,
    int actual,
  ) {
    return '$itemId: expected $expected, actual $actual';
  }

  @override
  String get catalogResourceSectionTitle => 'Resource capacity (preview)';

  @override
  String get catalogResourceSectionBody =>
      'Equipment, staff, and service capacity per branch — separate from product stock.';

  @override
  String get catalogResourceListTitle => 'Resources';

  @override
  String get catalogResourceDemoDisclaimer =>
      'Demo resource capacity — not connected to live bookings.';

  @override
  String get catalogResourceAddAction => 'Add resource';

  @override
  String get catalogResourceEmptyBody => 'No resources match your filters.';

  @override
  String get catalogResourceBranchFilter => 'Branch';

  @override
  String get catalogResourceAllBranches => 'All branches';

  @override
  String get catalogResourceTypeFilter => 'Resource type';

  @override
  String get catalogResourceAllTypes => 'All types';

  @override
  String get catalogResourceStatusFilter => 'Status';

  @override
  String get catalogResourceAllStatuses => 'All statuses';

  @override
  String get catalogResourceTypeEquipment => 'Equipment';

  @override
  String get catalogResourceTypeStaff => 'Staff';

  @override
  String get catalogResourceTypeServiceCapacity => 'Service capacity';

  @override
  String get catalogResourceStatusActive => 'Active';

  @override
  String get catalogResourceStatusUnavailable => 'Unavailable';

  @override
  String get catalogResourceStatusArchived => 'Archived';

  @override
  String catalogResourceTotalLabel(int qty) {
    return 'Total capacity: $qty';
  }

  @override
  String catalogResourceAllocatedLabel(int qty) {
    return 'Allocated (demo): $qty';
  }

  @override
  String catalogResourceAvailableLabel(int qty) {
    return 'Available: $qty';
  }

  @override
  String catalogResourceUnitLabel(String unit) {
    return 'Unit: $unit';
  }

  @override
  String get catalogResourceEditAction => 'Edit';

  @override
  String get catalogResourceChangeCapacityAction => 'Change capacity';

  @override
  String get catalogResourceMarkUnavailableAction => 'Mark unavailable';

  @override
  String get catalogResourceMarkActiveAction => 'Mark active';

  @override
  String get catalogResourceArchiveAction => 'Archive';

  @override
  String get catalogResourceHistoryEmpty =>
      'No capacity changes in this preview session yet.';

  @override
  String catalogResourceHistoryLine(int before, int after, String reason) {
    return 'Total $before → $after · $reason';
  }

  @override
  String get catalogResourceCreateTitle => 'New resource';

  @override
  String get catalogResourceEditTitle => 'Edit resource';

  @override
  String get catalogResourceNameField => 'Name (English preview)';

  @override
  String get catalogResourceUnitField => 'Capacity unit';

  @override
  String get catalogResourceTotalField => 'Total capacity';

  @override
  String get catalogResourceSaveAction => 'Save';

  @override
  String get catalogResourceSaveSuccess =>
      'Resource saved for this preview session.';

  @override
  String get catalogResourceSaveFailed => 'Could not save. Check your entries.';

  @override
  String get catalogResourceBranchRequired => 'Select a branch.';

  @override
  String get catalogResourceCapacityInvalid =>
      'Enter a valid non-negative capacity.';

  @override
  String get catalogResourceBelowAllocated =>
      'Total capacity cannot be below demo allocated amount.';

  @override
  String get catalogResourceChangeCapacityTitle => 'Change total capacity';

  @override
  String get catalogResourceReasonField => 'Reason';

  @override
  String get catalogResourceReasonRequired => 'Enter a short reason.';

  @override
  String get catalogResourceNoCapacityChange =>
      'Enter a different total capacity.';

  @override
  String catalogResourceAllocatedHint(int qty) {
    return 'Demo allocated: $qty (read-only in this phase).';
  }

  @override
  String get catalogResourceCapacityChangeSuccess =>
      'Capacity updated for this preview session.';

  @override
  String get catalogPricingSectionTitle => 'Base pricing (preview)';

  @override
  String get catalogPricingSectionBody =>
      'Manage catalog price rules per branch with effective dates. Illustrative demo prices — not connected to live checkout.';

  @override
  String get catalogPricingListTitle => 'Pricing';

  @override
  String get catalogPricingDemoDisclaimer =>
      'Illustrative demo prices — not connected to live checkout.';

  @override
  String get catalogPricingAddAction => 'Add price rule';

  @override
  String get catalogPricingEmptyBody => 'No price rules match your filters.';

  @override
  String get catalogPricingBranchFilter => 'Branch';

  @override
  String get catalogPricingAllBranches => 'All branches';

  @override
  String get catalogPricingKindFilter => 'Listing type';

  @override
  String get catalogPricingAllKinds => 'All listing types';

  @override
  String get catalogPricingKindProduct => 'Product';

  @override
  String get catalogPricingKindService => 'Service';

  @override
  String get catalogPricingStatusFilter => 'Status';

  @override
  String get catalogPricingAllStatuses => 'All statuses';

  @override
  String get catalogPricingStatusDraft => 'Draft';

  @override
  String get catalogPricingStatusActive => 'Active';

  @override
  String get catalogPricingStatusArchived => 'Archived';

  @override
  String catalogPricingVariantLabel(String name) {
    return 'Variant: $name';
  }

  @override
  String catalogPricingBranchLabel(String name) {
    return 'Branch: $name';
  }

  @override
  String catalogPricingAmountLabel(String amount) {
    return 'Amount: $amount';
  }

  @override
  String catalogPricingEffectiveIntervalLabel(String from, String until) {
    return 'Effective: $from → $until';
  }

  @override
  String get catalogPricingOpenEnded => 'open-ended';

  @override
  String catalogPricingRevisionLabel(int revision) {
    return 'Revision: $revision';
  }

  @override
  String catalogPricingEffectivePreviewLine(String result) {
    return 'Effective price at preview time: $result';
  }

  @override
  String catalogPricingEffectiveFound(String amount) {
    return '$amount';
  }

  @override
  String get catalogPricingEffectiveNotFound => 'No matching active price';

  @override
  String get catalogPricingEffectiveAmbiguous =>
      'Ambiguous — multiple active prices match';

  @override
  String get catalogPricingEditAction => 'Edit draft';

  @override
  String get catalogPricingActivateAction => 'Activate';

  @override
  String get catalogPricingArchiveAction => 'Archive';

  @override
  String get catalogPricingShowHistoryAction => 'Show history';

  @override
  String get catalogPricingHideHistoryAction => 'Hide history';

  @override
  String get catalogPricingHistoryEmpty =>
      'No price history in this preview session yet.';

  @override
  String catalogPricingHistoryLine(String action, String before, String after) {
    return '$action: $before → $after';
  }

  @override
  String get catalogPricingPreviewTitle => 'Effective price preview';

  @override
  String get catalogPricingPreviewBody =>
      'Pick a demo as-of date to evaluate which active rule applies.';

  @override
  String catalogPricingPreviewAsOfLabel(String date) {
    return 'As of: $date';
  }

  @override
  String get catalogPricingPreviewHint =>
      'Resolver uses active rules only; variant-specific prices override base listing prices.';

  @override
  String get catalogPricingCreateTitle => 'New price rule';

  @override
  String get catalogPricingEditTitle => 'Edit draft price';

  @override
  String get catalogPricingVariantOptional => 'Variant (optional)';

  @override
  String get catalogPricingBaseListingPrice => 'Base listing (no variant)';

  @override
  String get catalogPricingAmountField => 'Amount (whole UZS som)';

  @override
  String get catalogPricingEffectiveFromField =>
      'Effective from (YYYY-MM-DD UTC)';

  @override
  String get catalogPricingEffectiveUntilField =>
      'Effective until (optional, YYYY-MM-DD UTC)';

  @override
  String get catalogPricingCurrencyHint =>
      'Currency: UZS (whole som, no fractional conversion).';

  @override
  String get catalogPricingCancelAction => 'Cancel';

  @override
  String get catalogPricingSaveAction => 'Save';

  @override
  String get catalogPricingScopeRequired => 'Select branch and listing.';

  @override
  String get catalogPricingAmountInvalid =>
      'Enter a valid non-negative whole amount.';

  @override
  String get catalogPricingDateInvalid => 'Enter dates as YYYY-MM-DD.';

  @override
  String get catalogPricingActiveImmutable =>
      'Active prices cannot be edited silently. Create a new revision draft instead.';

  @override
  String get catalogPricingSaveFailed => 'Could not save. Check your entries.';

  @override
  String get catalogPricingEffectiveRangeInvalid =>
      'Effective until must be after effective from.';

  @override
  String get catalogPricingActivateOverlapError =>
      'Cannot activate: another active price overlaps this interval for the same target.';

  @override
  String get catalogDiscountSectionTitle => 'Discount rules (preview)';

  @override
  String get catalogDiscountSectionBody =>
      'Illustrative discount rules on top of catalog base prices — not connected to live checkout.';

  @override
  String get catalogDiscountListTitle => 'Discounts';

  @override
  String get catalogDiscountDemoDisclaimer =>
      'Illustrative discounts only — not connected to live checkout.';

  @override
  String get catalogDiscountAddAction => 'Add discount rule';

  @override
  String get catalogDiscountEmptyBody =>
      'No discount rules match your filters.';

  @override
  String get catalogDiscountBranchFilter => 'Branch';

  @override
  String get catalogDiscountAllBranches => 'All branches';

  @override
  String get catalogDiscountScopeFilter => 'Target scope';

  @override
  String get catalogDiscountAllScopes => 'All scopes';

  @override
  String get catalogDiscountScopeBusinessWide => 'Business-wide';

  @override
  String get catalogDiscountScopeProduct => 'Product';

  @override
  String get catalogDiscountScopeService => 'Service';

  @override
  String get catalogDiscountStatusFilter => 'Status';

  @override
  String get catalogDiscountAllStatuses => 'All statuses';

  @override
  String get catalogDiscountTypeFilter => 'Discount type';

  @override
  String get catalogDiscountTypePercentage => 'Percentage';

  @override
  String get catalogDiscountTypeFixed => 'Fixed amount (UZS)';

  @override
  String catalogDiscountPercentLabel(int percent) {
    return '$percent% off';
  }

  @override
  String catalogDiscountFixedLabel(String amount) {
    return '$amount off';
  }

  @override
  String catalogDiscountMinBasketLabel(String amount) {
    return 'Minimum basket: $amount';
  }

  @override
  String catalogDiscountPriorityLabel(int priority) {
    return 'Priority: $priority';
  }

  @override
  String get catalogDiscountEditAction => 'Edit draft';

  @override
  String get catalogDiscountActivateAction => 'Activate';

  @override
  String get catalogDiscountArchiveAction => 'Archive';

  @override
  String get catalogDiscountShowHistoryAction => 'Show history';

  @override
  String get catalogDiscountHideHistoryAction => 'Hide history';

  @override
  String get catalogDiscountHistoryEmpty =>
      'No discount history in this preview session yet.';

  @override
  String catalogDiscountHistoryLine(
    String action,
    String before,
    String after,
  ) {
    return '$action: rev $before → $after';
  }

  @override
  String get catalogDiscountPreviewTitle => 'Illustrative price after discount';

  @override
  String get catalogDiscountPreviewListingKind => 'Preview listing type';

  @override
  String get catalogDiscountPreviewListing => 'Preview listing';

  @override
  String get catalogDiscountPreviewSubtotal =>
      'Qualifying subtotal (optional, UZS)';

  @override
  String get catalogDiscountPreviewNoBasePrice =>
      'No active base price for this preview target.';

  @override
  String get catalogDiscountPreviewNoDiscount =>
      'Could not compute discount preview.';

  @override
  String catalogDiscountPreviewApplied(
    String base,
    String discount,
    String finalAmount,
  ) {
    return 'Base $base · discount −$discount · final $finalAmount';
  }

  @override
  String get catalogDiscountPreviewNotApplied =>
      'No eligible discount rule applies.';

  @override
  String get catalogDiscountPreviewAmbiguous =>
      'Ambiguous — multiple rules share top priority.';

  @override
  String get catalogDiscountCreateTitle => 'New discount rule';

  @override
  String get catalogDiscountEditTitle => 'Edit draft discount';

  @override
  String get catalogDiscountBasisPointsField => 'Basis points (1000 = 10%)';

  @override
  String get catalogDiscountFixedAmountField => 'Fixed discount (whole UZS)';

  @override
  String get catalogDiscountMinBasketField => 'Minimum basket (optional, UZS)';

  @override
  String get catalogDiscountPriorityField => 'Priority (higher wins)';

  @override
  String get catalogDiscountScopeRequired => 'Select branch and target.';

  @override
  String get catalogDiscountValueInvalid =>
      'Enter a valid discount value and priority.';

  @override
  String get catalogDiscountActiveImmutable =>
      'Active rules cannot be edited silently. Create a revision draft instead.';

  @override
  String get catalogDiscountSaveFailed => 'Could not save. Check your entries.';

  @override
  String get catalogDiscountActivateOverlapError =>
      'Cannot activate: another active rule overlaps this interval for the same target.';

  @override
  String get catalogPromoSectionTitle => 'Promo codes (preview)';

  @override
  String get catalogPromoSectionBody =>
      'Illustrative promo codes and eligibility preview — not connected to live checkout.';

  @override
  String get catalogPromoListTitle => 'Promo codes';

  @override
  String get catalogPromoDemoDisclaimer =>
      'Promo-code preview only — no live redemption or checkout.';

  @override
  String get catalogPromoAddAction => 'Add promo code';

  @override
  String get catalogPromoEmptyBody => 'No promo codes match your filters.';

  @override
  String get catalogPromoBranchFilter => 'Branch';

  @override
  String get catalogPromoAllBranches => 'All branches';

  @override
  String get catalogPromoStatusFilter => 'Status';

  @override
  String get catalogPromoAllStatuses => 'All statuses';

  @override
  String get catalogPromoPreviewTitle => 'Promo eligibility preview';

  @override
  String get catalogPromoPreviewCode => 'Enter promo code';

  @override
  String get catalogPromoPreviewCustomer =>
      'Demo customer reference (optional)';

  @override
  String catalogPromoPreviewApplied(
    String base,
    String discount,
    String finalAmount,
  ) {
    return 'Base $base · discount −$discount · final $finalAmount';
  }

  @override
  String catalogPromoUsageSnapshotLine(int total, int customer) {
    return 'Usage snapshot: $total total · $customer for this customer (preview only)';
  }

  @override
  String catalogPromoLinkedDiscountLabel(String id) {
    return 'Linked discount: $id';
  }

  @override
  String catalogPromoMaxTotalUsesLabel(int count) {
    return 'Max total uses: $count';
  }

  @override
  String catalogPromoMaxCustomerUsesLabel(int count) {
    return 'Max uses per customer: $count';
  }

  @override
  String get catalogPromoEditAction => 'Edit draft';

  @override
  String get catalogPromoActivateAction => 'Activate';

  @override
  String get catalogPromoArchiveAction => 'Archive';

  @override
  String get catalogPromoShowHistoryAction => 'Show history';

  @override
  String get catalogPromoShowUsageAction => 'Show usage';

  @override
  String catalogPromoUsageLine(String customer, String redemption) {
    return 'Customer $customer · redemption $redemption';
  }

  @override
  String get catalogPromoCreateTitle => 'New promo code';

  @override
  String get catalogPromoEditTitle => 'Edit draft promo';

  @override
  String get catalogPromoCodeField => 'Promo code';

  @override
  String get catalogPromoMinBasketField => 'Minimum basket (optional, UZS)';

  @override
  String get catalogPromoMaxTotalUsesField => 'Max total uses (optional)';

  @override
  String get catalogPromoMaxCustomerUsesField =>
      'Max uses per customer (optional)';

  @override
  String get catalogPromoActivateDiscountError =>
      'Cannot activate: linked discount is inactive or intervals do not overlap.';

  @override
  String get catalogPromoSaveFailed => 'Could not save. Check your entries.';

  @override
  String get catalogPromoActiveImmutable =>
      'Active promo codes cannot be edited silently.';

  @override
  String get catalogPromoEligibilityEligible =>
      'Eligible — linked discount applies.';

  @override
  String get catalogPromoEligibilityInvalidCode =>
      'Invalid or unknown promo code.';

  @override
  String get catalogPromoEligibilityInactive => 'Promo code is not active.';

  @override
  String get catalogPromoEligibilityNotYetValid =>
      'Promo code is not valid yet.';

  @override
  String get catalogPromoEligibilityExpired => 'Promo code has expired.';

  @override
  String get catalogPromoEligibilityScopeMismatch =>
      'Promo code does not apply to this branch or listing.';

  @override
  String get catalogPromoEligibilityDiscountUnavailable =>
      'Linked discount rule is unavailable.';

  @override
  String get catalogPromoEligibilityMinimumBasket =>
      'Minimum basket requirement not met.';

  @override
  String get catalogPromoEligibilityTotalLimit => 'Total usage limit reached.';

  @override
  String get catalogPromoEligibilityCustomerLimit =>
      'Customer usage limit reached.';

  @override
  String get catalogPromoEligibilityNoApplicableDiscount =>
      'Linked discount does not apply to this listing.';

  @override
  String get catalogPromoEligibilityBasePriceRequired =>
      'Base price is required for preview.';

  @override
  String get catalogCommercialFeeSectionTitle => 'Commercial fees (preview)';

  @override
  String get catalogCommercialFeeSectionBody =>
      'Illustrative platform, service, delivery and commission rules — not settlement.';

  @override
  String get catalogCommercialFeeListTitle => 'Commercial fees';

  @override
  String get catalogCommercialFeeDemoDisclaimer =>
      'Illustrative commercial fees only — not connected to live checkout or settlement.';

  @override
  String get catalogCommercialFeeAddAction => 'Add fee rule';

  @override
  String get catalogCommercialFeeEmptyBody =>
      'No fee rules match your filters.';

  @override
  String get catalogCommercialFeeTypeFilter => 'Fee type';

  @override
  String get catalogCommercialFeeAllTypes => 'All fee types';

  @override
  String get catalogCommercialFeeStatusFilter => 'Status';

  @override
  String get catalogCommercialFeeAllStatuses => 'All statuses';

  @override
  String get catalogCommercialFeeBranchFilter => 'Branch';

  @override
  String get catalogCommercialFeeAllBranches => 'All branches';

  @override
  String get catalogCommercialFeeTypePlatform => 'Platform fee';

  @override
  String get catalogCommercialFeeTypeService => 'Service fee';

  @override
  String get catalogCommercialFeeTypeDelivery => 'Delivery fee';

  @override
  String get catalogCommercialFeeTypeCommission => 'Commission';

  @override
  String get catalogCommercialFeeBearerCustomer => 'Customer';

  @override
  String get catalogCommercialFeeBearerBusiness => 'Business';

  @override
  String get catalogCommercialFeeBearerPlatform => 'Platform accounting';

  @override
  String get catalogCommercialFeeCalcFixed => 'Fixed amount (UZS)';

  @override
  String get catalogCommercialFeeCalcPercent => 'Percentage';

  @override
  String get catalogCommercialFeeBasisListing => 'Listing base';

  @override
  String get catalogCommercialFeeBasisService => 'Service amount';

  @override
  String get catalogCommercialFeeBasisDelivery => 'Delivery basis';

  @override
  String get catalogCommercialFeeBasisCommission => 'Commission basis';

  @override
  String catalogCommercialFeePriorityLabel(int priority) {
    return 'Priority: $priority';
  }

  @override
  String get catalogCommercialFeeEditAction => 'Edit draft';

  @override
  String get catalogCommercialFeeActivateAction => 'Activate';

  @override
  String get catalogCommercialFeeArchiveAction => 'Archive';

  @override
  String get catalogCommercialFeeShowHistoryAction => 'Show history';

  @override
  String get catalogCommercialFeeHideHistoryAction => 'Hide history';

  @override
  String get catalogCommercialFeePreviewTitle => 'Fee preview';

  @override
  String get catalogCommercialFeePreviewListingBase => 'Listing base (UZS)';

  @override
  String get catalogCommercialFeePreviewService => 'Service amount (UZS)';

  @override
  String get catalogCommercialFeePreviewDelivery => 'Delivery basis (UZS)';

  @override
  String get catalogCommercialFeePreviewCommission => 'Commission basis (UZS)';

  @override
  String catalogCommercialFeePreviewLine(
    String type,
    String bearer,
    String basis,
    String fee,
  ) {
    return '$type · $bearer · basis $basis · fee $fee';
  }

  @override
  String catalogCommercialFeePreviewBasisMissing(String type, String bearer) {
    return '$type ($bearer): basis not provided.';
  }

  @override
  String catalogCommercialFeePreviewAmbiguous(String types) {
    return 'Ambiguous fee selection for: $types';
  }

  @override
  String catalogCommercialFeePreviewTotal(String amount) {
    return 'Illustrative fee total: $amount';
  }

  @override
  String get catalogCommercialFeeCreateTitle => 'New fee rule';

  @override
  String get catalogCommercialFeeEditTitle => 'Edit draft fee rule';

  @override
  String get catalogCommercialFeeFixedField => 'Fixed amount (UZS)';

  @override
  String get catalogCommercialFeeBasisPointsField => 'Basis points (500 = 5%)';

  @override
  String get catalogCommercialFeePriorityField => 'Priority';

  @override
  String get catalogCommercialFeeSaveFailed =>
      'Could not save. Check your entries.';

  @override
  String get catalogCommercialFeeActiveImmutable =>
      'Active fee rules cannot be edited silently.';

  @override
  String get catalogCommercialFeeActivateOverlapError =>
      'Cannot activate: another active rule overlaps this interval for the same scope.';

  @override
  String get businessCenterFulfillmentTitle => 'Fulfillment settings';

  @override
  String get businessCenterFulfillmentBody =>
      'Configure supported delivery, pickup and on-site service modes (preview).';

  @override
  String get businessFulfillmentListTitle => 'Fulfillment';

  @override
  String get businessFulfillmentDemoDisclaimer =>
      'Demo fulfillment settings — not connected to live orders or delivery.';

  @override
  String get businessFulfillmentAddAction => 'Add configuration';

  @override
  String get businessFulfillmentEmptyBody =>
      'No fulfillment configurations match your filters.';

  @override
  String get businessFulfillmentBranchFilter => 'Branch';

  @override
  String get businessFulfillmentAllBranches => 'All branches';

  @override
  String get businessFulfillmentTypeFilter => 'Fulfillment type';

  @override
  String get businessFulfillmentAllTypes => 'All types';

  @override
  String get businessFulfillmentStatusFilter => 'Status';

  @override
  String get businessFulfillmentAllStatuses => 'All statuses';

  @override
  String get businessFulfillmentTypeDelivery => 'Delivery';

  @override
  String get businessFulfillmentTypePickup => 'Pickup';

  @override
  String get businessFulfillmentTypeServiceAtLocation => 'Service at location';

  @override
  String get businessFulfillmentScopeBusinessWide => 'Business-wide';

  @override
  String get businessFulfillmentScopeProduct => 'Product listing';

  @override
  String get businessFulfillmentScopeService => 'Service listing';

  @override
  String businessFulfillmentTypesLabel(String modes) {
    return 'Supported modes: $modes';
  }

  @override
  String get businessFulfillmentPreviewTitle => 'Modes preview';

  @override
  String get businessFulfillmentPreviewEmpty => 'No modes selected';

  @override
  String businessFulfillmentPreviewSelected(String modes) {
    return 'Selected configuration supports: $modes';
  }

  @override
  String get businessFulfillmentEditAction => 'Edit draft';

  @override
  String get businessFulfillmentActivateAction => 'Activate';

  @override
  String get businessFulfillmentArchiveAction => 'Archive';

  @override
  String get businessFulfillmentShowHistoryAction => 'Show history';

  @override
  String get businessFulfillmentHideHistoryAction => 'Hide history';

  @override
  String get businessFulfillmentCreateTitle => 'New fulfillment configuration';

  @override
  String get businessFulfillmentEditTitle => 'Edit draft configuration';

  @override
  String get businessFulfillmentListingIdField =>
      'Listing ID (product or service)';

  @override
  String get businessFulfillmentTypesField => 'Supported fulfillment modes';

  @override
  String get businessFulfillmentSaveFailed =>
      'Could not save. Check your entries.';

  @override
  String get businessFulfillmentActivateConflictError =>
      'Another active configuration already exists for this branch and scope.';

  @override
  String get businessFulfillmentSelectAtLeastOneType =>
      'Select at least one fulfillment mode.';

  @override
  String get businessFulfillmentDeliveryTasksLink => 'Open delivery tasks';

  @override
  String get businessFulfillmentDeliveryTasksBody =>
      'Manage demo delivery task lifecycle separately from order status.';

  @override
  String get businessDeliveryTaskListTitle => 'Delivery tasks';

  @override
  String get businessDeliveryTaskDemoDisclaimer =>
      'Demo delivery tasks only — not connected to live orders, couriers or tracking.';

  @override
  String get businessDeliveryTaskEmptyBody =>
      'No delivery tasks match your filters.';

  @override
  String get businessDeliveryTaskBranchFilter => 'Branch';

  @override
  String get businessDeliveryTaskAllBranches => 'All branches';

  @override
  String get businessDeliveryTaskStatusFilter => 'Status';

  @override
  String get businessDeliveryTaskAllStatuses => 'All statuses';

  @override
  String get businessDeliveryTaskStatusCreated => 'Created';

  @override
  String get businessDeliveryTaskStatusReadyForPickup => 'Ready for pickup';

  @override
  String get businessDeliveryTaskStatusAssigned => 'Assigned (demo)';

  @override
  String get businessDeliveryTaskStatusPickedUp => 'Picked up';

  @override
  String get businessDeliveryTaskStatusInTransit => 'In transit';

  @override
  String get businessDeliveryTaskStatusDelivered => 'Delivered';

  @override
  String get businessDeliveryTaskStatusFailed => 'Failed';

  @override
  String get businessDeliveryTaskStatusCancelled => 'Cancelled';

  @override
  String businessDeliveryTaskBranchLabel(String name) {
    return 'Branch: $name';
  }

  @override
  String businessDeliveryTaskStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String businessDeliveryTaskPickupLabel(String label) {
    return 'Pickup: $label';
  }

  @override
  String businessDeliveryTaskDropOffLabel(String label) {
    return 'Drop-off: $label';
  }

  @override
  String businessDeliveryTaskAssignmentLabel(String ref) {
    return 'Demo assignment: $ref';
  }

  @override
  String businessDeliveryTaskFailureLine(String reason) {
    return 'Failure reason: $reason';
  }

  @override
  String businessDeliveryTaskUpdatedAt(String timestamp) {
    return 'Updated: $timestamp';
  }

  @override
  String get businessDeliveryTaskActionReadyForPickup =>
      'Mark ready for pickup';

  @override
  String get businessDeliveryTaskActionAssignDemo => 'Assign (demo)';

  @override
  String get businessDeliveryTaskActionConfirmPickup => 'Confirm pickup';

  @override
  String get businessDeliveryTaskActionMarkInTransit => 'Mark in transit';

  @override
  String get businessDeliveryTaskActionMarkDelivered => 'Mark delivered';

  @override
  String get businessDeliveryTaskActionMarkFailed => 'Mark failed';

  @override
  String get businessDeliveryTaskActionCancel => 'Cancel task';

  @override
  String get businessDeliveryTaskShowHistoryAction => 'Show history';

  @override
  String get businessDeliveryTaskHideHistoryAction => 'Hide history';

  @override
  String businessDeliveryTaskHistoryLine(
    String from,
    String to,
    String timestamp,
  ) {
    return '$from → $to at $timestamp';
  }

  @override
  String get businessDeliveryTaskFailureDialogTitle =>
      'Delivery failure reason';

  @override
  String get businessDeliveryTaskFailureReasonLabel => 'Reason (demo only)';

  @override
  String get businessDeliveryTaskFailureDialogCancel => 'Cancel';

  @override
  String get businessDeliveryTaskFailureDialogConfirm => 'Confirm failure';

  @override
  String get businessDeliveryTaskFailureReasonInvalid =>
      'Enter a failure reason to continue.';

  @override
  String get businessDeliveryTaskTransitionInvalid =>
      'That status change is not allowed for this task.';

  @override
  String get businessDeliveryTaskTransitionSaveError =>
      'Could not save the status change. Try again.';

  @override
  String get businessDeliveryExceptionDemoDisclaimer =>
      'Demo delivery exceptions — operational notes only, not the same as task failed status.';

  @override
  String get businessDeliveryProofDemoDisclaimer =>
      'Demo proof only — no real photo upload, OTP verification or signature storage.';

  @override
  String get businessDeliveryExceptionSectionTitle => 'Delivery exceptions';

  @override
  String get businessDeliveryProofSectionTitle => 'Proof of delivery';

  @override
  String get businessDeliveryExceptionAddAction => 'Log exception';

  @override
  String get businessDeliveryProofAddAction => 'Add demo proof';

  @override
  String get businessDeliveryExceptionEmptyForTask =>
      'No exceptions logged for this task.';

  @override
  String get businessDeliveryProofEmptyForTask =>
      'No proof records for this task.';

  @override
  String get businessDeliveryExceptionCategoryRecipientUnavailable =>
      'Recipient unavailable';

  @override
  String get businessDeliveryExceptionCategoryAddressIssue =>
      'Address or location issue';

  @override
  String get businessDeliveryExceptionCategoryAccessBlocked => 'Access blocked';

  @override
  String get businessDeliveryExceptionCategoryDeliveryDelayed =>
      'Delivery delayed';

  @override
  String get businessDeliveryExceptionCategoryItemIssue =>
      'Item or package issue';

  @override
  String get businessDeliveryExceptionCategoryOther => 'Other';

  @override
  String get businessDeliveryExceptionStatusOpen => 'Open';

  @override
  String get businessDeliveryExceptionStatusResolved => 'Resolved';

  @override
  String get businessDeliveryExceptionStatusDismissed => 'Dismissed';

  @override
  String get businessDeliveryExceptionSeverityLow => 'Low';

  @override
  String get businessDeliveryExceptionSeverityMedium => 'Medium';

  @override
  String get businessDeliveryExceptionSeverityHigh => 'High';

  @override
  String businessDeliveryExceptionLine(
    String category,
    String status,
    String reason,
  ) {
    return '$category · $status · $reason';
  }

  @override
  String businessDeliveryProofLine(
    String method,
    String status,
    String reference,
  ) {
    return '$method · $status · $reference';
  }

  @override
  String get businessDeliveryExceptionResolveAction => 'Resolve';

  @override
  String get businessDeliveryExceptionDismissAction => 'Dismiss';

  @override
  String get businessDeliveryExceptionReopenAction => 'Reopen';

  @override
  String get businessDeliveryProofVerifyDemoAction => 'Demo verify';

  @override
  String get businessDeliveryProofRejectDemoAction => 'Demo reject';

  @override
  String get businessDeliveryExceptionCreateTitle => 'Log delivery exception';

  @override
  String get businessDeliveryExceptionReasonField =>
      'Reason (non-PII demo text)';

  @override
  String get businessDeliveryExceptionCategoryField => 'Category';

  @override
  String get businessDeliveryExceptionResolveTitle => 'Resolve exception';

  @override
  String get businessDeliveryExceptionResolutionField => 'Resolution note';

  @override
  String get businessDeliveryProofCreateTitle => 'Add demo proof';

  @override
  String get businessDeliveryProofMethodField => 'Proof method';

  @override
  String get businessDeliveryProofEvidenceField => 'Demo evidence reference';

  @override
  String get businessDeliveryProofDescriptionField => 'Description';

  @override
  String get businessDeliveryProofVerifyTitle => 'Demo verification';

  @override
  String get businessDeliveryProofVerificationReasonField =>
      'Verification note (demo)';

  @override
  String get businessDeliveryDialogCancel => 'Cancel';

  @override
  String get businessDeliveryDialogSave => 'Save';

  @override
  String get businessDeliveryDialogConfirm => 'Confirm';

  @override
  String get businessDeliveryExceptionSaveError =>
      'Could not save exception. Try again.';

  @override
  String get businessDeliveryProofSaveError =>
      'Could not save proof. Try again.';

  @override
  String get businessDeliveryExceptionValidationError =>
      'Check exception fields and try again.';

  @override
  String get businessDeliveryProofValidationError =>
      'Check proof fields — use demo references only.';

  @override
  String get businessDeliveryProofMethodPhoto => 'Photo (demo reference)';

  @override
  String get businessDeliveryProofMethodRecipientOtp => 'Recipient OTP (demo)';

  @override
  String get businessDeliveryProofMethodSignature => 'Signature (demo)';

  @override
  String get businessDeliveryProofMethodRecipientConfirmation =>
      'Recipient confirmation';

  @override
  String get businessDeliveryProofStatusPending => 'Pending';

  @override
  String get businessDeliveryProofStatusVerified => 'Verified (demo)';

  @override
  String get businessDeliveryProofStatusRejected => 'Rejected';

  @override
  String get businessDeliveryProofStatusSuperseded => 'Superseded';

  @override
  String get businessDeliveryExceptionHistoryAction => 'Exception history';

  @override
  String get businessDeliveryProofHistoryAction => 'Proof history';

  @override
  String get businessCenterReviewsTitle => 'Reviews & ratings';

  @override
  String get businessCenterReviewsBody =>
      'What buyers said about received orders, and your answers.';

  @override
  String get businessReviewListTitle => 'Reviews & ratings';

  @override
  String get businessReviewDemoDisclaimer =>
      'Demo reviews only — synthetic transaction evidence; no real customer reviews.';

  @override
  String get businessReviewDemoRatingNote =>
      'Demo rating summary — not this business’s production reputation score.';

  @override
  String get businessReviewCreateDemoAction => 'Create demo review';

  @override
  String get businessReviewSummaryTitle => 'Rating summary (published only)';

  @override
  String businessReviewSummaryAverage(String average) {
    return 'Average: $average';
  }

  @override
  String businessReviewSummaryCount(int count) {
    return 'Published reviews: $count';
  }

  @override
  String businessReviewDistributionLine(int stars, int count) {
    return '$stars★ — $count';
  }

  @override
  String get businessReviewBranchFilter => 'Branch';

  @override
  String get businessReviewAllBranches => 'All branches';

  @override
  String get businessReviewTargetTypeFilter => 'Target type';

  @override
  String get businessReviewAllTargetTypes => 'All target types';

  @override
  String get businessReviewStatusFilter => 'Status';

  @override
  String get businessReviewAllStatuses => 'All statuses';

  @override
  String get businessReviewTargetBusiness => 'Business';

  @override
  String get businessReviewTargetProduct => 'Product';

  @override
  String get businessReviewTargetService => 'Service';

  @override
  String get businessReviewTargetBusinessScope => 'Business scope';

  @override
  String get businessReviewStatusDraft => 'Draft';

  @override
  String get businessReviewStatusPendingModeration => 'Pending moderation';

  @override
  String get businessReviewStatusPublished => 'Published';

  @override
  String get businessReviewStatusRejected => 'Rejected';

  @override
  String get businessReviewStatusHidden => 'Hidden';

  @override
  String get businessReviewEmptyBody => 'No reviews match your filters.';

  @override
  String businessReviewCardLine(
    String target,
    String type,
    String rating,
    String status,
  ) {
    return '$target · $type · $rating★ · $status';
  }

  @override
  String businessReviewProvenanceLine(String evidence, String reviewer) {
    return 'Evidence: $evidence · Reviewer: $reviewer';
  }

  @override
  String get businessReviewSyntheticBadge =>
      'Synthetic demo review — not verified by a real transaction backend.';

  @override
  String get businessReviewHistoryAction => 'Show history';

  @override
  String businessReviewHistoryLine(String from, String to, String timestamp) {
    return '$from → $to at $timestamp';
  }

  @override
  String get businessReviewActionSubmitModeration => 'Submit for moderation';

  @override
  String get businessReviewActionPublish => 'Publish';

  @override
  String get businessReviewActionReject => 'Reject';

  @override
  String get businessReviewActionHide => 'Hide';

  @override
  String get businessReviewCreateDialogTitle => 'Create demo review';

  @override
  String get businessReviewSyntheticEvidenceNote =>
      'Uses synthetic transaction evidence only.';

  @override
  String get businessReviewTargetTypeField => 'Target type';

  @override
  String get businessReviewTargetIdField => 'Target ID';

  @override
  String get businessReviewRatingField => 'Rating (1–5)';

  @override
  String get businessReviewTitleField => 'Title (optional)';

  @override
  String get businessReviewTextField => 'Review text (optional)';

  @override
  String get businessReviewCheckEligibilityAction => 'Check eligibility';

  @override
  String get businessReviewDialogCancel => 'Cancel';

  @override
  String get businessReviewDialogSave => 'Save';

  @override
  String get businessReviewDialogConfirm => 'Confirm';

  @override
  String get businessReviewSaveError => 'Could not save review. Try again.';

  @override
  String get businessReviewCreateIneligible =>
      'Not eligible — check evidence, target and reviewer.';

  @override
  String get businessReviewValidationError =>
      'Check review fields and try again.';

  @override
  String get businessReviewModerationReasonTitle => 'Moderation note';

  @override
  String get businessReviewModerationReasonLabel => 'Reason (demo)';

  @override
  String get businessReviewEligibilityEligible =>
      'Eligible — synthetic completed transaction matches target.';

  @override
  String get businessReviewEligibilityEvidenceNotFound =>
      'Transaction evidence not found.';

  @override
  String get businessReviewEligibilityIncomplete =>
      'Transaction is not completed.';

  @override
  String get businessReviewEligibilityScopeMismatch =>
      'Business or branch scope does not match.';

  @override
  String get businessReviewEligibilityTargetMismatch =>
      'Evidence does not match target or reviewer.';

  @override
  String get businessReviewEligibilityDuplicate =>
      'A review already exists for this evidence and reviewer.';

  @override
  String get businessCenterComplaintsDisputesTitle => 'Complaints & disputes';

  @override
  String get businessCenterComplaintsDisputesBody =>
      'Demo case management with synthetic evidence (preview).';

  @override
  String get businessComplaintDisputeListTitle => 'Complaints & disputes';

  @override
  String get businessComplaintDisputeDemoDisclaimer =>
      'Demo complaints and disputes only — synthetic cases and evidence; no real customer cases.';

  @override
  String get businessComplaintDisputeDemoResolutionNote =>
      'Resolving a demo case is not an authoritative real-world decision.';

  @override
  String get businessComplaintTab => 'Complaints';

  @override
  String get businessDisputeTab => 'Disputes';

  @override
  String get businessComplaintCategoryFilter => 'Category';

  @override
  String get businessComplaintAllCategories => 'All categories';

  @override
  String get businessComplaintCategoryProductQuality => 'Product quality';

  @override
  String get businessComplaintCategoryServiceIssue => 'Service issue';

  @override
  String get businessComplaintCategoryBilling => 'Billing';

  @override
  String get businessComplaintCategoryDelivery => 'Delivery';

  @override
  String get businessComplaintCategoryOther => 'Other';

  @override
  String get businessComplaintStatusSubmitted => 'Submitted';

  @override
  String get businessComplaintStatusUnderReview => 'Under review';

  @override
  String get businessComplaintStatusResolved => 'Resolved';

  @override
  String get businessComplaintStatusDismissed => 'Dismissed';

  @override
  String get businessDisputeStatusFiled => 'Filed';

  @override
  String get businessDisputeStatusUnderReview => 'Under review';

  @override
  String get businessDisputeStatusResolvedBusiness => 'Resolved (business)';

  @override
  String get businessDisputeStatusResolvedReporter => 'Resolved (reporter)';

  @override
  String get businessDisputeStatusDismissed => 'Dismissed';

  @override
  String get businessComplaintEmptyBody => 'No complaints match your filters.';

  @override
  String get businessDisputeEmptyBody => 'No disputes match your filters.';

  @override
  String businessComplaintCardLine(
    String target,
    String category,
    String status,
  ) {
    return '$target · $category · $status';
  }

  @override
  String businessDisputeCardLine(String complaintId, String status) {
    return 'Complaint $complaintId · $status';
  }

  @override
  String businessComplaintEvidenceLine(String refs, String reporter) {
    return 'Evidence: $refs · Reporter: $reporter';
  }

  @override
  String businessComplaintLinkedDispute(String disputeId) {
    return 'Linked dispute: $disputeId';
  }

  @override
  String get businessComplaintNoDispute =>
      'No dispute filed for this complaint.';

  @override
  String get businessComplaintCreateDemoAction => 'Create demo complaint';

  @override
  String get businessDisputeCreateDemoAction => 'File demo dispute';

  @override
  String get businessComplaintActionBeginReview => 'Begin review';

  @override
  String get businessComplaintActionResolve => 'Resolve';

  @override
  String get businessComplaintActionDismiss => 'Dismiss';

  @override
  String get businessDisputeActionBeginReview => 'Begin review';

  @override
  String get businessDisputeActionResolveBusiness => 'Resolve for business';

  @override
  String get businessDisputeActionResolveReporter => 'Resolve for reporter';

  @override
  String get businessDisputeActionDismiss => 'Dismiss';

  @override
  String get businessComplaintHistoryAction => 'Show history';

  @override
  String get businessDisputeHistoryAction => 'Show history';

  @override
  String businessComplaintHistoryLine(
    String from,
    String to,
    String timestamp,
  ) {
    return '$from → $to at $timestamp';
  }

  @override
  String businessDisputeHistoryLine(String from, String to, String timestamp) {
    return '$from → $to at $timestamp';
  }

  @override
  String get businessComplaintSyntheticBadge =>
      'Synthetic demo case — not a real customer complaint.';

  @override
  String get businessComplaintClearFilters => 'Clear filters';

  @override
  String get businessComplaintSaveError =>
      'Could not save complaint. Try again.';

  @override
  String get businessDisputeSaveError => 'Could not save dispute. Try again.';

  @override
  String get businessDisputeDuplicateError =>
      'A dispute already exists for this complaint.';

  @override
  String get businessComplaintCreateDialogTitle => 'Create demo complaint';

  @override
  String get businessDisputeCreateDialogTitle => 'File demo dispute';

  @override
  String get businessComplaintDescriptionField => 'Description';

  @override
  String get businessDisputeSummaryField => 'Summary';

  @override
  String get businessComplaintSelectComplaintField => 'Complaint';

  @override
  String get businessComplaintSyntheticEvidenceNote =>
      'Uses synthetic evidence references only.';

  @override
  String get businessCenterReputationEventsTitle => 'Reputation events';

  @override
  String get businessCenterReputationEventsBody =>
      'Demo signal timeline from reviews, complaints and disputes (preview).';

  @override
  String get businessReputationEventsTitle => 'Reputation events';

  @override
  String get businessReputationEventsDemoDisclaimer =>
      'Demo reputation events only — synthetic signals; no production Trust Score is calculated.';

  @override
  String get businessReputationEventsInformationalNote =>
      'These records are informational audit signals, not automated trust decisions.';

  @override
  String get businessReputationEventSourceFilter => 'Source';

  @override
  String get businessReputationEventAllSources => 'All sources';

  @override
  String get businessReputationEventSourceReview => 'Review';

  @override
  String get businessReputationEventSourceComplaint => 'Complaint';

  @override
  String get businessReputationEventSourceDispute => 'Dispute';

  @override
  String get businessReputationEventTypeFilter => 'Event type';

  @override
  String get businessReputationEventAllTypes => 'All event types';

  @override
  String get businessReputationEventTypeReviewPublished => 'Review published';

  @override
  String get businessReputationEventTypeReviewRejected => 'Review rejected';

  @override
  String get businessReputationEventTypeReviewHidden => 'Review hidden';

  @override
  String get businessReputationEventTypeComplaintCreated => 'Complaint created';

  @override
  String get businessReputationEventTypeComplaintStatusChanged =>
      'Complaint status changed';

  @override
  String get businessReputationEventTypeDisputeOpened => 'Dispute opened';

  @override
  String get businessReputationEventTypeDisputeStatusChanged =>
      'Dispute status changed';

  @override
  String get businessReputationEventsEmptyBody =>
      'No reputation events match your filters.';

  @override
  String businessReputationEventCardLine(
    String type,
    String source,
    String sourceId,
  ) {
    return '$type · $source · $sourceId';
  }

  @override
  String businessReputationEventTargetLine(String targetType, String targetId) {
    return 'Target: $targetType · $targetId';
  }

  @override
  String businessReputationEventStatusLine(String from, String to) {
    return 'Status: $from → $to';
  }

  @override
  String businessReputationEventTimestampsLine(
    String occurred,
    String recorded,
  ) {
    return 'Occurred: $occurred · Recorded: $recorded';
  }

  @override
  String businessReputationEventProvenanceLine(String correlation) {
    return 'Correlation: $correlation';
  }

  @override
  String get businessReputationEventSyntheticBadge =>
      'Synthetic demo signal — not verified customer behavior.';

  @override
  String get notificationInboxTitle => 'Notifications';

  @override
  String get notificationInboxDemoDisclaimer =>
      'Demo notifications only — in-memory data; no real push, SMS or email is sent.';

  @override
  String notificationInboxUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String get notificationInboxOpenTooltip => 'Open notifications';

  @override
  String get notificationFilterAll => 'All';

  @override
  String get notificationFilterUnread => 'Unread';

  @override
  String get notificationCategoryFilter => 'Category';

  @override
  String get notificationCategoryAll => 'All categories';

  @override
  String get notificationClearFilters => 'Clear filters';

  @override
  String get notificationCategoryOrders => 'Orders';

  @override
  String get notificationCategoryBookings => 'Bookings';

  @override
  String get notificationCategoryDelivery => 'Delivery';

  @override
  String get notificationCategoryWalletPayments => 'Wallet & payments';

  @override
  String get notificationCategoryAiAlerts => 'AI alerts';

  @override
  String get notificationCategoryLocation => 'Location';

  @override
  String get notificationCategoryBusiness => 'Business';

  @override
  String get notificationCategoryTrustReviews => 'Trust & reviews';

  @override
  String get notificationCategorySecurity => 'Security';

  @override
  String get notificationCategoryPromotions => 'Promotions';

  @override
  String get notificationChannelInApp => 'In-app';

  @override
  String get notificationChannelPushPreview => 'Push (preview)';

  @override
  String get notificationChannelSmsPreview => 'SMS (preview)';

  @override
  String get notificationChannelEmailPreview => 'Email (preview)';

  @override
  String get notificationPriorityLow => 'Low';

  @override
  String get notificationPriorityNormal => 'Normal';

  @override
  String get notificationPriorityHigh => 'High';

  @override
  String get notificationPriorityUrgent => 'Urgent';

  @override
  String get notificationInboxEmptyBody =>
      'No notifications match your filters.';

  @override
  String get notificationMarkReadAction => 'Mark as read';

  @override
  String get notificationMarkAllReadAction => 'Mark all read';

  @override
  String get notificationMarkReadSuccess => 'Notification marked as read.';

  @override
  String get notificationMarkReadAlready => 'Notification was already read.';

  @override
  String get notificationMarkReadNotFound => 'Notification not found.';

  @override
  String get notificationMarkReadInvalid => 'Invalid notification identifier.';

  @override
  String get notificationMarkReadFailure =>
      'Could not mark notification as read.';

  @override
  String get notificationMarkAllReadSuccess =>
      'All notifications marked as read.';

  @override
  String get notificationMarkAllReadFailure =>
      'Could not mark all notifications as read.';

  @override
  String get notificationStatusUnread => 'Unread';

  @override
  String get notificationStatusRead => 'Read';

  @override
  String notificationCardMetaLine(
    String category,
    String timestamp,
    String status,
  ) {
    return '$category · $timestamp · $status';
  }

  @override
  String get notificationSyntheticBadge =>
      'Synthetic demo notification — not a real message.';

  @override
  String get notificationOpenLinkedRouteAction =>
      'Tap to open linked in-app screen';

  @override
  String get profileNotificationsTitle => 'Notifications';

  @override
  String profileNotificationsUnreadCount(int count) {
    return '$count unread in demo inbox';
  }

  @override
  String get notificationPreferencesTitle => 'Notification preferences';

  @override
  String get notificationPreferencesOpenTooltip => 'Notification preferences';

  @override
  String get notificationPreferencesDemoDisclaimer =>
      'Demo notification preferences only — settings are in memory; no real push, SMS or email delivery occurs.';

  @override
  String get notificationPreferencesInMemoryNote =>
      'Changes apply to this session only and are not synced to a backend.';

  @override
  String get notificationPreferencesCategoriesSection => 'Categories';

  @override
  String get notificationPreferencesChannelsSection => 'Channels';

  @override
  String get notificationChannelPreviewNote =>
      'Preview channel — not connected to a real provider.';

  @override
  String get notificationPromotionalConsentTitle =>
      'Marketing & promotions consent';

  @override
  String get notificationPromotionalConsentBody =>
      'Separate consent required for promotional notifications in addition to the promotions category toggle.';

  @override
  String get notificationQuietHoursSection => 'Quiet hours';

  @override
  String get notificationQuietHoursEnabled => 'Enable quiet hours';

  @override
  String get notificationQuietHoursLocalTimeNote =>
      'Uses local device time for this demo evaluator only.';

  @override
  String get notificationQuietHoursStart => 'Quiet hours start';

  @override
  String get notificationQuietHoursEnd => 'Quiet hours end';

  @override
  String get notificationPreferencesRestoreDefaults => 'Restore demo defaults';

  @override
  String get notificationPreferenceSaveSuccess => 'Preferences updated.';

  @override
  String get notificationPreferenceSaveInvalid =>
      'Could not save — invalid preference values.';

  @override
  String get notificationPreferenceSaveFailure =>
      'Could not save preferences. Try again.';

  @override
  String get notificationPreferenceRestoreSuccess =>
      'Demo preferences restored.';

  @override
  String get notificationEligibilityPreviewSection =>
      'Hypothetical delivery preview';

  @override
  String get notificationPreferencesPreviewChannel => 'Preview channel';

  @override
  String get notificationPreferencesPreviewPriority => 'Preview priority';

  @override
  String get notificationEligibilityPreviewTime => 'Evaluate at local time';

  @override
  String get notificationEligibilityPreviewAction => 'Evaluate eligibility';

  @override
  String get notificationEligibilityPreviewEligible =>
      'Eligible (hypothetical)';

  @override
  String get notificationEligibilityPreviewSuppressed =>
      'Suppressed (hypothetical)';

  @override
  String get notificationEligibilityReasonEligible =>
      'All configured rules allow delivery.';

  @override
  String get notificationEligibilityReasonCategoryDisabled =>
      'Category is disabled in preferences.';

  @override
  String get notificationEligibilityReasonChannelDisabled =>
      'Channel is disabled in preferences.';

  @override
  String get notificationEligibilityReasonPromoConsentDisabled =>
      'Promotional marketing consent is off.';

  @override
  String get notificationEligibilityReasonQuietHours =>
      'Blocked by quiet hours for non-critical notifications.';

  @override
  String get notificationEligibilityReasonInvalid =>
      'Invalid preview scenario.';

  @override
  String get notificationDispatchDiagnosticsTitle => 'Dispatch diagnostics';

  @override
  String get notificationDispatchDiagnosticsOpenTooltip =>
      'Open dispatch diagnostics';

  @override
  String get notificationDispatchDemoDisclaimer =>
      'Demo dispatch only — channel results are simulated; no real Push, SMS or email is sent.';

  @override
  String get notificationDispatchScenariosSection =>
      'Synthetic dispatch scenarios';

  @override
  String get notificationDispatchScenarioOrderMidday =>
      'Order (midday, in-app)';

  @override
  String get notificationDispatchScenarioOrderQuiet => 'Order (quiet hours)';

  @override
  String get notificationDispatchScenarioPromotion =>
      'Promotion (consent check)';

  @override
  String get notificationDispatchScenarioSecurityQuiet =>
      'Security (quiet hours bypass)';

  @override
  String get notificationDispatchLastResultTitle => 'Latest dispatch result';

  @override
  String get notificationDispatchOutcomeFilter => 'Outcome';

  @override
  String get notificationDispatchFilterAll => 'All';

  @override
  String get notificationDispatchAuditSection => 'Delivery audit trail';

  @override
  String get notificationDispatchAuditEmpty => 'No dispatch audit records yet.';

  @override
  String notificationDispatchAuditMetaLine(
    String outcome,
    String category,
    String channel,
    String timestamp,
  ) {
    return '$outcome · $category · $channel · $timestamp';
  }

  @override
  String notificationDispatchInboxLinkLine(String notificationId) {
    return 'Inbox notification: $notificationId';
  }

  @override
  String get notificationDispatchOutcomeDeliveredInbox =>
      'Delivered to in-app inbox';

  @override
  String get notificationDispatchOutcomeSimulatedChannel =>
      'Simulated channel delivery';

  @override
  String get notificationDispatchOutcomeSuppressed => 'Suppressed by policy';

  @override
  String get notificationDispatchOutcomeDuplicate =>
      'Duplicate idempotency reference';

  @override
  String get notificationDispatchOutcomeValidationFailed => 'Validation failed';

  @override
  String get notificationDispatchOutcomeChannelFailure =>
      'Simulated channel failure';

  @override
  String get notificationDispatchOutcomeInboxFailure => 'Inbox persist failed';

  @override
  String get notificationDispatchOutcomeCoordinatorFailure =>
      'Dispatch coordinator failure';

  @override
  String get notificationDispatchSourceDiagnostics => 'Diagnostics';

  @override
  String get notificationDispatchSourceOrderScenario => 'Order scenario';

  @override
  String get notificationDispatchSourcePromotionScenario =>
      'Promotion scenario';

  @override
  String get notificationDispatchSourceSecurityScenario => 'Security scenario';

  @override
  String get notificationDispatchSourceTemplatePreview => 'Template preview';

  @override
  String get notificationDispatchTemplatesSection =>
      'Template-driven dispatch (demo)';

  @override
  String get notificationDispatchTemplateSimulateAction =>
      'Simulate dispatch with rendered template';

  @override
  String get notificationDispatchTemplateRenderFailed =>
      'Template render failed — dispatch was not run.';

  @override
  String get notificationTemplatesTitle => 'Notification templates';

  @override
  String get notificationTemplatesDemoDisclaimer =>
      'Demo notification templates only — previews are synthetic; no real messages are sent.';

  @override
  String get notificationTemplatesFiltersSection => 'Filters';

  @override
  String get notificationTemplatesClearFilters => 'Clear filters';

  @override
  String get notificationTemplatesLocaleSection => 'Preview locale';

  @override
  String notificationTemplatesLocaleFallbackLine(
    String requested,
    String resolved,
  ) {
    return 'Requested $requested — using fallback $resolved.';
  }

  @override
  String notificationTemplatesLocaleExactLine(String locale) {
    return 'Using locale $locale (no fallback).';
  }

  @override
  String get notificationTemplatesCatalogSection =>
      'Synthetic template catalog';

  @override
  String get notificationTemplatesEmpty =>
      'No templates match the current filters.';

  @override
  String get notificationTemplatesPreviewSection =>
      'Rendered preview (demo variables)';

  @override
  String notificationTemplatesMetaLine(
    String category,
    String channel,
    String status,
    String locale,
  ) {
    return '$category · $channel · $status · $locale';
  }

  @override
  String get notificationTemplateStatusFilter => 'Template status';

  @override
  String get notificationTemplateStatusDraft => 'Draft';

  @override
  String get notificationTemplateStatusActive => 'Active';

  @override
  String get notificationTemplateStatusArchived => 'Archived';

  @override
  String get notificationTemplateLocaleEnglish => 'English';

  @override
  String get notificationTemplateLocaleRussian => 'Russian';

  @override
  String get notificationTemplateLocaleUzbek => 'Uzbek';

  @override
  String get notificationTemplateErrorInactive =>
      'Template is not active — preview and dispatch are blocked.';

  @override
  String notificationTemplateErrorMissingVariables(String names) {
    return 'Missing required variables: $names.';
  }

  @override
  String get notificationTemplateErrorUndeclaredPlaceholder =>
      'Template contains undeclared placeholders.';

  @override
  String get notificationTemplateErrorMalformedPlaceholder =>
      'Malformed placeholder syntax.';

  @override
  String get notificationTemplateErrorSensitiveValue =>
      'Variable value looks sensitive and was rejected for preview.';

  @override
  String get notificationTemplateErrorUnresolvedPlaceholder =>
      'Rendered text still contains unresolved placeholders.';

  @override
  String get notificationTemplateErrorIncompatibleChannel =>
      'Category and channel combination is not allowed for this template.';

  @override
  String get notificationTemplateErrorGeneric => 'Template render failed.';

  @override
  String get businessCenterNotificationTemplatesTitle =>
      'Notification templates';

  @override
  String get businessCenterNotificationTemplatesBody =>
      'Preview localized synthetic message templates (demo).';

  @override
  String get systemMessagesFeedTitle => 'System messages';

  @override
  String get systemMessagesDemoDisclaimer =>
      'Demo system messages only — synthetic announcements; not official or live service notices.';

  @override
  String get systemMessagesOpenTooltip => 'Open system messages';

  @override
  String get systemMessagesFeedEmpty =>
      'No published announcements are visible right now.';

  @override
  String systemMessageUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String get systemMessageCategoryFilter => 'Message category';

  @override
  String get systemMessageCategoryGeneral => 'General announcement';

  @override
  String get systemMessageCategoryMaintenance => 'Maintenance notice';

  @override
  String get systemMessageCategoryServiceUpdate => 'Service update';

  @override
  String get systemMessageCategoryPolicy => 'Policy information';

  @override
  String get systemMessageLifecycleDraft => 'Draft';

  @override
  String get systemMessageLifecyclePublished => 'Published';

  @override
  String get systemMessageLifecycleWithdrawn => 'Withdrawn';

  @override
  String get systemMessageLifecycleArchived => 'Archived';

  @override
  String get systemMessageMarkReadAction => 'Mark as read';

  @override
  String get systemMessageMarkAllReadAction => 'Mark all as read';

  @override
  String get systemMessageMarkReadSuccess => 'Message marked as read.';

  @override
  String get systemMessageMarkReadAlready => 'Message was already read.';

  @override
  String get systemMessageMarkAllReadSuccess =>
      'All visible messages marked as read.';

  @override
  String get systemMessageOpenAction => 'Open linked screen';

  @override
  String get systemMessageSimulateNotificationAction =>
      'Simulate in-app notification (demo)';

  @override
  String systemMessageMetaLine(String category, String publishedAt) {
    return '$category · $publishedAt';
  }

  @override
  String get systemMessageContentUnavailable =>
      'Localized content is unavailable for this message.';

  @override
  String get systemMessagesDemoLifecycleTitle =>
      'System message lifecycle (demo)';

  @override
  String get systemMessagesDemoLifecycleTooltip => 'Demo lifecycle controls';

  @override
  String get systemMessagesDemoLifecycleDisclaimer =>
      'Demo-only publish/withdraw/archive controls — in-memory and not durable.';

  @override
  String get systemMessagePublishAction => 'Publish';

  @override
  String get systemMessageWithdrawAction => 'Withdraw';

  @override
  String get systemMessageArchiveAction => 'Archive';

  @override
  String get systemMessageMutationSuccess => 'OK';

  @override
  String get systemMessageMutationInvalidTransition =>
      'Lifecycle transition is not allowed.';

  @override
  String get systemMessageMutationValidationFailed =>
      'Validation failed — no changes were saved.';

  @override
  String get systemMessageMutationNotFound => 'Message not found.';

  @override
  String get demoConversationsListTitle => 'Messages';

  @override
  String get demoConversationsDisclaimer =>
      'Demo conversations only — messages are stored in memory; no real customer or support communication occurs.';

  @override
  String get demoConversationsEmpty =>
      'No demo conversations for this participant.';

  @override
  String get demoConversationDetailTitle => 'Conversation';

  @override
  String get demoConversationNotFound =>
      'Conversation not found or not accessible.';

  @override
  String demoConversationListMetaLine(String state, String preview) {
    return '$state · $preview';
  }

  @override
  String get demoConversationTypeCustomerBusiness =>
      'Customer ↔ business (demo)';

  @override
  String get demoConversationTypeSupportDemo => 'Support demo';

  @override
  String get demoConversationStateOpen => 'Open';

  @override
  String get demoConversationStateClosed => 'Closed';

  @override
  String get demoConversationStateArchived => 'Archived';

  @override
  String get demoConversationRoleCustomer => 'Demo customer';

  @override
  String get demoConversationRoleBusinessAgent => 'Demo business agent';

  @override
  String get demoConversationRoleSupportAgent => 'Demo support agent';

  @override
  String get demoConversationComposerHint => 'Plain-text message';

  @override
  String get demoConversationComposerDisabledClosed =>
      'Conversation is closed or archived — sending is disabled.';

  @override
  String get demoConversationSendAction => 'Send';

  @override
  String get demoConversationSendValidationError =>
      'Enter a valid plain-text message.';

  @override
  String get demoConversationSendNotOpen =>
      'Cannot send while the conversation is not open.';

  @override
  String get demoConversationSendUnsafeContent =>
      'Message content was rejected for safety.';

  @override
  String get demoConversationSendFailure => 'Message was not sent.';

  @override
  String get profileDemoConversationsTitle => 'Demo messages';

  @override
  String get profileDemoConversationsSubtitle =>
      'In-memory conversations (demo boundary)';

  @override
  String get platformAdminRolesTitle => 'Platform admin roles';

  @override
  String get platformAdminGovernanceDisclaimer =>
      'Demo admin governance only — roles and permissions are in memory; no production authorization is enforced.';

  @override
  String get platformAdminHighRiskBoundaryNotice =>
      'Financial, wallet, secret, and unrestricted private-content permissions are intentionally absent in this demo catalog.';

  @override
  String get platformAdminIdentitiesSectionTitle => 'Demo admin identities';

  @override
  String get platformAdminIdentitiesEmpty =>
      'No demo admin identities are loaded.';

  @override
  String get platformAdminRolesSectionTitle => 'Roles and permissions';

  @override
  String get platformAdminRolesEmpty => 'No platform roles are defined.';

  @override
  String get platformAdminRoleDetailTitle => 'Role permissions';

  @override
  String get platformAdminPermissionCountLabel => 'permissions';

  @override
  String get platformAdminAuthPreviewTitle =>
      'Authorization preview (read-only)';

  @override
  String get platformAdminAuthPreviewHint =>
      'Evaluates the demo policy only — does not perform actions or persist audit records.';

  @override
  String get platformAdminAuthPreviewPermissionLabel => 'Required permission';

  @override
  String get platformAdminAuthPreviewScopeKindLabel => 'Resource scope';

  @override
  String get platformAdminAuthPreviewBusinessRefLabel => 'Business reference';

  @override
  String get platformAdminAuthPreviewBranchRefLabel => 'Branch reference';

  @override
  String get platformAdminAuthPreviewActionLabel => 'Action label';

  @override
  String get platformAdminAuthPreviewSelectAdmin =>
      'Select an admin identity to preview authorization.';

  @override
  String get platformAdminAuthPreviewError =>
      'Unable to evaluate authorization for the current selection.';

  @override
  String get platformAdminAuthDecisionAllowed => 'Allowed (demo policy)';

  @override
  String get platformAdminAuthDecisionDenied => 'Denied (demo policy)';

  @override
  String platformAdminAuthMatchedRole(String roleId) {
    return 'Matched role: $roleId';
  }

  @override
  String get platformAdminSuspendedNotice =>
      'Suspended admins are denied regardless of role assignments.';

  @override
  String get platformAdminStatusActive => 'Active';

  @override
  String get platformAdminStatusSuspended => 'Suspended';

  @override
  String get platformRoleStatusEnabled => 'Enabled';

  @override
  String get platformRoleStatusDisabled => 'Disabled';

  @override
  String get platformScopeKindPlatform => 'Platform-wide';

  @override
  String get platformScopeKindBusiness => 'Assigned business';

  @override
  String get platformScopeKindBranch => 'Assigned branch';

  @override
  String get profilePlatformAdminGovernanceTitle => 'Demo platform admin';

  @override
  String get profilePlatformAdminGovernanceSubtitle =>
      'Roles, permissions and policy preview (in memory)';

  @override
  String get platformRoleViewerName => 'Platform Viewer';

  @override
  String get platformRoleViewerPurpose =>
      'Read-only visibility into the demo admin dashboard and audit records.';

  @override
  String get platformRoleVerificationReviewerName =>
      'Business Verification Reviewer';

  @override
  String get platformRoleVerificationReviewerPurpose =>
      'Review synthetic business verification submissions within assigned scope.';

  @override
  String get platformRoleModeratorName => 'Content Moderator';

  @override
  String get platformRoleModeratorPurpose =>
      'Inspect moderation queues and perform permitted demo moderation actions.';

  @override
  String get platformRoleSupportAgentName => 'Support Agent';

  @override
  String get platformRoleSupportAgentPurpose =>
      'View and respond to demo support cases within assigned business or branch scope.';

  @override
  String get platformRoleOperationsAdminName => 'Platform Operations Admin';

  @override
  String get platformRoleOperationsAdminPurpose =>
      'View platform configuration and manage low-risk demo settings only.';

  @override
  String get platformRoleDisabledAuditName => 'Disabled Audit Role (demo)';

  @override
  String get platformRoleDisabledAuditPurpose =>
      'Seed role kept disabled to validate denial when roles are not enabled.';

  @override
  String get platformPermissionViewDashboard => 'View platform admin dashboard';

  @override
  String get platformPermissionViewVerificationQueue =>
      'View business verification queue';

  @override
  String get platformPermissionReviewVerification =>
      'Review business verification submissions';

  @override
  String get platformPermissionViewModerationQueue => 'View moderation queue';

  @override
  String get platformPermissionPerformModeration =>
      'Perform permitted moderation actions';

  @override
  String get platformPermissionViewSupportCases => 'View support cases';

  @override
  String get platformPermissionRespondSupportCases =>
      'Respond to support cases';

  @override
  String get platformPermissionViewConfiguration =>
      'View platform configuration';

  @override
  String get platformPermissionManageLowRiskConfiguration =>
      'Manage low-risk platform configuration';

  @override
  String get platformPermissionViewAuditRecords => 'View audit records';

  @override
  String get platformAuthReasonAllowedExplicitGrant =>
      'Allowed by an explicit permission grant on an enabled role.';

  @override
  String get platformAuthReasonDeniedInvalidInput =>
      'Denied — invalid authorization input.';

  @override
  String get platformAuthReasonDeniedAdminSuspended =>
      'Denied — admin identity is suspended.';

  @override
  String get platformAuthReasonDeniedAdminNotFound =>
      'Denied — admin identity was not found.';

  @override
  String get platformAuthReasonDeniedNoEnabledRoles =>
      'Denied — no enabled roles are assigned.';

  @override
  String get platformAuthReasonDeniedRoleDisabled =>
      'Denied — assigned role is disabled.';

  @override
  String get platformAuthReasonDeniedPermissionNotGranted =>
      'Denied — permission is not granted to any enabled role.';

  @override
  String get platformAuthReasonDeniedScopePlatformWideRequired =>
      'Denied — this permission requires an explicit platform-wide scope.';

  @override
  String get platformAuthReasonDeniedScopeBusinessReferenceRequired =>
      'Denied — business scope requires a business reference.';

  @override
  String get platformAuthReasonDeniedScopeBranchReferenceRequired =>
      'Denied — branch scope requires a branch reference.';

  @override
  String get platformAuthReasonDeniedCrossBusinessAccess =>
      'Denied — cross-business access is not allowed for this admin.';

  @override
  String get platformAuthReasonDeniedCrossBranchAccess =>
      'Denied — cross-branch access is not allowed for this admin.';

  @override
  String get platformAuthReasonDeniedBusinessAssignmentRequired =>
      'Denied — business-scoped action requires business assignments on the admin.';

  @override
  String get platformAuthReasonDeniedBranchAssignmentRequired =>
      'Denied — branch-scoped action requires branch assignments on the admin.';

  @override
  String get platformGovernanceWorkflowDisclaimer =>
      'Demo governance workflows only — no real business verification, moderation decision or customer support action is executed.';

  @override
  String get platformBusinessVerificationTitle => 'Business verification queue';

  @override
  String get platformModerationTitle => 'Moderation queue';

  @override
  String get platformSupportCasesTitle => 'Support cases';

  @override
  String get platformWorkflowActiveAdminLabel => 'Acting demo admin';

  @override
  String get platformWorkflowHistoryTitle => 'History';

  @override
  String get platformWorkflowOutcomeSuccess =>
      'Demo action recorded in memory.';

  @override
  String get platformWorkflowOutcomeAuthorizationDenied =>
      'Action denied by demo authorization policy.';

  @override
  String get platformWorkflowOutcomeInvalidTransition =>
      'Invalid status transition.';

  @override
  String get platformWorkflowOutcomeInvalidInput => 'Invalid input.';

  @override
  String get platformWorkflowOutcomeNotFound => 'Record not found.';

  @override
  String get platformWorkflowOutcomeFailure =>
      'Demo repository failure — no changes saved.';

  @override
  String get platformAdminNavBusinessVerification =>
      'Business verification queue';

  @override
  String get platformAdminNavModeration => 'Moderation queue';

  @override
  String get platformAdminNavSupportCases => 'Support cases';

  @override
  String get platformBverStatusPending => 'Pending';

  @override
  String get platformBverStatusUnderReview => 'Under review';

  @override
  String get platformBverStatusApproved => 'Approved (demo)';

  @override
  String get platformBverStatusRejected => 'Rejected (demo)';

  @override
  String get platformBverStatusNeedsInfo => 'Needs more information';

  @override
  String get platformBverActionBeginReview => 'Begin review';

  @override
  String get platformBverActionApprove => 'Approve (demo)';

  @override
  String get platformBverActionReject => 'Reject (demo)';

  @override
  String get platformModStatusPending => 'Pending';

  @override
  String get platformModStatusUnderReview => 'Under review';

  @override
  String get platformModStatusActionProposed => 'Action proposed';

  @override
  String get platformModStatusResolved => 'Resolved (demo)';

  @override
  String get platformModStatusDismissed => 'Dismissed (demo)';

  @override
  String get platformModActionBeginReview => 'Begin review';

  @override
  String get platformSupportStatusOpen => 'Open';

  @override
  String get platformSupportStatusAssigned => 'Assigned';

  @override
  String get platformSupportStatusInProgress => 'In progress';

  @override
  String get platformSupportStatusResolved => 'Resolved';

  @override
  String get platformSupportStatusClosed => 'Closed';

  @override
  String get platformSupportNoteHint => 'Internal note (plain text)';

  @override
  String get platformSupportAddNoteAction => 'Add internal note (demo)';

  @override
  String get platformSupportAssignAction => 'Assign support role (demo)';

  @override
  String get platformGovernancePhase15Disclaimer =>
      'Demo platform governance only — configuration, audit and approvals are in memory; no production platform action is executed.';

  @override
  String get platformGovernanceAuditTitle => 'Platform audit trail';

  @override
  String get platformGovernanceConfigurationTitle => 'Platform configuration';

  @override
  String get platformGovernanceApprovalsTitle => 'Approval requests';

  @override
  String get platformGovernanceOperationsTitle => 'Operations dashboard';

  @override
  String get platformGovernanceAuditEmpty =>
      'No audit events match the current filters.';

  @override
  String get platformGovernanceAccessDenied =>
      'Access denied by demo authorization policy.';

  @override
  String get platformGovernanceSeedBadge => 'Seed';

  @override
  String get platformConfigRestrictedNotice =>
      'Restricted — maker-checker approval required; not editable in this demo.';

  @override
  String platformConfigRevisionLabel(int revision) {
    return 'Revision $revision';
  }

  @override
  String get platformGovernanceApprovalNoExecutionNotice =>
      'Approving or rejecting a proposal updates the demo request only. No wallet, payment, or security operation runs.';

  @override
  String get platformGovernanceApprovalCreateAction => 'Submit demo proposal';

  @override
  String get platformGovernanceApprovalApproveAction =>
      'Approve (demo lifecycle only)';

  @override
  String get platformGovernanceApprovalRejectAction =>
      'Reject (demo lifecycle only)';

  @override
  String get platformGovernanceOperationsSyntheticNotice =>
      'Counts below are derived from in-memory demo repositories — not production KPIs.';

  @override
  String get platformGovernanceOperationsRefresh => 'Refresh summary';

  @override
  String get platformGovernanceOperationsEmpty => 'No summary available.';

  @override
  String get platformGovernanceOperationsAsOf => 'As of (UTC)';

  @override
  String get platformGovernanceOperationsPendingApprovals =>
      'Pending approval requests';

  @override
  String get platformGovernanceOperationsConfigRevisions =>
      'Configuration revision entries';

  @override
  String get platformGovernanceOperationsVerificationSection =>
      'Verification submissions';

  @override
  String get platformGovernanceOperationsModerationSection =>
      'Moderation cases';

  @override
  String get platformAdminNavAudit => 'Audit trail';

  @override
  String get platformAdminNavConfiguration => 'Platform configuration';

  @override
  String get platformAdminNavApprovals => 'Approval requests';

  @override
  String get platformAdminNavOperations => 'Operations dashboard';

  @override
  String get platformPermissionSubmitApprovalProposal =>
      'Submit high-risk administrative proposal (demo)';

  @override
  String get platformPermissionDecideApprovalProposal =>
      'Decide high-risk administrative proposal (demo)';

  @override
  String get platformRoleGovernanceApproverName => 'Governance Approver';

  @override
  String get platformRoleGovernanceApproverPurpose =>
      'Second-party approval for hypothetical high-risk proposals — does not grant other platform privileges.';

  @override
  String get platformWorkflowOutcomeAuditPersistFailure =>
      'Domain change may have occurred, but audit append failed (in-memory demo limitation).';

  @override
  String get paymentStatusPending => 'Payment is pending on the server.';

  @override
  String get paymentStatusHeld =>
      'Payment is held on the server. This is not settlement.';

  @override
  String get paymentStatusFailed => 'Payment failed on the server.';

  @override
  String get paymentStatusReleased =>
      'The payment hold was released on the server.';

  @override
  String get paymentStatusUnknown =>
      'The server returned an unrecognized payment status.';

  @override
  String get walletTitle => 'Wallet';

  @override
  String get profileWalletSubtitle => 'Balance and payments';

  @override
  String get walletAvailableBalance => 'Available balance';

  @override
  String get walletHoldBalance => 'Held balance';

  @override
  String get walletPendingBalance => 'Pending balance';

  @override
  String get walletCurrencyLabel => 'Currency';

  @override
  String get walletStatusLabel => 'Wallet status';

  @override
  String get walletStatusActive => 'Active';

  @override
  String get walletStatusFrozen => 'Frozen';

  @override
  String get walletStatusUnknown => 'Unknown';

  @override
  String walletAmountUzs(String amount) {
    return '$amount so\'m';
  }

  @override
  String get walletRefreshAction => 'Refresh';

  @override
  String get walletRetryAction => 'Try again';

  @override
  String get walletSignInTitle => 'Sign in to see your wallet';

  @override
  String get walletSignInMessage =>
      'Your balance is private and loads only for your signed-in account.';

  @override
  String get walletNotFoundTitle => 'No wallet yet';

  @override
  String get walletNotFoundMessage =>
      'There is no wallet linked to this account yet.';

  @override
  String get walletUnavailableTitle => 'Wallet is temporarily unavailable';

  @override
  String get walletUnavailableMessage =>
      'We could not load your wallet right now. Please try again later.';

  @override
  String get walletApiNotConfigured =>
      'Wallet server is not configured for this build.';

  @override
  String get walletServerValuesNote =>
      'Balances are shown exactly as the server reports them. Top-ups and withdrawals are not available yet.';

  @override
  String get accountNotificationsTitle => 'Order updates';

  @override
  String get accountNotificationsEmpty => 'No order updates yet.';

  @override
  String get accountNotificationsLoadFailed =>
      'Could not load order updates. Try again.';

  @override
  String get accountNotificationsRefresh => 'Refresh';

  @override
  String get accountNotificationsMarkAllRead => 'Mark all read';

  @override
  String get accountNotificationOrderPlaced => 'New order';

  @override
  String get accountNotificationOrderCancelled =>
      'The buyer cancelled the order';

  @override
  String get accountNotificationOrderAccepted => 'Your order was accepted';

  @override
  String get accountNotificationOrderRejected => 'Your order was declined';

  @override
  String get accountNotificationOrderExpired =>
      'Your order expired — the store did not answer in time';

  @override
  String get accountNotificationOrderReady =>
      'Your order is ready — you can pick it up';

  @override
  String get accountNotificationOrderFulfilled =>
      'Your order was handed over. Thank you!';

  @override
  String get accountNotificationOrderUpdated => 'Order update';

  @override
  String get accountNotificationStoreFallback => 'Store';

  @override
  String accountNotificationBody(String store, String amount) {
    return '$store · $amount so‘m';
  }

  @override
  String get myOrdersTitle => 'My orders';

  @override
  String get myOrdersProfileSubtitle => 'Orders you sent to stores';

  @override
  String get myOrdersEmptyTitle => 'No orders yet';

  @override
  String get myOrdersEmptyBody =>
      'Orders you place appear here with their status.';

  @override
  String get myOrdersSignInRequired => 'Sign in to see your orders.';

  @override
  String get myOrdersSignIn => 'Sign in';

  @override
  String get myOrdersLoadFailed => 'Could not load your orders. Try again.';

  @override
  String get myOrdersRefresh => 'Refresh';

  @override
  String myOrdersReference(String ref) {
    return 'Order #$ref';
  }

  @override
  String myOrdersUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get myOrdersStoreFallback => 'Store';

  @override
  String get myOrdersStatusPending => 'Waiting for the store';

  @override
  String get myOrdersStatusAccepted => 'Accepted by the store';

  @override
  String get myOrdersStatusReady => 'Ready — you can pick it up';

  @override
  String get myOrdersStatusFulfilled => 'Received';

  @override
  String get myOrdersStatusRejected => 'Rejected by the store';

  @override
  String get myOrdersStatusCancelled => 'Cancelled';

  @override
  String get myOrdersStatusExpired =>
      'Expired — the store did not answer in time';

  @override
  String get myOrdersStatusUnknown => 'Unknown status';

  @override
  String get myOrdersCancel => 'Cancel order';

  @override
  String get myOrdersCancelConfirmTitle => 'Cancel this order?';

  @override
  String get myOrdersCancelConfirmBody =>
      'The store will be told, and the items go back to its stock.';

  @override
  String get myOrdersCancelKeep => 'Keep order';

  @override
  String get myOrdersCancelFailed =>
      'The order could not be cancelled. The list shows its current status.';

  @override
  String get accountDeleteTitle => 'Delete account';

  @override
  String get accountDeleteSubtitle =>
      'Remove your phone number, profile and saved places';

  @override
  String get accountDeleteConfirmTitle => 'Delete your account?';

  @override
  String get accountDeleteConfirmBody =>
      'This cannot be undone. Your phone number, profile, saved places and notifications are deleted, every device is signed out, and orders still waiting for a store are cancelled. Stores keep their record of completed orders without your number. You can sign up again with the same number later as a new account.';

  @override
  String get accountDeleteConfirmAction => 'Delete account';

  @override
  String get accountDeleteCancel => 'Cancel';

  @override
  String get accountDeleteDone => 'Your account was deleted.';

  @override
  String get accountDeleteFailed =>
      'The account could not be deleted. Try again.';

  @override
  String get accountDeleteOwnsBusiness =>
      'This account owns a business. Contact support to close it.';

  @override
  String get accountDeleteWalletNotEmpty =>
      'This account still has money in its wallet. Contact support to close it.';

  @override
  String get businessLiveBranchesTitle => 'Branches and opening hours';

  @override
  String get businessLiveBranchesHint =>
      'Buyers see these addresses and hours.';

  @override
  String get businessLiveBranchesEmpty =>
      'No branches yet. Add your first branch.';

  @override
  String get businessLiveBranchesAdd => 'Add branch';

  @override
  String get businessLiveBranchesRefresh => 'Refresh branches';

  @override
  String get businessLiveBranchesLoadFailed => 'Branches could not be loaded.';

  @override
  String get businessLiveBranchesSuspended =>
      'The business is suspended, so branches cannot be changed.';

  @override
  String get businessLiveBranchOpenNow => 'Open now';

  @override
  String get businessLiveBranchClosedNow => 'Closed now';

  @override
  String get businessLiveBranchNoHours => 'Opening hours not set';

  @override
  String get businessLiveBranchStatusActive => 'Working';

  @override
  String get businessLiveBranchStatusTemporarilyClosed => 'Temporarily closed';

  @override
  String get businessLiveBranchStatusInactive => 'Not active';

  @override
  String get businessLiveBranchNewTitle => 'New branch';

  @override
  String get businessLiveBranchEditTitle => 'Edit branch';

  @override
  String get businessLiveBranchNameLabel => 'Branch name';

  @override
  String get businessLiveBranchCityLabel => 'City';

  @override
  String get businessLiveBranchAddressLabel => 'Address';

  @override
  String get businessLiveBranchLandmarkLabel => 'Landmark (optional)';

  @override
  String get businessLiveBranchPhoneLabel => 'Phone (optional)';

  @override
  String get businessLiveBranchStatusLabel => 'Status';

  @override
  String get businessLiveBranchHoursTitle => 'Opening hours';

  @override
  String get businessLiveBranchHoursHint =>
      'A closing time earlier than the opening time means it closes after midnight.';

  @override
  String get businessLiveBranchDayOff => 'Day off';

  @override
  String get businessLiveBranchSave => 'Save';

  @override
  String get businessLiveBranchRequired => 'Fill this in';

  @override
  String get businessLiveBranchPhoneInvalid => 'Enter +998 and 9 digits';

  @override
  String get businessLiveBranchSameTimes =>
      'Opening and closing times must differ';

  @override
  String get businessLiveBranchSaveFailed => 'Could not save. Try again.';

  @override
  String get businessLiveBranchSaved => 'Branch saved';

  @override
  String get businessLiveStaffTitle => 'Staff';

  @override
  String get businessLiveStaffHint =>
      'Invite people by phone number. Their role decides what they can do.';

  @override
  String get businessLiveStaffEmpty => 'No staff yet.';

  @override
  String get businessLiveStaffAdd => 'Add staff';

  @override
  String get businessLiveStaffRefresh => 'Refresh staff';

  @override
  String get businessLiveStaffLoadFailed => 'Could not load staff.';

  @override
  String get businessLiveStaffRoleOwner => 'Owner';

  @override
  String get businessLiveStaffRoleManager => 'Manager';

  @override
  String get businessLiveStaffRoleOperator => 'Operator';

  @override
  String get businessLiveStaffRoleLabel => 'Role';

  @override
  String get businessLiveStaffManagerHint =>
      'Manages orders, the catalog, opening hours and branch details.';

  @override
  String get businessLiveStaffOperatorHint => 'Works with orders only.';

  @override
  String get businessLiveStaffAllBranches => 'All branches';

  @override
  String get businessLiveStaffBranchHint =>
      'They see orders of the selected branches only. Orders without a branch stay hidden.';

  @override
  String get businessLiveStaffPickBranch => 'Select at least one branch';

  @override
  String get businessLiveStaffInvited => 'Invited, waiting for an answer';

  @override
  String get businessLiveStaffInviteExpired =>
      'The invitation expired. Invite this number again.';

  @override
  String get businessLiveStaffEditTitle => 'Edit staff member';

  @override
  String get businessLiveStaffPhoneLabel => 'Phone number';

  @override
  String get businessLiveStaffPhoneHelp =>
      'No SMS is sent. They sign in to the app with this number and accept.';

  @override
  String get businessLiveStaffInvite => 'Invite';

  @override
  String get businessLiveStaffInviteSaved => 'Invitation created';

  @override
  String get businessLiveStaffSaved => 'Staff member saved';

  @override
  String get businessLiveStaffSaveFailed => 'Could not save. Try again.';

  @override
  String get businessLiveStaffExists => 'This number is already on your staff.';

  @override
  String get businessLiveStaffIsOwner =>
      'This is your number. The owner cannot be added as staff.';

  @override
  String get businessLiveStaffLimit => 'The staff limit is reached.';

  @override
  String get businessLiveStaffRemove => 'Remove from staff';

  @override
  String get businessLiveStaffWithdraw => 'Withdraw invitation';

  @override
  String get businessLiveStaffRemoveTitle => 'Remove?';

  @override
  String businessLiveStaffRemoveBody(String phone) {
    return '$phone loses access to this business at once.';
  }

  @override
  String get businessLiveStaffRemoved => 'Removed from staff';

  @override
  String get businessLiveStaffCancel => 'Cancel';

  @override
  String staffInvitationTitle(String business) {
    return '$business invites you to join its staff';
  }

  @override
  String staffInvitationRole(String role) {
    return 'Your role: $role';
  }

  @override
  String get staffInvitationAccept => 'Accept';

  @override
  String get staffInvitationDecline => 'Decline';

  @override
  String get staffInvitationFailed => 'Your answer was not saved. Try again.';

  @override
  String get checkoutBranchTitle => 'Branch';

  @override
  String get checkoutBranchOpen => 'Open now';

  @override
  String get checkoutBranchPaused => 'Temporarily closed';

  @override
  String checkoutBranchOpensToday(String time) {
    return 'Closed. Opens today at $time';
  }

  @override
  String checkoutBranchOpensTomorrow(String time) {
    return 'Closed. Opens tomorrow at $time';
  }

  @override
  String checkoutBranchOpensOn(String date, String time) {
    return 'Closed. Opens $date at $time';
  }

  @override
  String get checkoutBranchChoose => 'Choose the branch to order from.';

  @override
  String get checkoutBranchClosed =>
      'This branch is closed now and takes no orders.';

  @override
  String get checkoutBranchAllClosed =>
      'The shop is closed now and takes no orders.';

  @override
  String get checkoutBranchNoneAvailable => 'The shop has no working branch.';

  @override
  String get checkoutBranchUnavailable =>
      'This branch no longer takes orders. Choose another one.';

  @override
  String get tradeRulesTitle => 'Selling rules';

  @override
  String get tradeRulesRefresh => 'Refresh';

  @override
  String get tradeRulesLoadFailed =>
      'Selling rules did not load. Try refreshing.';

  @override
  String tradeRulesAmount(String amount) {
    return '$amount so‘m';
  }

  @override
  String get tradeRulesMinimumTitle => 'Minimum order amount';

  @override
  String get tradeRulesMinimumNone => 'No minimum';

  @override
  String get tradeRulesMinimumHelp =>
      'Counted before discounts. Leave empty for no minimum.';

  @override
  String get tradeRulesDiscounts => 'Discounts';

  @override
  String get tradeRulesNoDiscounts => 'No discounts yet.';

  @override
  String get tradeRulesAddDiscount => 'Add discount';

  @override
  String get tradeRulesAllItems => 'All products and services';

  @override
  String get tradeRulesStateEnded => 'Ended';

  @override
  String get tradeRulesStateNoEnd => 'No end date';

  @override
  String tradeRulesStateFrom(String date) {
    return 'Starts $date';
  }

  @override
  String tradeRulesStateUntil(String date) {
    return 'Until $date';
  }

  @override
  String get tradeRulesEnd => 'End';

  @override
  String get tradeRulesEndTitle => 'End this discount?';

  @override
  String get tradeRulesEndBody =>
      'New orders are charged without it. An ended discount cannot be turned on again.';

  @override
  String get tradeRulesEnded => 'Discount ended';

  @override
  String get tradeRulesSaved => 'Saved';

  @override
  String get tradeRulesSaveFailed => 'Not saved. Try again.';

  @override
  String get tradeRulesKindPercent => 'Percent';

  @override
  String get tradeRulesKindAmount => 'Amount';

  @override
  String get tradeRulesPercentLabel => 'Discount, %';

  @override
  String get tradeRulesAmountLabel => 'Amount, so‘m';

  @override
  String tradeRulesPercentInvalid(int max) {
    return 'Enter a whole number from 1 to $max';
  }

  @override
  String get tradeRulesAmountInvalid =>
      'Enter a whole number, for example 50 000';

  @override
  String get tradeRulesAmountAbovePrice =>
      'The discount must be less than the item price';

  @override
  String get tradeRulesAppliesTo => 'Applies to';

  @override
  String get tradeRulesItemsFailed => 'The item list did not load.';

  @override
  String get tradeRulesAmountWholeOrder => 'Taken once off the whole order.';

  @override
  String get tradeRulesAmountPerUnit => 'Taken off each unit.';

  @override
  String get tradeRulesLastDay => 'Last day';

  @override
  String get tradeRulesClearLastDay => 'Clear the date';

  @override
  String get tradeRulesNoStacking =>
      'Discounts do not add up: the buyer gets the best one.';

  @override
  String get tradeRulesDiscountLimit =>
      'You have the most discounts allowed. End one first.';

  @override
  String get checkoutPriceSubtotal => 'Items';

  @override
  String get checkoutPriceDiscount => 'Discount';

  @override
  String get checkoutPriceTotal => 'Total to pay';

  @override
  String checkoutBelowMinimum(String amount) {
    return 'This shop takes orders from $amount.';
  }

  @override
  String get checkoutBelowMinimumShort =>
      'The order is below the shop’s minimum amount.';

  @override
  String get checkoutPriceChanged =>
      'The price was updated. Check the total and send again.';

  @override
  String orderDiscountLine(String amount) {
    return 'Discount: −$amount so‘m';
  }

  @override
  String get tradeRulesDeliveryTitle => 'Delivery';

  @override
  String get tradeRulesDeliveryOff => 'No delivery';

  @override
  String get tradeRulesDeliveryFree => 'Free';

  @override
  String tradeRulesDeliveryFreeOver(String fee, String amount) {
    return '$fee, free from $amount';
  }

  @override
  String get tradeRulesDeliveryOffer => 'We deliver orders';

  @override
  String get tradeRulesDeliveryFee => 'Delivery fee, so‘m';

  @override
  String get tradeRulesDeliveryFeeHelp => 'Enter 0 if delivery is free.';

  @override
  String get tradeRulesDeliveryFreeOverLabel => 'Free from this amount, so‘m';

  @override
  String get tradeRulesDeliveryFreeOverHelp =>
      'Counted before discounts. Leave empty if not needed.';

  @override
  String get checkoutPriceDelivery => 'Delivery';

  @override
  String get checkoutDeliveryFree => 'Free';

  @override
  String get checkoutDeliveryUnavailable =>
      'This shop does not deliver. Choose pickup.';

  @override
  String orderDeliveryLine(String amount) {
    return 'Delivery: $amount so‘m';
  }

  @override
  String get businessLiveCatalogCategory => 'Category';

  @override
  String get businessLiveCatalogCategoryNone => 'Not chosen';

  @override
  String get businessLiveCatalogCategoriesFailed => 'Categories did not load.';

  @override
  String get businessLiveCatalogPhotoAdd => 'Add photo';

  @override
  String get businessLiveCatalogPhotoRemove => 'Remove photo';

  @override
  String get businessLiveCatalogPhotoRemoveTitle => 'Remove this photo?';

  @override
  String businessLiveCatalogPhotoLabel(String title, int number) {
    return '$title, photo $number';
  }

  @override
  String get businessLiveCatalogPhotoInvalid =>
      'Choose a JPEG, PNG or WebP photo.';

  @override
  String get businessLiveCatalogPhotoTooLarge =>
      'The photo is larger than 10 MB. Choose a smaller one.';

  @override
  String businessLiveCatalogPhotoLimit(int count) {
    return 'An offering can have up to $count photos.';
  }

  @override
  String get businessLiveCatalogPhotoUnavailable =>
      'Photos cannot be saved right now. Try again later.';

  @override
  String get mapPointLabel => 'Point on the map';

  @override
  String get mapPointHelp =>
      'Use the button below, or paste coordinates copied from a map app.';

  @override
  String get mapPointRequired => 'A point on the map is needed';

  @override
  String get mapPointInvalid => 'For example: 41.311081, 69.240562';

  @override
  String get mapPointUseDevice => 'Use my current location';

  @override
  String get mapPointDeviceFailed =>
      'Your location could not be read. Allow it in the browser or phone, or type the coordinates.';

  @override
  String get addressNewTitle => 'Add an address';

  @override
  String get addressEditTitle => 'Edit address';

  @override
  String get addressLabel => 'Name of the address';

  @override
  String get addressDefaultLabel => 'Home';

  @override
  String get addressRegion => 'Region or city';

  @override
  String get addressDistrict => 'District';

  @override
  String get addressMahalla => 'Neighbourhood';

  @override
  String get addressStreet => 'Street';

  @override
  String get addressHouse => 'House';

  @override
  String get addressEntrance => 'Entrance';

  @override
  String get addressFloor => 'Floor';

  @override
  String get addressApartment => 'Apartment';

  @override
  String get addressLandmark => 'Landmark';

  @override
  String get addressContactPhone => 'Phone to call';

  @override
  String get addressContactPhoneHelp =>
      'The shop will call this number about the delivery.';

  @override
  String get addressContactPhoneInvalid => 'Enter a phone number';

  @override
  String get addressStreetOrLandmark => 'Enter a street or a landmark';

  @override
  String get addressSaveFailed => 'The change was not saved. Try again.';

  @override
  String addressEntranceValue(String value) {
    return 'entrance $value';
  }

  @override
  String addressFloorValue(String value) {
    return 'floor $value';
  }

  @override
  String addressApartmentValue(String value) {
    return 'apt. $value';
  }

  @override
  String addressLandmarkValue(String value) {
    return 'Landmark: $value';
  }

  @override
  String get checkoutAddressTitle => 'Where to deliver';

  @override
  String get checkoutAddressSignIn => 'Sign in to choose an address.';

  @override
  String get checkoutAddressLoadFailed => 'Your addresses were not loaded.';

  @override
  String get checkoutAddressRequired => 'Add or choose a delivery address.';

  @override
  String get checkoutOutOfDeliveryArea =>
      'The shop does not deliver this far. Choose another address or pickup.';

  @override
  String get checkoutTooManyOpenOrders =>
      'Wait until your open orders are finished. After you receive your first order there is no limit.';

  @override
  String get checkoutPaymentCash =>
      'Payment: cash to the shop when you get the order.';

  @override
  String get myOrdersStatusPacked => 'Ready — it will leave soon';

  @override
  String get myOrdersStatusOut => 'On its way';

  @override
  String get accountNotificationOrderOut => 'Your order is on its way';

  @override
  String get businessOrdersStatusPacked => 'Ready, not sent yet';

  @override
  String get businessOrdersStatusOut => 'On its way';

  @override
  String get businessOrdersMarkOut => 'Sent out';

  @override
  String get businessOrdersPaid => 'Money received';

  @override
  String get businessOrdersTakeCash => 'Cash received';

  @override
  String businessOrdersPhone(String phone) {
    return 'Phone: $phone';
  }

  @override
  String businessOrdersPoint(String point) {
    return 'On the map: $point';
  }

  @override
  String businessOrdersDistance(String km) {
    return 'Distance: $km km (straight line)';
  }

  @override
  String tradeRulesDeliveryPerKm(String fee, String perKm) {
    return '$fee + $perKm per km';
  }

  @override
  String tradeRulesDeliveryRadius(String km) {
    return 'up to $km km';
  }

  @override
  String get tradeRulesDeliveryStartFee => 'Starting fee, so‘m';

  @override
  String get tradeRulesDeliveryByDistance => 'The fee grows with distance';

  @override
  String get tradeRulesPerKm => 'For each km, so‘m';

  @override
  String get tradeRulesPerKmHelp =>
      'Measured in a straight line from the branch and rounded up to a whole km.';

  @override
  String get tradeRulesRadius => 'Furthest distance, km';

  @override
  String get tradeRulesRadiusHelp => 'Leave empty for no limit.';

  @override
  String get tradeRulesRadiusHelpDistance =>
      'Orders from further away are not taken.';

  @override
  String tradeRulesRadiusInvalid(int max) {
    return 'Enter a whole number from 1 to $max';
  }

  @override
  String get tradeRulesBranchPointNeeded =>
      'First set a point on the map for every branch.';

  @override
  String get addressDelete => 'Delete';

  @override
  String get addressDeleteQuestion => 'Delete this address?';

  @override
  String get addressDeleteKeep => 'Keep';

  @override
  String get tradeRulesDeliveryStartFeeHelp =>
      'The fee for distance is added to this.';

  @override
  String myOrdersPayWith(String provider) {
    return 'Pay with $provider';
  }

  @override
  String get myOrdersPaid => 'Paid';

  @override
  String get myOrdersPaymentPending => 'Payment is in progress';

  @override
  String get myOrdersRefunded => 'The money was returned';

  @override
  String get myOrdersPayFailed =>
      'Could not open the payment page. The list shows the order as it is now.';

  @override
  String get myOrdersPayLinkCopied =>
      'Payment link copied. Open it in your browser.';

  @override
  String get reviewsTitle => 'Buyer reviews';

  @override
  String get reviewsEmpty => 'No reviews yet.';

  @override
  String get reviewsLoadFailed => 'Could not load the reviews.';

  @override
  String get reviewsRetry => 'Try again';

  @override
  String get reviewsShowMore => 'Show more';

  @override
  String reviewStars(int count) {
    return '$count out of 5';
  }

  @override
  String reviewSummary(String average, int count) {
    return '$average · reviews: $count';
  }

  @override
  String get reviewHidden => 'Hidden by a moderator. Buyers do not see it.';

  @override
  String reviewShopReply(String text) {
    return 'Store’s answer: $text';
  }

  @override
  String get reviewReply => 'Answer';

  @override
  String get reviewReplyChange => 'Change the answer';

  @override
  String get reviewReplyTitle => 'Answer to the review';

  @override
  String get reviewReplyHint => 'Everyone will see it.';

  @override
  String get reviewReplyFailed => 'Could not save the answer.';

  @override
  String get reviewReport => 'Report this review';

  @override
  String get reviewDialogTitle => 'How was your order?';

  @override
  String get reviewTextLabel => 'Comment (optional)';

  @override
  String get reviewCancel => 'Close';

  @override
  String get reviewSend => 'Send';

  @override
  String get reportShop => 'Report this store';

  @override
  String get reportTitle => 'What is wrong?';

  @override
  String get reportReasonLabel => 'Reason';

  @override
  String get reportTextLabel => 'Details (optional)';

  @override
  String get reportReasonSpam => 'Spam or advertising';

  @override
  String get reportReasonAbuse => 'Insults or threats';

  @override
  String get reportReasonFalse => 'False information';

  @override
  String get reportReasonProhibited => 'Prohibited goods';

  @override
  String get reportReasonFraud => 'Fraud';

  @override
  String get reportReasonPersonalData => 'Someone’s personal data';

  @override
  String get reportReasonOther => 'Something else';

  @override
  String get reportSent => 'Report sent. Moderators will look at it.';

  @override
  String get reportFailed => 'Could not send the report.';

  @override
  String get reportTooMany => 'Too many reports today. Try again tomorrow.';

  @override
  String get reportSignIn => 'Sign in to send a report.';

  @override
  String get myOrdersReview => 'Rate the order';

  @override
  String myOrdersMyRating(int count) {
    return 'Your rating: $count out of 5';
  }

  @override
  String get myOrdersReviewFailed =>
      'Could not send the review. The list shows the order as it is now.';

  @override
  String get accountNotificationReviewReceived => 'New review of your store';

  @override
  String get accountNotificationReviewReplied =>
      'The store answered your review';

  @override
  String get businessReviewsUnavailable =>
      'Reviews appear here once your verified business is connected.';

  @override
  String get helpTitle => 'Help';

  @override
  String get helpProfileSubtitle => 'Common questions and support';

  @override
  String get helpCancelQuestion => 'How do I cancel an order?';

  @override
  String get helpCancelAnswer =>
      'Open “My orders” and press “Cancel order”. This works until the store accepts it. After that, write to us.';

  @override
  String get helpPayQuestion => 'How do I pay?';

  @override
  String get helpPayAnswer =>
      'In cash, when you get the order. If the store takes online payment, a button appears on the accepted order.';

  @override
  String get helpDeliveryQuestion => 'How much is delivery?';

  @override
  String get helpDeliveryAnswer =>
      'Each store sets its own price. You see it before you order.';

  @override
  String get helpExpiredQuestion => 'What if the store does not answer?';

  @override
  String get helpExpiredAnswer =>
      'The order closes by itself after a while and you pay nothing.';

  @override
  String get supportAsk => 'Write to support';

  @override
  String get supportCategoryLabel => 'About';

  @override
  String get supportCategoryOrder => 'Order';

  @override
  String get supportCategoryPayment => 'Payment';

  @override
  String get supportCategoryDelivery => 'Delivery';

  @override
  String get supportCategoryBusiness => 'My business';

  @override
  String get supportCategoryAccount => 'Account';

  @override
  String get supportCategoryOther => 'Something else';

  @override
  String get supportTextLabel => 'What happened?';

  @override
  String get supportSent => 'Sent. The answer will appear in Help.';

  @override
  String get supportFailed => 'Could not send it. Try again.';

  @override
  String get supportTooMany => 'Too many questions today. Try again tomorrow.';

  @override
  String get supportSignIn => 'Sign in to write to support.';

  @override
  String get supportLoadFailed => 'Could not load your questions.';

  @override
  String get supportMine => 'My questions';

  @override
  String get supportWaiting => 'Waiting for an answer';

  @override
  String supportAnswer(String text) {
    return 'Answer: $text';
  }

  @override
  String get myOrdersProblem => 'Report a problem';

  @override
  String get accountNotificationSupportAnswered => 'Support answered you';

  @override
  String get accountNotificationSupportBody => 'Read it in Profile → Help';

  @override
  String get staffTitle => 'Staff';

  @override
  String get staffTabApplications => 'Applications';

  @override
  String get staffTabReports => 'Reports';

  @override
  String get staffTabAudit => 'Action log';

  @override
  String get staffTabTickets => 'Questions';

  @override
  String get staffTabSearch => 'Search';

  @override
  String get staffNoRole => 'Your account has no staff role.';

  @override
  String get staffSignIn => 'Sign in first.';

  @override
  String get staffLoadFailed => 'Could not load.';

  @override
  String get staffActionFailed =>
      'It did not work. The list shows how things are now.';

  @override
  String get staffEmpty => 'Nothing here.';

  @override
  String staffFirstRows(int count) {
    return 'Only $count rows are shown.';
  }

  @override
  String get staffNothingFound => 'Nothing found.';

  @override
  String get staffConfirm => 'Yes';

  @override
  String get staffLegalName => 'Legal name';

  @override
  String get staffRegistrationId => 'Registration number';

  @override
  String get staffTaxId => 'Tax number';

  @override
  String get staffEmail => 'Email';

  @override
  String get staffStatusDraft => 'Draft';

  @override
  String get staffStatusSubmitted => 'Submitted';

  @override
  String get staffStatusUnderReview => 'Under review';

  @override
  String get staffStatusVerified => 'Verified';

  @override
  String get staffStatusRejected => 'Rejected';

  @override
  String get staffStatusSuspended => 'Suspended';

  @override
  String get staffBeginReview => 'Start the check';

  @override
  String get staffVerify => 'Verify';

  @override
  String get staffReject => 'Reject';

  @override
  String get staffSuspend => 'Suspend';

  @override
  String get staffReinstate => 'Return to review';

  @override
  String get staffRejectReason => 'Why reject it?';

  @override
  String get staffRejectIncomplete => 'Information is incomplete';

  @override
  String get staffRejectMismatch => 'Registration data does not match';

  @override
  String get staffRejectJurisdiction => 'Country is not supported';

  @override
  String get staffRejectPolicy => 'Breaks the rules';

  @override
  String get staffDecisionReason => 'Reason for the decision';

  @override
  String get staffHideReview => 'Hide the review';

  @override
  String get staffReportJustified => 'Report is right';

  @override
  String get staffReportDismiss => 'Dismiss the report';

  @override
  String get staffAnswerTitle => 'Answer';

  @override
  String get staffAnswerHint => 'The person will get a notification.';

  @override
  String staffOrderNumber(String id) {
    return 'Order: $id';
  }

  @override
  String staffOrderCount(int count) {
    return 'orders: $count';
  }

  @override
  String get staffShowOrders => 'Show orders';

  @override
  String get staffSearchLabel => 'Phone, order number or business name';

  @override
  String get staffSearchHint =>
      'Write the whole phone number, starting with +998. Each phone search is recorded.';

  @override
  String get legalTerms => 'Terms of use';

  @override
  String get legalPrivacy => 'Privacy policy';
}
