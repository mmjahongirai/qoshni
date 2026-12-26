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
  String get homeSubtitle => 'Shops and services near you.';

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
  String get mapNearbyLoadingVerified => 'Loading shops…';

  @override
  String get mapNearbyNoVerifiedBranches => 'No shops on the map yet.';

  @override
  String get mapPlaceholderTitle => 'Map';

  @override
  String get mapboxConfigRequiredTitle => 'Mapbox access token required';

  @override
  String get mapboxConfigRequiredBody =>
      'Pass a public pk token at build or run time using --dart-define=MAPBOX_ACCESS_TOKEN=…. Nearby markers and GPS are not part of this preview.';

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
  String get searchNearbyUseDeviceAction => 'Use device location';

  @override
  String get searchShowOnMapAction => 'Show on map';

  @override
  String searchMapVerifiedBranchFocusLabel(String title) {
    return 'Verified branch: $title — not your GPS';
  }

  @override
  String get mapboxLoadErrorBody =>
      'The map could not load. Check your Mapbox token and network, then try again.';

  @override
  String get categoryGroceries => 'Groceries';

  @override
  String get categoryRestaurants => 'Restaurants';

  @override
  String get categoryShops => 'Shops';

  @override
  String get categoryMasters => 'Masters';

  @override
  String get categoryRent => 'Rent';

  @override
  String get businessDetailSectionLocation => 'Location';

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
  String get searchTitle => 'Search';

  @override
  String get searchClearQuery => 'Clear query';

  @override
  String get searchInitialTitle => 'What are you looking for?';

  @override
  String get searchInitialBody =>
      'Type the name of a shop, product or service.';

  @override
  String get searchEmptyTitle => 'No results found';

  @override
  String get searchEmptyBody => 'Try a different search term.';

  @override
  String get searchLoadMore => 'Load more results';

  @override
  String get searchRemoteRetry => 'Try again';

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
  String get profileGuestTitle => 'Guest user';

  @override
  String get profileGuestBody =>
      'You can browse shops without signing in. To order, sign in with your phone number.';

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
  String get businessDetailCatalogEmptyTitle => 'No products or services yet';

  @override
  String get catalogItemTypeProduct => 'Product';

  @override
  String get catalogItemTypeService => 'Service';

  @override
  String get catalogItemDetailNotFoundTitle => 'Offering not found';

  @override
  String get catalogItemDetailNotFoundBody =>
      'This product or service is no longer on sale.';

  @override
  String get cartTitle => 'Cart';

  @override
  String get cartOpenTooltip => 'Cart';

  @override
  String get cartAddToCart => 'Add to cart';

  @override
  String cartAddedSnackBar(String itemName) {
    return '$itemName added to the cart';
  }

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyBody =>
      'Open a shop and add the product or service you need.';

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
  String get cartClearConfirmBody =>
      'Everything will be removed from the cart.';

  @override
  String get cartClearConfirmYes => 'Clear cart';

  @override
  String get cartClearConfirmCancel => 'Cancel';

  @override
  String cartLineSubtotal(String amount) {
    return 'Total: $amount';
  }

  @override
  String cartEstimatedTotalLabel(String amount) {
    return 'Total: $amount';
  }

  @override
  String get cartProceedCheckout => 'Proceed to checkout';

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String checkoutQuantityLabel(int quantity) {
    return 'Qty: $quantity';
  }

  @override
  String get checkoutEmptyTitle => 'Nothing to check out';

  @override
  String get checkoutEmptyBody => 'The cart is empty. Add something first.';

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
      'The cart has changed. Update the total before ordering.';

  @override
  String get checkoutPricingErrorTitle => 'Pricing unavailable';

  @override
  String get checkoutPricingErrorBody =>
      'The order could not be worked out. Check the cart and try again.';

  @override
  String get checkoutUnsupportedFulfillmentTitle => 'Fulfillment not supported';

  @override
  String get checkoutUnsupportedFulfillmentBody =>
      'This fulfillment choice is not supported for the items in your cart.';

  @override
  String get checkoutServerOrderTryAction => 'Place the order';

  @override
  String get checkoutServerOrderCatalogUnavailable =>
      'Shops are not taking orders right now. Try again later.';

  @override
  String checkoutServerOrderSuccess(String orderId) {
    return 'Order number: $orderId';
  }

  @override
  String get checkoutServerOrderNotConfigured =>
      'The server cannot be reached.';

  @override
  String get checkoutServerOrderSignInRequired =>
      'Sign in with your phone number to order.';

  @override
  String get businessCenterTitle => 'Business Center';

  @override
  String get profileBusinessCenterSubtitle =>
      'Business registration and application tracking';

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
  String get businessLiveCatalogTitle => 'Live catalog';

  @override
  String get businessLiveCatalogLoading => 'Checking your shop…';

  @override
  String get businessLiveCatalogApiOff => 'The server cannot be reached.';

  @override
  String get businessLiveCatalogSignedOut => 'Sign in to manage your catalog.';

  @override
  String get businessLiveCatalogSessionEnded =>
      'Your session ended. Sign in again to manage the live catalog.';

  @override
  String get businessLiveCatalogNoApplication =>
      'The catalog opens once your shop application is verified.';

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
  String get businessLiveCatalogSectionTitle => 'Catalog items';

  @override
  String get businessLiveCatalogClosed =>
      'The catalog cannot be managed right now.';

  @override
  String get businessLiveCatalogEmptyTitle => 'The live catalog is empty';

  @override
  String get businessLiveCatalogEmptyBody =>
      'No products or services added yet.';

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
  String get businessCenterReviewsTitle => 'Reviews & ratings';

  @override
  String get businessCenterReviewsBody =>
      'What buyers said about received orders, and your answers.';

  @override
  String get businessReviewListTitle => 'Reviews & ratings';

  @override
  String get notificationInboxTitle => 'Notifications';

  @override
  String get notificationInboxOpenTooltip => 'Open notifications';

  @override
  String get profileNotificationsTitle => 'Notifications';

  @override
  String profileNotificationsUnreadCount(int count) {
    return '$count unread';
  }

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

  @override
  String get shopsTitle => 'All shops';

  @override
  String get shopsEmptyTitle => 'No shops yet';

  @override
  String get shopsEmptyBody => 'The first shops will appear here soon.';

  @override
  String get shopsLoadFailedTitle => 'Could not load the shops';

  @override
  String get shopsLoadFailedBody =>
      'Check your internet connection and try again.';

  @override
  String shopDistanceMeters(String meters) {
    return '$meters m';
  }

  @override
  String shopDistanceKm(String km) {
    return '$km km';
  }

  @override
  String get shopNoAddress => 'The shop has not added an address yet.';

  @override
  String get shopItemSoldOut => 'Sold out';

  @override
  String get shopItemNotOrderable => 'Cannot be ordered yet';

  @override
  String get cartOtherShopTitle => 'Replace the cart?';

  @override
  String cartOtherShopBody(String shop) {
    return 'Your cart has items from “$shop”. One order can only be from one shop. If you continue, the old cart is cleared.';
  }

  @override
  String get cartOtherShopConfirm => 'Replace';

  @override
  String get cartLimitReached => 'You cannot add more to the cart.';

  @override
  String get cartTotalNote =>
      'Discounts and delivery are worked out on the next page.';

  @override
  String get checkoutSignInAction => 'Sign in';

  @override
  String get notificationsSignInTitle => 'Sign in to your account';

  @override
  String get notificationsSignInBody =>
      'Sign in to see updates about your orders.';
}
