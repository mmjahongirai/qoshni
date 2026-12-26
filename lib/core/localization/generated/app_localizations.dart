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

  /// Temporary home headline while features are not implemented
  ///
  /// In en, this message translates to:
  /// **'Foundation ready'**
  String get homeHeadline;

  /// Temporary home subtitle
  ///
  /// In en, this message translates to:
  /// **'Shops and services near you.'**
  String get homeSubtitle;

  /// Shows the active build environment
  ///
  /// In en, this message translates to:
  /// **'Environment: {env}'**
  String environmentLabel(String env);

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
  /// **'Loading verified nearby branches…'**
  String get mapNearbyLoadingVerified;

  /// No description provided for @mapNearbyNoVerifiedBranches.
  ///
  /// In en, this message translates to:
  /// **'No verified branch coordinates nearby from search. Demo catalog pins are not shown on the map.'**
  String get mapNearbyNoVerifiedBranches;

  /// No description provided for @homeNearbyChainsTitle.
  ///
  /// In en, this message translates to:
  /// **'Nearby chains & essentials'**
  String get homeNearbyChainsTitle;

  /// No description provided for @homeNearbyChainsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find branches and everyday places quickly.'**
  String get homeNearbyChainsSubtitle;

  /// No description provided for @homeEssentialSupermarkets.
  ///
  /// In en, this message translates to:
  /// **'Supermarkets'**
  String get homeEssentialSupermarkets;

  /// No description provided for @homeEssentialPharmacies.
  ///
  /// In en, this message translates to:
  /// **'Pharmacies'**
  String get homeEssentialPharmacies;

  /// No description provided for @homeEssentialHospitals.
  ///
  /// In en, this message translates to:
  /// **'Hospitals & clinics'**
  String get homeEssentialHospitals;

  /// No description provided for @homeEssentialRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Cafes & restaurants'**
  String get homeEssentialRestaurants;

  /// No description provided for @homeEssentialPlaceTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Demo category shortcut'**
  String get homeEssentialPlaceTypeHint;

  /// No description provided for @homeMapLegendMarkets.
  ///
  /// In en, this message translates to:
  /// **'Markets'**
  String get homeMapLegendMarkets;

  /// No description provided for @homeMapLegendPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get homeMapLegendPharmacy;

  /// No description provided for @homeMapLegendHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get homeMapLegendHealth;

  /// No description provided for @homeMapLegendFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get homeMapLegendFood;

  /// No description provided for @mapPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapPlaceholderTitle;

  /// No description provided for @mapPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Interactive map will connect in a later release.'**
  String get mapPlaceholderBody;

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

  /// No description provided for @mapboxDefaultViewLabel.
  ///
  /// In en, this message translates to:
  /// **'Default map view — Uzbekistan'**
  String get mapboxDefaultViewLabel;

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

  /// No description provided for @searchNearbyRadiusPrefix.
  ///
  /// In en, this message translates to:
  /// **'Radius:'**
  String get searchNearbyRadiusPrefix;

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

  /// No description provided for @branchCoordinateProposedNotice.
  ///
  /// In en, this message translates to:
  /// **'Coordinates here are proposed only. Public nearby search requires backend verification (onboarding branch record).'**
  String get branchCoordinateProposedNotice;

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

  /// No description provided for @categoryPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get categoryPharmacy;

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

  /// No description provided for @nearbyMock1Name.
  ///
  /// In en, this message translates to:
  /// **'Baraka Market'**
  String get nearbyMock1Name;

  /// No description provided for @nearbyMock1Distance.
  ///
  /// In en, this message translates to:
  /// **'0.8 km'**
  String get nearbyMock1Distance;

  /// No description provided for @nearbyMock1Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional neighborhood grocery with fresh produce and everyday essentials (demo listing).'**
  String get nearbyMock1Description;

  /// No description provided for @nearbyMock1Address.
  ///
  /// In en, this message translates to:
  /// **'Sample District, Demo Street 12'**
  String get nearbyMock1Address;

  /// No description provided for @nearbyMock1Hours.
  ///
  /// In en, this message translates to:
  /// **'Daily, 8:00–22:00'**
  String get nearbyMock1Hours;

  /// No description provided for @nearbyMock2Name.
  ///
  /// In en, this message translates to:
  /// **'Samarkand Cafe'**
  String get nearbyMock2Name;

  /// No description provided for @nearbyMock2Distance.
  ///
  /// In en, this message translates to:
  /// **'1.2 km'**
  String get nearbyMock2Distance;

  /// No description provided for @nearbyMock2Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional cafe serving local-style dishes and drinks for this MVP preview.'**
  String get nearbyMock2Description;

  /// No description provided for @nearbyMock2Address.
  ///
  /// In en, this message translates to:
  /// **'Sample District, Demo Avenue 5'**
  String get nearbyMock2Address;

  /// No description provided for @nearbyMock2Hours.
  ///
  /// In en, this message translates to:
  /// **'Mon–Sun, 9:00–23:00'**
  String get nearbyMock2Hours;

  /// No description provided for @nearbyMock3Name.
  ///
  /// In en, this message translates to:
  /// **'Shifo Plus'**
  String get nearbyMock3Name;

  /// No description provided for @nearbyMock3Distance.
  ///
  /// In en, this message translates to:
  /// **'1.5 km'**
  String get nearbyMock3Distance;

  /// No description provided for @nearbyMock3Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional pharmacy mock entry for over-the-counter items in the demo catalog.'**
  String get nearbyMock3Description;

  /// No description provided for @nearbyMock3Address.
  ///
  /// In en, this message translates to:
  /// **'Sample District, Health Lane 3'**
  String get nearbyMock3Address;

  /// No description provided for @nearbyMock3Hours.
  ///
  /// In en, this message translates to:
  /// **'Daily, 8:00–20:00'**
  String get nearbyMock3Hours;

  /// No description provided for @listingMockShop1Name.
  ///
  /// In en, this message translates to:
  /// **'Sample — Tech Corner'**
  String get listingMockShop1Name;

  /// No description provided for @listingMockShop1Distance.
  ///
  /// In en, this message translates to:
  /// **'1.0 km'**
  String get listingMockShop1Distance;

  /// No description provided for @listingMockShop1Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional electronics shop used to preview category listings.'**
  String get listingMockShop1Description;

  /// No description provided for @listingMockShop1Address.
  ///
  /// In en, this message translates to:
  /// **'Demo Mall, Level 1, Unit 7'**
  String get listingMockShop1Address;

  /// No description provided for @listingMockShop1Hours.
  ///
  /// In en, this message translates to:
  /// **'Daily, 10:00–21:00'**
  String get listingMockShop1Hours;

  /// No description provided for @listingMockShop2Name.
  ///
  /// In en, this message translates to:
  /// **'Sample — Style Shop'**
  String get listingMockShop2Name;

  /// No description provided for @listingMockShop2Distance.
  ///
  /// In en, this message translates to:
  /// **'1.8 km'**
  String get listingMockShop2Distance;

  /// No description provided for @listingMockShop2Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional clothing boutique mock for the shops category.'**
  String get listingMockShop2Description;

  /// No description provided for @listingMockShop2Address.
  ///
  /// In en, this message translates to:
  /// **'Demo Bazaar, Row B, Shop 14'**
  String get listingMockShop2Address;

  /// No description provided for @listingMockShop2Hours.
  ///
  /// In en, this message translates to:
  /// **'Tue–Sun, 10:00–19:00'**
  String get listingMockShop2Hours;

  /// No description provided for @listingMockMaster1Name.
  ///
  /// In en, this message translates to:
  /// **'Sample — Pipe Fix'**
  String get listingMockMaster1Name;

  /// No description provided for @listingMockMaster1Distance.
  ///
  /// In en, this message translates to:
  /// **'2.1 km'**
  String get listingMockMaster1Distance;

  /// No description provided for @listingMockMaster1Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional plumbing service mock for home repairs preview.'**
  String get listingMockMaster1Description;

  /// No description provided for @listingMockMaster1Address.
  ///
  /// In en, this message translates to:
  /// **'On-call — demo service area only'**
  String get listingMockMaster1Address;

  /// No description provided for @listingMockMaster1Hours.
  ///
  /// In en, this message translates to:
  /// **'Mon–Sat, 9:00–18:00'**
  String get listingMockMaster1Hours;

  /// No description provided for @listingMockMaster2Name.
  ///
  /// In en, this message translates to:
  /// **'Sample — Electric Help'**
  String get listingMockMaster2Name;

  /// No description provided for @listingMockMaster2Distance.
  ///
  /// In en, this message translates to:
  /// **'2.6 km'**
  String get listingMockMaster2Distance;

  /// No description provided for @listingMockMaster2Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional electrician mock entry for the masters category.'**
  String get listingMockMaster2Description;

  /// No description provided for @listingMockMaster2Address.
  ///
  /// In en, this message translates to:
  /// **'On-call — demo service area only'**
  String get listingMockMaster2Address;

  /// No description provided for @listingMockMaster2Hours.
  ///
  /// In en, this message translates to:
  /// **'Mon–Fri, 8:00–17:00'**
  String get listingMockMaster2Hours;

  /// No description provided for @listingMockRent1Name.
  ///
  /// In en, this message translates to:
  /// **'Sample — Apartment Hub'**
  String get listingMockRent1Name;

  /// No description provided for @listingMockRent1Distance.
  ///
  /// In en, this message translates to:
  /// **'3.0 km'**
  String get listingMockRent1Distance;

  /// No description provided for @listingMockRent1Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional short-term apartment rental mock for the rent category.'**
  String get listingMockRent1Description;

  /// No description provided for @listingMockRent1Address.
  ///
  /// In en, this message translates to:
  /// **'Sample District, Demo Residence Block'**
  String get listingMockRent1Address;

  /// No description provided for @listingMockRent1Hours.
  ///
  /// In en, this message translates to:
  /// **'Office hours: Mon–Fri, 9:00–18:00'**
  String get listingMockRent1Hours;

  /// No description provided for @listingMockRent2Name.
  ///
  /// In en, this message translates to:
  /// **'Sample — Car Rent'**
  String get listingMockRent2Name;

  /// No description provided for @listingMockRent2Distance.
  ///
  /// In en, this message translates to:
  /// **'3.4 km'**
  String get listingMockRent2Distance;

  /// No description provided for @listingMockRent2Description.
  ///
  /// In en, this message translates to:
  /// **'Fictional car rental mock entry for local mobility preview.'**
  String get listingMockRent2Description;

  /// No description provided for @listingMockRent2Address.
  ///
  /// In en, this message translates to:
  /// **'Demo Airport Road, Parking Lot C'**
  String get listingMockRent2Address;

  /// No description provided for @listingMockRent2Hours.
  ///
  /// In en, this message translates to:
  /// **'Daily, 7:00–22:00'**
  String get listingMockRent2Hours;

  /// No description provided for @businessDetailSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get businessDetailSectionAbout;

  /// No description provided for @businessDetailSectionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get businessDetailSectionLocation;

  /// No description provided for @businessDetailSectionHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get businessDetailSectionHours;

  /// No description provided for @businessDetailInfoNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not provided in this demo listing.'**
  String get businessDetailInfoNotAvailable;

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

  /// No description provided for @demoContentBadge.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get demoContentBadge;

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
  /// **'Type a service, store, or category name.'**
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

  /// No description provided for @searchSpellingSuggestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Did you mean'**
  String get searchSpellingSuggestionLabel;

  /// No description provided for @searchLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more results'**
  String get searchLoadMore;

  /// No description provided for @searchSponsoredLabel.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get searchSponsoredLabel;

  /// No description provided for @searchRemoteUnauthorizedTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to search'**
  String get searchRemoteUnauthorizedTitle;

  /// No description provided for @searchRemoteUnauthorizedBody.
  ///
  /// In en, this message translates to:
  /// **'Remote search needs an active session. Sign in and try again.'**
  String get searchRemoteUnauthorizedBody;

  /// No description provided for @searchRemoteUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Search is temporarily unavailable'**
  String get searchRemoteUnavailableTitle;

  /// No description provided for @searchRemoteUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'We could not reach the search service. Check your connection and try again.'**
  String get searchRemoteUnavailableBody;

  /// No description provided for @searchRemoteRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get searchRemoteRetry;

  /// No description provided for @searchCategoryEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get searchCategoryEntrySubtitle;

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

  /// No description provided for @profileOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileOpenTooltip;

  /// No description provided for @profileGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Guest user'**
  String get profileGuestTitle;

  /// No description provided for @profileGuestBody.
  ///
  /// In en, this message translates to:
  /// **'You are using QO‘SHNI without signing in. Account features will arrive in a later release.'**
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
  /// **'No demo offerings yet'**
  String get businessDetailCatalogEmptyTitle;

  /// No description provided for @businessDetailCatalogEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Sample products and services for this business will appear here in future updates.'**
  String get businessDetailCatalogEmptyBody;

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

  /// No description provided for @catalogSamplePriceDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo price: {amount} so\'m'**
  String catalogSamplePriceDemo(int amount);

  /// No description provided for @catalogItemDetailSectionDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get catalogItemDetailSectionDescription;

  /// No description provided for @catalogItemDetailParentBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get catalogItemDetailParentBusiness;

  /// No description provided for @catalogItemDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Offering not found'**
  String get catalogItemDetailNotFoundTitle;

  /// No description provided for @catalogItemDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This demo item does not exist or does not belong to the selected business.'**
  String get catalogItemDetailNotFoundBody;

  /// No description provided for @catalogBarakaFreshBreadName.
  ///
  /// In en, this message translates to:
  /// **'Sample — village bread'**
  String get catalogBarakaFreshBreadName;

  /// No description provided for @catalogBarakaFreshBreadDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional daily bread listing for the demo grocery.'**
  String get catalogBarakaFreshBreadDesc;

  /// No description provided for @catalogBarakaDailyBasketName.
  ///
  /// In en, this message translates to:
  /// **'Sample — essentials basket'**
  String get catalogBarakaDailyBasketName;

  /// No description provided for @catalogBarakaDailyBasketDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional bundle of pantry staples (demo only).'**
  String get catalogBarakaDailyBasketDesc;

  /// No description provided for @catalogSamarkandPlovName.
  ///
  /// In en, this message translates to:
  /// **'Sample — house plov'**
  String get catalogSamarkandPlovName;

  /// No description provided for @catalogSamarkandPlovDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional single-portion plov for menu preview.'**
  String get catalogSamarkandPlovDesc;

  /// No description provided for @catalogSamarkandGreenTeaName.
  ///
  /// In en, this message translates to:
  /// **'Sample — green tea'**
  String get catalogSamarkandGreenTeaName;

  /// No description provided for @catalogSamarkandGreenTeaDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional teapot serving for the demo cafe.'**
  String get catalogSamarkandGreenTeaDesc;

  /// No description provided for @catalogShifoVitaminCName.
  ///
  /// In en, this message translates to:
  /// **'Sample — vitamin C tablets'**
  String get catalogShifoVitaminCName;

  /// No description provided for @catalogShifoVitaminCDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional OTC item; not a real pharmacy product.'**
  String get catalogShifoVitaminCDesc;

  /// No description provided for @catalogShifoFirstAidKitName.
  ///
  /// In en, this message translates to:
  /// **'Sample — first aid kit'**
  String get catalogShifoFirstAidKitName;

  /// No description provided for @catalogShifoFirstAidKitDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional basic kit for demonstration.'**
  String get catalogShifoFirstAidKitDesc;

  /// No description provided for @catalogTechUsbHubName.
  ///
  /// In en, this message translates to:
  /// **'Sample — USB hub'**
  String get catalogTechUsbHubName;

  /// No description provided for @catalogTechUsbHubDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional accessory for the demo electronics shop.'**
  String get catalogTechUsbHubDesc;

  /// No description provided for @catalogTechPhoneCaseName.
  ///
  /// In en, this message translates to:
  /// **'Sample — phone case'**
  String get catalogTechPhoneCaseName;

  /// No description provided for @catalogTechPhoneCaseDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional universal case listing.'**
  String get catalogTechPhoneCaseDesc;

  /// No description provided for @catalogStyleCottonTeeName.
  ///
  /// In en, this message translates to:
  /// **'Sample — cotton T-shirt'**
  String get catalogStyleCottonTeeName;

  /// No description provided for @catalogStyleCottonTeeDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional apparel item for the demo boutique.'**
  String get catalogStyleCottonTeeDesc;

  /// No description provided for @catalogPipeLeakVisitName.
  ///
  /// In en, this message translates to:
  /// **'Sample — leak inspection'**
  String get catalogPipeLeakVisitName;

  /// No description provided for @catalogPipeLeakVisitDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional call-out plumbing service (demo).'**
  String get catalogPipeLeakVisitDesc;

  /// No description provided for @catalogPipeTapInstallName.
  ///
  /// In en, this message translates to:
  /// **'Sample — tap installation'**
  String get catalogPipeTapInstallName;

  /// No description provided for @catalogPipeTapInstallDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional installation service with demo pricing.'**
  String get catalogPipeTapInstallDesc;

  /// No description provided for @catalogElectricSocketCheckName.
  ///
  /// In en, this message translates to:
  /// **'Sample — socket safety check'**
  String get catalogElectricSocketCheckName;

  /// No description provided for @catalogElectricSocketCheckDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional electrician visit for the demo catalog.'**
  String get catalogElectricSocketCheckDesc;

  /// No description provided for @catalogRentStudioNightName.
  ///
  /// In en, this message translates to:
  /// **'Sample — studio (1 night)'**
  String get catalogRentStudioNightName;

  /// No description provided for @catalogRentStudioNightDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional short-stay listing; not a real rental.'**
  String get catalogRentStudioNightDesc;

  /// No description provided for @catalogRentSedanDayName.
  ///
  /// In en, this message translates to:
  /// **'Sample — sedan (1 day)'**
  String get catalogRentSedanDayName;

  /// No description provided for @catalogRentSedanDayDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional car hire listing for demo purposes.'**
  String get catalogRentSedanDayDesc;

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
  /// **'{itemName} added to cart (demo)'**
  String cartAddedSnackBar(String itemName);

  /// No description provided for @cartCannotAddNoPrice.
  ///
  /// In en, this message translates to:
  /// **'This demo item has no sample price and cannot be added to the cart total.'**
  String get cartCannotAddNoPrice;

  /// No description provided for @cartEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Browse businesses and add demo products or services from an offering page.'**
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
  /// **'Remove all demo items from your cart?'**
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

  /// No description provided for @cartDemoAmountUzs.
  ///
  /// In en, this message translates to:
  /// **'{amount} so\'m (demo sample price)'**
  String cartDemoAmountUzs(String amount);

  /// No description provided for @cartLineSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Line subtotal (demo): {amount}'**
  String cartLineSubtotal(String amount);

  /// No description provided for @cartEstimatedTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated demo total: {amount}'**
  String cartEstimatedTotalLabel(String amount);

  /// No description provided for @cartDemoEstimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is a local demo estimate only — not a quote, invoice, or payment.'**
  String get cartDemoEstimateDisclaimer;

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

  /// No description provided for @checkoutReviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Review your demo cart. No payment or personal details are collected in this preview.'**
  String get checkoutReviewNotice;

  /// No description provided for @checkoutConfirmDemoOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirm demo order'**
  String get checkoutConfirmDemoOrder;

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
  /// **'Your cart is empty. Add demo items before checkout.'**
  String get checkoutEmptyBody;

  /// No description provided for @checkoutPreparationNotice.
  ///
  /// In en, this message translates to:
  /// **'Checkout preparation only — prices come from the demo catalog calculator. No order is placed until you explicitly confirm the separate demo step.'**
  String get checkoutPreparationNotice;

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
  /// **'Your cart changed after this quote. Update the quote before confirming the demo order.'**
  String get checkoutQuoteStaleBody;

  /// No description provided for @checkoutPricingErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing unavailable'**
  String get checkoutPricingErrorTitle;

  /// No description provided for @checkoutPricingErrorBody.
  ///
  /// In en, this message translates to:
  /// **'We could not price one or more cart lines from the demo catalog.'**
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

  /// No description provided for @checkoutMultiBusinessNotice.
  ///
  /// In en, this message translates to:
  /// **'Items from multiple demo businesses are grouped separately. One parent checkout may create multiple business orders in a future release.'**
  String get checkoutMultiBusinessNotice;

  /// No description provided for @checkoutServerOrderSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Server order'**
  String get checkoutServerOrderSectionTitle;

  /// No description provided for @checkoutServerOrderUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Price and stock come from the server catalog. Only “Namuna” sample businesses exist for now; online payment is not connected yet.'**
  String get checkoutServerOrderUnavailableBody;

  /// No description provided for @checkoutServerOrderTryAction.
  ///
  /// In en, this message translates to:
  /// **'Place order on server'**
  String get checkoutServerOrderTryAction;

  /// No description provided for @checkoutServerOrderCatalogUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The server catalog is not available right now. Try again later.'**
  String get checkoutServerOrderCatalogUnavailable;

  /// No description provided for @checkoutServerOrderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Server accepted placement (order {orderId}). Payment and fulfilment are still separate.'**
  String checkoutServerOrderSuccess(String orderId);

  /// No description provided for @checkoutServerOrderNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'API base URL is not configured for server placement.'**
  String get checkoutServerOrderNotConfigured;

  /// No description provided for @checkoutServerOrderSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to check server placement.'**
  String get checkoutServerOrderSignInRequired;

  /// No description provided for @checkoutDemoOrderSeparateNotice.
  ///
  /// In en, this message translates to:
  /// **'Demo order confirmation below is local only and is not a server-confirmed purchase.'**
  String get checkoutDemoOrderSeparateNotice;

  /// No description provided for @checkoutSessionCorrelationLabel.
  ///
  /// In en, this message translates to:
  /// **'Checkout reference: {reference}'**
  String checkoutSessionCorrelationLabel(String reference);

  /// No description provided for @demoOrderConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo confirmation'**
  String get demoOrderConfirmationTitle;

  /// No description provided for @demoOrderPreparedHeading.
  ///
  /// In en, this message translates to:
  /// **'Demo order prepared'**
  String get demoOrderPreparedHeading;

  /// No description provided for @demoOrderReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo reference: {referenceId}'**
  String demoOrderReferenceLabel(String referenceId);

  /// No description provided for @demoOrderNoRealSubmissionNotice.
  ///
  /// In en, this message translates to:
  /// **'No real order was sent to any business. No payment was taken and no delivery or booking was scheduled.'**
  String get demoOrderNoRealSubmissionNotice;

  /// No description provided for @demoOrderReturnHome.
  ///
  /// In en, this message translates to:
  /// **'Return to Home'**
  String get demoOrderReturnHome;

  /// No description provided for @demoOrderInvalidTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirmation unavailable'**
  String get demoOrderInvalidTitle;

  /// No description provided for @demoOrderInvalidBody.
  ///
  /// In en, this message translates to:
  /// **'This demo confirmation is missing or expired. Start again from the cart.'**
  String get demoOrderInvalidBody;

  /// No description provided for @demoOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get demoOrdersTitle;

  /// No description provided for @demoOrdersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No demo orders yet'**
  String get demoOrdersEmptyTitle;

  /// No description provided for @demoOrdersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm a demo checkout to see a local order preview here. Nothing is sent to businesses.'**
  String get demoOrdersEmptyBody;

  /// No description provided for @demoOrdersListSummary.
  ///
  /// In en, this message translates to:
  /// **'{lineCount, plural, =1{1 line · {unitCount} unit} other{{lineCount} lines · {unitCount} units}}'**
  String demoOrdersListSummary(int lineCount, int unitCount);

  /// No description provided for @demoOrderDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo order'**
  String get demoOrderDetailTitle;

  /// No description provided for @demoOrderDetailNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Order not found'**
  String get demoOrderDetailNotFoundTitle;

  /// No description provided for @demoOrderDetailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This demo order is not in your current session history. Confirm a new demo order or return home.'**
  String get demoOrderDetailNotFoundBody;

  /// No description provided for @demoOrderStatusPreparedNotSent.
  ///
  /// In en, this message translates to:
  /// **'Demo prepared — not sent'**
  String get demoOrderStatusPreparedNotSent;

  /// No description provided for @demoOrderStatusLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Status is stored only on this device for the demo. There is no business acceptance, payment, delivery, or booking progress.'**
  String get demoOrderStatusLocalOnlyNote;

  /// No description provided for @demoOrderViewHistory.
  ///
  /// In en, this message translates to:
  /// **'View order history'**
  String get demoOrderViewHistory;

  /// No description provided for @profileDemoOrdersSavedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No demo orders this session} =1{1 demo order this session} other{{count} demo orders this session}}'**
  String profileDemoOrdersSavedCount(int count);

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

  /// No description provided for @businessCenterIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your business (preview)'**
  String get businessCenterIntroTitle;

  /// No description provided for @businessCenterIntroBody.
  ///
  /// In en, this message translates to:
  /// **'This MVP demonstrates how a business owner might prepare a profile. Nothing here is published publicly or saved to a server.'**
  String get businessCenterIntroBody;

  /// No description provided for @businessCenterSessionNotice.
  ///
  /// In en, this message translates to:
  /// **'Drafts exist only in this browser session and disappear after a refresh or restart.'**
  String get businessCenterSessionNotice;

  /// No description provided for @businessCenterYourProfilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your session drafts'**
  String get businessCenterYourProfilesTitle;

  /// No description provided for @businessCenterEmptyDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'No drafts yet'**
  String get businessCenterEmptyDraftsTitle;

  /// No description provided for @businessCenterEmptyDraftsBody.
  ///
  /// In en, this message translates to:
  /// **'Create a business profile to preview how your listing could look. It stays on this device only.'**
  String get businessCenterEmptyDraftsBody;

  /// No description provided for @businessCenterCreateProfile.
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get businessCenterCreateProfile;

  /// No description provided for @businessCenterSampleSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Example profile'**
  String get businessCenterSampleSectionTitle;

  /// No description provided for @businessCenterSampleSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Read-only fictional demo — not a verified business and not shown to customers in Search or Home.'**
  String get businessCenterSampleSectionBody;

  /// No description provided for @businessProfileSampleBadge.
  ///
  /// In en, this message translates to:
  /// **'Sample demo'**
  String get businessProfileSampleBadge;

  /// No description provided for @businessPlannedSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming in later phases'**
  String get businessPlannedSectionTitle;

  /// No description provided for @businessPlannedSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Planned business capabilities (not available in this MVP):'**
  String get businessPlannedSectionBody;

  /// No description provided for @businessPlannedProducts.
  ///
  /// In en, this message translates to:
  /// **'Products and services management'**
  String get businessPlannedProducts;

  /// No description provided for @businessPlannedAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability and inventory'**
  String get businessPlannedAvailability;

  /// No description provided for @businessPlannedOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders and bookings'**
  String get businessPlannedOrders;

  /// No description provided for @businessPlannedRental.
  ///
  /// In en, this message translates to:
  /// **'Rental scheduling and deposits'**
  String get businessPlannedRental;

  /// No description provided for @businessPlannedStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff and permissions'**
  String get businessPlannedStaff;

  /// No description provided for @businessPlannedAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Business analytics'**
  String get businessPlannedAnalytics;

  /// No description provided for @businessSampleRentalName.
  ///
  /// In en, this message translates to:
  /// **'Sample — Perforator and tool rental'**
  String get businessSampleRentalName;

  /// No description provided for @businessSampleRentalDescription.
  ///
  /// In en, this message translates to:
  /// **'Fictional rental shop example for the Business Center demo. No real inventory, prices, or bookings.'**
  String get businessSampleRentalDescription;

  /// No description provided for @businessSampleRentalAddress.
  ///
  /// In en, this message translates to:
  /// **'Demo District, Sample Workshop Lane 3 (not a real address)'**
  String get businessSampleRentalAddress;

  /// No description provided for @businessSampleRentalHours.
  ///
  /// In en, this message translates to:
  /// **'Mon–Sat, 9:00–18:00 (demo hours)'**
  String get businessSampleRentalHours;

  /// No description provided for @businessSampleRentalPhone.
  ///
  /// In en, this message translates to:
  /// **'+998 00 000 00 00 (example)'**
  String get businessSampleRentalPhone;

  /// No description provided for @businessProfileDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Business profile'**
  String get businessProfileDetailTitle;

  /// No description provided for @businessProfileEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get businessProfileEditAction;

  /// No description provided for @businessProfileSampleReadOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'This is a read-only sample profile for demonstration. It is not published and cannot be edited directly.'**
  String get businessProfileSampleReadOnlyNotice;

  /// No description provided for @businessProfileDraftLocalNotice.
  ///
  /// In en, this message translates to:
  /// **'This is a local draft only. Saving does not publish your business or contact customers.'**
  String get businessProfileDraftLocalNotice;

  /// No description provided for @businessProfileCopySampleToDraft.
  ///
  /// In en, this message translates to:
  /// **'Copy example into new draft'**
  String get businessProfileCopySampleToDraft;

  /// No description provided for @businessProfileNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile not found'**
  String get businessProfileNotFoundTitle;

  /// No description provided for @businessProfileNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This profile is not available in the current session. Return to Business Center and try again.'**
  String get businessProfileNotFoundBody;

  /// No description provided for @businessProfileFormCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New business profile'**
  String get businessProfileFormCreateTitle;

  /// No description provided for @businessProfileFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit business profile'**
  String get businessProfileFormEditTitle;

  /// No description provided for @businessProfileFormLocalSaveNotice.
  ///
  /// In en, this message translates to:
  /// **'Changes are stored locally for this session only — not published online.'**
  String get businessProfileFormLocalSaveNotice;

  /// No description provided for @businessProfileFieldName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get businessProfileFieldName;

  /// No description provided for @businessProfileFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get businessProfileFieldCategory;

  /// No description provided for @businessProfileFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get businessProfileFieldDescription;

  /// No description provided for @businessProfileFieldAddress.
  ///
  /// In en, this message translates to:
  /// **'Address or location'**
  String get businessProfileFieldAddress;

  /// No description provided for @businessProfileFieldHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get businessProfileFieldHours;

  /// No description provided for @businessProfileFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get businessProfileFieldPhone;

  /// No description provided for @businessProfileFieldPhoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Contact phone (optional)'**
  String get businessProfileFieldPhoneOptional;

  /// No description provided for @businessProfileValidationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a business name'**
  String get businessProfileValidationNameRequired;

  /// No description provided for @businessProfileValidationDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a description'**
  String get businessProfileValidationDescriptionRequired;

  /// No description provided for @businessProfileValidationAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an address or location'**
  String get businessProfileValidationAddressRequired;

  /// No description provided for @businessProfileValidationHoursRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter working hours'**
  String get businessProfileValidationHoursRequired;

  /// No description provided for @businessProfileSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get businessProfileSaveAction;

  /// No description provided for @businessProfileCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get businessProfileCancelAction;

  /// No description provided for @businessOfferingsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Products & services'**
  String get businessOfferingsSectionTitle;

  /// No description provided for @businessOfferingAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get businessOfferingAddAction;

  /// No description provided for @businessOfferingsOwnerNotice.
  ///
  /// In en, this message translates to:
  /// **'Local demo catalog for your draft only — not visible to customers in Search or Home.'**
  String get businessOfferingsOwnerNotice;

  /// No description provided for @businessOfferingsSampleNotice.
  ///
  /// In en, this message translates to:
  /// **'Demonstration listings only — not editable and not published.'**
  String get businessOfferingsSampleNotice;

  /// No description provided for @businessOfferingsEmptyOwner.
  ///
  /// In en, this message translates to:
  /// **'No offerings yet. Add a product, service, or rental item to preview your catalog.'**
  String get businessOfferingsEmptyOwner;

  /// No description provided for @businessOfferingsEmptySample.
  ///
  /// In en, this message translates to:
  /// **'This sample profile has no demonstration items while samples are disabled.'**
  String get businessOfferingsEmptySample;

  /// No description provided for @businessOfferingKindProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get businessOfferingKindProduct;

  /// No description provided for @businessOfferingKindService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get businessOfferingKindService;

  /// No description provided for @businessOfferingKindRental.
  ///
  /// In en, this message translates to:
  /// **'Rental item'**
  String get businessOfferingKindRental;

  /// No description provided for @businessPricingUnitPerItem.
  ///
  /// In en, this message translates to:
  /// **'per item'**
  String get businessPricingUnitPerItem;

  /// No description provided for @businessPricingUnitPerHour.
  ///
  /// In en, this message translates to:
  /// **'per hour'**
  String get businessPricingUnitPerHour;

  /// No description provided for @businessPricingUnitPerDay.
  ///
  /// In en, this message translates to:
  /// **'per day'**
  String get businessPricingUnitPerDay;

  /// No description provided for @businessOfferingNoDemoPrice.
  ///
  /// In en, this message translates to:
  /// **'No demo sample price'**
  String get businessOfferingNoDemoPrice;

  /// No description provided for @businessOfferingDemoPriceLine.
  ///
  /// In en, this message translates to:
  /// **'Demo sample: {amount} ({unit})'**
  String businessOfferingDemoPriceLine(String amount, String unit);

  /// No description provided for @businessOfferingDemoDepositLine.
  ///
  /// In en, this message translates to:
  /// **'Demo deposit (not charged): {amount}'**
  String businessOfferingDemoDepositLine(String amount);

  /// No description provided for @businessOfferingEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit offering'**
  String get businessOfferingEditAction;

  /// No description provided for @businessOfferingDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Remove offering'**
  String get businessOfferingDeleteAction;

  /// No description provided for @businessOfferingDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove offering?'**
  String get businessOfferingDeleteConfirmTitle;

  /// No description provided for @businessOfferingDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Remove this offering from your local draft? This cannot be undone after refresh.'**
  String get businessOfferingDeleteConfirmBody;

  /// No description provided for @businessOfferingDeleteConfirmYes.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get businessOfferingDeleteConfirmYes;

  /// No description provided for @businessOfferingFormCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New offering'**
  String get businessOfferingFormCreateTitle;

  /// No description provided for @businessOfferingFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit offering'**
  String get businessOfferingFormEditTitle;

  /// No description provided for @businessOfferingFormLocalNotice.
  ///
  /// In en, this message translates to:
  /// **'Offerings stay on this device for the session only — not published to customers.'**
  String get businessOfferingFormLocalNotice;

  /// No description provided for @businessOfferingFieldName.
  ///
  /// In en, this message translates to:
  /// **'Offering name'**
  String get businessOfferingFieldName;

  /// No description provided for @businessOfferingFieldKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get businessOfferingFieldKind;

  /// No description provided for @businessOfferingFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get businessOfferingFieldDescription;

  /// No description provided for @businessOfferingFieldPricingUnit.
  ///
  /// In en, this message translates to:
  /// **'Pricing unit'**
  String get businessOfferingFieldPricingUnit;

  /// No description provided for @businessOfferingFieldDemoPriceOptional.
  ///
  /// In en, this message translates to:
  /// **'Demo sample price (UZS, optional)'**
  String get businessOfferingFieldDemoPriceOptional;

  /// No description provided for @businessOfferingFieldDemoDepositOptional.
  ///
  /// In en, this message translates to:
  /// **'Demo deposit (UZS, optional)'**
  String get businessOfferingFieldDemoDepositOptional;

  /// No description provided for @businessOfferingValidationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an offering name'**
  String get businessOfferingValidationNameRequired;

  /// No description provided for @businessOfferingValidationDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a description'**
  String get businessOfferingValidationDescriptionRequired;

  /// No description provided for @businessOfferingValidationUzsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid non-negative whole number in soums'**
  String get businessOfferingValidationUzsInvalid;

  /// No description provided for @businessOfferingSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save offering'**
  String get businessOfferingSaveAction;

  /// No description provided for @businessOfferingProfileNotEditable.
  ///
  /// In en, this message translates to:
  /// **'Offerings can only be managed for your own session drafts.'**
  String get businessOfferingProfileNotEditable;

  /// No description provided for @businessOfferingNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This offering was not found or does not belong to this profile.'**
  String get businessOfferingNotFoundBody;

  /// No description provided for @businessSampleOfferingPerforatorName.
  ///
  /// In en, this message translates to:
  /// **'Sample — perforator (rental demo)'**
  String get businessSampleOfferingPerforatorName;

  /// No description provided for @businessSampleOfferingPerforatorDesc.
  ///
  /// In en, this message translates to:
  /// **'Fictional tool rental listing for demonstration. No calendar, availability, or real deposit.'**
  String get businessSampleOfferingPerforatorDesc;

  /// No description provided for @businessInventorySummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory & availability'**
  String get businessInventorySummaryTitle;

  /// No description provided for @businessInventorySummaryCounts.
  ///
  /// In en, this message translates to:
  /// **'Configured {configured} of {total} offerings · Active {active} · Paused {paused}'**
  String businessInventorySummaryCounts(
    int configured,
    int total,
    int active,
    int paused,
  );

  /// No description provided for @businessInventorySummaryNotice.
  ///
  /// In en, this message translates to:
  /// **'Demo quantities and pause flags are manual and local — not synced to customers or reservations.'**
  String get businessInventorySummaryNotice;

  /// No description provided for @businessInventoryManageAction.
  ///
  /// In en, this message translates to:
  /// **'Manage inventory & availability'**
  String get businessInventoryManageAction;

  /// No description provided for @businessInventoryPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory & availability'**
  String get businessInventoryPageTitle;

  /// No description provided for @businessInventoryPageIntro.
  ///
  /// In en, this message translates to:
  /// **'Set demo stock or pause flags for your session offerings. This is not a live reservation system.'**
  String get businessInventoryPageIntro;

  /// No description provided for @businessInventoryProfileNotEditable.
  ///
  /// In en, this message translates to:
  /// **'Inventory can only be managed for your own session drafts.'**
  String get businessInventoryProfileNotEditable;

  /// No description provided for @businessInventoryNoOfferingsTitle.
  ///
  /// In en, this message translates to:
  /// **'No offerings yet'**
  String get businessInventoryNoOfferingsTitle;

  /// No description provided for @businessInventoryNoOfferingsBody.
  ///
  /// In en, this message translates to:
  /// **'Add products, services, or rental items on the profile page before configuring inventory.'**
  String get businessInventoryNoOfferingsBody;

  /// No description provided for @businessInventoryBackToProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to profile'**
  String get businessInventoryBackToProfile;

  /// No description provided for @businessInventoryNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get businessInventoryNotConfigured;

  /// No description provided for @businessInventoryStateActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get businessInventoryStateActive;

  /// No description provided for @businessInventoryStatePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get businessInventoryStatePaused;

  /// No description provided for @businessInventoryServiceStatus.
  ///
  /// In en, this message translates to:
  /// **'Status: {state} (demo — no appointment schedule)'**
  String businessInventoryServiceStatus(String state);

  /// No description provided for @businessInventoryProductStock.
  ///
  /// In en, this message translates to:
  /// **'{available} available of {total} · {state}'**
  String businessInventoryProductStock(int available, int total, String state);

  /// No description provided for @businessInventoryRentalUnits.
  ///
  /// In en, this message translates to:
  /// **'{available} available of {total} units · {state} (manual demo count)'**
  String businessInventoryRentalUnits(int available, int total, String state);

  /// No description provided for @businessInventoryConfigureAction.
  ///
  /// In en, this message translates to:
  /// **'Configure'**
  String get businessInventoryConfigureAction;

  /// No description provided for @businessInventoryEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit inventory'**
  String get businessInventoryEditAction;

  /// No description provided for @businessInventoryEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit inventory'**
  String get businessInventoryEditTitle;

  /// No description provided for @businessInventoryLocalNotice.
  ///
  /// In en, this message translates to:
  /// **'Local demo settings only — not published to the consumer app.'**
  String get businessInventoryLocalNotice;

  /// No description provided for @businessInventoryRentalManualNotice.
  ///
  /// In en, this message translates to:
  /// **'Available units are entered manually for demo. Reservations and returns do not update this count automatically.'**
  String get businessInventoryRentalManualNotice;

  /// No description provided for @businessInventoryAvailabilityToggle.
  ///
  /// In en, this message translates to:
  /// **'Offering active'**
  String get businessInventoryAvailabilityToggle;

  /// No description provided for @businessInventoryFieldStockTotal.
  ///
  /// In en, this message translates to:
  /// **'Total stock (units)'**
  String get businessInventoryFieldStockTotal;

  /// No description provided for @businessInventoryFieldStockAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available stock (units)'**
  String get businessInventoryFieldStockAvailable;

  /// No description provided for @businessInventoryFieldTotalUnits.
  ///
  /// In en, this message translates to:
  /// **'Total equipment units'**
  String get businessInventoryFieldTotalUnits;

  /// No description provided for @businessInventoryFieldAvailableUnits.
  ///
  /// In en, this message translates to:
  /// **'Available units now'**
  String get businessInventoryFieldAvailableUnits;

  /// No description provided for @businessInventoryValidationQuantityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity'**
  String get businessInventoryValidationQuantityRequired;

  /// No description provided for @businessInventoryValidationQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid non-negative whole number'**
  String get businessInventoryValidationQuantityInvalid;

  /// No description provided for @businessInventoryValidationAvailableExceedsTotal.
  ///
  /// In en, this message translates to:
  /// **'Available quantity cannot exceed total'**
  String get businessInventoryValidationAvailableExceedsTotal;

  /// No description provided for @businessInventorySaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save inventory'**
  String get businessInventorySaveAction;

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

  /// No description provided for @authSignedInTitle.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get authSignedInTitle;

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

  /// No description provided for @userProfileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile.'**
  String get userProfileLoadError;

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

  /// No description provided for @businessCenterOnboardingAction.
  ///
  /// In en, this message translates to:
  /// **'Open registration'**
  String get businessCenterOnboardingAction;

  /// No description provided for @businessLiveCatalogTitle.
  ///
  /// In en, this message translates to:
  /// **'Live catalog'**
  String get businessLiveCatalogTitle;

  /// No description provided for @businessLiveCatalogLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking whether a verified business application is linked. Sample profiles on this screen are not the live catalog.'**
  String get businessLiveCatalogLoading;

  /// No description provided for @businessLiveCatalogApiOff.
  ///
  /// In en, this message translates to:
  /// **'The live catalog API is not connected. Sample profiles on this screen are not your business catalog.'**
  String get businessLiveCatalogApiOff;

  /// No description provided for @businessLiveCatalogSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage the live catalog. Sample profiles are not used in its place.'**
  String get businessLiveCatalogSignedOut;

  /// No description provided for @businessLiveCatalogSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again to manage the live catalog.'**
  String get businessLiveCatalogSessionEnded;

  /// No description provided for @businessLiveCatalogNoApplication.
  ///
  /// In en, this message translates to:
  /// **'No verified business application is linked, so the live catalog is unavailable. Sample profiles are not used as that catalog.'**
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

  /// No description provided for @businessLiveCatalogReady.
  ///
  /// In en, this message translates to:
  /// **'Live catalog is linked to verified application {applicationId}. Sample profiles on this screen stay separate.'**
  String businessLiveCatalogReady(String applicationId);

  /// No description provided for @businessLiveCatalogSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Catalog items'**
  String get businessLiveCatalogSectionTitle;

  /// No description provided for @businessLiveCatalogClosed.
  ///
  /// In en, this message translates to:
  /// **'Live catalog management is closed. Sample offerings are not shown here.'**
  String get businessLiveCatalogClosed;

  /// No description provided for @businessLiveCatalogEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'The live catalog is empty'**
  String get businessLiveCatalogEmptyTitle;

  /// No description provided for @businessLiveCatalogEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No catalog items have been saved on the server yet. Sample offerings are not added here.'**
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

  /// No description provided for @businessCenterOwnerProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Business profile'**
  String get businessCenterOwnerProfileTitle;

  /// No description provided for @businessCenterOwnerProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Preview your business-level profile. Saved only in this session until backend sync arrives.'**
  String get businessCenterOwnerProfileBody;

  /// No description provided for @ownerProfileOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Business profile'**
  String get ownerProfileOverviewTitle;

  /// No description provided for @ownerProfilePreviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Preview — saved only in this session. Not published or verified.'**
  String get ownerProfilePreviewNotice;

  /// No description provided for @ownerProfileStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile status'**
  String get ownerProfileStatusLabel;

  /// No description provided for @ownerProfileStatusPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview draft'**
  String get ownerProfileStatusPreview;

  /// No description provided for @ownerProfileCompletenessLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile completeness'**
  String get ownerProfileCompletenessLabel;

  /// No description provided for @ownerProfileEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get ownerProfileEditAction;

  /// No description provided for @ownerProfileViewAction.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get ownerProfileViewAction;

  /// No description provided for @ownerProfileSectionBasics.
  ///
  /// In en, this message translates to:
  /// **'Basic information'**
  String get ownerProfileSectionBasics;

  /// No description provided for @ownerProfileSectionContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get ownerProfileSectionContact;

  /// No description provided for @ownerProfileSectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Preview settings'**
  String get ownerProfileSectionSettings;

  /// No description provided for @ownerProfileLegalName.
  ///
  /// In en, this message translates to:
  /// **'Legal business name'**
  String get ownerProfileLegalName;

  /// No description provided for @ownerProfileDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get ownerProfileDisplayName;

  /// No description provided for @ownerProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Business description'**
  String get ownerProfileDescription;

  /// No description provided for @ownerProfileCategory.
  ///
  /// In en, this message translates to:
  /// **'Service category'**
  String get ownerProfileCategory;

  /// No description provided for @ownerProfileContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get ownerProfileContactPhone;

  /// No description provided for @ownerProfileContactEmail.
  ///
  /// In en, this message translates to:
  /// **'Contact email'**
  String get ownerProfileContactEmail;

  /// No description provided for @ownerProfileWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website (preview)'**
  String get ownerProfileWebsite;

  /// No description provided for @ownerProfileVisibility.
  ///
  /// In en, this message translates to:
  /// **'Profile visibility (preview)'**
  String get ownerProfileVisibility;

  /// No description provided for @ownerProfileVisibilityHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden in preview'**
  String get ownerProfileVisibilityHidden;

  /// No description provided for @ownerProfileVisibilityVisible.
  ///
  /// In en, this message translates to:
  /// **'Visible in preview UI only'**
  String get ownerProfileVisibilityVisible;

  /// No description provided for @ownerProfileEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit business profile'**
  String get ownerProfileEditorTitle;

  /// No description provided for @ownerProfileSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get ownerProfileSaveAction;

  /// No description provided for @ownerProfileCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ownerProfileCancelAction;

  /// No description provided for @ownerProfileSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile saved for this session.'**
  String get ownerProfileSaveSuccess;

  /// No description provided for @ownerProfileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your edits are still in the form.'**
  String get ownerProfileSaveFailed;

  /// No description provided for @ownerProfileDiscardConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get ownerProfileDiscardConfirmTitle;

  /// No description provided for @ownerProfileDiscardConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved edits will be lost.'**
  String get ownerProfileDiscardConfirmBody;

  /// No description provided for @ownerProfileDiscardConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get ownerProfileDiscardConfirmAction;

  /// No description provided for @ownerProfileValidationLegalName.
  ///
  /// In en, this message translates to:
  /// **'Enter the legal business name'**
  String get ownerProfileValidationLegalName;

  /// No description provided for @ownerProfileValidationDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Enter a display name'**
  String get ownerProfileValidationDisplayName;

  /// No description provided for @ownerProfileValidationDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter a business description'**
  String get ownerProfileValidationDescription;

  /// No description provided for @ownerProfileValidationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get ownerProfileValidationEmail;

  /// No description provided for @ownerProfileValidationWebsite.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid website URL'**
  String get ownerProfileValidationWebsite;

  /// No description provided for @businessCenterBranchesTitle.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get businessCenterBranchesTitle;

  /// No description provided for @businessCenterBranchesBody.
  ///
  /// In en, this message translates to:
  /// **'Manage branch locations, hours, and contacts in preview mode.'**
  String get businessCenterBranchesBody;

  /// No description provided for @branchListTitle.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branchListTitle;

  /// No description provided for @branchPreviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Preview — branches are saved only in this session. Not published to search or maps.'**
  String get branchPreviewNotice;

  /// No description provided for @branchProfileIncompleteNotice.
  ///
  /// In en, this message translates to:
  /// **'Complete your business profile preview before branches can sync to a real business later.'**
  String get branchProfileIncompleteNotice;

  /// No description provided for @branchOpenBusinessProfileAction.
  ///
  /// In en, this message translates to:
  /// **'Open business profile'**
  String get branchOpenBusinessProfileAction;

  /// No description provided for @branchAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add branch'**
  String get branchAddAction;

  /// No description provided for @branchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No branches yet'**
  String get branchEmptyTitle;

  /// No description provided for @branchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a preview branch to plan locations and opening hours.'**
  String get branchEmptyBody;

  /// No description provided for @branchStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get branchStatusActive;

  /// No description provided for @branchStatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get branchStatusInactive;

  /// No description provided for @branchScheduleClosedAllWeek.
  ///
  /// In en, this message translates to:
  /// **'Closed all week'**
  String get branchScheduleClosedAllWeek;

  /// No description provided for @branchDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch details'**
  String get branchDetailTitle;

  /// No description provided for @branchEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit branch'**
  String get branchEditAction;

  /// No description provided for @branchNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch not found'**
  String get branchNotFoundTitle;

  /// No description provided for @branchNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This branch is not in your session preview.'**
  String get branchNotFoundBody;

  /// No description provided for @branchBackToListAction.
  ///
  /// In en, this message translates to:
  /// **'Back to branches'**
  String get branchBackToListAction;

  /// No description provided for @branchSectionBasics.
  ///
  /// In en, this message translates to:
  /// **'Basic information'**
  String get branchSectionBasics;

  /// No description provided for @branchSectionHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get branchSectionHours;

  /// No description provided for @branchSectionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location (preview)'**
  String get branchSectionLocation;

  /// No description provided for @branchFieldName.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get branchFieldName;

  /// No description provided for @branchFieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get branchFieldCity;

  /// No description provided for @branchFieldAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get branchFieldAddress;

  /// No description provided for @branchFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get branchFieldPhone;

  /// No description provided for @branchFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Branch status'**
  String get branchFieldStatus;

  /// No description provided for @branchFieldOpenTime.
  ///
  /// In en, this message translates to:
  /// **'Opens'**
  String get branchFieldOpenTime;

  /// No description provided for @branchFieldCloseTime.
  ///
  /// In en, this message translates to:
  /// **'Closes'**
  String get branchFieldCloseTime;

  /// No description provided for @branchFieldLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude (demo)'**
  String get branchFieldLatitude;

  /// No description provided for @branchFieldLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude (demo)'**
  String get branchFieldLongitude;

  /// No description provided for @branchDayClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get branchDayClosed;

  /// No description provided for @branchLocationDemoHint.
  ///
  /// In en, this message translates to:
  /// **'Demo coordinates only — no map or geocoding in this phase.'**
  String get branchLocationDemoHint;

  /// No description provided for @branchEditorCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get branchEditorCreateTitle;

  /// No description provided for @branchEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit branch'**
  String get branchEditorEditTitle;

  /// No description provided for @branchSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save branch'**
  String get branchSaveAction;

  /// No description provided for @branchCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get branchCancelAction;

  /// No description provided for @branchSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Branch saved for this session.'**
  String get branchSaveSuccess;

  /// No description provided for @branchSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your edits are still in the form.'**
  String get branchSaveFailed;

  /// No description provided for @branchDiscardConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get branchDiscardConfirmTitle;

  /// No description provided for @branchDiscardConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved branch edits will be lost.'**
  String get branchDiscardConfirmBody;

  /// No description provided for @branchDiscardConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get branchDiscardConfirmAction;

  /// No description provided for @branchValidationName.
  ///
  /// In en, this message translates to:
  /// **'Enter a branch name'**
  String get branchValidationName;

  /// No description provided for @branchValidationCity.
  ///
  /// In en, this message translates to:
  /// **'Enter a city'**
  String get branchValidationCity;

  /// No description provided for @branchValidationAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter an address'**
  String get branchValidationAddress;

  /// No description provided for @branchValidationPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get branchValidationPhone;

  /// No description provided for @branchValidationTime.
  ///
  /// In en, this message translates to:
  /// **'Use HH:MM format for opening hours'**
  String get branchValidationTime;

  /// No description provided for @branchValidationTimeOrder.
  ///
  /// In en, this message translates to:
  /// **'Closing time must be after opening time'**
  String get branchValidationTimeOrder;

  /// No description provided for @branchValidationCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Enter valid coordinates'**
  String get branchValidationCoordinates;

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

  /// No description provided for @businessCenterStaffTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff & roles'**
  String get businessCenterStaffTitle;

  /// No description provided for @businessCenterStaffBody.
  ///
  /// In en, this message translates to:
  /// **'Preview team members, roles, and branch access for this session only.'**
  String get businessCenterStaffBody;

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

  /// No description provided for @staffListTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff & roles'**
  String get staffListTitle;

  /// No description provided for @staffPreviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Preview — no SMS, email, or real invites. Saved only in this session.'**
  String get staffPreviewNotice;

  /// No description provided for @staffAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add staff member'**
  String get staffAddAction;

  /// No description provided for @staffEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No staff yet'**
  String get staffEmptyTitle;

  /// No description provided for @staffEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a preview team member and assign branches.'**
  String get staffEmptyBody;

  /// No description provided for @staffEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get staffEditAction;

  /// No description provided for @staffDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff member'**
  String get staffDetailTitle;

  /// No description provided for @staffNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff member not found'**
  String get staffNotFoundTitle;

  /// No description provided for @staffNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This preview staff member is not in your session.'**
  String get staffNotFoundBody;

  /// No description provided for @staffBackToListAction.
  ///
  /// In en, this message translates to:
  /// **'Back to staff list'**
  String get staffBackToListAction;

  /// No description provided for @staffSectionBasics.
  ///
  /// In en, this message translates to:
  /// **'Basic information'**
  String get staffSectionBasics;

  /// No description provided for @staffSectionRole.
  ///
  /// In en, this message translates to:
  /// **'Business role'**
  String get staffSectionRole;

  /// No description provided for @staffSectionBranches.
  ///
  /// In en, this message translates to:
  /// **'Assigned branches'**
  String get staffSectionBranches;

  /// No description provided for @staffFieldFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get staffFieldFirstName;

  /// No description provided for @staffFieldLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get staffFieldLastName;

  /// No description provided for @staffFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get staffFieldPhone;

  /// No description provided for @staffFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get staffFieldEmail;

  /// No description provided for @staffFieldEmailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get staffFieldEmailOptional;

  /// No description provided for @staffFieldRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get staffFieldRole;

  /// No description provided for @staffFieldActive.
  ///
  /// In en, this message translates to:
  /// **'Active in preview'**
  String get staffFieldActive;

  /// No description provided for @staffFieldActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Inactive marks the member as removed in preview only.'**
  String get staffFieldActiveHint;

  /// No description provided for @staffBranchSelectionHint.
  ///
  /// In en, this message translates to:
  /// **'Select at least one branch. Permissions apply only to assigned branches.'**
  String get staffBranchSelectionHint;

  /// No description provided for @staffNoBranchesAvailable.
  ///
  /// In en, this message translates to:
  /// **'Add a preview branch before assigning staff.'**
  String get staffNoBranchesAvailable;

  /// No description provided for @staffEditorCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New staff member'**
  String get staffEditorCreateTitle;

  /// No description provided for @staffEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit staff member'**
  String get staffEditorEditTitle;

  /// No description provided for @staffSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save staff member'**
  String get staffSaveAction;

  /// No description provided for @staffCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get staffCancelAction;

  /// No description provided for @staffSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Staff member saved for this session.'**
  String get staffSaveSuccess;

  /// No description provided for @staffSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your edits are still in the form.'**
  String get staffSaveFailed;

  /// No description provided for @staffDiscardConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get staffDiscardConfirmTitle;

  /// No description provided for @staffDiscardConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved staff edits will be lost.'**
  String get staffDiscardConfirmBody;

  /// No description provided for @staffDiscardConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get staffDiscardConfirmAction;

  /// No description provided for @staffValidationFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter a first name'**
  String get staffValidationFirstName;

  /// No description provided for @staffValidationPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get staffValidationPhone;

  /// No description provided for @staffValidationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get staffValidationEmail;

  /// No description provided for @staffValidationRoleNotAssignable.
  ///
  /// In en, this message translates to:
  /// **'This role cannot be assigned here.'**
  String get staffValidationRoleNotAssignable;

  /// No description provided for @staffValidationBranchRequired.
  ///
  /// In en, this message translates to:
  /// **'Select at least one branch.'**
  String get staffValidationBranchRequired;

  /// No description provided for @staffInvalidScopeMessage.
  ///
  /// In en, this message translates to:
  /// **'One or more branches are not available in this preview scope.'**
  String get staffInvalidScopeMessage;

  /// No description provided for @staffOwnerNotEditableMessage.
  ///
  /// In en, this message translates to:
  /// **'The preview business owner cannot be edited from this form.'**
  String get staffOwnerNotEditableMessage;

  /// No description provided for @staffRoleBusinessOwner.
  ///
  /// In en, this message translates to:
  /// **'Business owner'**
  String get staffRoleBusinessOwner;

  /// No description provided for @staffRoleBusinessAdmin.
  ///
  /// In en, this message translates to:
  /// **'Business admin'**
  String get staffRoleBusinessAdmin;

  /// No description provided for @staffRoleBranchManager.
  ///
  /// In en, this message translates to:
  /// **'Branch manager'**
  String get staffRoleBranchManager;

  /// No description provided for @staffRoleStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staffRoleStaff;

  /// No description provided for @staffRoleReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get staffRoleReadOnly;

  /// No description provided for @staffStatusActivePreview.
  ///
  /// In en, this message translates to:
  /// **'Active (preview)'**
  String get staffStatusActivePreview;

  /// No description provided for @staffStatusInvitePendingPreview.
  ///
  /// In en, this message translates to:
  /// **'Invite pending (preview only)'**
  String get staffStatusInvitePendingPreview;

  /// No description provided for @staffStatusRemovedPreview.
  ///
  /// In en, this message translates to:
  /// **'Removed (preview)'**
  String get staffStatusRemovedPreview;

  /// No description provided for @staffBranchesLabel.
  ///
  /// In en, this message translates to:
  /// **'Branches: {names}'**
  String staffBranchesLabel(String names);

  /// No description provided for @staffPermissionPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Permission preview'**
  String get staffPermissionPreviewTitle;

  /// No description provided for @staffPermissionPreviewDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo UI only — backend authorization is not connected yet.'**
  String get staffPermissionPreviewDisclaimer;

  /// No description provided for @staffPermSummaryOwner.
  ///
  /// In en, this message translates to:
  /// **'Full business control in preview (not assignable to new staff).'**
  String get staffPermSummaryOwner;

  /// No description provided for @staffPermSummaryAdmin.
  ///
  /// In en, this message translates to:
  /// **'Manage branches and staff across the business preview.'**
  String get staffPermSummaryAdmin;

  /// No description provided for @staffPermSummaryBranchManager.
  ///
  /// In en, this message translates to:
  /// **'Operate within assigned branches only.'**
  String get staffPermSummaryBranchManager;

  /// No description provided for @staffPermSummaryStaff.
  ///
  /// In en, this message translates to:
  /// **'Day-to-day tasks within assigned branches.'**
  String get staffPermSummaryStaff;

  /// No description provided for @staffPermSummaryReadOnly.
  ///
  /// In en, this message translates to:
  /// **'View preview data without editing.'**
  String get staffPermSummaryReadOnly;

  /// No description provided for @staffPermManageBusiness.
  ///
  /// In en, this message translates to:
  /// **'Manage business preview settings'**
  String get staffPermManageBusiness;

  /// No description provided for @staffPermManageBranches.
  ///
  /// In en, this message translates to:
  /// **'Manage branch preview records'**
  String get staffPermManageBranches;

  /// No description provided for @staffPermManageStaff.
  ///
  /// In en, this message translates to:
  /// **'Manage staff preview records'**
  String get staffPermManageStaff;

  /// No description provided for @staffPermViewReports.
  ///
  /// In en, this message translates to:
  /// **'View preview reports'**
  String get staffPermViewReports;

  /// No description provided for @staffPermManageAssignedBranches.
  ///
  /// In en, this message translates to:
  /// **'Manage assigned branch preview data'**
  String get staffPermManageAssignedBranches;

  /// No description provided for @staffPermViewBranchReports.
  ///
  /// In en, this message translates to:
  /// **'View assigned branch preview reports'**
  String get staffPermViewBranchReports;

  /// No description provided for @staffPermExecuteAssignedTasks.
  ///
  /// In en, this message translates to:
  /// **'Execute tasks in assigned branches'**
  String get staffPermExecuteAssignedTasks;

  /// No description provided for @staffPermViewAssignedBranch.
  ///
  /// In en, this message translates to:
  /// **'View assigned branch preview data'**
  String get staffPermViewAssignedBranch;

  /// No description provided for @staffPermViewBusinessPreview.
  ///
  /// In en, this message translates to:
  /// **'View business preview data (read-only)'**
  String get staffPermViewBusinessPreview;

  /// No description provided for @businessCenterBranchPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch permissions'**
  String get businessCenterBranchPermissionsTitle;

  /// No description provided for @businessCenterBranchPermissionsBody.
  ///
  /// In en, this message translates to:
  /// **'Preview staff access and actions per branch for this session only.'**
  String get businessCenterBranchPermissionsBody;

  /// No description provided for @branchPermPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch permissions'**
  String get branchPermPageTitle;

  /// No description provided for @branchPermPreviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Preview — permissions are saved only in this session. Real server permissions are not connected yet.'**
  String get branchPermPreviewNotice;

  /// No description provided for @branchPermSelectStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff member'**
  String get branchPermSelectStaff;

  /// No description provided for @branchPermSelectBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branchPermSelectBranch;

  /// No description provided for @branchPermAccessStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch access'**
  String get branchPermAccessStatusTitle;

  /// No description provided for @branchPermAccessGrantedPreview.
  ///
  /// In en, this message translates to:
  /// **'Assigned to this branch (preview)'**
  String get branchPermAccessGrantedPreview;

  /// No description provided for @branchPermAccessNonePreview.
  ///
  /// In en, this message translates to:
  /// **'No access — staff is not assigned to this branch'**
  String get branchPermAccessNonePreview;

  /// No description provided for @branchPermUnassignedBranchHint.
  ///
  /// In en, this message translates to:
  /// **'Assign the staff member to this branch in Staff & roles before granting branch permissions.'**
  String get branchPermUnassignedBranchHint;

  /// No description provided for @branchPermOwnerNotEditable.
  ///
  /// In en, this message translates to:
  /// **'The preview business owner permissions cannot be changed here.'**
  String get branchPermOwnerNotEditable;

  /// No description provided for @branchPermRoleSuggestedHint.
  ///
  /// In en, this message translates to:
  /// **'Role suggestions differ from explicit branch permissions you set below.'**
  String get branchPermRoleSuggestedHint;

  /// No description provided for @branchPermSuggestedVsExplicitNotice.
  ///
  /// In en, this message translates to:
  /// **'Suggested role capabilities are guidance only — toggles below are explicit preview permissions for this branch.'**
  String get branchPermSuggestedVsExplicitNotice;

  /// No description provided for @branchPermGroupView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get branchPermGroupView;

  /// No description provided for @branchPermGroupEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get branchPermGroupEdit;

  /// No description provided for @branchPermGroupStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff management'**
  String get branchPermGroupStaff;

  /// No description provided for @branchPermViewBranch.
  ///
  /// In en, this message translates to:
  /// **'View branch'**
  String get branchPermViewBranch;

  /// No description provided for @branchPermEditBranchProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit branch profile'**
  String get branchPermEditBranchProfile;

  /// No description provided for @branchPermManageBranchHours.
  ///
  /// In en, this message translates to:
  /// **'Manage branch hours'**
  String get branchPermManageBranchHours;

  /// No description provided for @branchPermViewStaff.
  ///
  /// In en, this message translates to:
  /// **'View staff'**
  String get branchPermViewStaff;

  /// No description provided for @branchPermManageBranchStaff.
  ///
  /// In en, this message translates to:
  /// **'Manage branch staff'**
  String get branchPermManageBranchStaff;

  /// No description provided for @branchPermViewBusinessProfile.
  ///
  /// In en, this message translates to:
  /// **'View business profile'**
  String get branchPermViewBusinessProfile;

  /// No description provided for @branchPermDescViewBranch.
  ///
  /// In en, this message translates to:
  /// **'See branch details in preview.'**
  String get branchPermDescViewBranch;

  /// No description provided for @branchPermDescEditBranchProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit branch name, address, and contacts in preview.'**
  String get branchPermDescEditBranchProfile;

  /// No description provided for @branchPermDescManageBranchHours.
  ///
  /// In en, this message translates to:
  /// **'Edit opening hours in preview.'**
  String get branchPermDescManageBranchHours;

  /// No description provided for @branchPermDescViewStaff.
  ///
  /// In en, this message translates to:
  /// **'See staff linked to this branch in preview.'**
  String get branchPermDescViewStaff;

  /// No description provided for @branchPermDescManageBranchStaff.
  ///
  /// In en, this message translates to:
  /// **'Assign or remove staff for this branch in preview.'**
  String get branchPermDescManageBranchStaff;

  /// No description provided for @branchPermDescViewBusinessProfile.
  ///
  /// In en, this message translates to:
  /// **'See business-level profile in preview.'**
  String get branchPermDescViewBusinessProfile;

  /// No description provided for @branchPermSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save permissions'**
  String get branchPermSaveAction;

  /// No description provided for @branchPermCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get branchPermCancelAction;

  /// No description provided for @branchPermSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Branch permissions saved for this session.'**
  String get branchPermSaveSuccess;

  /// No description provided for @branchPermSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your changes are still on screen.'**
  String get branchPermSaveFailed;

  /// No description provided for @branchPermInvalidScopeMessage.
  ///
  /// In en, this message translates to:
  /// **'Invalid staff or branch for this business preview scope.'**
  String get branchPermInvalidScopeMessage;

  /// No description provided for @branchPermDiscardConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get branchPermDiscardConfirmTitle;

  /// No description provided for @branchPermDiscardConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved permission changes will be lost.'**
  String get branchPermDiscardConfirmBody;

  /// No description provided for @branchPermDiscardConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get branchPermDiscardConfirmAction;

  /// No description provided for @businessCenterCatalogTitle.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get businessCenterCatalogTitle;

  /// No description provided for @businessCenterCatalogBody.
  ///
  /// In en, this message translates to:
  /// **'Preview categories and catalog stats for this business session only.'**
  String get businessCenterCatalogBody;

  /// No description provided for @catalogHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get catalogHomeTitle;

  /// No description provided for @catalogPreviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Preview — catalog data is saved only in this session. Not connected to public search or customer orders.'**
  String get catalogPreviewNotice;

  /// No description provided for @catalogHomeIntro.
  ///
  /// In en, this message translates to:
  /// **'Organize products and services for your business preview. Customer-facing catalog sync arrives in a later phase.'**
  String get catalogHomeIntro;

  /// No description provided for @catalogStatCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get catalogStatCategories;

  /// No description provided for @catalogStatProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get catalogStatProducts;

  /// No description provided for @catalogStatServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get catalogStatServices;

  /// No description provided for @catalogStatActiveItems.
  ///
  /// In en, this message translates to:
  /// **'Active items'**
  String get catalogStatActiveItems;

  /// No description provided for @catalogStatDraftItems.
  ///
  /// In en, this message translates to:
  /// **'Draft items'**
  String get catalogStatDraftItems;

  /// No description provided for @catalogManageCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage categories'**
  String get catalogManageCategoriesTitle;

  /// No description provided for @catalogManageCategoriesBody.
  ///
  /// In en, this message translates to:
  /// **'Create and edit multilingual categories for this business preview.'**
  String get catalogManageCategoriesBody;

  /// No description provided for @catalogProductsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get catalogProductsSectionTitle;

  /// No description provided for @catalogProductsSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Manage preview products for this business session.'**
  String get catalogProductsSectionBody;

  /// No description provided for @catalogServicesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get catalogServicesSectionTitle;

  /// No description provided for @catalogServicesSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Manage preview services for this business session.'**
  String get catalogServicesSectionBody;

  /// No description provided for @catalogComingSoonLabel.
  ///
  /// In en, this message translates to:
  /// **'Next phase'**
  String get catalogComingSoonLabel;

  /// No description provided for @catalogCategoryListTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get catalogCategoryListTitle;

  /// No description provided for @catalogCategoryAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get catalogCategoryAddAction;

  /// No description provided for @catalogCategorySearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get catalogCategorySearchLabel;

  /// No description provided for @catalogCategoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get catalogCategoryEmptyTitle;

  /// No description provided for @catalogCategoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a category to organize your business catalog preview.'**
  String get catalogCategoryEmptyBody;

  /// No description provided for @catalogCategoryDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get catalogCategoryDetailTitle;

  /// No description provided for @catalogCategoryEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get catalogCategoryEditAction;

  /// No description provided for @catalogCategoryCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get catalogCategoryCreateTitle;

  /// No description provided for @catalogCategoryEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get catalogCategoryEditTitle;

  /// No description provided for @catalogCategoryNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Category not found'**
  String get catalogCategoryNotFoundTitle;

  /// No description provided for @catalogCategoryNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This category is not in the current business preview scope.'**
  String get catalogCategoryNotFoundBody;

  /// No description provided for @catalogCategoryBackToListAction.
  ///
  /// In en, this message translates to:
  /// **'Back to categories'**
  String get catalogCategoryBackToListAction;

  /// No description provided for @catalogCategoryNamesSection.
  ///
  /// In en, this message translates to:
  /// **'Names'**
  String get catalogCategoryNamesSection;

  /// No description provided for @catalogCategoryDescriptionsSection.
  ///
  /// In en, this message translates to:
  /// **'Descriptions'**
  String get catalogCategoryDescriptionsSection;

  /// No description provided for @catalogCategoryFieldEmpty.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get catalogCategoryFieldEmpty;

  /// No description provided for @catalogLanguageUz.
  ///
  /// In en, this message translates to:
  /// **'Uzbek'**
  String get catalogLanguageUz;

  /// No description provided for @catalogLanguageRu.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get catalogLanguageRu;

  /// No description provided for @catalogLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get catalogLanguageEn;

  /// No description provided for @catalogCategoryParentLabel.
  ///
  /// In en, this message translates to:
  /// **'Parent: {name}'**
  String catalogCategoryParentLabel(String name);

  /// No description provided for @catalogCategoryStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get catalogCategoryStatusActive;

  /// No description provided for @catalogCategoryStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get catalogCategoryStatusDraft;

  /// No description provided for @catalogCategoryStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get catalogCategoryStatusArchived;

  /// No description provided for @catalogCategoryFormNameHint.
  ///
  /// In en, this message translates to:
  /// **'Provide a name in at least one language (Uzbek, Russian, or English).'**
  String get catalogCategoryFormNameHint;

  /// No description provided for @catalogCategoryNameRequiredHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a category name in at least one language.'**
  String get catalogCategoryNameRequiredHint;

  /// No description provided for @catalogCategoryNameUzLabel.
  ///
  /// In en, this message translates to:
  /// **'Name (Uzbek)'**
  String get catalogCategoryNameUzLabel;

  /// No description provided for @catalogCategoryNameRuLabel.
  ///
  /// In en, this message translates to:
  /// **'Name (Russian)'**
  String get catalogCategoryNameRuLabel;

  /// No description provided for @catalogCategoryNameEnLabel.
  ///
  /// In en, this message translates to:
  /// **'Name (English)'**
  String get catalogCategoryNameEnLabel;

  /// No description provided for @catalogCategoryDescUzLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (Uzbek, optional)'**
  String get catalogCategoryDescUzLabel;

  /// No description provided for @catalogCategoryDescRuLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (Russian, optional)'**
  String get catalogCategoryDescRuLabel;

  /// No description provided for @catalogCategoryDescEnLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (English, optional)'**
  String get catalogCategoryDescEnLabel;

  /// No description provided for @catalogCategoryStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogCategoryStatusLabel;

  /// No description provided for @catalogCategoryParentFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Parent category (optional)'**
  String get catalogCategoryParentFieldLabel;

  /// No description provided for @catalogCategoryNoParent.
  ///
  /// In en, this message translates to:
  /// **'No parent'**
  String get catalogCategoryNoParent;

  /// No description provided for @catalogCategorySaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get catalogCategorySaveAction;

  /// No description provided for @catalogCategoryCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get catalogCategoryCancelAction;

  /// No description provided for @catalogCategorySaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Category saved for this session.'**
  String get catalogCategorySaveSuccess;

  /// No description provided for @catalogCategorySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your entries are still on screen.'**
  String get catalogCategorySaveFailed;

  /// No description provided for @catalogCategoryDuplicateNameError.
  ///
  /// In en, this message translates to:
  /// **'A category with this name already exists in this preview scope.'**
  String get catalogCategoryDuplicateNameError;

  /// No description provided for @catalogCategoryInvalidParentError.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid parent category without circular hierarchy.'**
  String get catalogCategoryInvalidParentError;

  /// No description provided for @catalogCategoryDiscardConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get catalogCategoryDiscardConfirmTitle;

  /// No description provided for @catalogCategoryDiscardConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved category changes will be lost.'**
  String get catalogCategoryDiscardConfirmBody;

  /// No description provided for @catalogCategoryDiscardCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get catalogCategoryDiscardCancelAction;

  /// No description provided for @catalogCategoryDiscardConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get catalogCategoryDiscardConfirmAction;

  /// No description provided for @catalogListingStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get catalogListingStatusActive;

  /// No description provided for @catalogListingStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get catalogListingStatusDraft;

  /// No description provided for @catalogListingStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get catalogListingStatusArchived;

  /// No description provided for @catalogStatArchivedItems.
  ///
  /// In en, this message translates to:
  /// **'Archived items'**
  String get catalogStatArchivedItems;

  /// No description provided for @catalogListingSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get catalogListingSearchLabel;

  /// No description provided for @catalogListingCategoryFilter.
  ///
  /// In en, this message translates to:
  /// **'Category filter'**
  String get catalogListingCategoryFilter;

  /// No description provided for @catalogListingStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status filter'**
  String get catalogListingStatusFilter;

  /// No description provided for @catalogListingAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get catalogListingAllCategories;

  /// No description provided for @catalogListingAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogListingAllStatuses;

  /// No description provided for @catalogListingClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get catalogListingClearFilters;

  /// No description provided for @catalogListingFilteredCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {filtered} of {total}'**
  String catalogListingFilteredCount(int filtered, int total);

  /// No description provided for @catalogListingCategoryField.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get catalogListingCategoryField;

  /// No description provided for @catalogListingCategoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a category.'**
  String get catalogListingCategoryRequired;

  /// No description provided for @catalogListingInvalidCategory.
  ///
  /// In en, this message translates to:
  /// **'Category is not in this business preview scope.'**
  String get catalogListingInvalidCategory;

  /// No description provided for @catalogListingCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category: {name}'**
  String catalogListingCategoryLabel(String name);

  /// No description provided for @catalogHomeFilteredCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {filtered} of {total} in preview'**
  String catalogHomeFilteredCount(int filtered, int total);

  /// No description provided for @catalogProductListTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get catalogProductListTitle;

  /// No description provided for @catalogProductAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get catalogProductAddAction;

  /// No description provided for @catalogProductEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No products match your filters.'**
  String get catalogProductEmptyBody;

  /// No description provided for @catalogProductDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get catalogProductDetailTitle;

  /// No description provided for @catalogProductCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get catalogProductCreateTitle;

  /// No description provided for @catalogProductEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get catalogProductEditTitle;

  /// No description provided for @catalogProductNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get catalogProductNotFoundTitle;

  /// No description provided for @catalogProductBackToListAction.
  ///
  /// In en, this message translates to:
  /// **'Back to products'**
  String get catalogProductBackToListAction;

  /// No description provided for @catalogProductSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Product saved for this session.'**
  String get catalogProductSaveSuccess;

  /// No description provided for @catalogProductSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your entries are still on screen.'**
  String get catalogProductSaveFailed;

  /// No description provided for @catalogProductAttributeKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Attribute key (optional)'**
  String get catalogProductAttributeKeyLabel;

  /// No description provided for @catalogProductAttributeValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Attribute value (optional)'**
  String get catalogProductAttributeValueLabel;

  /// No description provided for @catalogProductVariantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Variants ({count})'**
  String catalogProductVariantsTitle(int count);

  /// No description provided for @catalogProductVariantsManageTitle.
  ///
  /// In en, this message translates to:
  /// **'Product variants'**
  String get catalogProductVariantsManageTitle;

  /// No description provided for @catalogServiceListTitle.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get catalogServiceListTitle;

  /// No description provided for @catalogServiceAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add service'**
  String get catalogServiceAddAction;

  /// No description provided for @catalogServiceEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No services match your filters.'**
  String get catalogServiceEmptyBody;

  /// No description provided for @catalogServiceDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get catalogServiceDetailTitle;

  /// No description provided for @catalogServiceCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New service'**
  String get catalogServiceCreateTitle;

  /// No description provided for @catalogServiceEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit service'**
  String get catalogServiceEditTitle;

  /// No description provided for @catalogServiceBackToListAction.
  ///
  /// In en, this message translates to:
  /// **'Back to services'**
  String get catalogServiceBackToListAction;

  /// No description provided for @catalogServiceSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Service saved for this session.'**
  String get catalogServiceSaveSuccess;

  /// No description provided for @catalogServiceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your entries are still on screen.'**
  String get catalogServiceSaveFailed;

  /// No description provided for @catalogServiceInvalidDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration must be a positive number of minutes.'**
  String get catalogServiceInvalidDuration;

  /// No description provided for @catalogServiceDurationFieldOptional.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes, optional)'**
  String get catalogServiceDurationFieldOptional;

  /// No description provided for @catalogServiceDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration: {minutes} min'**
  String catalogServiceDurationLabel(int minutes);

  /// No description provided for @catalogVariantAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add variant'**
  String get catalogVariantAddAction;

  /// No description provided for @catalogVariantEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No variants yet for this product.'**
  String get catalogVariantEmptyBody;

  /// No description provided for @catalogVariantCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New variant'**
  String get catalogVariantCreateTitle;

  /// No description provided for @catalogVariantEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit variant'**
  String get catalogVariantEditTitle;

  /// No description provided for @catalogVariantLabelField.
  ///
  /// In en, this message translates to:
  /// **'Variant label'**
  String get catalogVariantLabelField;

  /// No description provided for @catalogVariantSkuField.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get catalogVariantSkuField;

  /// No description provided for @catalogVariantLabelRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a variant label.'**
  String get catalogVariantLabelRequired;

  /// No description provided for @catalogVariantSkuRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a SKU.'**
  String get catalogVariantSkuRequired;

  /// No description provided for @catalogVariantSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Variant saved for this session.'**
  String get catalogVariantSaveSuccess;

  /// No description provided for @catalogVariantSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save variant.'**
  String get catalogVariantSaveFailed;

  /// No description provided for @catalogVariantDuplicateSku.
  ///
  /// In en, this message translates to:
  /// **'This SKU already exists in the preview scope.'**
  String get catalogVariantDuplicateSku;

  /// No description provided for @catalogOptionSelectionSingle.
  ///
  /// In en, this message translates to:
  /// **'Single choice'**
  String get catalogOptionSelectionSingle;

  /// No description provided for @catalogOptionSelectionMultiple.
  ///
  /// In en, this message translates to:
  /// **'Multiple choice'**
  String get catalogOptionSelectionMultiple;

  /// No description provided for @catalogProductOptionsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Options & add-ons'**
  String get catalogProductOptionsSectionTitle;

  /// No description provided for @catalogProductOptionsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No option groups yet for this product.'**
  String get catalogProductOptionsEmptyBody;

  /// No description provided for @catalogProductOptionsRequiresSaveHint.
  ///
  /// In en, this message translates to:
  /// **'Save the product first to manage options and media in this session.'**
  String get catalogProductOptionsRequiresSaveHint;

  /// No description provided for @catalogProductOptionGroupAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add option group'**
  String get catalogProductOptionGroupAddAction;

  /// No description provided for @catalogProductOptionGroupCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New option group'**
  String get catalogProductOptionGroupCreateTitle;

  /// No description provided for @catalogProductOptionGroupEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit option group'**
  String get catalogProductOptionGroupEditTitle;

  /// No description provided for @catalogProductOptionGroupRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get catalogProductOptionGroupRequired;

  /// No description provided for @catalogProductOptionGroupOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get catalogProductOptionGroupOptional;

  /// No description provided for @catalogProductOptionSelectionModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Selection mode'**
  String get catalogProductOptionSelectionModeLabel;

  /// No description provided for @catalogProductOptionMinSelectionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum selections'**
  String get catalogProductOptionMinSelectionsLabel;

  /// No description provided for @catalogProductOptionMaxSelectionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Maximum selections'**
  String get catalogProductOptionMaxSelectionsLabel;

  /// No description provided for @catalogProductOptionSelectionLimits.
  ///
  /// In en, this message translates to:
  /// **'Select {min}–{max}'**
  String catalogProductOptionSelectionLimits(int min, int max);

  /// No description provided for @catalogProductOptionGroupSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Option group saved for this session.'**
  String get catalogProductOptionGroupSaveSuccess;

  /// No description provided for @catalogProductOptionGroupSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save option group.'**
  String get catalogProductOptionGroupSaveFailed;

  /// No description provided for @catalogProductOptionGroupInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Check selection limits and names.'**
  String get catalogProductOptionGroupInvalidInput;

  /// No description provided for @catalogProductOptionGroupArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive option group?'**
  String get catalogProductOptionGroupArchiveTitle;

  /// No description provided for @catalogProductOptionGroupArchiveBody.
  ///
  /// In en, this message translates to:
  /// **'The group will be hidden from active preview lists. Existing options stay attached.'**
  String get catalogProductOptionGroupArchiveBody;

  /// No description provided for @catalogProductOptionGroupArchiveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catalogProductOptionGroupArchiveConfirm;

  /// No description provided for @catalogProductOptionGroupArchiveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Option group archived.'**
  String get catalogProductOptionGroupArchiveSuccess;

  /// No description provided for @catalogProductOptionAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get catalogProductOptionAddAction;

  /// No description provided for @catalogProductOptionCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New option'**
  String get catalogProductOptionCreateTitle;

  /// No description provided for @catalogProductOptionEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit option'**
  String get catalogProductOptionEditTitle;

  /// No description provided for @catalogProductOptionActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get catalogProductOptionActiveLabel;

  /// No description provided for @catalogProductOptionInactiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get catalogProductOptionInactiveLabel;

  /// No description provided for @catalogProductOptionSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Option saved for this session.'**
  String get catalogProductOptionSaveSuccess;

  /// No description provided for @catalogProductOptionSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save option.'**
  String get catalogProductOptionSaveFailed;

  /// No description provided for @catalogProductOptionInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Enter a name in at least one language.'**
  String get catalogProductOptionInvalidInput;

  /// No description provided for @catalogProductMediaGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Media gallery'**
  String get catalogProductMediaGalleryTitle;

  /// No description provided for @catalogProductMediaPreviewOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'Preview only — upload comes in a later phase. Images stay in this session and are not sent to a server.'**
  String get catalogProductMediaPreviewOnlyNotice;

  /// No description provided for @catalogProductMediaEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No images yet. Add a local preview image for this session.'**
  String get catalogProductMediaEmptyBody;

  /// No description provided for @catalogProductMediaNoPrimary.
  ///
  /// In en, this message translates to:
  /// **'No primary image selected'**
  String get catalogProductMediaNoPrimary;

  /// No description provided for @catalogProductMediaPrimaryBadge.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get catalogProductMediaPrimaryBadge;

  /// No description provided for @catalogProductMediaAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get catalogProductMediaAddAction;

  /// No description provided for @catalogProductMediaMakePrimaryAction.
  ///
  /// In en, this message translates to:
  /// **'Make primary'**
  String get catalogProductMediaMakePrimaryAction;

  /// No description provided for @catalogProductMediaPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the selected image for preview.'**
  String get catalogProductMediaPickFailed;

  /// No description provided for @catalogProductMediaPreviewAdded.
  ///
  /// In en, this message translates to:
  /// **'Preview image added for this session.'**
  String get catalogProductMediaPreviewAdded;

  /// No description provided for @catalogProductMediaSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update media preview.'**
  String get catalogProductMediaSaveFailed;

  /// No description provided for @catalogAttributeValueKindText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get catalogAttributeValueKindText;

  /// No description provided for @catalogAttributeValueKindNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get catalogAttributeValueKindNumber;

  /// No description provided for @catalogAttributeValueKindChoice.
  ///
  /// In en, this message translates to:
  /// **'Choice'**
  String get catalogAttributeValueKindChoice;

  /// No description provided for @catalogListingAttributesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Attributes'**
  String get catalogListingAttributesSectionTitle;

  /// No description provided for @catalogListingAttributesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No attributes yet for this listing.'**
  String get catalogListingAttributesEmptyBody;

  /// No description provided for @catalogListingAttributeAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add attribute'**
  String get catalogListingAttributeAddAction;

  /// No description provided for @catalogListingAttributeCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New attribute'**
  String get catalogListingAttributeCreateTitle;

  /// No description provided for @catalogListingAttributeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit attribute'**
  String get catalogListingAttributeEditTitle;

  /// No description provided for @catalogListingAttributeKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Attribute key'**
  String get catalogListingAttributeKeyLabel;

  /// No description provided for @catalogListingAttributeKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Lowercase letters, numbers, and underscores (e.g. unit).'**
  String get catalogListingAttributeKeyHint;

  /// No description provided for @catalogListingAttributeKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an attribute key.'**
  String get catalogListingAttributeKeyRequired;

  /// No description provided for @catalogListingAttributeKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use lowercase letters, numbers, and underscores only.'**
  String get catalogListingAttributeKeyInvalid;

  /// No description provided for @catalogListingAttributeValueKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Value type'**
  String get catalogListingAttributeValueKindLabel;

  /// No description provided for @catalogListingAttributeTextValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Text value'**
  String get catalogListingAttributeTextValueLabel;

  /// No description provided for @catalogListingAttributeNumberValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Number value'**
  String get catalogListingAttributeNumberValueLabel;

  /// No description provided for @catalogListingAttributeChoiceValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Choice value'**
  String get catalogListingAttributeChoiceValueLabel;

  /// No description provided for @catalogListingAttributeSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Attribute saved for this session.'**
  String get catalogListingAttributeSaveSuccess;

  /// No description provided for @catalogListingAttributeSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save attribute.'**
  String get catalogListingAttributeSaveFailed;

  /// No description provided for @catalogListingAttributeInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Check the key, label, and value.'**
  String get catalogListingAttributeInvalidInput;

  /// No description provided for @catalogListingAttributeDuplicateKey.
  ///
  /// In en, this message translates to:
  /// **'This key already exists on this listing.'**
  String get catalogListingAttributeDuplicateKey;

  /// No description provided for @catalogListingAttributeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove attribute?'**
  String get catalogListingAttributeDeleteTitle;

  /// No description provided for @catalogListingAttributeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the attribute from the session preview.'**
  String get catalogListingAttributeDeleteBody;

  /// No description provided for @catalogListingAttributeDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get catalogListingAttributeDeleteConfirm;

  /// No description provided for @catalogListingAttributeDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove attribute.'**
  String get catalogListingAttributeDeleteFailed;

  /// No description provided for @catalogInventorySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Product inventory (preview)'**
  String get catalogInventorySectionTitle;

  /// No description provided for @catalogInventorySectionBody.
  ///
  /// In en, this message translates to:
  /// **'Track on-hand and reserved quantities per branch for catalog products. Demo data only — not connected to live inventory.'**
  String get catalogInventorySectionBody;

  /// No description provided for @catalogInventoryListTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get catalogInventoryListTitle;

  /// No description provided for @catalogInventoryDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo data — not connected to live inventory. Adjustments stay in this session preview only.'**
  String get catalogInventoryDemoDisclaimer;

  /// No description provided for @catalogInventoryBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get catalogInventoryBranchFilter;

  /// No description provided for @catalogInventoryAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get catalogInventoryAllBranches;

  /// No description provided for @catalogInventoryAvailabilityFilter.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get catalogInventoryAvailabilityFilter;

  /// No description provided for @catalogInventoryAllAvailability.
  ///
  /// In en, this message translates to:
  /// **'All availability states'**
  String get catalogInventoryAllAvailability;

  /// No description provided for @catalogInventoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No inventory rows match your filters.'**
  String get catalogInventoryEmptyBody;

  /// No description provided for @catalogInventoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load inventory for this preview session.'**
  String get catalogInventoryLoadFailed;

  /// No description provided for @catalogInventoryRetryAction.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get catalogInventoryRetryAction;

  /// No description provided for @catalogInventoryVariantLabel.
  ///
  /// In en, this message translates to:
  /// **'Variant: {name}'**
  String catalogInventoryVariantLabel(String name);

  /// No description provided for @catalogInventoryBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch: {name}'**
  String catalogInventoryBranchLabel(String name);

  /// No description provided for @catalogInventoryOnHandLabel.
  ///
  /// In en, this message translates to:
  /// **'On hand: {qty}'**
  String catalogInventoryOnHandLabel(int qty);

  /// No description provided for @catalogInventoryReservedLabel.
  ///
  /// In en, this message translates to:
  /// **'Reserved: {qty}'**
  String catalogInventoryReservedLabel(int qty);

  /// No description provided for @catalogInventoryAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Available: {qty}'**
  String catalogInventoryAvailableLabel(int qty);

  /// No description provided for @catalogInventoryLowStockThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Low stock at: {qty}'**
  String catalogInventoryLowStockThresholdLabel(int qty);

  /// No description provided for @catalogInventoryAvailabilityInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get catalogInventoryAvailabilityInStock;

  /// No description provided for @catalogInventoryAvailabilityLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get catalogInventoryAvailabilityLowStock;

  /// No description provided for @catalogInventoryAvailabilityOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get catalogInventoryAvailabilityOutOfStock;

  /// No description provided for @catalogInventoryAvailabilityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get catalogInventoryAvailabilityUnavailable;

  /// No description provided for @catalogInventoryAdjustAction.
  ///
  /// In en, this message translates to:
  /// **'Adjust stock'**
  String get catalogInventoryAdjustAction;

  /// No description provided for @catalogInventoryMarkUnavailableAction.
  ///
  /// In en, this message translates to:
  /// **'Mark unavailable'**
  String get catalogInventoryMarkUnavailableAction;

  /// No description provided for @catalogInventoryMarkAvailableAction.
  ///
  /// In en, this message translates to:
  /// **'Mark available'**
  String get catalogInventoryMarkAvailableAction;

  /// No description provided for @catalogInventoryShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get catalogInventoryShowHistoryAction;

  /// No description provided for @catalogInventoryHideHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get catalogInventoryHideHistoryAction;

  /// No description provided for @catalogInventoryHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No adjustments recorded in this preview session yet.'**
  String get catalogInventoryHistoryEmpty;

  /// No description provided for @catalogInventoryHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'Δ {delta} · on-hand {before} → {after} · {reason}'**
  String catalogInventoryHistoryLine(
    int delta,
    int before,
    int after,
    String reason,
  );

  /// No description provided for @catalogInventoryAdjustTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock adjustment'**
  String get catalogInventoryAdjustTitle;

  /// No description provided for @catalogInventoryAdjustKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Adjustment type'**
  String get catalogInventoryAdjustKindLabel;

  /// No description provided for @catalogInventoryAdjustKindOnHand.
  ///
  /// In en, this message translates to:
  /// **'On-hand quantity'**
  String get catalogInventoryAdjustKindOnHand;

  /// No description provided for @catalogInventoryAdjustKindReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved quantity'**
  String get catalogInventoryAdjustKindReserved;

  /// No description provided for @catalogInventoryAdjustDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'Change (+/−)'**
  String get catalogInventoryAdjustDeltaLabel;

  /// No description provided for @catalogInventoryAdjustDeltaHint.
  ///
  /// In en, this message translates to:
  /// **'Use negative numbers to decrease.'**
  String get catalogInventoryAdjustDeltaHint;

  /// No description provided for @catalogInventoryAdjustReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get catalogInventoryAdjustReasonLabel;

  /// No description provided for @catalogInventoryAdjustConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get catalogInventoryAdjustConfirmAction;

  /// No description provided for @catalogInventoryAdjustReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a short reason.'**
  String get catalogInventoryAdjustReasonRequired;

  /// No description provided for @catalogInventoryAdjustDeltaZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-zero change.'**
  String get catalogInventoryAdjustDeltaZero;

  /// No description provided for @catalogInventoryAdjustDeltaInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number.'**
  String get catalogInventoryAdjustDeltaInvalid;

  /// No description provided for @catalogInventoryAdjustInvalidQuantities.
  ///
  /// In en, this message translates to:
  /// **'This change would make quantities invalid.'**
  String get catalogInventoryAdjustInvalidQuantities;

  /// No description provided for @catalogInventoryAdjustSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not apply adjustment. Try again.'**
  String get catalogInventoryAdjustSaveFailed;

  /// No description provided for @catalogInventoryAdjustSuccess.
  ///
  /// In en, this message translates to:
  /// **'Stock updated for this preview session.'**
  String get catalogInventoryAdjustSuccess;

  /// No description provided for @catalogInventoryReservationsNavAction.
  ///
  /// In en, this message translates to:
  /// **'Reservations'**
  String get catalogInventoryReservationsNavAction;

  /// No description provided for @catalogInventoryReservationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory reservations'**
  String get catalogInventoryReservationsTitle;

  /// No description provided for @catalogInventoryReservationDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo reservations only — not connected to live checkout or inventory.'**
  String get catalogInventoryReservationDemoDisclaimer;

  /// No description provided for @catalogInventoryReservationCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Reserve stock'**
  String get catalogInventoryReservationCreateAction;

  /// No description provided for @catalogInventoryReservationCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create demo reservation'**
  String get catalogInventoryReservationCreateTitle;

  /// No description provided for @catalogInventoryReservationCreateConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get catalogInventoryReservationCreateConfirm;

  /// No description provided for @catalogInventoryReservationCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reservation created for this preview session.'**
  String get catalogInventoryReservationCreateSuccess;

  /// No description provided for @catalogInventoryReservationItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Inventory row'**
  String get catalogInventoryReservationItemLabel;

  /// No description provided for @catalogInventoryReservationItemRequired.
  ///
  /// In en, this message translates to:
  /// **'Select an inventory row.'**
  String get catalogInventoryReservationItemRequired;

  /// No description provided for @catalogInventoryReservationQuantityField.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get catalogInventoryReservationQuantityField;

  /// No description provided for @catalogInventoryReservationQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity: {qty}'**
  String catalogInventoryReservationQuantityLabel(int qty);

  /// No description provided for @catalogInventoryReservationQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive quantity.'**
  String get catalogInventoryReservationQuantityInvalid;

  /// No description provided for @catalogInventoryReservationExpiryMinutesField.
  ///
  /// In en, this message translates to:
  /// **'Expires in (minutes)'**
  String get catalogInventoryReservationExpiryMinutesField;

  /// No description provided for @catalogInventoryReservationExpiryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Expiry must be in the future.'**
  String get catalogInventoryReservationExpiryInvalid;

  /// No description provided for @catalogInventoryReservationInsufficientStock.
  ///
  /// In en, this message translates to:
  /// **'Not enough available stock for this preview row.'**
  String get catalogInventoryReservationInsufficientStock;

  /// No description provided for @catalogInventoryReservationItemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This inventory row is marked unavailable.'**
  String get catalogInventoryReservationItemUnavailable;

  /// No description provided for @catalogInventoryReservationSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save reservation. Try again.'**
  String get catalogInventoryReservationSaveFailed;

  /// No description provided for @catalogInventoryReservationEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reservations in this preview session yet.'**
  String get catalogInventoryReservationEmpty;

  /// No description provided for @catalogInventoryReservationStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogInventoryReservationStatusFilter;

  /// No description provided for @catalogInventoryReservationAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogInventoryReservationAllStatuses;

  /// No description provided for @catalogInventoryReservationStatusReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get catalogInventoryReservationStatusReserved;

  /// No description provided for @catalogInventoryReservationStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get catalogInventoryReservationStatusConfirmed;

  /// No description provided for @catalogInventoryReservationStatusReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get catalogInventoryReservationStatusReleased;

  /// No description provided for @catalogInventoryReservationStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get catalogInventoryReservationStatusExpired;

  /// No description provided for @catalogInventoryReservationCreatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Created: {date}'**
  String catalogInventoryReservationCreatedLabel(String date);

  /// No description provided for @catalogInventoryReservationExpiresLabel.
  ///
  /// In en, this message translates to:
  /// **'Expires: {date}'**
  String catalogInventoryReservationExpiresLabel(String date);

  /// No description provided for @catalogInventoryReservationReleaseAction.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get catalogInventoryReservationReleaseAction;

  /// No description provided for @catalogInventoryReservationConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm sale'**
  String get catalogInventoryReservationConfirmAction;

  /// No description provided for @catalogInventoryReservationExpireAction.
  ///
  /// In en, this message translates to:
  /// **'Expire'**
  String get catalogInventoryReservationExpireAction;

  /// No description provided for @catalogInventoryReservationExpireAllDue.
  ///
  /// In en, this message translates to:
  /// **'Expire due'**
  String get catalogInventoryReservationExpireAllDue;

  /// No description provided for @catalogInventoryReservationExpireAllResult.
  ///
  /// In en, this message translates to:
  /// **'Expired {count} due reservation(s) in preview.'**
  String catalogInventoryReservationExpireAllResult(int count);

  /// No description provided for @catalogInventoryReservationReleaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reservation released.'**
  String get catalogInventoryReservationReleaseSuccess;

  /// No description provided for @catalogInventoryReservationConfirmSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reservation confirmed as demo sale.'**
  String get catalogInventoryReservationConfirmSuccess;

  /// No description provided for @catalogInventoryReservationExpireSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reservation expired.'**
  String get catalogInventoryReservationExpireSuccess;

  /// No description provided for @catalogInventoryReservationHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No lifecycle events yet.'**
  String get catalogInventoryReservationHistoryEmpty;

  /// No description provided for @catalogInventoryReservationHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{action}: {fromStatus} → {toStatus} · qty {quantity}'**
  String catalogInventoryReservationHistoryLine(
    String action,
    String fromStatus,
    String toStatus,
    int quantity,
  );

  /// No description provided for @catalogInventoryReservationReconcileAction.
  ///
  /// In en, this message translates to:
  /// **'Run audit'**
  String get catalogInventoryReservationReconcileAction;

  /// No description provided for @catalogInventoryReservationReconcileTitle.
  ///
  /// In en, this message translates to:
  /// **'Reserved quantity audit (demo)'**
  String get catalogInventoryReservationReconcileTitle;

  /// No description provided for @catalogInventoryReservationReconcileDemoNote.
  ///
  /// In en, this message translates to:
  /// **'This audit compares active reservations to inventory reserved totals. It does not change stock.'**
  String get catalogInventoryReservationReconcileDemoNote;

  /// No description provided for @catalogInventoryReservationReconcileClean.
  ///
  /// In en, this message translates to:
  /// **'No discrepancies found.'**
  String get catalogInventoryReservationReconcileClean;

  /// No description provided for @catalogInventoryReservationReconcileLine.
  ///
  /// In en, this message translates to:
  /// **'{itemId}: expected {expected}, actual {actual}'**
  String catalogInventoryReservationReconcileLine(
    String itemId,
    int expected,
    int actual,
  );

  /// No description provided for @catalogResourceSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Resource capacity (preview)'**
  String get catalogResourceSectionTitle;

  /// No description provided for @catalogResourceSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Equipment, staff, and service capacity per branch — separate from product stock.'**
  String get catalogResourceSectionBody;

  /// No description provided for @catalogResourceListTitle.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get catalogResourceListTitle;

  /// No description provided for @catalogResourceDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo resource capacity — not connected to live bookings.'**
  String get catalogResourceDemoDisclaimer;

  /// No description provided for @catalogResourceAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add resource'**
  String get catalogResourceAddAction;

  /// No description provided for @catalogResourceEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No resources match your filters.'**
  String get catalogResourceEmptyBody;

  /// No description provided for @catalogResourceBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get catalogResourceBranchFilter;

  /// No description provided for @catalogResourceAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get catalogResourceAllBranches;

  /// No description provided for @catalogResourceTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Resource type'**
  String get catalogResourceTypeFilter;

  /// No description provided for @catalogResourceAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get catalogResourceAllTypes;

  /// No description provided for @catalogResourceStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogResourceStatusFilter;

  /// No description provided for @catalogResourceAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogResourceAllStatuses;

  /// No description provided for @catalogResourceTypeEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get catalogResourceTypeEquipment;

  /// No description provided for @catalogResourceTypeStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get catalogResourceTypeStaff;

  /// No description provided for @catalogResourceTypeServiceCapacity.
  ///
  /// In en, this message translates to:
  /// **'Service capacity'**
  String get catalogResourceTypeServiceCapacity;

  /// No description provided for @catalogResourceStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get catalogResourceStatusActive;

  /// No description provided for @catalogResourceStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get catalogResourceStatusUnavailable;

  /// No description provided for @catalogResourceStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get catalogResourceStatusArchived;

  /// No description provided for @catalogResourceTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total capacity: {qty}'**
  String catalogResourceTotalLabel(int qty);

  /// No description provided for @catalogResourceAllocatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Allocated (demo): {qty}'**
  String catalogResourceAllocatedLabel(int qty);

  /// No description provided for @catalogResourceAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Available: {qty}'**
  String catalogResourceAvailableLabel(int qty);

  /// No description provided for @catalogResourceUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit: {unit}'**
  String catalogResourceUnitLabel(String unit);

  /// No description provided for @catalogResourceEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get catalogResourceEditAction;

  /// No description provided for @catalogResourceChangeCapacityAction.
  ///
  /// In en, this message translates to:
  /// **'Change capacity'**
  String get catalogResourceChangeCapacityAction;

  /// No description provided for @catalogResourceMarkUnavailableAction.
  ///
  /// In en, this message translates to:
  /// **'Mark unavailable'**
  String get catalogResourceMarkUnavailableAction;

  /// No description provided for @catalogResourceMarkActiveAction.
  ///
  /// In en, this message translates to:
  /// **'Mark active'**
  String get catalogResourceMarkActiveAction;

  /// No description provided for @catalogResourceArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catalogResourceArchiveAction;

  /// No description provided for @catalogResourceHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No capacity changes in this preview session yet.'**
  String get catalogResourceHistoryEmpty;

  /// No description provided for @catalogResourceHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'Total {before} → {after} · {reason}'**
  String catalogResourceHistoryLine(int before, int after, String reason);

  /// No description provided for @catalogResourceCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New resource'**
  String get catalogResourceCreateTitle;

  /// No description provided for @catalogResourceEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit resource'**
  String get catalogResourceEditTitle;

  /// No description provided for @catalogResourceNameField.
  ///
  /// In en, this message translates to:
  /// **'Name (English preview)'**
  String get catalogResourceNameField;

  /// No description provided for @catalogResourceUnitField.
  ///
  /// In en, this message translates to:
  /// **'Capacity unit'**
  String get catalogResourceUnitField;

  /// No description provided for @catalogResourceTotalField.
  ///
  /// In en, this message translates to:
  /// **'Total capacity'**
  String get catalogResourceTotalField;

  /// No description provided for @catalogResourceSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get catalogResourceSaveAction;

  /// No description provided for @catalogResourceSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Resource saved for this preview session.'**
  String get catalogResourceSaveSuccess;

  /// No description provided for @catalogResourceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check your entries.'**
  String get catalogResourceSaveFailed;

  /// No description provided for @catalogResourceBranchRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a branch.'**
  String get catalogResourceBranchRequired;

  /// No description provided for @catalogResourceCapacityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid non-negative capacity.'**
  String get catalogResourceCapacityInvalid;

  /// No description provided for @catalogResourceBelowAllocated.
  ///
  /// In en, this message translates to:
  /// **'Total capacity cannot be below demo allocated amount.'**
  String get catalogResourceBelowAllocated;

  /// No description provided for @catalogResourceChangeCapacityTitle.
  ///
  /// In en, this message translates to:
  /// **'Change total capacity'**
  String get catalogResourceChangeCapacityTitle;

  /// No description provided for @catalogResourceReasonField.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get catalogResourceReasonField;

  /// No description provided for @catalogResourceReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a short reason.'**
  String get catalogResourceReasonRequired;

  /// No description provided for @catalogResourceNoCapacityChange.
  ///
  /// In en, this message translates to:
  /// **'Enter a different total capacity.'**
  String get catalogResourceNoCapacityChange;

  /// No description provided for @catalogResourceAllocatedHint.
  ///
  /// In en, this message translates to:
  /// **'Demo allocated: {qty} (read-only in this phase).'**
  String catalogResourceAllocatedHint(int qty);

  /// No description provided for @catalogResourceCapacityChangeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Capacity updated for this preview session.'**
  String get catalogResourceCapacityChangeSuccess;

  /// No description provided for @catalogPricingSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Base pricing (preview)'**
  String get catalogPricingSectionTitle;

  /// No description provided for @catalogPricingSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Manage catalog price rules per branch with effective dates. Illustrative demo prices — not connected to live checkout.'**
  String get catalogPricingSectionBody;

  /// No description provided for @catalogPricingListTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get catalogPricingListTitle;

  /// No description provided for @catalogPricingDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Illustrative demo prices — not connected to live checkout.'**
  String get catalogPricingDemoDisclaimer;

  /// No description provided for @catalogPricingAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add price rule'**
  String get catalogPricingAddAction;

  /// No description provided for @catalogPricingEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No price rules match your filters.'**
  String get catalogPricingEmptyBody;

  /// No description provided for @catalogPricingBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get catalogPricingBranchFilter;

  /// No description provided for @catalogPricingAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get catalogPricingAllBranches;

  /// No description provided for @catalogPricingKindFilter.
  ///
  /// In en, this message translates to:
  /// **'Listing type'**
  String get catalogPricingKindFilter;

  /// No description provided for @catalogPricingAllKinds.
  ///
  /// In en, this message translates to:
  /// **'All listing types'**
  String get catalogPricingAllKinds;

  /// No description provided for @catalogPricingKindProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get catalogPricingKindProduct;

  /// No description provided for @catalogPricingKindService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get catalogPricingKindService;

  /// No description provided for @catalogPricingStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogPricingStatusFilter;

  /// No description provided for @catalogPricingAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogPricingAllStatuses;

  /// No description provided for @catalogPricingStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get catalogPricingStatusDraft;

  /// No description provided for @catalogPricingStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get catalogPricingStatusActive;

  /// No description provided for @catalogPricingStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get catalogPricingStatusArchived;

  /// No description provided for @catalogPricingVariantLabel.
  ///
  /// In en, this message translates to:
  /// **'Variant: {name}'**
  String catalogPricingVariantLabel(String name);

  /// No description provided for @catalogPricingBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch: {name}'**
  String catalogPricingBranchLabel(String name);

  /// No description provided for @catalogPricingAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount: {amount}'**
  String catalogPricingAmountLabel(String amount);

  /// No description provided for @catalogPricingEffectiveIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Effective: {from} → {until}'**
  String catalogPricingEffectiveIntervalLabel(String from, String until);

  /// No description provided for @catalogPricingOpenEnded.
  ///
  /// In en, this message translates to:
  /// **'open-ended'**
  String get catalogPricingOpenEnded;

  /// No description provided for @catalogPricingRevisionLabel.
  ///
  /// In en, this message translates to:
  /// **'Revision: {revision}'**
  String catalogPricingRevisionLabel(int revision);

  /// No description provided for @catalogPricingEffectivePreviewLine.
  ///
  /// In en, this message translates to:
  /// **'Effective price at preview time: {result}'**
  String catalogPricingEffectivePreviewLine(String result);

  /// No description provided for @catalogPricingEffectiveFound.
  ///
  /// In en, this message translates to:
  /// **'{amount}'**
  String catalogPricingEffectiveFound(String amount);

  /// No description provided for @catalogPricingEffectiveNotFound.
  ///
  /// In en, this message translates to:
  /// **'No matching active price'**
  String get catalogPricingEffectiveNotFound;

  /// No description provided for @catalogPricingEffectiveAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous — multiple active prices match'**
  String get catalogPricingEffectiveAmbiguous;

  /// No description provided for @catalogPricingEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get catalogPricingEditAction;

  /// No description provided for @catalogPricingActivateAction.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get catalogPricingActivateAction;

  /// No description provided for @catalogPricingArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catalogPricingArchiveAction;

  /// No description provided for @catalogPricingShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get catalogPricingShowHistoryAction;

  /// No description provided for @catalogPricingHideHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get catalogPricingHideHistoryAction;

  /// No description provided for @catalogPricingHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No price history in this preview session yet.'**
  String get catalogPricingHistoryEmpty;

  /// No description provided for @catalogPricingHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{action}: {before} → {after}'**
  String catalogPricingHistoryLine(String action, String before, String after);

  /// No description provided for @catalogPricingPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Effective price preview'**
  String get catalogPricingPreviewTitle;

  /// No description provided for @catalogPricingPreviewBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a demo as-of date to evaluate which active rule applies.'**
  String get catalogPricingPreviewBody;

  /// No description provided for @catalogPricingPreviewAsOfLabel.
  ///
  /// In en, this message translates to:
  /// **'As of: {date}'**
  String catalogPricingPreviewAsOfLabel(String date);

  /// No description provided for @catalogPricingPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Resolver uses active rules only; variant-specific prices override base listing prices.'**
  String get catalogPricingPreviewHint;

  /// No description provided for @catalogPricingCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New price rule'**
  String get catalogPricingCreateTitle;

  /// No description provided for @catalogPricingEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft price'**
  String get catalogPricingEditTitle;

  /// No description provided for @catalogPricingVariantOptional.
  ///
  /// In en, this message translates to:
  /// **'Variant (optional)'**
  String get catalogPricingVariantOptional;

  /// No description provided for @catalogPricingBaseListingPrice.
  ///
  /// In en, this message translates to:
  /// **'Base listing (no variant)'**
  String get catalogPricingBaseListingPrice;

  /// No description provided for @catalogPricingAmountField.
  ///
  /// In en, this message translates to:
  /// **'Amount (whole UZS som)'**
  String get catalogPricingAmountField;

  /// No description provided for @catalogPricingEffectiveFromField.
  ///
  /// In en, this message translates to:
  /// **'Effective from (YYYY-MM-DD UTC)'**
  String get catalogPricingEffectiveFromField;

  /// No description provided for @catalogPricingEffectiveUntilField.
  ///
  /// In en, this message translates to:
  /// **'Effective until (optional, YYYY-MM-DD UTC)'**
  String get catalogPricingEffectiveUntilField;

  /// No description provided for @catalogPricingCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'Currency: UZS (whole som, no fractional conversion).'**
  String get catalogPricingCurrencyHint;

  /// No description provided for @catalogPricingCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get catalogPricingCancelAction;

  /// No description provided for @catalogPricingSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get catalogPricingSaveAction;

  /// No description provided for @catalogPricingScopeRequired.
  ///
  /// In en, this message translates to:
  /// **'Select branch and listing.'**
  String get catalogPricingScopeRequired;

  /// No description provided for @catalogPricingAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid non-negative whole amount.'**
  String get catalogPricingAmountInvalid;

  /// No description provided for @catalogPricingDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter dates as YYYY-MM-DD.'**
  String get catalogPricingDateInvalid;

  /// No description provided for @catalogPricingActiveImmutable.
  ///
  /// In en, this message translates to:
  /// **'Active prices cannot be edited silently. Create a new revision draft instead.'**
  String get catalogPricingActiveImmutable;

  /// No description provided for @catalogPricingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check your entries.'**
  String get catalogPricingSaveFailed;

  /// No description provided for @catalogPricingEffectiveRangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Effective until must be after effective from.'**
  String get catalogPricingEffectiveRangeInvalid;

  /// No description provided for @catalogPricingActivateOverlapError.
  ///
  /// In en, this message translates to:
  /// **'Cannot activate: another active price overlaps this interval for the same target.'**
  String get catalogPricingActivateOverlapError;

  /// No description provided for @catalogDiscountSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Discount rules (preview)'**
  String get catalogDiscountSectionTitle;

  /// No description provided for @catalogDiscountSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Illustrative discount rules on top of catalog base prices — not connected to live checkout.'**
  String get catalogDiscountSectionBody;

  /// No description provided for @catalogDiscountListTitle.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get catalogDiscountListTitle;

  /// No description provided for @catalogDiscountDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Illustrative discounts only — not connected to live checkout.'**
  String get catalogDiscountDemoDisclaimer;

  /// No description provided for @catalogDiscountAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add discount rule'**
  String get catalogDiscountAddAction;

  /// No description provided for @catalogDiscountEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No discount rules match your filters.'**
  String get catalogDiscountEmptyBody;

  /// No description provided for @catalogDiscountBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get catalogDiscountBranchFilter;

  /// No description provided for @catalogDiscountAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get catalogDiscountAllBranches;

  /// No description provided for @catalogDiscountScopeFilter.
  ///
  /// In en, this message translates to:
  /// **'Target scope'**
  String get catalogDiscountScopeFilter;

  /// No description provided for @catalogDiscountAllScopes.
  ///
  /// In en, this message translates to:
  /// **'All scopes'**
  String get catalogDiscountAllScopes;

  /// No description provided for @catalogDiscountScopeBusinessWide.
  ///
  /// In en, this message translates to:
  /// **'Business-wide'**
  String get catalogDiscountScopeBusinessWide;

  /// No description provided for @catalogDiscountScopeProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get catalogDiscountScopeProduct;

  /// No description provided for @catalogDiscountScopeService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get catalogDiscountScopeService;

  /// No description provided for @catalogDiscountStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogDiscountStatusFilter;

  /// No description provided for @catalogDiscountAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogDiscountAllStatuses;

  /// No description provided for @catalogDiscountTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Discount type'**
  String get catalogDiscountTypeFilter;

  /// No description provided for @catalogDiscountTypePercentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get catalogDiscountTypePercentage;

  /// No description provided for @catalogDiscountTypeFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount (UZS)'**
  String get catalogDiscountTypeFixed;

  /// No description provided for @catalogDiscountPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent}% off'**
  String catalogDiscountPercentLabel(int percent);

  /// No description provided for @catalogDiscountFixedLabel.
  ///
  /// In en, this message translates to:
  /// **'{amount} off'**
  String catalogDiscountFixedLabel(String amount);

  /// No description provided for @catalogDiscountMinBasketLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum basket: {amount}'**
  String catalogDiscountMinBasketLabel(String amount);

  /// No description provided for @catalogDiscountPriorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority: {priority}'**
  String catalogDiscountPriorityLabel(int priority);

  /// No description provided for @catalogDiscountEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get catalogDiscountEditAction;

  /// No description provided for @catalogDiscountActivateAction.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get catalogDiscountActivateAction;

  /// No description provided for @catalogDiscountArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catalogDiscountArchiveAction;

  /// No description provided for @catalogDiscountShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get catalogDiscountShowHistoryAction;

  /// No description provided for @catalogDiscountHideHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get catalogDiscountHideHistoryAction;

  /// No description provided for @catalogDiscountHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No discount history in this preview session yet.'**
  String get catalogDiscountHistoryEmpty;

  /// No description provided for @catalogDiscountHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{action}: rev {before} → {after}'**
  String catalogDiscountHistoryLine(String action, String before, String after);

  /// No description provided for @catalogDiscountPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Illustrative price after discount'**
  String get catalogDiscountPreviewTitle;

  /// No description provided for @catalogDiscountPreviewListingKind.
  ///
  /// In en, this message translates to:
  /// **'Preview listing type'**
  String get catalogDiscountPreviewListingKind;

  /// No description provided for @catalogDiscountPreviewListing.
  ///
  /// In en, this message translates to:
  /// **'Preview listing'**
  String get catalogDiscountPreviewListing;

  /// No description provided for @catalogDiscountPreviewSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Qualifying subtotal (optional, UZS)'**
  String get catalogDiscountPreviewSubtotal;

  /// No description provided for @catalogDiscountPreviewNoBasePrice.
  ///
  /// In en, this message translates to:
  /// **'No active base price for this preview target.'**
  String get catalogDiscountPreviewNoBasePrice;

  /// No description provided for @catalogDiscountPreviewNoDiscount.
  ///
  /// In en, this message translates to:
  /// **'Could not compute discount preview.'**
  String get catalogDiscountPreviewNoDiscount;

  /// No description provided for @catalogDiscountPreviewApplied.
  ///
  /// In en, this message translates to:
  /// **'Base {base} · discount −{discount} · final {finalAmount}'**
  String catalogDiscountPreviewApplied(
    String base,
    String discount,
    String finalAmount,
  );

  /// No description provided for @catalogDiscountPreviewNotApplied.
  ///
  /// In en, this message translates to:
  /// **'No eligible discount rule applies.'**
  String get catalogDiscountPreviewNotApplied;

  /// No description provided for @catalogDiscountPreviewAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous — multiple rules share top priority.'**
  String get catalogDiscountPreviewAmbiguous;

  /// No description provided for @catalogDiscountCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New discount rule'**
  String get catalogDiscountCreateTitle;

  /// No description provided for @catalogDiscountEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft discount'**
  String get catalogDiscountEditTitle;

  /// No description provided for @catalogDiscountBasisPointsField.
  ///
  /// In en, this message translates to:
  /// **'Basis points (1000 = 10%)'**
  String get catalogDiscountBasisPointsField;

  /// No description provided for @catalogDiscountFixedAmountField.
  ///
  /// In en, this message translates to:
  /// **'Fixed discount (whole UZS)'**
  String get catalogDiscountFixedAmountField;

  /// No description provided for @catalogDiscountMinBasketField.
  ///
  /// In en, this message translates to:
  /// **'Minimum basket (optional, UZS)'**
  String get catalogDiscountMinBasketField;

  /// No description provided for @catalogDiscountPriorityField.
  ///
  /// In en, this message translates to:
  /// **'Priority (higher wins)'**
  String get catalogDiscountPriorityField;

  /// No description provided for @catalogDiscountScopeRequired.
  ///
  /// In en, this message translates to:
  /// **'Select branch and target.'**
  String get catalogDiscountScopeRequired;

  /// No description provided for @catalogDiscountValueInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid discount value and priority.'**
  String get catalogDiscountValueInvalid;

  /// No description provided for @catalogDiscountActiveImmutable.
  ///
  /// In en, this message translates to:
  /// **'Active rules cannot be edited silently. Create a revision draft instead.'**
  String get catalogDiscountActiveImmutable;

  /// No description provided for @catalogDiscountSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check your entries.'**
  String get catalogDiscountSaveFailed;

  /// No description provided for @catalogDiscountActivateOverlapError.
  ///
  /// In en, this message translates to:
  /// **'Cannot activate: another active rule overlaps this interval for the same target.'**
  String get catalogDiscountActivateOverlapError;

  /// No description provided for @catalogPromoSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Promo codes (preview)'**
  String get catalogPromoSectionTitle;

  /// No description provided for @catalogPromoSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Illustrative promo codes and eligibility preview — not connected to live checkout.'**
  String get catalogPromoSectionBody;

  /// No description provided for @catalogPromoListTitle.
  ///
  /// In en, this message translates to:
  /// **'Promo codes'**
  String get catalogPromoListTitle;

  /// No description provided for @catalogPromoDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Promo-code preview only — no live redemption or checkout.'**
  String get catalogPromoDemoDisclaimer;

  /// No description provided for @catalogPromoAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add promo code'**
  String get catalogPromoAddAction;

  /// No description provided for @catalogPromoEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No promo codes match your filters.'**
  String get catalogPromoEmptyBody;

  /// No description provided for @catalogPromoBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get catalogPromoBranchFilter;

  /// No description provided for @catalogPromoAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get catalogPromoAllBranches;

  /// No description provided for @catalogPromoStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogPromoStatusFilter;

  /// No description provided for @catalogPromoAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogPromoAllStatuses;

  /// No description provided for @catalogPromoPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Promo eligibility preview'**
  String get catalogPromoPreviewTitle;

  /// No description provided for @catalogPromoPreviewCode.
  ///
  /// In en, this message translates to:
  /// **'Enter promo code'**
  String get catalogPromoPreviewCode;

  /// No description provided for @catalogPromoPreviewCustomer.
  ///
  /// In en, this message translates to:
  /// **'Demo customer reference (optional)'**
  String get catalogPromoPreviewCustomer;

  /// No description provided for @catalogPromoPreviewApplied.
  ///
  /// In en, this message translates to:
  /// **'Base {base} · discount −{discount} · final {finalAmount}'**
  String catalogPromoPreviewApplied(
    String base,
    String discount,
    String finalAmount,
  );

  /// No description provided for @catalogPromoUsageSnapshotLine.
  ///
  /// In en, this message translates to:
  /// **'Usage snapshot: {total} total · {customer} for this customer (preview only)'**
  String catalogPromoUsageSnapshotLine(int total, int customer);

  /// No description provided for @catalogPromoLinkedDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Linked discount: {id}'**
  String catalogPromoLinkedDiscountLabel(String id);

  /// No description provided for @catalogPromoMaxTotalUsesLabel.
  ///
  /// In en, this message translates to:
  /// **'Max total uses: {count}'**
  String catalogPromoMaxTotalUsesLabel(int count);

  /// No description provided for @catalogPromoMaxCustomerUsesLabel.
  ///
  /// In en, this message translates to:
  /// **'Max uses per customer: {count}'**
  String catalogPromoMaxCustomerUsesLabel(int count);

  /// No description provided for @catalogPromoEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get catalogPromoEditAction;

  /// No description provided for @catalogPromoActivateAction.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get catalogPromoActivateAction;

  /// No description provided for @catalogPromoArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catalogPromoArchiveAction;

  /// No description provided for @catalogPromoShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get catalogPromoShowHistoryAction;

  /// No description provided for @catalogPromoShowUsageAction.
  ///
  /// In en, this message translates to:
  /// **'Show usage'**
  String get catalogPromoShowUsageAction;

  /// No description provided for @catalogPromoUsageLine.
  ///
  /// In en, this message translates to:
  /// **'Customer {customer} · redemption {redemption}'**
  String catalogPromoUsageLine(String customer, String redemption);

  /// No description provided for @catalogPromoCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New promo code'**
  String get catalogPromoCreateTitle;

  /// No description provided for @catalogPromoEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft promo'**
  String get catalogPromoEditTitle;

  /// No description provided for @catalogPromoCodeField.
  ///
  /// In en, this message translates to:
  /// **'Promo code'**
  String get catalogPromoCodeField;

  /// No description provided for @catalogPromoMinBasketField.
  ///
  /// In en, this message translates to:
  /// **'Minimum basket (optional, UZS)'**
  String get catalogPromoMinBasketField;

  /// No description provided for @catalogPromoMaxTotalUsesField.
  ///
  /// In en, this message translates to:
  /// **'Max total uses (optional)'**
  String get catalogPromoMaxTotalUsesField;

  /// No description provided for @catalogPromoMaxCustomerUsesField.
  ///
  /// In en, this message translates to:
  /// **'Max uses per customer (optional)'**
  String get catalogPromoMaxCustomerUsesField;

  /// No description provided for @catalogPromoActivateDiscountError.
  ///
  /// In en, this message translates to:
  /// **'Cannot activate: linked discount is inactive or intervals do not overlap.'**
  String get catalogPromoActivateDiscountError;

  /// No description provided for @catalogPromoSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check your entries.'**
  String get catalogPromoSaveFailed;

  /// No description provided for @catalogPromoActiveImmutable.
  ///
  /// In en, this message translates to:
  /// **'Active promo codes cannot be edited silently.'**
  String get catalogPromoActiveImmutable;

  /// No description provided for @catalogPromoEligibilityEligible.
  ///
  /// In en, this message translates to:
  /// **'Eligible — linked discount applies.'**
  String get catalogPromoEligibilityEligible;

  /// No description provided for @catalogPromoEligibilityInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid or unknown promo code.'**
  String get catalogPromoEligibilityInvalidCode;

  /// No description provided for @catalogPromoEligibilityInactive.
  ///
  /// In en, this message translates to:
  /// **'Promo code is not active.'**
  String get catalogPromoEligibilityInactive;

  /// No description provided for @catalogPromoEligibilityNotYetValid.
  ///
  /// In en, this message translates to:
  /// **'Promo code is not valid yet.'**
  String get catalogPromoEligibilityNotYetValid;

  /// No description provided for @catalogPromoEligibilityExpired.
  ///
  /// In en, this message translates to:
  /// **'Promo code has expired.'**
  String get catalogPromoEligibilityExpired;

  /// No description provided for @catalogPromoEligibilityScopeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Promo code does not apply to this branch or listing.'**
  String get catalogPromoEligibilityScopeMismatch;

  /// No description provided for @catalogPromoEligibilityDiscountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Linked discount rule is unavailable.'**
  String get catalogPromoEligibilityDiscountUnavailable;

  /// No description provided for @catalogPromoEligibilityMinimumBasket.
  ///
  /// In en, this message translates to:
  /// **'Minimum basket requirement not met.'**
  String get catalogPromoEligibilityMinimumBasket;

  /// No description provided for @catalogPromoEligibilityTotalLimit.
  ///
  /// In en, this message translates to:
  /// **'Total usage limit reached.'**
  String get catalogPromoEligibilityTotalLimit;

  /// No description provided for @catalogPromoEligibilityCustomerLimit.
  ///
  /// In en, this message translates to:
  /// **'Customer usage limit reached.'**
  String get catalogPromoEligibilityCustomerLimit;

  /// No description provided for @catalogPromoEligibilityNoApplicableDiscount.
  ///
  /// In en, this message translates to:
  /// **'Linked discount does not apply to this listing.'**
  String get catalogPromoEligibilityNoApplicableDiscount;

  /// No description provided for @catalogPromoEligibilityBasePriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Base price is required for preview.'**
  String get catalogPromoEligibilityBasePriceRequired;

  /// No description provided for @catalogCommercialFeeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Commercial fees (preview)'**
  String get catalogCommercialFeeSectionTitle;

  /// No description provided for @catalogCommercialFeeSectionBody.
  ///
  /// In en, this message translates to:
  /// **'Illustrative platform, service, delivery and commission rules — not settlement.'**
  String get catalogCommercialFeeSectionBody;

  /// No description provided for @catalogCommercialFeeListTitle.
  ///
  /// In en, this message translates to:
  /// **'Commercial fees'**
  String get catalogCommercialFeeListTitle;

  /// No description provided for @catalogCommercialFeeDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Illustrative commercial fees only — not connected to live checkout or settlement.'**
  String get catalogCommercialFeeDemoDisclaimer;

  /// No description provided for @catalogCommercialFeeAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add fee rule'**
  String get catalogCommercialFeeAddAction;

  /// No description provided for @catalogCommercialFeeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No fee rules match your filters.'**
  String get catalogCommercialFeeEmptyBody;

  /// No description provided for @catalogCommercialFeeTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Fee type'**
  String get catalogCommercialFeeTypeFilter;

  /// No description provided for @catalogCommercialFeeAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All fee types'**
  String get catalogCommercialFeeAllTypes;

  /// No description provided for @catalogCommercialFeeStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get catalogCommercialFeeStatusFilter;

  /// No description provided for @catalogCommercialFeeAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get catalogCommercialFeeAllStatuses;

  /// No description provided for @catalogCommercialFeeBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get catalogCommercialFeeBranchFilter;

  /// No description provided for @catalogCommercialFeeAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get catalogCommercialFeeAllBranches;

  /// No description provided for @catalogCommercialFeeTypePlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform fee'**
  String get catalogCommercialFeeTypePlatform;

  /// No description provided for @catalogCommercialFeeTypeService.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get catalogCommercialFeeTypeService;

  /// No description provided for @catalogCommercialFeeTypeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee'**
  String get catalogCommercialFeeTypeDelivery;

  /// No description provided for @catalogCommercialFeeTypeCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission'**
  String get catalogCommercialFeeTypeCommission;

  /// No description provided for @catalogCommercialFeeBearerCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get catalogCommercialFeeBearerCustomer;

  /// No description provided for @catalogCommercialFeeBearerBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get catalogCommercialFeeBearerBusiness;

  /// No description provided for @catalogCommercialFeeBearerPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform accounting'**
  String get catalogCommercialFeeBearerPlatform;

  /// No description provided for @catalogCommercialFeeCalcFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount (UZS)'**
  String get catalogCommercialFeeCalcFixed;

  /// No description provided for @catalogCommercialFeeCalcPercent.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get catalogCommercialFeeCalcPercent;

  /// No description provided for @catalogCommercialFeeBasisListing.
  ///
  /// In en, this message translates to:
  /// **'Listing base'**
  String get catalogCommercialFeeBasisListing;

  /// No description provided for @catalogCommercialFeeBasisService.
  ///
  /// In en, this message translates to:
  /// **'Service amount'**
  String get catalogCommercialFeeBasisService;

  /// No description provided for @catalogCommercialFeeBasisDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery basis'**
  String get catalogCommercialFeeBasisDelivery;

  /// No description provided for @catalogCommercialFeeBasisCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission basis'**
  String get catalogCommercialFeeBasisCommission;

  /// No description provided for @catalogCommercialFeePriorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority: {priority}'**
  String catalogCommercialFeePriorityLabel(int priority);

  /// No description provided for @catalogCommercialFeeEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get catalogCommercialFeeEditAction;

  /// No description provided for @catalogCommercialFeeActivateAction.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get catalogCommercialFeeActivateAction;

  /// No description provided for @catalogCommercialFeeArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catalogCommercialFeeArchiveAction;

  /// No description provided for @catalogCommercialFeeShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get catalogCommercialFeeShowHistoryAction;

  /// No description provided for @catalogCommercialFeeHideHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get catalogCommercialFeeHideHistoryAction;

  /// No description provided for @catalogCommercialFeePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Fee preview'**
  String get catalogCommercialFeePreviewTitle;

  /// No description provided for @catalogCommercialFeePreviewListingBase.
  ///
  /// In en, this message translates to:
  /// **'Listing base (UZS)'**
  String get catalogCommercialFeePreviewListingBase;

  /// No description provided for @catalogCommercialFeePreviewService.
  ///
  /// In en, this message translates to:
  /// **'Service amount (UZS)'**
  String get catalogCommercialFeePreviewService;

  /// No description provided for @catalogCommercialFeePreviewDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery basis (UZS)'**
  String get catalogCommercialFeePreviewDelivery;

  /// No description provided for @catalogCommercialFeePreviewCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission basis (UZS)'**
  String get catalogCommercialFeePreviewCommission;

  /// No description provided for @catalogCommercialFeePreviewLine.
  ///
  /// In en, this message translates to:
  /// **'{type} · {bearer} · basis {basis} · fee {fee}'**
  String catalogCommercialFeePreviewLine(
    String type,
    String bearer,
    String basis,
    String fee,
  );

  /// No description provided for @catalogCommercialFeePreviewBasisMissing.
  ///
  /// In en, this message translates to:
  /// **'{type} ({bearer}): basis not provided.'**
  String catalogCommercialFeePreviewBasisMissing(String type, String bearer);

  /// No description provided for @catalogCommercialFeePreviewAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous fee selection for: {types}'**
  String catalogCommercialFeePreviewAmbiguous(String types);

  /// No description provided for @catalogCommercialFeePreviewTotal.
  ///
  /// In en, this message translates to:
  /// **'Illustrative fee total: {amount}'**
  String catalogCommercialFeePreviewTotal(String amount);

  /// No description provided for @catalogCommercialFeeCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New fee rule'**
  String get catalogCommercialFeeCreateTitle;

  /// No description provided for @catalogCommercialFeeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft fee rule'**
  String get catalogCommercialFeeEditTitle;

  /// No description provided for @catalogCommercialFeeFixedField.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount (UZS)'**
  String get catalogCommercialFeeFixedField;

  /// No description provided for @catalogCommercialFeeBasisPointsField.
  ///
  /// In en, this message translates to:
  /// **'Basis points (500 = 5%)'**
  String get catalogCommercialFeeBasisPointsField;

  /// No description provided for @catalogCommercialFeePriorityField.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get catalogCommercialFeePriorityField;

  /// No description provided for @catalogCommercialFeeSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check your entries.'**
  String get catalogCommercialFeeSaveFailed;

  /// No description provided for @catalogCommercialFeeActiveImmutable.
  ///
  /// In en, this message translates to:
  /// **'Active fee rules cannot be edited silently.'**
  String get catalogCommercialFeeActiveImmutable;

  /// No description provided for @catalogCommercialFeeActivateOverlapError.
  ///
  /// In en, this message translates to:
  /// **'Cannot activate: another active rule overlaps this interval for the same scope.'**
  String get catalogCommercialFeeActivateOverlapError;

  /// No description provided for @businessCenterFulfillmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Fulfillment settings'**
  String get businessCenterFulfillmentTitle;

  /// No description provided for @businessCenterFulfillmentBody.
  ///
  /// In en, this message translates to:
  /// **'Configure supported delivery, pickup and on-site service modes (preview).'**
  String get businessCenterFulfillmentBody;

  /// No description provided for @businessFulfillmentListTitle.
  ///
  /// In en, this message translates to:
  /// **'Fulfillment'**
  String get businessFulfillmentListTitle;

  /// No description provided for @businessFulfillmentDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo fulfillment settings — not connected to live orders or delivery.'**
  String get businessFulfillmentDemoDisclaimer;

  /// No description provided for @businessFulfillmentAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add configuration'**
  String get businessFulfillmentAddAction;

  /// No description provided for @businessFulfillmentEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No fulfillment configurations match your filters.'**
  String get businessFulfillmentEmptyBody;

  /// No description provided for @businessFulfillmentBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get businessFulfillmentBranchFilter;

  /// No description provided for @businessFulfillmentAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get businessFulfillmentAllBranches;

  /// No description provided for @businessFulfillmentTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Fulfillment type'**
  String get businessFulfillmentTypeFilter;

  /// No description provided for @businessFulfillmentAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get businessFulfillmentAllTypes;

  /// No description provided for @businessFulfillmentStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get businessFulfillmentStatusFilter;

  /// No description provided for @businessFulfillmentAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get businessFulfillmentAllStatuses;

  /// No description provided for @businessFulfillmentTypeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get businessFulfillmentTypeDelivery;

  /// No description provided for @businessFulfillmentTypePickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get businessFulfillmentTypePickup;

  /// No description provided for @businessFulfillmentTypeServiceAtLocation.
  ///
  /// In en, this message translates to:
  /// **'Service at location'**
  String get businessFulfillmentTypeServiceAtLocation;

  /// No description provided for @businessFulfillmentScopeBusinessWide.
  ///
  /// In en, this message translates to:
  /// **'Business-wide'**
  String get businessFulfillmentScopeBusinessWide;

  /// No description provided for @businessFulfillmentScopeProduct.
  ///
  /// In en, this message translates to:
  /// **'Product listing'**
  String get businessFulfillmentScopeProduct;

  /// No description provided for @businessFulfillmentScopeService.
  ///
  /// In en, this message translates to:
  /// **'Service listing'**
  String get businessFulfillmentScopeService;

  /// No description provided for @businessFulfillmentTypesLabel.
  ///
  /// In en, this message translates to:
  /// **'Supported modes: {modes}'**
  String businessFulfillmentTypesLabel(String modes);

  /// No description provided for @businessFulfillmentPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Modes preview'**
  String get businessFulfillmentPreviewTitle;

  /// No description provided for @businessFulfillmentPreviewEmpty.
  ///
  /// In en, this message translates to:
  /// **'No modes selected'**
  String get businessFulfillmentPreviewEmpty;

  /// No description provided for @businessFulfillmentPreviewSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected configuration supports: {modes}'**
  String businessFulfillmentPreviewSelected(String modes);

  /// No description provided for @businessFulfillmentEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get businessFulfillmentEditAction;

  /// No description provided for @businessFulfillmentActivateAction.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get businessFulfillmentActivateAction;

  /// No description provided for @businessFulfillmentArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get businessFulfillmentArchiveAction;

  /// No description provided for @businessFulfillmentShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get businessFulfillmentShowHistoryAction;

  /// No description provided for @businessFulfillmentHideHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get businessFulfillmentHideHistoryAction;

  /// No description provided for @businessFulfillmentCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New fulfillment configuration'**
  String get businessFulfillmentCreateTitle;

  /// No description provided for @businessFulfillmentEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft configuration'**
  String get businessFulfillmentEditTitle;

  /// No description provided for @businessFulfillmentListingIdField.
  ///
  /// In en, this message translates to:
  /// **'Listing ID (product or service)'**
  String get businessFulfillmentListingIdField;

  /// No description provided for @businessFulfillmentTypesField.
  ///
  /// In en, this message translates to:
  /// **'Supported fulfillment modes'**
  String get businessFulfillmentTypesField;

  /// No description provided for @businessFulfillmentSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check your entries.'**
  String get businessFulfillmentSaveFailed;

  /// No description provided for @businessFulfillmentActivateConflictError.
  ///
  /// In en, this message translates to:
  /// **'Another active configuration already exists for this branch and scope.'**
  String get businessFulfillmentActivateConflictError;

  /// No description provided for @businessFulfillmentSelectAtLeastOneType.
  ///
  /// In en, this message translates to:
  /// **'Select at least one fulfillment mode.'**
  String get businessFulfillmentSelectAtLeastOneType;

  /// No description provided for @businessFulfillmentDeliveryTasksLink.
  ///
  /// In en, this message translates to:
  /// **'Open delivery tasks'**
  String get businessFulfillmentDeliveryTasksLink;

  /// No description provided for @businessFulfillmentDeliveryTasksBody.
  ///
  /// In en, this message translates to:
  /// **'Manage demo delivery task lifecycle separately from order status.'**
  String get businessFulfillmentDeliveryTasksBody;

  /// No description provided for @businessDeliveryTaskListTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery tasks'**
  String get businessDeliveryTaskListTitle;

  /// No description provided for @businessDeliveryTaskDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo delivery tasks only — not connected to live orders, couriers or tracking.'**
  String get businessDeliveryTaskDemoDisclaimer;

  /// No description provided for @businessDeliveryTaskEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No delivery tasks match your filters.'**
  String get businessDeliveryTaskEmptyBody;

  /// No description provided for @businessDeliveryTaskBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get businessDeliveryTaskBranchFilter;

  /// No description provided for @businessDeliveryTaskAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get businessDeliveryTaskAllBranches;

  /// No description provided for @businessDeliveryTaskStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get businessDeliveryTaskStatusFilter;

  /// No description provided for @businessDeliveryTaskAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get businessDeliveryTaskAllStatuses;

  /// No description provided for @businessDeliveryTaskStatusCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get businessDeliveryTaskStatusCreated;

  /// No description provided for @businessDeliveryTaskStatusReadyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get businessDeliveryTaskStatusReadyForPickup;

  /// No description provided for @businessDeliveryTaskStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned (demo)'**
  String get businessDeliveryTaskStatusAssigned;

  /// No description provided for @businessDeliveryTaskStatusPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get businessDeliveryTaskStatusPickedUp;

  /// No description provided for @businessDeliveryTaskStatusInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get businessDeliveryTaskStatusInTransit;

  /// No description provided for @businessDeliveryTaskStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get businessDeliveryTaskStatusDelivered;

  /// No description provided for @businessDeliveryTaskStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get businessDeliveryTaskStatusFailed;

  /// No description provided for @businessDeliveryTaskStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get businessDeliveryTaskStatusCancelled;

  /// No description provided for @businessDeliveryTaskBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch: {name}'**
  String businessDeliveryTaskBranchLabel(String name);

  /// No description provided for @businessDeliveryTaskStatusLine.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String businessDeliveryTaskStatusLine(String status);

  /// No description provided for @businessDeliveryTaskPickupLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup: {label}'**
  String businessDeliveryTaskPickupLabel(String label);

  /// No description provided for @businessDeliveryTaskDropOffLabel.
  ///
  /// In en, this message translates to:
  /// **'Drop-off: {label}'**
  String businessDeliveryTaskDropOffLabel(String label);

  /// No description provided for @businessDeliveryTaskAssignmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo assignment: {ref}'**
  String businessDeliveryTaskAssignmentLabel(String ref);

  /// No description provided for @businessDeliveryTaskFailureLine.
  ///
  /// In en, this message translates to:
  /// **'Failure reason: {reason}'**
  String businessDeliveryTaskFailureLine(String reason);

  /// No description provided for @businessDeliveryTaskUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated: {timestamp}'**
  String businessDeliveryTaskUpdatedAt(String timestamp);

  /// No description provided for @businessDeliveryTaskActionReadyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Mark ready for pickup'**
  String get businessDeliveryTaskActionReadyForPickup;

  /// No description provided for @businessDeliveryTaskActionAssignDemo.
  ///
  /// In en, this message translates to:
  /// **'Assign (demo)'**
  String get businessDeliveryTaskActionAssignDemo;

  /// No description provided for @businessDeliveryTaskActionConfirmPickup.
  ///
  /// In en, this message translates to:
  /// **'Confirm pickup'**
  String get businessDeliveryTaskActionConfirmPickup;

  /// No description provided for @businessDeliveryTaskActionMarkInTransit.
  ///
  /// In en, this message translates to:
  /// **'Mark in transit'**
  String get businessDeliveryTaskActionMarkInTransit;

  /// No description provided for @businessDeliveryTaskActionMarkDelivered.
  ///
  /// In en, this message translates to:
  /// **'Mark delivered'**
  String get businessDeliveryTaskActionMarkDelivered;

  /// No description provided for @businessDeliveryTaskActionMarkFailed.
  ///
  /// In en, this message translates to:
  /// **'Mark failed'**
  String get businessDeliveryTaskActionMarkFailed;

  /// No description provided for @businessDeliveryTaskActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel task'**
  String get businessDeliveryTaskActionCancel;

  /// No description provided for @businessDeliveryTaskShowHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get businessDeliveryTaskShowHistoryAction;

  /// No description provided for @businessDeliveryTaskHideHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get businessDeliveryTaskHideHistoryAction;

  /// No description provided for @businessDeliveryTaskHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} at {timestamp}'**
  String businessDeliveryTaskHistoryLine(
    String from,
    String to,
    String timestamp,
  );

  /// No description provided for @businessDeliveryTaskFailureDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery failure reason'**
  String get businessDeliveryTaskFailureDialogTitle;

  /// No description provided for @businessDeliveryTaskFailureReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (demo only)'**
  String get businessDeliveryTaskFailureReasonLabel;

  /// No description provided for @businessDeliveryTaskFailureDialogCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get businessDeliveryTaskFailureDialogCancel;

  /// No description provided for @businessDeliveryTaskFailureDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm failure'**
  String get businessDeliveryTaskFailureDialogConfirm;

  /// No description provided for @businessDeliveryTaskFailureReasonInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a failure reason to continue.'**
  String get businessDeliveryTaskFailureReasonInvalid;

  /// No description provided for @businessDeliveryTaskTransitionInvalid.
  ///
  /// In en, this message translates to:
  /// **'That status change is not allowed for this task.'**
  String get businessDeliveryTaskTransitionInvalid;

  /// No description provided for @businessDeliveryTaskTransitionSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the status change. Try again.'**
  String get businessDeliveryTaskTransitionSaveError;

  /// No description provided for @businessDeliveryExceptionDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo delivery exceptions — operational notes only, not the same as task failed status.'**
  String get businessDeliveryExceptionDemoDisclaimer;

  /// No description provided for @businessDeliveryProofDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo proof only — no real photo upload, OTP verification or signature storage.'**
  String get businessDeliveryProofDemoDisclaimer;

  /// No description provided for @businessDeliveryExceptionSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery exceptions'**
  String get businessDeliveryExceptionSectionTitle;

  /// No description provided for @businessDeliveryProofSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Proof of delivery'**
  String get businessDeliveryProofSectionTitle;

  /// No description provided for @businessDeliveryExceptionAddAction.
  ///
  /// In en, this message translates to:
  /// **'Log exception'**
  String get businessDeliveryExceptionAddAction;

  /// No description provided for @businessDeliveryProofAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add demo proof'**
  String get businessDeliveryProofAddAction;

  /// No description provided for @businessDeliveryExceptionEmptyForTask.
  ///
  /// In en, this message translates to:
  /// **'No exceptions logged for this task.'**
  String get businessDeliveryExceptionEmptyForTask;

  /// No description provided for @businessDeliveryProofEmptyForTask.
  ///
  /// In en, this message translates to:
  /// **'No proof records for this task.'**
  String get businessDeliveryProofEmptyForTask;

  /// No description provided for @businessDeliveryExceptionCategoryRecipientUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Recipient unavailable'**
  String get businessDeliveryExceptionCategoryRecipientUnavailable;

  /// No description provided for @businessDeliveryExceptionCategoryAddressIssue.
  ///
  /// In en, this message translates to:
  /// **'Address or location issue'**
  String get businessDeliveryExceptionCategoryAddressIssue;

  /// No description provided for @businessDeliveryExceptionCategoryAccessBlocked.
  ///
  /// In en, this message translates to:
  /// **'Access blocked'**
  String get businessDeliveryExceptionCategoryAccessBlocked;

  /// No description provided for @businessDeliveryExceptionCategoryDeliveryDelayed.
  ///
  /// In en, this message translates to:
  /// **'Delivery delayed'**
  String get businessDeliveryExceptionCategoryDeliveryDelayed;

  /// No description provided for @businessDeliveryExceptionCategoryItemIssue.
  ///
  /// In en, this message translates to:
  /// **'Item or package issue'**
  String get businessDeliveryExceptionCategoryItemIssue;

  /// No description provided for @businessDeliveryExceptionCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get businessDeliveryExceptionCategoryOther;

  /// No description provided for @businessDeliveryExceptionStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get businessDeliveryExceptionStatusOpen;

  /// No description provided for @businessDeliveryExceptionStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get businessDeliveryExceptionStatusResolved;

  /// No description provided for @businessDeliveryExceptionStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get businessDeliveryExceptionStatusDismissed;

  /// No description provided for @businessDeliveryExceptionSeverityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get businessDeliveryExceptionSeverityLow;

  /// No description provided for @businessDeliveryExceptionSeverityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get businessDeliveryExceptionSeverityMedium;

  /// No description provided for @businessDeliveryExceptionSeverityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get businessDeliveryExceptionSeverityHigh;

  /// No description provided for @businessDeliveryExceptionLine.
  ///
  /// In en, this message translates to:
  /// **'{category} · {status} · {reason}'**
  String businessDeliveryExceptionLine(
    String category,
    String status,
    String reason,
  );

  /// No description provided for @businessDeliveryProofLine.
  ///
  /// In en, this message translates to:
  /// **'{method} · {status} · {reference}'**
  String businessDeliveryProofLine(
    String method,
    String status,
    String reference,
  );

  /// No description provided for @businessDeliveryExceptionResolveAction.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get businessDeliveryExceptionResolveAction;

  /// No description provided for @businessDeliveryExceptionDismissAction.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get businessDeliveryExceptionDismissAction;

  /// No description provided for @businessDeliveryExceptionReopenAction.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get businessDeliveryExceptionReopenAction;

  /// No description provided for @businessDeliveryProofVerifyDemoAction.
  ///
  /// In en, this message translates to:
  /// **'Demo verify'**
  String get businessDeliveryProofVerifyDemoAction;

  /// No description provided for @businessDeliveryProofRejectDemoAction.
  ///
  /// In en, this message translates to:
  /// **'Demo reject'**
  String get businessDeliveryProofRejectDemoAction;

  /// No description provided for @businessDeliveryExceptionCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Log delivery exception'**
  String get businessDeliveryExceptionCreateTitle;

  /// No description provided for @businessDeliveryExceptionReasonField.
  ///
  /// In en, this message translates to:
  /// **'Reason (non-PII demo text)'**
  String get businessDeliveryExceptionReasonField;

  /// No description provided for @businessDeliveryExceptionCategoryField.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get businessDeliveryExceptionCategoryField;

  /// No description provided for @businessDeliveryExceptionResolveTitle.
  ///
  /// In en, this message translates to:
  /// **'Resolve exception'**
  String get businessDeliveryExceptionResolveTitle;

  /// No description provided for @businessDeliveryExceptionResolutionField.
  ///
  /// In en, this message translates to:
  /// **'Resolution note'**
  String get businessDeliveryExceptionResolutionField;

  /// No description provided for @businessDeliveryProofCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add demo proof'**
  String get businessDeliveryProofCreateTitle;

  /// No description provided for @businessDeliveryProofMethodField.
  ///
  /// In en, this message translates to:
  /// **'Proof method'**
  String get businessDeliveryProofMethodField;

  /// No description provided for @businessDeliveryProofEvidenceField.
  ///
  /// In en, this message translates to:
  /// **'Demo evidence reference'**
  String get businessDeliveryProofEvidenceField;

  /// No description provided for @businessDeliveryProofDescriptionField.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get businessDeliveryProofDescriptionField;

  /// No description provided for @businessDeliveryProofVerifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo verification'**
  String get businessDeliveryProofVerifyTitle;

  /// No description provided for @businessDeliveryProofVerificationReasonField.
  ///
  /// In en, this message translates to:
  /// **'Verification note (demo)'**
  String get businessDeliveryProofVerificationReasonField;

  /// No description provided for @businessDeliveryDialogCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get businessDeliveryDialogCancel;

  /// No description provided for @businessDeliveryDialogSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get businessDeliveryDialogSave;

  /// No description provided for @businessDeliveryDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get businessDeliveryDialogConfirm;

  /// No description provided for @businessDeliveryExceptionSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save exception. Try again.'**
  String get businessDeliveryExceptionSaveError;

  /// No description provided for @businessDeliveryProofSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save proof. Try again.'**
  String get businessDeliveryProofSaveError;

  /// No description provided for @businessDeliveryExceptionValidationError.
  ///
  /// In en, this message translates to:
  /// **'Check exception fields and try again.'**
  String get businessDeliveryExceptionValidationError;

  /// No description provided for @businessDeliveryProofValidationError.
  ///
  /// In en, this message translates to:
  /// **'Check proof fields — use demo references only.'**
  String get businessDeliveryProofValidationError;

  /// No description provided for @businessDeliveryProofMethodPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo (demo reference)'**
  String get businessDeliveryProofMethodPhoto;

  /// No description provided for @businessDeliveryProofMethodRecipientOtp.
  ///
  /// In en, this message translates to:
  /// **'Recipient OTP (demo)'**
  String get businessDeliveryProofMethodRecipientOtp;

  /// No description provided for @businessDeliveryProofMethodSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature (demo)'**
  String get businessDeliveryProofMethodSignature;

  /// No description provided for @businessDeliveryProofMethodRecipientConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Recipient confirmation'**
  String get businessDeliveryProofMethodRecipientConfirmation;

  /// No description provided for @businessDeliveryProofStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get businessDeliveryProofStatusPending;

  /// No description provided for @businessDeliveryProofStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified (demo)'**
  String get businessDeliveryProofStatusVerified;

  /// No description provided for @businessDeliveryProofStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get businessDeliveryProofStatusRejected;

  /// No description provided for @businessDeliveryProofStatusSuperseded.
  ///
  /// In en, this message translates to:
  /// **'Superseded'**
  String get businessDeliveryProofStatusSuperseded;

  /// No description provided for @businessDeliveryExceptionHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Exception history'**
  String get businessDeliveryExceptionHistoryAction;

  /// No description provided for @businessDeliveryProofHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Proof history'**
  String get businessDeliveryProofHistoryAction;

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

  /// No description provided for @businessReviewDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo reviews only — synthetic transaction evidence; no real customer reviews.'**
  String get businessReviewDemoDisclaimer;

  /// No description provided for @businessReviewDemoRatingNote.
  ///
  /// In en, this message translates to:
  /// **'Demo rating summary — not this business’s production reputation score.'**
  String get businessReviewDemoRatingNote;

  /// No description provided for @businessReviewCreateDemoAction.
  ///
  /// In en, this message translates to:
  /// **'Create demo review'**
  String get businessReviewCreateDemoAction;

  /// No description provided for @businessReviewSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Rating summary (published only)'**
  String get businessReviewSummaryTitle;

  /// No description provided for @businessReviewSummaryAverage.
  ///
  /// In en, this message translates to:
  /// **'Average: {average}'**
  String businessReviewSummaryAverage(String average);

  /// No description provided for @businessReviewSummaryCount.
  ///
  /// In en, this message translates to:
  /// **'Published reviews: {count}'**
  String businessReviewSummaryCount(int count);

  /// No description provided for @businessReviewDistributionLine.
  ///
  /// In en, this message translates to:
  /// **'{stars}★ — {count}'**
  String businessReviewDistributionLine(int stars, int count);

  /// No description provided for @businessReviewBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get businessReviewBranchFilter;

  /// No description provided for @businessReviewAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get businessReviewAllBranches;

  /// No description provided for @businessReviewTargetTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Target type'**
  String get businessReviewTargetTypeFilter;

  /// No description provided for @businessReviewAllTargetTypes.
  ///
  /// In en, this message translates to:
  /// **'All target types'**
  String get businessReviewAllTargetTypes;

  /// No description provided for @businessReviewStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get businessReviewStatusFilter;

  /// No description provided for @businessReviewAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get businessReviewAllStatuses;

  /// No description provided for @businessReviewTargetBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get businessReviewTargetBusiness;

  /// No description provided for @businessReviewTargetProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get businessReviewTargetProduct;

  /// No description provided for @businessReviewTargetService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get businessReviewTargetService;

  /// No description provided for @businessReviewTargetBusinessScope.
  ///
  /// In en, this message translates to:
  /// **'Business scope'**
  String get businessReviewTargetBusinessScope;

  /// No description provided for @businessReviewStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get businessReviewStatusDraft;

  /// No description provided for @businessReviewStatusPendingModeration.
  ///
  /// In en, this message translates to:
  /// **'Pending moderation'**
  String get businessReviewStatusPendingModeration;

  /// No description provided for @businessReviewStatusPublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get businessReviewStatusPublished;

  /// No description provided for @businessReviewStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get businessReviewStatusRejected;

  /// No description provided for @businessReviewStatusHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get businessReviewStatusHidden;

  /// No description provided for @businessReviewEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No reviews match your filters.'**
  String get businessReviewEmptyBody;

  /// No description provided for @businessReviewCardLine.
  ///
  /// In en, this message translates to:
  /// **'{target} · {type} · {rating}★ · {status}'**
  String businessReviewCardLine(
    String target,
    String type,
    String rating,
    String status,
  );

  /// No description provided for @businessReviewProvenanceLine.
  ///
  /// In en, this message translates to:
  /// **'Evidence: {evidence} · Reviewer: {reviewer}'**
  String businessReviewProvenanceLine(String evidence, String reviewer);

  /// No description provided for @businessReviewSyntheticBadge.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo review — not verified by a real transaction backend.'**
  String get businessReviewSyntheticBadge;

  /// No description provided for @businessReviewHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get businessReviewHistoryAction;

  /// No description provided for @businessReviewHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} at {timestamp}'**
  String businessReviewHistoryLine(String from, String to, String timestamp);

  /// No description provided for @businessReviewActionSubmitModeration.
  ///
  /// In en, this message translates to:
  /// **'Submit for moderation'**
  String get businessReviewActionSubmitModeration;

  /// No description provided for @businessReviewActionPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get businessReviewActionPublish;

  /// No description provided for @businessReviewActionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get businessReviewActionReject;

  /// No description provided for @businessReviewActionHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get businessReviewActionHide;

  /// No description provided for @businessReviewCreateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Create demo review'**
  String get businessReviewCreateDialogTitle;

  /// No description provided for @businessReviewSyntheticEvidenceNote.
  ///
  /// In en, this message translates to:
  /// **'Uses synthetic transaction evidence only.'**
  String get businessReviewSyntheticEvidenceNote;

  /// No description provided for @businessReviewTargetTypeField.
  ///
  /// In en, this message translates to:
  /// **'Target type'**
  String get businessReviewTargetTypeField;

  /// No description provided for @businessReviewTargetIdField.
  ///
  /// In en, this message translates to:
  /// **'Target ID'**
  String get businessReviewTargetIdField;

  /// No description provided for @businessReviewRatingField.
  ///
  /// In en, this message translates to:
  /// **'Rating (1–5)'**
  String get businessReviewRatingField;

  /// No description provided for @businessReviewTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get businessReviewTitleField;

  /// No description provided for @businessReviewTextField.
  ///
  /// In en, this message translates to:
  /// **'Review text (optional)'**
  String get businessReviewTextField;

  /// No description provided for @businessReviewCheckEligibilityAction.
  ///
  /// In en, this message translates to:
  /// **'Check eligibility'**
  String get businessReviewCheckEligibilityAction;

  /// No description provided for @businessReviewDialogCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get businessReviewDialogCancel;

  /// No description provided for @businessReviewDialogSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get businessReviewDialogSave;

  /// No description provided for @businessReviewDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get businessReviewDialogConfirm;

  /// No description provided for @businessReviewSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save review. Try again.'**
  String get businessReviewSaveError;

  /// No description provided for @businessReviewCreateIneligible.
  ///
  /// In en, this message translates to:
  /// **'Not eligible — check evidence, target and reviewer.'**
  String get businessReviewCreateIneligible;

  /// No description provided for @businessReviewValidationError.
  ///
  /// In en, this message translates to:
  /// **'Check review fields and try again.'**
  String get businessReviewValidationError;

  /// No description provided for @businessReviewModerationReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Moderation note'**
  String get businessReviewModerationReasonTitle;

  /// No description provided for @businessReviewModerationReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (demo)'**
  String get businessReviewModerationReasonLabel;

  /// No description provided for @businessReviewEligibilityEligible.
  ///
  /// In en, this message translates to:
  /// **'Eligible — synthetic completed transaction matches target.'**
  String get businessReviewEligibilityEligible;

  /// No description provided for @businessReviewEligibilityEvidenceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Transaction evidence not found.'**
  String get businessReviewEligibilityEvidenceNotFound;

  /// No description provided for @businessReviewEligibilityIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Transaction is not completed.'**
  String get businessReviewEligibilityIncomplete;

  /// No description provided for @businessReviewEligibilityScopeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Business or branch scope does not match.'**
  String get businessReviewEligibilityScopeMismatch;

  /// No description provided for @businessReviewEligibilityTargetMismatch.
  ///
  /// In en, this message translates to:
  /// **'Evidence does not match target or reviewer.'**
  String get businessReviewEligibilityTargetMismatch;

  /// No description provided for @businessReviewEligibilityDuplicate.
  ///
  /// In en, this message translates to:
  /// **'A review already exists for this evidence and reviewer.'**
  String get businessReviewEligibilityDuplicate;

  /// No description provided for @businessCenterComplaintsDisputesTitle.
  ///
  /// In en, this message translates to:
  /// **'Complaints & disputes'**
  String get businessCenterComplaintsDisputesTitle;

  /// No description provided for @businessCenterComplaintsDisputesBody.
  ///
  /// In en, this message translates to:
  /// **'Demo case management with synthetic evidence (preview).'**
  String get businessCenterComplaintsDisputesBody;

  /// No description provided for @businessComplaintDisputeListTitle.
  ///
  /// In en, this message translates to:
  /// **'Complaints & disputes'**
  String get businessComplaintDisputeListTitle;

  /// No description provided for @businessComplaintDisputeDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo complaints and disputes only — synthetic cases and evidence; no real customer cases.'**
  String get businessComplaintDisputeDemoDisclaimer;

  /// No description provided for @businessComplaintDisputeDemoResolutionNote.
  ///
  /// In en, this message translates to:
  /// **'Resolving a demo case is not an authoritative real-world decision.'**
  String get businessComplaintDisputeDemoResolutionNote;

  /// No description provided for @businessComplaintTab.
  ///
  /// In en, this message translates to:
  /// **'Complaints'**
  String get businessComplaintTab;

  /// No description provided for @businessDisputeTab.
  ///
  /// In en, this message translates to:
  /// **'Disputes'**
  String get businessDisputeTab;

  /// No description provided for @businessComplaintCategoryFilter.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get businessComplaintCategoryFilter;

  /// No description provided for @businessComplaintAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get businessComplaintAllCategories;

  /// No description provided for @businessComplaintCategoryProductQuality.
  ///
  /// In en, this message translates to:
  /// **'Product quality'**
  String get businessComplaintCategoryProductQuality;

  /// No description provided for @businessComplaintCategoryServiceIssue.
  ///
  /// In en, this message translates to:
  /// **'Service issue'**
  String get businessComplaintCategoryServiceIssue;

  /// No description provided for @businessComplaintCategoryBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get businessComplaintCategoryBilling;

  /// No description provided for @businessComplaintCategoryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get businessComplaintCategoryDelivery;

  /// No description provided for @businessComplaintCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get businessComplaintCategoryOther;

  /// No description provided for @businessComplaintStatusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get businessComplaintStatusSubmitted;

  /// No description provided for @businessComplaintStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get businessComplaintStatusUnderReview;

  /// No description provided for @businessComplaintStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get businessComplaintStatusResolved;

  /// No description provided for @businessComplaintStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get businessComplaintStatusDismissed;

  /// No description provided for @businessDisputeStatusFiled.
  ///
  /// In en, this message translates to:
  /// **'Filed'**
  String get businessDisputeStatusFiled;

  /// No description provided for @businessDisputeStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get businessDisputeStatusUnderReview;

  /// No description provided for @businessDisputeStatusResolvedBusiness.
  ///
  /// In en, this message translates to:
  /// **'Resolved (business)'**
  String get businessDisputeStatusResolvedBusiness;

  /// No description provided for @businessDisputeStatusResolvedReporter.
  ///
  /// In en, this message translates to:
  /// **'Resolved (reporter)'**
  String get businessDisputeStatusResolvedReporter;

  /// No description provided for @businessDisputeStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get businessDisputeStatusDismissed;

  /// No description provided for @businessComplaintEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No complaints match your filters.'**
  String get businessComplaintEmptyBody;

  /// No description provided for @businessDisputeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No disputes match your filters.'**
  String get businessDisputeEmptyBody;

  /// No description provided for @businessComplaintCardLine.
  ///
  /// In en, this message translates to:
  /// **'{target} · {category} · {status}'**
  String businessComplaintCardLine(
    String target,
    String category,
    String status,
  );

  /// No description provided for @businessDisputeCardLine.
  ///
  /// In en, this message translates to:
  /// **'Complaint {complaintId} · {status}'**
  String businessDisputeCardLine(String complaintId, String status);

  /// No description provided for @businessComplaintEvidenceLine.
  ///
  /// In en, this message translates to:
  /// **'Evidence: {refs} · Reporter: {reporter}'**
  String businessComplaintEvidenceLine(String refs, String reporter);

  /// No description provided for @businessComplaintLinkedDispute.
  ///
  /// In en, this message translates to:
  /// **'Linked dispute: {disputeId}'**
  String businessComplaintLinkedDispute(String disputeId);

  /// No description provided for @businessComplaintNoDispute.
  ///
  /// In en, this message translates to:
  /// **'No dispute filed for this complaint.'**
  String get businessComplaintNoDispute;

  /// No description provided for @businessComplaintCreateDemoAction.
  ///
  /// In en, this message translates to:
  /// **'Create demo complaint'**
  String get businessComplaintCreateDemoAction;

  /// No description provided for @businessDisputeCreateDemoAction.
  ///
  /// In en, this message translates to:
  /// **'File demo dispute'**
  String get businessDisputeCreateDemoAction;

  /// No description provided for @businessComplaintActionBeginReview.
  ///
  /// In en, this message translates to:
  /// **'Begin review'**
  String get businessComplaintActionBeginReview;

  /// No description provided for @businessComplaintActionResolve.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get businessComplaintActionResolve;

  /// No description provided for @businessComplaintActionDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get businessComplaintActionDismiss;

  /// No description provided for @businessDisputeActionBeginReview.
  ///
  /// In en, this message translates to:
  /// **'Begin review'**
  String get businessDisputeActionBeginReview;

  /// No description provided for @businessDisputeActionResolveBusiness.
  ///
  /// In en, this message translates to:
  /// **'Resolve for business'**
  String get businessDisputeActionResolveBusiness;

  /// No description provided for @businessDisputeActionResolveReporter.
  ///
  /// In en, this message translates to:
  /// **'Resolve for reporter'**
  String get businessDisputeActionResolveReporter;

  /// No description provided for @businessDisputeActionDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get businessDisputeActionDismiss;

  /// No description provided for @businessComplaintHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get businessComplaintHistoryAction;

  /// No description provided for @businessDisputeHistoryAction.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get businessDisputeHistoryAction;

  /// No description provided for @businessComplaintHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} at {timestamp}'**
  String businessComplaintHistoryLine(String from, String to, String timestamp);

  /// No description provided for @businessDisputeHistoryLine.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} at {timestamp}'**
  String businessDisputeHistoryLine(String from, String to, String timestamp);

  /// No description provided for @businessComplaintSyntheticBadge.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo case — not a real customer complaint.'**
  String get businessComplaintSyntheticBadge;

  /// No description provided for @businessComplaintClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get businessComplaintClearFilters;

  /// No description provided for @businessComplaintSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save complaint. Try again.'**
  String get businessComplaintSaveError;

  /// No description provided for @businessDisputeSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save dispute. Try again.'**
  String get businessDisputeSaveError;

  /// No description provided for @businessDisputeDuplicateError.
  ///
  /// In en, this message translates to:
  /// **'A dispute already exists for this complaint.'**
  String get businessDisputeDuplicateError;

  /// No description provided for @businessComplaintCreateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Create demo complaint'**
  String get businessComplaintCreateDialogTitle;

  /// No description provided for @businessDisputeCreateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'File demo dispute'**
  String get businessDisputeCreateDialogTitle;

  /// No description provided for @businessComplaintDescriptionField.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get businessComplaintDescriptionField;

  /// No description provided for @businessDisputeSummaryField.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get businessDisputeSummaryField;

  /// No description provided for @businessComplaintSelectComplaintField.
  ///
  /// In en, this message translates to:
  /// **'Complaint'**
  String get businessComplaintSelectComplaintField;

  /// No description provided for @businessComplaintSyntheticEvidenceNote.
  ///
  /// In en, this message translates to:
  /// **'Uses synthetic evidence references only.'**
  String get businessComplaintSyntheticEvidenceNote;

  /// No description provided for @businessCenterReputationEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reputation events'**
  String get businessCenterReputationEventsTitle;

  /// No description provided for @businessCenterReputationEventsBody.
  ///
  /// In en, this message translates to:
  /// **'Demo signal timeline from reviews, complaints and disputes (preview).'**
  String get businessCenterReputationEventsBody;

  /// No description provided for @businessReputationEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reputation events'**
  String get businessReputationEventsTitle;

  /// No description provided for @businessReputationEventsDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo reputation events only — synthetic signals; no production Trust Score is calculated.'**
  String get businessReputationEventsDemoDisclaimer;

  /// No description provided for @businessReputationEventsInformationalNote.
  ///
  /// In en, this message translates to:
  /// **'These records are informational audit signals, not automated trust decisions.'**
  String get businessReputationEventsInformationalNote;

  /// No description provided for @businessReputationEventSourceFilter.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get businessReputationEventSourceFilter;

  /// No description provided for @businessReputationEventAllSources.
  ///
  /// In en, this message translates to:
  /// **'All sources'**
  String get businessReputationEventAllSources;

  /// No description provided for @businessReputationEventSourceReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get businessReputationEventSourceReview;

  /// No description provided for @businessReputationEventSourceComplaint.
  ///
  /// In en, this message translates to:
  /// **'Complaint'**
  String get businessReputationEventSourceComplaint;

  /// No description provided for @businessReputationEventSourceDispute.
  ///
  /// In en, this message translates to:
  /// **'Dispute'**
  String get businessReputationEventSourceDispute;

  /// No description provided for @businessReputationEventTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Event type'**
  String get businessReputationEventTypeFilter;

  /// No description provided for @businessReputationEventAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All event types'**
  String get businessReputationEventAllTypes;

  /// No description provided for @businessReputationEventTypeReviewPublished.
  ///
  /// In en, this message translates to:
  /// **'Review published'**
  String get businessReputationEventTypeReviewPublished;

  /// No description provided for @businessReputationEventTypeReviewRejected.
  ///
  /// In en, this message translates to:
  /// **'Review rejected'**
  String get businessReputationEventTypeReviewRejected;

  /// No description provided for @businessReputationEventTypeReviewHidden.
  ///
  /// In en, this message translates to:
  /// **'Review hidden'**
  String get businessReputationEventTypeReviewHidden;

  /// No description provided for @businessReputationEventTypeComplaintCreated.
  ///
  /// In en, this message translates to:
  /// **'Complaint created'**
  String get businessReputationEventTypeComplaintCreated;

  /// No description provided for @businessReputationEventTypeComplaintStatusChanged.
  ///
  /// In en, this message translates to:
  /// **'Complaint status changed'**
  String get businessReputationEventTypeComplaintStatusChanged;

  /// No description provided for @businessReputationEventTypeDisputeOpened.
  ///
  /// In en, this message translates to:
  /// **'Dispute opened'**
  String get businessReputationEventTypeDisputeOpened;

  /// No description provided for @businessReputationEventTypeDisputeStatusChanged.
  ///
  /// In en, this message translates to:
  /// **'Dispute status changed'**
  String get businessReputationEventTypeDisputeStatusChanged;

  /// No description provided for @businessReputationEventsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No reputation events match your filters.'**
  String get businessReputationEventsEmptyBody;

  /// No description provided for @businessReputationEventCardLine.
  ///
  /// In en, this message translates to:
  /// **'{type} · {source} · {sourceId}'**
  String businessReputationEventCardLine(
    String type,
    String source,
    String sourceId,
  );

  /// No description provided for @businessReputationEventTargetLine.
  ///
  /// In en, this message translates to:
  /// **'Target: {targetType} · {targetId}'**
  String businessReputationEventTargetLine(String targetType, String targetId);

  /// No description provided for @businessReputationEventStatusLine.
  ///
  /// In en, this message translates to:
  /// **'Status: {from} → {to}'**
  String businessReputationEventStatusLine(String from, String to);

  /// No description provided for @businessReputationEventTimestampsLine.
  ///
  /// In en, this message translates to:
  /// **'Occurred: {occurred} · Recorded: {recorded}'**
  String businessReputationEventTimestampsLine(
    String occurred,
    String recorded,
  );

  /// No description provided for @businessReputationEventProvenanceLine.
  ///
  /// In en, this message translates to:
  /// **'Correlation: {correlation}'**
  String businessReputationEventProvenanceLine(String correlation);

  /// No description provided for @businessReputationEventSyntheticBadge.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo signal — not verified customer behavior.'**
  String get businessReputationEventSyntheticBadge;

  /// No description provided for @notificationInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationInboxTitle;

  /// No description provided for @notificationInboxDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo notifications only — in-memory data; no real push, SMS or email is sent.'**
  String get notificationInboxDemoDisclaimer;

  /// No description provided for @notificationInboxUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String notificationInboxUnreadCount(int count);

  /// No description provided for @notificationInboxOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open notifications'**
  String get notificationInboxOpenTooltip;

  /// No description provided for @notificationFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationFilterAll;

  /// No description provided for @notificationFilterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationFilterUnread;

  /// No description provided for @notificationCategoryFilter.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get notificationCategoryFilter;

  /// No description provided for @notificationCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get notificationCategoryAll;

  /// No description provided for @notificationClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get notificationClearFilters;

  /// No description provided for @notificationCategoryOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get notificationCategoryOrders;

  /// No description provided for @notificationCategoryBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get notificationCategoryBookings;

  /// No description provided for @notificationCategoryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get notificationCategoryDelivery;

  /// No description provided for @notificationCategoryWalletPayments.
  ///
  /// In en, this message translates to:
  /// **'Wallet & payments'**
  String get notificationCategoryWalletPayments;

  /// No description provided for @notificationCategoryAiAlerts.
  ///
  /// In en, this message translates to:
  /// **'AI alerts'**
  String get notificationCategoryAiAlerts;

  /// No description provided for @notificationCategoryLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get notificationCategoryLocation;

  /// No description provided for @notificationCategoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get notificationCategoryBusiness;

  /// No description provided for @notificationCategoryTrustReviews.
  ///
  /// In en, this message translates to:
  /// **'Trust & reviews'**
  String get notificationCategoryTrustReviews;

  /// No description provided for @notificationCategorySecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get notificationCategorySecurity;

  /// No description provided for @notificationCategoryPromotions.
  ///
  /// In en, this message translates to:
  /// **'Promotions'**
  String get notificationCategoryPromotions;

  /// No description provided for @notificationChannelInApp.
  ///
  /// In en, this message translates to:
  /// **'In-app'**
  String get notificationChannelInApp;

  /// No description provided for @notificationChannelPushPreview.
  ///
  /// In en, this message translates to:
  /// **'Push (preview)'**
  String get notificationChannelPushPreview;

  /// No description provided for @notificationChannelSmsPreview.
  ///
  /// In en, this message translates to:
  /// **'SMS (preview)'**
  String get notificationChannelSmsPreview;

  /// No description provided for @notificationChannelEmailPreview.
  ///
  /// In en, this message translates to:
  /// **'Email (preview)'**
  String get notificationChannelEmailPreview;

  /// No description provided for @notificationPriorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get notificationPriorityLow;

  /// No description provided for @notificationPriorityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get notificationPriorityNormal;

  /// No description provided for @notificationPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get notificationPriorityHigh;

  /// No description provided for @notificationPriorityUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get notificationPriorityUrgent;

  /// No description provided for @notificationInboxEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No notifications match your filters.'**
  String get notificationInboxEmptyBody;

  /// No description provided for @notificationMarkReadAction.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get notificationMarkReadAction;

  /// No description provided for @notificationMarkAllReadAction.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationMarkAllReadAction;

  /// No description provided for @notificationMarkReadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Notification marked as read.'**
  String get notificationMarkReadSuccess;

  /// No description provided for @notificationMarkReadAlready.
  ///
  /// In en, this message translates to:
  /// **'Notification was already read.'**
  String get notificationMarkReadAlready;

  /// No description provided for @notificationMarkReadNotFound.
  ///
  /// In en, this message translates to:
  /// **'Notification not found.'**
  String get notificationMarkReadNotFound;

  /// No description provided for @notificationMarkReadInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid notification identifier.'**
  String get notificationMarkReadInvalid;

  /// No description provided for @notificationMarkReadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not mark notification as read.'**
  String get notificationMarkReadFailure;

  /// No description provided for @notificationMarkAllReadSuccess.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read.'**
  String get notificationMarkAllReadSuccess;

  /// No description provided for @notificationMarkAllReadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not mark all notifications as read.'**
  String get notificationMarkAllReadFailure;

  /// No description provided for @notificationStatusUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationStatusUnread;

  /// No description provided for @notificationStatusRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get notificationStatusRead;

  /// No description provided for @notificationCardMetaLine.
  ///
  /// In en, this message translates to:
  /// **'{category} · {timestamp} · {status}'**
  String notificationCardMetaLine(
    String category,
    String timestamp,
    String status,
  );

  /// No description provided for @notificationSyntheticBadge.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo notification — not a real message.'**
  String get notificationSyntheticBadge;

  /// No description provided for @notificationOpenLinkedRouteAction.
  ///
  /// In en, this message translates to:
  /// **'Tap to open linked in-app screen'**
  String get notificationOpenLinkedRouteAction;

  /// No description provided for @profileNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotificationsTitle;

  /// No description provided for @profileNotificationsUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread in demo inbox'**
  String profileNotificationsUnreadCount(int count);

  /// No description provided for @notificationPreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get notificationPreferencesTitle;

  /// No description provided for @notificationPreferencesOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get notificationPreferencesOpenTooltip;

  /// No description provided for @notificationPreferencesDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo notification preferences only — settings are in memory; no real push, SMS or email delivery occurs.'**
  String get notificationPreferencesDemoDisclaimer;

  /// No description provided for @notificationPreferencesInMemoryNote.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to this session only and are not synced to a backend.'**
  String get notificationPreferencesInMemoryNote;

  /// No description provided for @notificationPreferencesCategoriesSection.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get notificationPreferencesCategoriesSection;

  /// No description provided for @notificationPreferencesChannelsSection.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get notificationPreferencesChannelsSection;

  /// No description provided for @notificationChannelPreviewNote.
  ///
  /// In en, this message translates to:
  /// **'Preview channel — not connected to a real provider.'**
  String get notificationChannelPreviewNote;

  /// No description provided for @notificationPromotionalConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Marketing & promotions consent'**
  String get notificationPromotionalConsentTitle;

  /// No description provided for @notificationPromotionalConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Separate consent required for promotional notifications in addition to the promotions category toggle.'**
  String get notificationPromotionalConsentBody;

  /// No description provided for @notificationQuietHoursSection.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get notificationQuietHoursSection;

  /// No description provided for @notificationQuietHoursEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable quiet hours'**
  String get notificationQuietHoursEnabled;

  /// No description provided for @notificationQuietHoursLocalTimeNote.
  ///
  /// In en, this message translates to:
  /// **'Uses local device time for this demo evaluator only.'**
  String get notificationQuietHoursLocalTimeNote;

  /// No description provided for @notificationQuietHoursStart.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours start'**
  String get notificationQuietHoursStart;

  /// No description provided for @notificationQuietHoursEnd.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours end'**
  String get notificationQuietHoursEnd;

  /// No description provided for @notificationPreferencesRestoreDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore demo defaults'**
  String get notificationPreferencesRestoreDefaults;

  /// No description provided for @notificationPreferenceSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Preferences updated.'**
  String get notificationPreferenceSaveSuccess;

  /// No description provided for @notificationPreferenceSaveInvalid.
  ///
  /// In en, this message translates to:
  /// **'Could not save — invalid preference values.'**
  String get notificationPreferenceSaveInvalid;

  /// No description provided for @notificationPreferenceSaveFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not save preferences. Try again.'**
  String get notificationPreferenceSaveFailure;

  /// No description provided for @notificationPreferenceRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Demo preferences restored.'**
  String get notificationPreferenceRestoreSuccess;

  /// No description provided for @notificationEligibilityPreviewSection.
  ///
  /// In en, this message translates to:
  /// **'Hypothetical delivery preview'**
  String get notificationEligibilityPreviewSection;

  /// No description provided for @notificationPreferencesPreviewChannel.
  ///
  /// In en, this message translates to:
  /// **'Preview channel'**
  String get notificationPreferencesPreviewChannel;

  /// No description provided for @notificationPreferencesPreviewPriority.
  ///
  /// In en, this message translates to:
  /// **'Preview priority'**
  String get notificationPreferencesPreviewPriority;

  /// No description provided for @notificationEligibilityPreviewTime.
  ///
  /// In en, this message translates to:
  /// **'Evaluate at local time'**
  String get notificationEligibilityPreviewTime;

  /// No description provided for @notificationEligibilityPreviewAction.
  ///
  /// In en, this message translates to:
  /// **'Evaluate eligibility'**
  String get notificationEligibilityPreviewAction;

  /// No description provided for @notificationEligibilityPreviewEligible.
  ///
  /// In en, this message translates to:
  /// **'Eligible (hypothetical)'**
  String get notificationEligibilityPreviewEligible;

  /// No description provided for @notificationEligibilityPreviewSuppressed.
  ///
  /// In en, this message translates to:
  /// **'Suppressed (hypothetical)'**
  String get notificationEligibilityPreviewSuppressed;

  /// No description provided for @notificationEligibilityReasonEligible.
  ///
  /// In en, this message translates to:
  /// **'All configured rules allow delivery.'**
  String get notificationEligibilityReasonEligible;

  /// No description provided for @notificationEligibilityReasonCategoryDisabled.
  ///
  /// In en, this message translates to:
  /// **'Category is disabled in preferences.'**
  String get notificationEligibilityReasonCategoryDisabled;

  /// No description provided for @notificationEligibilityReasonChannelDisabled.
  ///
  /// In en, this message translates to:
  /// **'Channel is disabled in preferences.'**
  String get notificationEligibilityReasonChannelDisabled;

  /// No description provided for @notificationEligibilityReasonPromoConsentDisabled.
  ///
  /// In en, this message translates to:
  /// **'Promotional marketing consent is off.'**
  String get notificationEligibilityReasonPromoConsentDisabled;

  /// No description provided for @notificationEligibilityReasonQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Blocked by quiet hours for non-critical notifications.'**
  String get notificationEligibilityReasonQuietHours;

  /// No description provided for @notificationEligibilityReasonInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid preview scenario.'**
  String get notificationEligibilityReasonInvalid;

  /// No description provided for @notificationDispatchDiagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Dispatch diagnostics'**
  String get notificationDispatchDiagnosticsTitle;

  /// No description provided for @notificationDispatchDiagnosticsOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open dispatch diagnostics'**
  String get notificationDispatchDiagnosticsOpenTooltip;

  /// No description provided for @notificationDispatchDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo dispatch only — channel results are simulated; no real Push, SMS or email is sent.'**
  String get notificationDispatchDemoDisclaimer;

  /// No description provided for @notificationDispatchScenariosSection.
  ///
  /// In en, this message translates to:
  /// **'Synthetic dispatch scenarios'**
  String get notificationDispatchScenariosSection;

  /// No description provided for @notificationDispatchScenarioOrderMidday.
  ///
  /// In en, this message translates to:
  /// **'Order (midday, in-app)'**
  String get notificationDispatchScenarioOrderMidday;

  /// No description provided for @notificationDispatchScenarioOrderQuiet.
  ///
  /// In en, this message translates to:
  /// **'Order (quiet hours)'**
  String get notificationDispatchScenarioOrderQuiet;

  /// No description provided for @notificationDispatchScenarioPromotion.
  ///
  /// In en, this message translates to:
  /// **'Promotion (consent check)'**
  String get notificationDispatchScenarioPromotion;

  /// No description provided for @notificationDispatchScenarioSecurityQuiet.
  ///
  /// In en, this message translates to:
  /// **'Security (quiet hours bypass)'**
  String get notificationDispatchScenarioSecurityQuiet;

  /// No description provided for @notificationDispatchLastResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest dispatch result'**
  String get notificationDispatchLastResultTitle;

  /// No description provided for @notificationDispatchOutcomeFilter.
  ///
  /// In en, this message translates to:
  /// **'Outcome'**
  String get notificationDispatchOutcomeFilter;

  /// No description provided for @notificationDispatchFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationDispatchFilterAll;

  /// No description provided for @notificationDispatchAuditSection.
  ///
  /// In en, this message translates to:
  /// **'Delivery audit trail'**
  String get notificationDispatchAuditSection;

  /// No description provided for @notificationDispatchAuditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No dispatch audit records yet.'**
  String get notificationDispatchAuditEmpty;

  /// No description provided for @notificationDispatchAuditMetaLine.
  ///
  /// In en, this message translates to:
  /// **'{outcome} · {category} · {channel} · {timestamp}'**
  String notificationDispatchAuditMetaLine(
    String outcome,
    String category,
    String channel,
    String timestamp,
  );

  /// No description provided for @notificationDispatchInboxLinkLine.
  ///
  /// In en, this message translates to:
  /// **'Inbox notification: {notificationId}'**
  String notificationDispatchInboxLinkLine(String notificationId);

  /// No description provided for @notificationDispatchOutcomeDeliveredInbox.
  ///
  /// In en, this message translates to:
  /// **'Delivered to in-app inbox'**
  String get notificationDispatchOutcomeDeliveredInbox;

  /// No description provided for @notificationDispatchOutcomeSimulatedChannel.
  ///
  /// In en, this message translates to:
  /// **'Simulated channel delivery'**
  String get notificationDispatchOutcomeSimulatedChannel;

  /// No description provided for @notificationDispatchOutcomeSuppressed.
  ///
  /// In en, this message translates to:
  /// **'Suppressed by policy'**
  String get notificationDispatchOutcomeSuppressed;

  /// No description provided for @notificationDispatchOutcomeDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate idempotency reference'**
  String get notificationDispatchOutcomeDuplicate;

  /// No description provided for @notificationDispatchOutcomeValidationFailed.
  ///
  /// In en, this message translates to:
  /// **'Validation failed'**
  String get notificationDispatchOutcomeValidationFailed;

  /// No description provided for @notificationDispatchOutcomeChannelFailure.
  ///
  /// In en, this message translates to:
  /// **'Simulated channel failure'**
  String get notificationDispatchOutcomeChannelFailure;

  /// No description provided for @notificationDispatchOutcomeInboxFailure.
  ///
  /// In en, this message translates to:
  /// **'Inbox persist failed'**
  String get notificationDispatchOutcomeInboxFailure;

  /// No description provided for @notificationDispatchOutcomeCoordinatorFailure.
  ///
  /// In en, this message translates to:
  /// **'Dispatch coordinator failure'**
  String get notificationDispatchOutcomeCoordinatorFailure;

  /// No description provided for @notificationDispatchSourceDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get notificationDispatchSourceDiagnostics;

  /// No description provided for @notificationDispatchSourceOrderScenario.
  ///
  /// In en, this message translates to:
  /// **'Order scenario'**
  String get notificationDispatchSourceOrderScenario;

  /// No description provided for @notificationDispatchSourcePromotionScenario.
  ///
  /// In en, this message translates to:
  /// **'Promotion scenario'**
  String get notificationDispatchSourcePromotionScenario;

  /// No description provided for @notificationDispatchSourceSecurityScenario.
  ///
  /// In en, this message translates to:
  /// **'Security scenario'**
  String get notificationDispatchSourceSecurityScenario;

  /// No description provided for @notificationDispatchSourceTemplatePreview.
  ///
  /// In en, this message translates to:
  /// **'Template preview'**
  String get notificationDispatchSourceTemplatePreview;

  /// No description provided for @notificationDispatchTemplatesSection.
  ///
  /// In en, this message translates to:
  /// **'Template-driven dispatch (demo)'**
  String get notificationDispatchTemplatesSection;

  /// No description provided for @notificationDispatchTemplateSimulateAction.
  ///
  /// In en, this message translates to:
  /// **'Simulate dispatch with rendered template'**
  String get notificationDispatchTemplateSimulateAction;

  /// No description provided for @notificationDispatchTemplateRenderFailed.
  ///
  /// In en, this message translates to:
  /// **'Template render failed — dispatch was not run.'**
  String get notificationDispatchTemplateRenderFailed;

  /// No description provided for @notificationTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification templates'**
  String get notificationTemplatesTitle;

  /// No description provided for @notificationTemplatesDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo notification templates only — previews are synthetic; no real messages are sent.'**
  String get notificationTemplatesDemoDisclaimer;

  /// No description provided for @notificationTemplatesFiltersSection.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get notificationTemplatesFiltersSection;

  /// No description provided for @notificationTemplatesClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get notificationTemplatesClearFilters;

  /// No description provided for @notificationTemplatesLocaleSection.
  ///
  /// In en, this message translates to:
  /// **'Preview locale'**
  String get notificationTemplatesLocaleSection;

  /// No description provided for @notificationTemplatesLocaleFallbackLine.
  ///
  /// In en, this message translates to:
  /// **'Requested {requested} — using fallback {resolved}.'**
  String notificationTemplatesLocaleFallbackLine(
    String requested,
    String resolved,
  );

  /// No description provided for @notificationTemplatesLocaleExactLine.
  ///
  /// In en, this message translates to:
  /// **'Using locale {locale} (no fallback).'**
  String notificationTemplatesLocaleExactLine(String locale);

  /// No description provided for @notificationTemplatesCatalogSection.
  ///
  /// In en, this message translates to:
  /// **'Synthetic template catalog'**
  String get notificationTemplatesCatalogSection;

  /// No description provided for @notificationTemplatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No templates match the current filters.'**
  String get notificationTemplatesEmpty;

  /// No description provided for @notificationTemplatesPreviewSection.
  ///
  /// In en, this message translates to:
  /// **'Rendered preview (demo variables)'**
  String get notificationTemplatesPreviewSection;

  /// No description provided for @notificationTemplatesMetaLine.
  ///
  /// In en, this message translates to:
  /// **'{category} · {channel} · {status} · {locale}'**
  String notificationTemplatesMetaLine(
    String category,
    String channel,
    String status,
    String locale,
  );

  /// No description provided for @notificationTemplateStatusFilter.
  ///
  /// In en, this message translates to:
  /// **'Template status'**
  String get notificationTemplateStatusFilter;

  /// No description provided for @notificationTemplateStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get notificationTemplateStatusDraft;

  /// No description provided for @notificationTemplateStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get notificationTemplateStatusActive;

  /// No description provided for @notificationTemplateStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get notificationTemplateStatusArchived;

  /// No description provided for @notificationTemplateLocaleEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get notificationTemplateLocaleEnglish;

  /// No description provided for @notificationTemplateLocaleRussian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get notificationTemplateLocaleRussian;

  /// No description provided for @notificationTemplateLocaleUzbek.
  ///
  /// In en, this message translates to:
  /// **'Uzbek'**
  String get notificationTemplateLocaleUzbek;

  /// No description provided for @notificationTemplateErrorInactive.
  ///
  /// In en, this message translates to:
  /// **'Template is not active — preview and dispatch are blocked.'**
  String get notificationTemplateErrorInactive;

  /// No description provided for @notificationTemplateErrorMissingVariables.
  ///
  /// In en, this message translates to:
  /// **'Missing required variables: {names}.'**
  String notificationTemplateErrorMissingVariables(String names);

  /// No description provided for @notificationTemplateErrorUndeclaredPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Template contains undeclared placeholders.'**
  String get notificationTemplateErrorUndeclaredPlaceholder;

  /// No description provided for @notificationTemplateErrorMalformedPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Malformed placeholder syntax.'**
  String get notificationTemplateErrorMalformedPlaceholder;

  /// No description provided for @notificationTemplateErrorSensitiveValue.
  ///
  /// In en, this message translates to:
  /// **'Variable value looks sensitive and was rejected for preview.'**
  String get notificationTemplateErrorSensitiveValue;

  /// No description provided for @notificationTemplateErrorUnresolvedPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Rendered text still contains unresolved placeholders.'**
  String get notificationTemplateErrorUnresolvedPlaceholder;

  /// No description provided for @notificationTemplateErrorIncompatibleChannel.
  ///
  /// In en, this message translates to:
  /// **'Category and channel combination is not allowed for this template.'**
  String get notificationTemplateErrorIncompatibleChannel;

  /// No description provided for @notificationTemplateErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Template render failed.'**
  String get notificationTemplateErrorGeneric;

  /// No description provided for @businessCenterNotificationTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification templates'**
  String get businessCenterNotificationTemplatesTitle;

  /// No description provided for @businessCenterNotificationTemplatesBody.
  ///
  /// In en, this message translates to:
  /// **'Preview localized synthetic message templates (demo).'**
  String get businessCenterNotificationTemplatesBody;

  /// No description provided for @systemMessagesFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'System messages'**
  String get systemMessagesFeedTitle;

  /// No description provided for @systemMessagesDemoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo system messages only — synthetic announcements; not official or live service notices.'**
  String get systemMessagesDemoDisclaimer;

  /// No description provided for @systemMessagesOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open system messages'**
  String get systemMessagesOpenTooltip;

  /// No description provided for @systemMessagesFeedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No published announcements are visible right now.'**
  String get systemMessagesFeedEmpty;

  /// No description provided for @systemMessageUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String systemMessageUnreadCount(int count);

  /// No description provided for @systemMessageCategoryFilter.
  ///
  /// In en, this message translates to:
  /// **'Message category'**
  String get systemMessageCategoryFilter;

  /// No description provided for @systemMessageCategoryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General announcement'**
  String get systemMessageCategoryGeneral;

  /// No description provided for @systemMessageCategoryMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance notice'**
  String get systemMessageCategoryMaintenance;

  /// No description provided for @systemMessageCategoryServiceUpdate.
  ///
  /// In en, this message translates to:
  /// **'Service update'**
  String get systemMessageCategoryServiceUpdate;

  /// No description provided for @systemMessageCategoryPolicy.
  ///
  /// In en, this message translates to:
  /// **'Policy information'**
  String get systemMessageCategoryPolicy;

  /// No description provided for @systemMessageLifecycleDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get systemMessageLifecycleDraft;

  /// No description provided for @systemMessageLifecyclePublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get systemMessageLifecyclePublished;

  /// No description provided for @systemMessageLifecycleWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get systemMessageLifecycleWithdrawn;

  /// No description provided for @systemMessageLifecycleArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get systemMessageLifecycleArchived;

  /// No description provided for @systemMessageMarkReadAction.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get systemMessageMarkReadAction;

  /// No description provided for @systemMessageMarkAllReadAction.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get systemMessageMarkAllReadAction;

  /// No description provided for @systemMessageMarkReadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Message marked as read.'**
  String get systemMessageMarkReadSuccess;

  /// No description provided for @systemMessageMarkReadAlready.
  ///
  /// In en, this message translates to:
  /// **'Message was already read.'**
  String get systemMessageMarkReadAlready;

  /// No description provided for @systemMessageMarkAllReadSuccess.
  ///
  /// In en, this message translates to:
  /// **'All visible messages marked as read.'**
  String get systemMessageMarkAllReadSuccess;

  /// No description provided for @systemMessageOpenAction.
  ///
  /// In en, this message translates to:
  /// **'Open linked screen'**
  String get systemMessageOpenAction;

  /// No description provided for @systemMessageSimulateNotificationAction.
  ///
  /// In en, this message translates to:
  /// **'Simulate in-app notification (demo)'**
  String get systemMessageSimulateNotificationAction;

  /// No description provided for @systemMessageMetaLine.
  ///
  /// In en, this message translates to:
  /// **'{category} · {publishedAt}'**
  String systemMessageMetaLine(String category, String publishedAt);

  /// No description provided for @systemMessageContentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Localized content is unavailable for this message.'**
  String get systemMessageContentUnavailable;

  /// No description provided for @systemMessagesDemoLifecycleTitle.
  ///
  /// In en, this message translates to:
  /// **'System message lifecycle (demo)'**
  String get systemMessagesDemoLifecycleTitle;

  /// No description provided for @systemMessagesDemoLifecycleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Demo lifecycle controls'**
  String get systemMessagesDemoLifecycleTooltip;

  /// No description provided for @systemMessagesDemoLifecycleDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo-only publish/withdraw/archive controls — in-memory and not durable.'**
  String get systemMessagesDemoLifecycleDisclaimer;

  /// No description provided for @systemMessagePublishAction.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get systemMessagePublishAction;

  /// No description provided for @systemMessageWithdrawAction.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get systemMessageWithdrawAction;

  /// No description provided for @systemMessageArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get systemMessageArchiveAction;

  /// No description provided for @systemMessageMutationSuccess.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get systemMessageMutationSuccess;

  /// No description provided for @systemMessageMutationInvalidTransition.
  ///
  /// In en, this message translates to:
  /// **'Lifecycle transition is not allowed.'**
  String get systemMessageMutationInvalidTransition;

  /// No description provided for @systemMessageMutationValidationFailed.
  ///
  /// In en, this message translates to:
  /// **'Validation failed — no changes were saved.'**
  String get systemMessageMutationValidationFailed;

  /// No description provided for @systemMessageMutationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Message not found.'**
  String get systemMessageMutationNotFound;

  /// No description provided for @demoConversationsListTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get demoConversationsListTitle;

  /// No description provided for @demoConversationsDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Demo conversations only — messages are stored in memory; no real customer or support communication occurs.'**
  String get demoConversationsDisclaimer;

  /// No description provided for @demoConversationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No demo conversations for this participant.'**
  String get demoConversationsEmpty;

  /// No description provided for @demoConversationDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get demoConversationDetailTitle;

  /// No description provided for @demoConversationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Conversation not found or not accessible.'**
  String get demoConversationNotFound;

  /// No description provided for @demoConversationListMetaLine.
  ///
  /// In en, this message translates to:
  /// **'{state} · {preview}'**
  String demoConversationListMetaLine(String state, String preview);

  /// No description provided for @demoConversationTypeCustomerBusiness.
  ///
  /// In en, this message translates to:
  /// **'Customer ↔ business (demo)'**
  String get demoConversationTypeCustomerBusiness;

  /// No description provided for @demoConversationTypeSupportDemo.
  ///
  /// In en, this message translates to:
  /// **'Support demo'**
  String get demoConversationTypeSupportDemo;

  /// No description provided for @demoConversationStateOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get demoConversationStateOpen;

  /// No description provided for @demoConversationStateClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get demoConversationStateClosed;

  /// No description provided for @demoConversationStateArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get demoConversationStateArchived;

  /// No description provided for @demoConversationRoleCustomer.
  ///
  /// In en, this message translates to:
  /// **'Demo customer'**
  String get demoConversationRoleCustomer;

  /// No description provided for @demoConversationRoleBusinessAgent.
  ///
  /// In en, this message translates to:
  /// **'Demo business agent'**
  String get demoConversationRoleBusinessAgent;

  /// No description provided for @demoConversationRoleSupportAgent.
  ///
  /// In en, this message translates to:
  /// **'Demo support agent'**
  String get demoConversationRoleSupportAgent;

  /// No description provided for @demoConversationComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Plain-text message'**
  String get demoConversationComposerHint;

  /// No description provided for @demoConversationComposerDisabledClosed.
  ///
  /// In en, this message translates to:
  /// **'Conversation is closed or archived — sending is disabled.'**
  String get demoConversationComposerDisabledClosed;

  /// No description provided for @demoConversationSendAction.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get demoConversationSendAction;

  /// No description provided for @demoConversationSendValidationError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid plain-text message.'**
  String get demoConversationSendValidationError;

  /// No description provided for @demoConversationSendNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Cannot send while the conversation is not open.'**
  String get demoConversationSendNotOpen;

  /// No description provided for @demoConversationSendUnsafeContent.
  ///
  /// In en, this message translates to:
  /// **'Message content was rejected for safety.'**
  String get demoConversationSendUnsafeContent;

  /// No description provided for @demoConversationSendFailure.
  ///
  /// In en, this message translates to:
  /// **'Message was not sent.'**
  String get demoConversationSendFailure;

  /// No description provided for @profileDemoConversationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo messages'**
  String get profileDemoConversationsTitle;

  /// No description provided for @profileDemoConversationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'In-memory conversations (demo boundary)'**
  String get profileDemoConversationsSubtitle;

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

  /// No description provided for @profilePlatformAdminGovernanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo platform admin'**
  String get profilePlatformAdminGovernanceTitle;

  /// No description provided for @profilePlatformAdminGovernanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Roles, permissions and policy preview (in memory)'**
  String get profilePlatformAdminGovernanceSubtitle;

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
