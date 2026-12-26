// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'QO\'SHNI';

  @override
  String get homeHeadline => 'Asos tayyor';

  @override
  String get homeSubtitle => 'Mahallangizdagi do‘konlar va xizmatlar.';

  @override
  String environmentLabel(String env) {
    return 'Muhit: $env';
  }

  @override
  String get homeMainHeading => 'Sizga hozir nima kerak?';

  @override
  String get homeSearchHint => 'Xizmat yoki do‘kon qidiring';

  @override
  String get homeNearbyTitle => 'Sizga yaqin';

  @override
  String get mapPreviewTitle => 'Xaritada qidiring';

  @override
  String get mapPreviewSubtitle => 'Yaqin atrofdagi xizmatlar va do‘konlar';

  @override
  String get openMap => 'Xaritani ochish';

  @override
  String get homeMapPreviewStatusNotConfigured =>
      'Mapbox — MAPBOX_ACCESS_TOKEN qo‘shing.';

  @override
  String get homeMapPreviewStatusConfigured =>
      'Mapbox — O‘zbekiston (joylashuvingiz emas).';

  @override
  String get homeMapPreviewStatusLocated =>
      'Xaritada taxminiy qurilma joyi — saqlangan manzil emas.';

  @override
  String get mapNearbyLoadingVerified =>
      'Tasdiqlangan yaqin filiallar yuklanmoqda…';

  @override
  String get mapNearbyNoVerifiedBranches =>
      'Qidiruvdan yaqin atrofda tasdiqlangan filial koordinatalari topilmadi. Demo katalog belgilari xaritada ko‘rsatilmaydi.';

  @override
  String get homeNearbyChainsTitle => 'Yaqin atrofdagi tarmoqlar';

  @override
  String get homeNearbyChainsSubtitle =>
      'Filiallar va kerakli joylarni tez toping.';

  @override
  String get homeEssentialSupermarkets => 'Supermarketlar';

  @override
  String get homeEssentialPharmacies => 'Dorixonalar';

  @override
  String get homeEssentialHospitals => 'Shifoxonalar va klinikalar';

  @override
  String get homeEssentialRestaurants => 'Kafelar va restoranlar';

  @override
  String get homeEssentialPlaceTypeHint => 'Demo kategoriya yorliği';

  @override
  String get homeMapLegendMarkets => 'Bozorlar';

  @override
  String get homeMapLegendPharmacy => 'Dorixona';

  @override
  String get homeMapLegendHealth => 'Sog‘liq';

  @override
  String get homeMapLegendFood => 'Ovqat';

  @override
  String get mapPlaceholderTitle => 'Xarita';

  @override
  String get mapPlaceholderBody =>
      'Interaktiv xarita keyingi bosqichda ulanadi.';

  @override
  String get mapboxConfigRequiredTitle => 'Mapbox token kerak';

  @override
  String get mapboxConfigRequiredBody =>
      '--dart-define=MAPBOX_ACCESS_TOKEN=… orqali pk token bering.';

  @override
  String get mapboxDefaultViewLabel => 'Standart ko‘rinish — O‘zbekiston';

  @override
  String get mapboxDefaultViewNotYourLocation =>
      'Standart xarita — bu sizning joylashuvingiz emas';

  @override
  String get mapLocationMyLocationAction => 'Mening joylashuvim';

  @override
  String get mapLocationAcquiring => 'Taxminiy joylashuvingiz aniqlanmoqda…';

  @override
  String get mapLocationDeviceFixLabel =>
      'Taxminiy qurilma joyi — saqlangan manzil emas';

  @override
  String get mapLocationPermissionDenied =>
      'Joylashuv ruxsati yoqilmagan. Xarita standart ko‘rinishda qoladi. Ruxsat bergach qayta urinib ko‘ring.';

  @override
  String get mapLocationPermissionDeniedForever =>
      'Qoshni uchun joylashuv ruxsati bloklangan. Sozlamalardan ruxsat bering yoki standart xaritadan foydalaning.';

  @override
  String get mapLocationServicesDisabled =>
      'Qurilmada joylashuv xizmatlari o‘chirilgan. Ularni yoqing yoki standart xaritadan foydalaning.';

  @override
  String get mapLocationTimeout =>
      'Joylashuv vaqtida olinmadi. Signalni tekshirib qayta urinib ko‘ring.';

  @override
  String get mapLocationUnavailable =>
      'Hozir joylashuv mavjud emas. Keyinroq qayta urinib ko‘ring.';

  @override
  String get mapLocationRetry => 'Qayta urinish';

  @override
  String get mapLocationOpenSettings => 'Sozlamalarni ochish';

  @override
  String get geocodingSearchTitle => 'Manzil qidirish';

  @override
  String get geocodingSearchHint => 'Ko‘cha, tuman yoki joy nomi';

  @override
  String get geocodingUnavailableBody =>
      'Manzil qidiruvi uchun Mapbox token kerak. Xaritadan qo‘lda tanlash mumkin.';

  @override
  String get geocodingSuggestionDisclaimer =>
      'Mapbox taklifi — saqlashdan oldin tasdiqlang';

  @override
  String get savedPlaceConfirmTitle => 'Joyni saqlash';

  @override
  String get savedPlaceLabelField => 'Nom';

  @override
  String get savedPlaceSaveAction => 'Saqlash';

  @override
  String savedPlacesCountLabel(int count) {
    return '$count ta saqlangan joy';
  }

  @override
  String get searchNearbyEnableLabel => 'Yaqin atrofda qidirish';

  @override
  String get searchNearbyOriginNone =>
      'Qurilma joyi yoki saqlangan joyni tanlang';

  @override
  String get searchNearbyOriginDevice => 'Taxminiy qurilma joyi';

  @override
  String get searchNearbyOriginSavedPlacePrefix => 'Saqlangan joy:';

  @override
  String get searchNearbyOriginManual => 'Xaritadan tanlangan nuqta';

  @override
  String get searchNearbySavedPlaceLabel => 'Saqlangan joy';

  @override
  String get searchNearbyRadiusPrefix => 'Radius:';

  @override
  String get searchNearbyUseDeviceAction => 'Qurilma joyidan foydalanish';

  @override
  String get searchShowOnMapAction => 'Xaritada ko‘rsatish';

  @override
  String searchMapVerifiedBranchFocusLabel(String title) {
    return 'Tasdiqlangan filial: $title — bu sizning GPS emas';
  }

  @override
  String get branchCoordinateProposedNotice =>
      'Bu koordinatalar faqat taklif. Yaqin qidiruv uchun backend tasdiqlashi kerak (onboarding filiali).';

  @override
  String get mapboxLoadErrorBody =>
      'Xarita yuklanmadi. Token va tarmoqni tekshiring.';

  @override
  String get categoryGroceries => 'Oziq-ovqat';

  @override
  String get categoryRestaurants => 'Restoranlar';

  @override
  String get categoryPharmacy => 'Dorixona';

  @override
  String get categoryShops => 'Do‘konlar';

  @override
  String get categoryMasters => 'Ustalar';

  @override
  String get categoryRent => 'Ijara';

  @override
  String get nearbyMock1Name => 'Baraka Market';

  @override
  String get nearbyMock1Distance => '0.8 km';

  @override
  String get nearbyMock1Description =>
      'Mahalla oziq-ovqat do‘koni namunasi — yangi mahsulot va kundalik ehtiyojlar (demo).';

  @override
  String get nearbyMock1Address => 'Namuna tumani, Demo ko‘cha 12';

  @override
  String get nearbyMock1Hours => 'Har kuni, 8:00–22:00';

  @override
  String get nearbyMock2Name => 'Samarkand Cafe';

  @override
  String get nearbyMock2Distance => '1.2 km';

  @override
  String get nearbyMock2Description =>
      'Mahalliy taom va ichimliklar uchun namuna kafe (MVP ko‘rinishi).';

  @override
  String get nearbyMock2Address => 'Namuna tumani, Demo prospekt 5';

  @override
  String get nearbyMock2Hours => 'Du–Ya, 9:00–23:00';

  @override
  String get nearbyMock3Name => 'Shifo Plus';

  @override
  String get nearbyMock3Distance => '1.5 km';

  @override
  String get nearbyMock3Description =>
      'Dori-darmonlar uchun namuna dorixona yozuvi (demo katalog).';

  @override
  String get nearbyMock3Address => 'Namuna tumani, Sog‘liq ko‘chasi 3';

  @override
  String get nearbyMock3Hours => 'Har kuni, 8:00–20:00';

  @override
  String get listingMockShop1Name => 'Namuna — Texnika do‘koni';

  @override
  String get listingMockShop1Distance => '1.0 km';

  @override
  String get listingMockShop1Description =>
      'Kategoriya ro‘yxatini ko‘rsatish uchun namuna elektronika do‘koni.';

  @override
  String get listingMockShop1Address => 'Demo savdo markazi, 1-qavat, 7-uy';

  @override
  String get listingMockShop1Hours => 'Har kuni, 10:00–21:00';

  @override
  String get listingMockShop2Name => 'Namuna — Kiyim do‘koni';

  @override
  String get listingMockShop2Distance => '1.8 km';

  @override
  String get listingMockShop2Description =>
      'Do‘konlar kategoriyasi uchun namuna kiyim butikasi.';

  @override
  String get listingMockShop2Address => 'Demo bozor, B qator, 14-do‘kon';

  @override
  String get listingMockShop2Hours => 'Se–Ya, 10:00–19:00';

  @override
  String get listingMockMaster1Name => 'Namuna — Santexnika';

  @override
  String get listingMockMaster1Distance => '2.1 km';

  @override
  String get listingMockMaster1Description =>
      'Uy ta’miri uchun namuna santexnika xizmati.';

  @override
  String get listingMockMaster1Address =>
      'Chaqiruv bo‘yicha — faqat demo hudud';

  @override
  String get listingMockMaster1Hours => 'Du–Sh, 9:00–18:00';

  @override
  String get listingMockMaster2Name => 'Namuna — Elektrik xizmati';

  @override
  String get listingMockMaster2Distance => '2.6 km';

  @override
  String get listingMockMaster2Description =>
      'Ustalar kategoriyasi uchun namuna elektrik xizmati.';

  @override
  String get listingMockMaster2Address =>
      'Chaqiruv bo‘yicha — faqat demo hudud';

  @override
  String get listingMockMaster2Hours => 'Du–Ju, 8:00–17:00';

  @override
  String get listingMockRent1Name => 'Namuna — Uy-joy ijarasi';

  @override
  String get listingMockRent1Distance => '3.0 km';

  @override
  String get listingMockRent1Description =>
      'Ijara kategoriyasi uchun qisqa muddatli uy-joy namunasi.';

  @override
  String get listingMockRent1Address => 'Namuna tumani, Demo turar-joy bloki';

  @override
  String get listingMockRent1Hours => 'Ofis: Du–Ju, 9:00–18:00';

  @override
  String get listingMockRent2Name => 'Namuna — Avto ijarasi';

  @override
  String get listingMockRent2Distance => '3.4 km';

  @override
  String get listingMockRent2Description =>
      'Mahalliy mobil uchun namuna avto ijarasi.';

  @override
  String get listingMockRent2Address => 'Demo aeroport yo‘li, C avtoturargoh';

  @override
  String get listingMockRent2Hours => 'Har kuni, 7:00–22:00';

  @override
  String get businessDetailSectionAbout => 'Haqida';

  @override
  String get businessDetailSectionLocation => 'Manzil';

  @override
  String get businessDetailSectionHours => 'Ish vaqti';

  @override
  String get businessDetailInfoNotAvailable =>
      'Bu demo ro‘yxatda ko‘rsatilmagan.';

  @override
  String get businessDetailNotFoundTitle => 'Biznes topilmadi';

  @override
  String get businessDetailNotFoundBody =>
      'Orqaga qayting va qidiruv yoki kategoriyalardan boshqa ro‘yxatni tanlang.';

  @override
  String get categoryListingEmptyTitle => 'Hozircha e’lonlar yo‘q';

  @override
  String get categoryListingEmptyBody =>
      'Bu kategoriyadagi yangi hamkorlar tez orada shu yerda paydo bo‘ladi.';

  @override
  String get categoryListingUnknownTitle => 'Kategoriya topilmadi';

  @override
  String get categoryListingUnknownBody =>
      'Orqaga qayting va bosh sahifadan kategoriyani tanlang.';

  @override
  String get toggleThemeTooltip => 'Mavzuni almashtirish';

  @override
  String get languageTooltip => 'Til';

  @override
  String get navHome => 'Bosh sahifa';

  @override
  String get demoContentBadge => 'Demo';

  @override
  String get searchTitle => 'Qidiruv';

  @override
  String get searchClearQuery => 'So‘rovni tozalash';

  @override
  String get searchInitialTitle => 'Nima qidiryapsiz?';

  @override
  String get searchInitialBody =>
      'Xizmat, do‘kon yoki kategoriya nomini yozing.';

  @override
  String get searchEmptyTitle => 'Natija topilmadi';

  @override
  String get searchEmptyBody => 'Boshqa so‘z bilan qidirib ko‘ring.';

  @override
  String get searchSpellingSuggestionLabel => 'Balki siz nazarda tutgandirsiz';

  @override
  String get searchLoadMore => 'Yana ko‘rsatish';

  @override
  String get searchSponsoredLabel => 'Reklama';

  @override
  String get searchRemoteUnauthorizedTitle => 'Qidirish uchun kiring';

  @override
  String get searchRemoteUnauthorizedBody =>
      'Masofaviy qidiruv faol seansni talab qiladi. Tizimga kiring va qayta urinib ko‘ring.';

  @override
  String get searchRemoteUnavailableTitle => 'Qidiruv vaqtincha ishlamayapti';

  @override
  String get searchRemoteUnavailableBody =>
      'Qidiruv xizmatiga ulanib bo‘lmadi. Internetni tekshiring va qayta urinib ko‘ring.';

  @override
  String get searchRemoteRetry => 'Qayta urinish';

  @override
  String get searchCategoryEntrySubtitle => 'Kategoriya';

  @override
  String get favoritesTitle => 'Sevimlilar';

  @override
  String get favoritesAddTooltip => 'Sevimlilarga qo‘shish';

  @override
  String get favoritesRemoveTooltip => 'Sevimlilardan olib tashlash';

  @override
  String get favoritesEmptyTitle => 'Hali saqlangan bizneslar yo‘q';

  @override
  String get favoritesEmptyBody =>
      'Tez kirish uchun biznes sahifasidagi yurak belgisini bosing.';

  @override
  String get favoritesGoHome => 'Bosh sahifaga qaytish';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileOpenTooltip => 'Profil';

  @override
  String get profileGuestTitle => 'Mehmon foydalanuvchi';

  @override
  String get profileGuestBody =>
      'Siz QO‘SHNI ilovasidan hisob ochmasdan foydalanyapsiz. Hisob funksiyalari keyingi bosqichda qo‘shiladi.';

  @override
  String get profileSectionShortcuts => 'Tezkor havolalar';

  @override
  String profileFavoritesSavedCount(int count) {
    return '$count ta saqlangan';
  }

  @override
  String get profileSectionAppearance => 'Ko‘rinish';

  @override
  String get profileThemeSystem => 'Tizim';

  @override
  String get profileThemeLight => 'Yorug‘';

  @override
  String get profileThemeDark => 'Qorong‘i';

  @override
  String get profileSectionLanguage => 'Til';

  @override
  String get profileLanguageSystem => 'Tizim tili';

  @override
  String get profileLanguageUz => 'O‘zbekcha';

  @override
  String get profileLanguageRu => 'Русский';

  @override
  String get profileLanguageEn => 'English';

  @override
  String get profileAboutTitle => 'Haqida';

  @override
  String get profileAboutGuestNote =>
      'Mehmon rejimi — shaxsiy ma’lumotlar joriy seansdan tashqari saqlanmaydi.';

  @override
  String get businessDetailSectionCatalog => 'Mahsulotlar va xizmatlar';

  @override
  String get businessDetailCatalogEmptyTitle =>
      'Hozircha namuna takliflar yo‘q';

  @override
  String get businessDetailCatalogEmptyBody =>
      'Bu biznes uchun demo mahsulot va xizmatlar keyinroq shu yerda ko‘rsatiladi.';

  @override
  String get catalogItemTypeProduct => 'Mahsulot';

  @override
  String get catalogItemTypeService => 'Xizmat';

  @override
  String catalogSamplePriceDemo(int amount) {
    return 'Namuna narxi: $amount so‘m';
  }

  @override
  String get catalogItemDetailSectionDescription => 'Tavsif';

  @override
  String get catalogItemDetailParentBusiness => 'Biznes';

  @override
  String get catalogItemDetailNotFoundTitle => 'Taklif topilmadi';

  @override
  String get catalogItemDetailNotFoundBody =>
      'Bu demo element mavjud emas yoki tanlangan biznesga tegishli emas.';

  @override
  String get catalogBarakaFreshBreadName => 'Namuna — qishloq noni';

  @override
  String get catalogBarakaFreshBreadDesc =>
      'Demo do‘kon uchun o‘ylashma non pozitsiyasi.';

  @override
  String get catalogBarakaDailyBasketName => 'Namuna — kundalik savat';

  @override
  String get catalogBarakaDailyBasketDesc =>
      'Asosiy oziq-ovqat to‘plami (faqat demo).';

  @override
  String get catalogSamarkandPlovName => 'Namuna — uy palovi';

  @override
  String get catalogSamarkandPlovDesc =>
      'Demo kafe uchun o‘ylashma bir porsiya palov.';

  @override
  String get catalogSamarkandGreenTeaName => 'Namuna — yashil choy';

  @override
  String get catalogSamarkandGreenTeaDesc =>
      'Demo kafe uchun o‘ylashma choynak.';

  @override
  String get catalogShifoVitaminCName => 'Namuna — C vitamini';

  @override
  String get catalogShifoVitaminCDesc =>
      'O‘ylashma dorixona mahsuloti; haqiqiy dori emas.';

  @override
  String get catalogShifoFirstAidKitName => 'Namuna — dori qutisi';

  @override
  String get catalogShifoFirstAidKitDesc =>
      'Ko‘rsatish uchun o‘ylashma to‘plam.';

  @override
  String get catalogTechUsbHubName => 'Namuna — USB hub';

  @override
  String get catalogTechUsbHubDesc => 'Demo elektronika do‘koni aksessuari.';

  @override
  String get catalogTechPhoneCaseName => 'Namuna — telefon g\'ilofi';

  @override
  String get catalogTechPhoneCaseDesc => 'O‘ylashma universal g\'ilof.';

  @override
  String get catalogStyleCottonTeeName => 'Namuna — paxta futbolka';

  @override
  String get catalogStyleCottonTeeDesc => 'Demo butik uchun o‘ylashma kiyim.';

  @override
  String get catalogPipeLeakVisitName => 'Namuna — oqish tekshiruvi';

  @override
  String get catalogPipeLeakVisitDesc => 'Demo chaqiruv santexnika xizmati.';

  @override
  String get catalogPipeTapInstallName => 'Namuna — krani o‘rnatish';

  @override
  String get catalogPipeTapInstallDesc =>
      'Demo narx bilan o‘ylashma o‘rnatish xizmati.';

  @override
  String get catalogElectricSocketCheckName => 'Namuna — rozetka tekshiruvi';

  @override
  String get catalogElectricSocketCheckDesc =>
      'Demo katalog uchun o‘ylashma elektrik tashrifi.';

  @override
  String get catalogRentStudioNightName => 'Namuna — studiya (1 tun)';

  @override
  String get catalogRentStudioNightDesc =>
      'O‘ylashma qisqa muddatli ijara; haqiqiy emas.';

  @override
  String get catalogRentSedanDayName => 'Namuna — sedan (1 kun)';

  @override
  String get catalogRentSedanDayDesc =>
      'Demo avto ijarasi uchun o‘ylashma e’lon.';

  @override
  String get cartTitle => 'Savat';

  @override
  String get cartOpenTooltip => 'Savat';

  @override
  String get cartAddToCart => 'Savatga qo‘shish';

  @override
  String cartAddedSnackBar(String itemName) {
    return '$itemName savatga qo‘shildi (demo)';
  }

  @override
  String get cartCannotAddNoPrice =>
      'Bu demo elementda namuna narx yo‘q — jami hisobga qo‘shib bo‘lmaydi.';

  @override
  String get cartEmptyTitle => 'Savat bo‘sh';

  @override
  String get cartEmptyBody =>
      'Bizneslarni ko‘ring va taklif sahifasidan demo mahsulot yoki xizmat qo‘shing.';

  @override
  String get cartBrowseHome => 'Bosh sahifaga qaytish';

  @override
  String get cartQuantityIncrease => 'Miqdorni oshirish';

  @override
  String get cartQuantityDecrease => 'Miqdorni kamaytirish';

  @override
  String get cartRemoveItem => 'Savatdan olib tashlash';

  @override
  String get cartClearAction => 'Tozalash';

  @override
  String get cartClearConfirmTitle => 'Savat tozalansinmi?';

  @override
  String get cartClearConfirmBody =>
      'Barcha demo mahsulotlar savatdan olib tashlansinmi?';

  @override
  String get cartClearConfirmYes => 'Savatni tozalash';

  @override
  String get cartClearConfirmCancel => 'Bekor qilish';

  @override
  String cartDemoAmountUzs(String amount) {
    return '$amount so‘m (namuna demo narx)';
  }

  @override
  String cartLineSubtotal(String amount) {
    return 'Qator bo‘yicha (demo): $amount';
  }

  @override
  String cartEstimatedTotalLabel(String amount) {
    return 'Taxminiy demo jami: $amount';
  }

  @override
  String get cartDemoEstimateDisclaimer =>
      'Bu faqat mahalliy demo taxmin — haqiqiy hisob-faktura yoki to‘lov emas.';

  @override
  String get cartProceedCheckout => 'Buyurtmani rasmiylashtirish';

  @override
  String get checkoutTitle => 'Buyurtma';

  @override
  String get checkoutReviewNotice =>
      'Demo savatingizni tekshiring. Ushbu ko‘rinishda to‘lov yoki shaxsiy ma’lumot so‘ralmaydi.';

  @override
  String get checkoutConfirmDemoOrder => 'Demo buyurtmani tasdiqlash';

  @override
  String checkoutQuantityLabel(int quantity) {
    return 'Miqdor: $quantity';
  }

  @override
  String get checkoutEmptyTitle => 'Buyurtma uchun hech narsa yo‘q';

  @override
  String get checkoutEmptyBody => 'Savat bo‘sh. Avval demo mahsulot qo‘shing.';

  @override
  String get checkoutPreparationNotice =>
      'Faqat checkout tayyorgarligi — narxlar demo katalog kalkulyatoridan. Alohida demo bosqichini tasdiqlamaguncha buyurtma yaratilmaydi.';

  @override
  String get checkoutFulfillmentLabel => 'Yetkazib berish usuli';

  @override
  String get checkoutFulfillmentPickup => 'O‘zi olib ketish';

  @override
  String get checkoutFulfillmentDelivery => 'Yetkazib berish';

  @override
  String get checkoutFulfillmentServiceAtLocation => 'Joyida xizmat';

  @override
  String get checkoutRecalculateAction => 'Hisobni yangilash';

  @override
  String get checkoutQuoteStaleTitle => 'Savat o‘zgardi';

  @override
  String get checkoutQuoteStaleBody =>
      'Hisobdan keyin savat o‘zgardi. Demo buyurtmani tasdiqlashdan oldin hisobni yangilang.';

  @override
  String get checkoutPricingErrorTitle => 'Narx hisoblanmadi';

  @override
  String get checkoutPricingErrorBody =>
      'Demo katalogdagi bir yoki bir nechta pozitsiya uchun narx topilmadi.';

  @override
  String get checkoutUnsupportedFulfillmentTitle =>
      'Usul qo‘llab-quvvatlanmaydi';

  @override
  String get checkoutUnsupportedFulfillmentBody =>
      'Savatdagi mahsulotlar uchun bu yetkazish usuli qo‘llab-quvvatlanmaydi.';

  @override
  String get checkoutMultiBusinessNotice =>
      'Turli demo bizneslar alohida guruhlangan. Kelajakda bitta checkout bir nechta buyurtma yaratishi mumkin.';

  @override
  String get checkoutServerOrderSectionTitle => 'Serverga buyurtma';

  @override
  String get checkoutServerOrderUnavailableBody =>
      'Narx va qoldiq server katalogidan olinadi. Hozircha faqat “Namuna” bizneslar bor; onlayn to‘lov hali ulanmagan.';

  @override
  String get checkoutServerOrderTryAction => 'Serverga buyurtma berish';

  @override
  String get checkoutServerOrderCatalogUnavailable =>
      'Server katalogi hozir mavjud emas. Keyinroq urinib ko‘ring.';

  @override
  String checkoutServerOrderSuccess(String orderId) {
    return 'Server qabul qildi (buyurtma $orderId). To‘lov va yetkazish alohida.';
  }

  @override
  String get checkoutServerOrderNotConfigured => 'API manzili sozlanmagan.';

  @override
  String get checkoutServerOrderSignInRequired =>
      'Server tekshiruvi uchun tizimga kiring.';

  @override
  String get checkoutDemoOrderSeparateNotice =>
      'Quyidagi demo tasdiq faqat mahalliy — server tasdiqlangan xarid emas.';

  @override
  String checkoutSessionCorrelationLabel(String reference) {
    return 'Checkout havolasi: $reference';
  }

  @override
  String get demoOrderConfirmationTitle => 'Demo tasdiq';

  @override
  String get demoOrderPreparedHeading => 'Demo buyurtma tayyorlandi';

  @override
  String demoOrderReferenceLabel(String referenceId) {
    return 'Demo raqam: $referenceId';
  }

  @override
  String get demoOrderNoRealSubmissionNotice =>
      'Hech qanday biznesga haqiqiy buyurtma yuborilmadi. To‘lov olinmadi va yetkazib berish yoki bron rejalashtirilmadi.';

  @override
  String get demoOrderReturnHome => 'Bosh sahifaga qaytish';

  @override
  String get demoOrderInvalidTitle => 'Tasdiq mavjud emas';

  @override
  String get demoOrderInvalidBody =>
      'Bu demo tasdiq topilmadi yoki muddati tugagan. Savatdan qayta boshlang.';

  @override
  String get demoOrdersTitle => 'Buyurtmalar';

  @override
  String get demoOrdersEmptyTitle => 'Hali demo buyurtmalar yo‘q';

  @override
  String get demoOrdersEmptyBody =>
      'Mahalliy buyurtma ko‘rinishi uchun demo rasmiylashtirishni tasdiqlang. Bizneslarga hech narsa yuborilmaydi.';

  @override
  String demoOrdersListSummary(int lineCount, int unitCount) {
    String _temp0 = intl.Intl.pluralLogic(
      lineCount,
      locale: localeName,
      other: '$lineCount qator · $unitCount dona',
      one: '1 qator · $unitCount dona',
    );
    return '$_temp0';
  }

  @override
  String get demoOrderDetailTitle => 'Demo buyurtma';

  @override
  String get demoOrderDetailNotFoundTitle => 'Buyurtma topilmadi';

  @override
  String get demoOrderDetailNotFoundBody =>
      'Bu demo buyurtma joriy seans tarixida yo‘q. Yangi demo buyurtma tasdiqlang yoki bosh sahifaga qayting.';

  @override
  String get demoOrderStatusPreparedNotSent => 'Demo tayyor — yuborilmagan';

  @override
  String get demoOrderStatusLocalOnlyNote =>
      'Holat faqat ushbu qurilmada demo uchun saqlanadi. Biznes tasdiqi, to‘lov, yetkazish yoki bron jarayoni yo‘q.';

  @override
  String get demoOrderViewHistory => 'Buyurtmalar tarixini ko‘rish';

  @override
  String profileDemoOrdersSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu seansda $count ta demo buyurtma',
      one: 'Bu seansda 1 ta demo buyurtma',
      zero: 'Bu seansda demo buyurtma yo‘q',
    );
    return '$_temp0';
  }

  @override
  String get businessCenterTitle => 'Biznesni boshqarish';

  @override
  String get profileBusinessCenterSubtitle =>
      'Biznesni ro‘yxatdan o‘tkazish va arizalarni kuzatish';

  @override
  String get businessCenterIntroTitle => 'Biznesingizni boshqarish (ko‘rinish)';

  @override
  String get businessCenterIntroBody =>
      'Bu MVP biznes egasi profil tayyorlash jarayonini ko‘rsatadi. Hech narsa ochiq e’lon qilinmaydi va serverga saqlanmaydi.';

  @override
  String get businessCenterSessionNotice =>
      'Qoralamalar faqat joriy brauzer seansida saqlanadi — yangilash yoki qayta ishga tushirishdan keyin yo‘qoladi.';

  @override
  String get businessCenterYourProfilesTitle => 'Seans qoralamalaringiz';

  @override
  String get businessCenterEmptyDraftsTitle => 'Hali qoralama yo‘q';

  @override
  String get businessCenterEmptyDraftsBody =>
      'Biznes profilingiz qanday ko‘rinishini ko‘rish uchun profil yarating. Faqat shu qurilmada qoladi.';

  @override
  String get businessCenterCreateProfile => 'Profil yaratish';

  @override
  String get businessCenterSampleSectionTitle => 'Namuna profil';

  @override
  String get businessCenterSampleSectionBody =>
      'Faqat o‘qish uchun o‘yindagi namuna — tasdiqlangan biznes emas va Qidiruv yoki Bosh sahifada ko‘rsatilmaydi.';

  @override
  String get businessProfileSampleBadge => 'Namuna demo';

  @override
  String get businessPlannedSectionTitle => 'Keyingi bosqichlarda';

  @override
  String get businessPlannedSectionBody =>
      'Rejalashtirilgan imkoniyatlar (ushbu MVPda yo‘q):';

  @override
  String get businessPlannedProducts => 'Mahsulot va xizmatlarni boshqarish';

  @override
  String get businessPlannedAvailability => 'Mavjudlik va ombor';

  @override
  String get businessPlannedOrders => 'Buyurtmalar va bronlar';

  @override
  String get businessPlannedRental => 'Ijara jadvali va depozitlar';

  @override
  String get businessPlannedStaff => 'Xodimlar va ruxsatlar';

  @override
  String get businessPlannedAnalytics => 'Biznes analitikasi';

  @override
  String get businessSampleRentalName =>
      'Namuna — Perforator va asbob-uskunalar ijarasi';

  @override
  String get businessSampleRentalDescription =>
      'Biznes markazi demosidagi o‘yindagi ijaraga berish do‘koni namunasi. Haqiqiy ombor, narx yoki bron yo‘q.';

  @override
  String get businessSampleRentalAddress =>
      'Demo tumani, Namuna ustaxonasi ko‘chasi 3 (haqiqiy manzil emas)';

  @override
  String get businessSampleRentalHours => 'Dush–Shan, 9:00–18:00 (demo vaqt)';

  @override
  String get businessSampleRentalPhone => '+998 00 000 00 00 (namuna)';

  @override
  String get businessProfileDetailTitle => 'Biznes profili';

  @override
  String get businessProfileEditAction => 'Tahrirlash';

  @override
  String get businessProfileSampleReadOnlyNotice =>
      'Bu faqat namuna profil — ko‘rsatish uchun. E’lon qilinmaydi va to‘g‘ridan-to‘g‘ri tahrirlab bo‘lmaydi.';

  @override
  String get businessProfileDraftLocalNotice =>
      'Bu mahalliy qoralama. Saqlash biznesingizni e’lon qilmaydi va mijozlar bilan bog‘lanmaydi.';

  @override
  String get businessProfileCopySampleToDraft =>
      'Namunani yangi qoralamaga nusxalash';

  @override
  String get businessProfileNotFoundTitle => 'Profil topilmadi';

  @override
  String get businessProfileNotFoundBody =>
      'Bu profil joriy seansda mavjud emas. Biznes markaziga qayting va qayta urinib ko‘ring.';

  @override
  String get businessProfileFormCreateTitle => 'Yangi biznes profili';

  @override
  String get businessProfileFormEditTitle => 'Biznes profilini tahrirlash';

  @override
  String get businessProfileFormLocalSaveNotice =>
      'O‘zgarishlar faqat shu seans uchun mahalliy saqlanadi — onlayn e’lon qilinmaydi.';

  @override
  String get businessProfileFieldName => 'Biznes nomi';

  @override
  String get businessProfileFieldCategory => 'Kategoriya';

  @override
  String get businessProfileFieldDescription => 'Tavsif';

  @override
  String get businessProfileFieldAddress => 'Manzil yoki joy';

  @override
  String get businessProfileFieldHours => 'Ish vaqti';

  @override
  String get businessProfileFieldPhone => 'Aloqa telefoni';

  @override
  String get businessProfileFieldPhoneOptional => 'Aloqa telefoni (ixtiyoriy)';

  @override
  String get businessProfileValidationNameRequired => 'Biznes nomini kiriting';

  @override
  String get businessProfileValidationDescriptionRequired => 'Tavsif kiriting';

  @override
  String get businessProfileValidationAddressRequired =>
      'Manzil yoki joy kiriting';

  @override
  String get businessProfileValidationHoursRequired => 'Ish vaqtini kiriting';

  @override
  String get businessProfileSaveAction => 'Qoralamani saqlash';

  @override
  String get businessProfileCancelAction => 'Bekor qilish';

  @override
  String get businessOfferingsSectionTitle => 'Mahsulotlar va xizmatlar';

  @override
  String get businessOfferingAddAction => 'Qo\'shish';

  @override
  String get businessOfferingsOwnerNotice =>
      'Faqat qoralama uchun mahalliy demo katalog — Qidiruv yoki Bosh sahifada ko‘rinmaydi.';

  @override
  String get businessOfferingsSampleNotice =>
      'Faqat namuna — tahrirlab bo‘lmaydi va e’lon qilinmaydi.';

  @override
  String get businessOfferingsEmptyOwner =>
      'Hali taklif yo‘q. Katalog ko‘rinishi uchun mahsulot, xizmat yoki ijaraga qo‘shing.';

  @override
  String get businessOfferingsEmptySample =>
      'Namuna profilda namuna o‘chirilgan bo‘lsa, ko‘rsatiladigan bandlar yo‘q.';

  @override
  String get businessOfferingKindProduct => 'Mahsulot';

  @override
  String get businessOfferingKindService => 'Xizmat';

  @override
  String get businessOfferingKindRental => 'Ijara buyumi';

  @override
  String get businessPricingUnitPerItem => 'dona bo‘yicha';

  @override
  String get businessPricingUnitPerHour => 'soat bo‘yicha';

  @override
  String get businessPricingUnitPerDay => 'kun bo‘yicha';

  @override
  String get businessOfferingNoDemoPrice => 'Demo namuna narxi yo‘q';

  @override
  String businessOfferingDemoPriceLine(String amount, String unit) {
    return 'Demo namuna: $amount ($unit)';
  }

  @override
  String businessOfferingDemoDepositLine(String amount) {
    return 'Demo depozit (yechilmaydi): $amount';
  }

  @override
  String get businessOfferingEditAction => 'Tahrirlash';

  @override
  String get businessOfferingDeleteAction => 'O‘chirish';

  @override
  String get businessOfferingDeleteConfirmTitle => 'Taklifni o‘chirasizmi?';

  @override
  String get businessOfferingDeleteConfirmBody =>
      'Bu taklif mahalliy qoralamadan o‘chiriladi. Yangilashdan keyin tiklab bo‘lmaydi.';

  @override
  String get businessOfferingDeleteConfirmYes => 'O‘chirish';

  @override
  String get businessOfferingFormCreateTitle => 'Yangi taklif';

  @override
  String get businessOfferingFormEditTitle => 'Taklifni tahrirlash';

  @override
  String get businessOfferingFormLocalNotice =>
      'Takliflar faqat shu seans uchun ushbu qurilmada — mijozlarga e’lon qilinmaydi.';

  @override
  String get businessOfferingFieldName => 'Taklif nomi';

  @override
  String get businessOfferingFieldKind => 'Turi';

  @override
  String get businessOfferingFieldDescription => 'Qisqa tavsif';

  @override
  String get businessOfferingFieldPricingUnit => 'Narx birligi';

  @override
  String get businessOfferingFieldDemoPriceOptional =>
      'Demo namuna narxi (so‘m, ixtiyoriy)';

  @override
  String get businessOfferingFieldDemoDepositOptional =>
      'Demo depozit (so‘m, ixtiyoriy)';

  @override
  String get businessOfferingValidationNameRequired => 'Taklif nomini kiriting';

  @override
  String get businessOfferingValidationDescriptionRequired => 'Tavsif kiriting';

  @override
  String get businessOfferingValidationUzsInvalid =>
      'So‘mda musbat butun son kiriting';

  @override
  String get businessOfferingSaveAction => 'Taklifni saqlash';

  @override
  String get businessOfferingProfileNotEditable =>
      'Takliflar faqat o‘z seans qoralamalaringiz uchun boshqariladi.';

  @override
  String get businessOfferingNotFoundBody =>
      'Taklif topilmadi yoki bu profilga tegishli emas.';

  @override
  String get businessSampleOfferingPerforatorName =>
      'Namuna — perforator (ijara demo)';

  @override
  String get businessSampleOfferingPerforatorDesc =>
      'Ko‘rsatish uchun o‘yindagi asbob ijarasi. Jadval, mavjudlik yoki haqiqiy depozit yo‘q.';

  @override
  String get businessInventorySummaryTitle => 'Ombor va mavjudlik';

  @override
  String businessInventorySummaryCounts(
    int configured,
    int total,
    int active,
    int paused,
  ) {
    return 'Sozlangan $configured / $total · Faol $active · Pauza $paused';
  }

  @override
  String get businessInventorySummaryNotice =>
      'Demo miqdorlar va pauza faqat mahalliy — mijozlar yoki bronlar bilan bog‘lanmagan.';

  @override
  String get businessInventoryManageAction => 'Ombor va mavjudlikni boshqarish';

  @override
  String get businessInventoryPageTitle => 'Ombor va mavjudlik';

  @override
  String get businessInventoryPageIntro =>
      'Seans takliflari uchun demo zaxira yoki pauza belgilang. Bu jonli bron tizimi emas.';

  @override
  String get businessInventoryProfileNotEditable =>
      'Omborni faqat o‘z seans qoralamalaringiz uchun boshqarish mumkin.';

  @override
  String get businessInventoryNoOfferingsTitle => 'Hali taklif yo‘q';

  @override
  String get businessInventoryNoOfferingsBody =>
      'Omborni sozlashdan oldin profilga mahsulot, xizmat yoki ijaraga qo‘shing.';

  @override
  String get businessInventoryBackToProfile => 'Profilga qaytish';

  @override
  String get businessInventoryNotConfigured => 'Sozlanmagan';

  @override
  String get businessInventoryStateActive => 'Faol';

  @override
  String get businessInventoryStatePaused => 'Pauza';

  @override
  String businessInventoryServiceStatus(String state) {
    return 'Holat: $state (demo — jadval yo‘q)';
  }

  @override
  String businessInventoryProductStock(int available, int total, String state) {
    return '$available mavjud / $total · $state';
  }

  @override
  String businessInventoryRentalUnits(int available, int total, String state) {
    return '$available mavjud / $total dona · $state (qo‘lda demo)';
  }

  @override
  String get businessInventoryConfigureAction => 'Sozlash';

  @override
  String get businessInventoryEditAction => 'Omborni tahrirlash';

  @override
  String get businessInventoryEditTitle => 'Omborni tahrirlash';

  @override
  String get businessInventoryLocalNotice =>
      'Faqat mahalliy demo — iste’molchi ilovasiga e’lon qilinmaydi.';

  @override
  String get businessInventoryRentalManualNotice =>
      'Mavjud donalar demo uchun qo‘lda kiritiladi. Bron yoki qaytarish avtomatik yangilamaydi.';

  @override
  String get businessInventoryAvailabilityToggle => 'Taklif faol';

  @override
  String get businessInventoryFieldStockTotal => 'Umumiy zaxira (dona)';

  @override
  String get businessInventoryFieldStockAvailable => 'Mavjud zaxira (dona)';

  @override
  String get businessInventoryFieldTotalUnits => 'Jami uskunalar';

  @override
  String get businessInventoryFieldAvailableUnits => 'Hozir mavjud dona';

  @override
  String get businessInventoryValidationQuantityRequired => 'Miqdor kiriting';

  @override
  String get businessInventoryValidationQuantityInvalid =>
      'Musbat butun son kiriting';

  @override
  String get businessInventoryValidationAvailableExceedsTotal =>
      'Mavjud miqdor umumiydan oshmasligi kerak';

  @override
  String get businessInventorySaveAction => 'Omborni saqlash';

  @override
  String get authSignInAction => 'Kirish';

  @override
  String get authSignInTitle => 'Kirish';

  @override
  String get authSignOutAction => 'Chiqish';

  @override
  String get authPhonePrompt =>
      'Telefon raqamingizni xalqaro formatda kiriting. Xizmat yoqilganda bir martalik kod yuboriladi.';

  @override
  String get authPhoneFieldLabel => 'Telefon raqami';

  @override
  String get authPhoneHint => '+998901234567';

  @override
  String get authPhoneInvalid =>
      'To‘g‘ri xalqaro raqam kiriting, masalan +998901234567.';

  @override
  String get authRequestOtpAction => 'Kod yuborish';

  @override
  String get authOtpPrompt =>
      'Yetkazib berish sozlangan bo‘lsa, telefoningizga kelgan kodni kiriting.';

  @override
  String get authOtpFieldLabel => 'Tasdiqlash kodi';

  @override
  String get authVerifyAction => 'Tasdiqlash';

  @override
  String get authChangePhoneAction => 'Boshqa raqam';

  @override
  String get authContinueAsGuest => 'Mehmon sifatida davom etish';

  @override
  String get authApiNotConfigured =>
      'Ushbu build uchun kirish serveri sozlanmagan. QOSHNI_API_BASE_URL ni compile vaqtida bering.';

  @override
  String get authErrorServiceUnavailable =>
      'Kirish vaqtincha mavjud emas. SMS yetkazish hali sozlanmagan bo‘lishi mumkin.';

  @override
  String get authErrorRateLimited =>
      'Juda ko‘p urinish. Biroz kutib qayta urinib ko‘ring.';

  @override
  String get authErrorCodeIncorrect => 'Noto‘g‘ri tasdiqlash kodi.';

  @override
  String get authErrorChallengeExpired =>
      'Kod muddati tugagan. Yangi kod so‘rang.';

  @override
  String get authErrorChallengeLocked =>
      'Juda ko‘p noto‘g‘ri urinish. Yangi kod so‘rang.';

  @override
  String get authErrorNetwork =>
      'Server bilan bog‘lanib bo‘lmadi. Server uyg‘onayotgan bo‘lishi mumkin — taxminan bir daqiqa kutib, qayta urinib ko‘ring.';

  @override
  String get authErrorGeneric => 'Kirish amalga oshmadi. Qayta urinib ko‘ring.';

  @override
  String get authSignedInTitle => 'Tizimga kirdingiz';

  @override
  String get authSignedInBody =>
      'Telefon identifikatsiyasi ushbu seans uchun tasdiqlangan.';

  @override
  String get authSessionsAction => 'Seanslarni boshqarish';

  @override
  String get authSessionsTitle => 'Seanslar';

  @override
  String get authSessionsEmpty => 'Ko‘rsatish uchun seans yo‘q.';

  @override
  String get authSessionUnknownDevice => 'Noma’lum qurilma';

  @override
  String get authSessionStateActive => 'Faol';

  @override
  String get authSessionStateExpired => 'Muddati tugagan';

  @override
  String get authSessionStateRevoked => 'Bekor qilingan';

  @override
  String get authSessionCurrentBadge => 'Joriy';

  @override
  String get authSessionExpiredNotice =>
      'Seans tugadi. Xizmat mavjud bo‘lganda qayta kirishingiz mumkin.';

  @override
  String get userProfileDisplayNameHint => 'Ko‘rinadigan ism';

  @override
  String get userProfileDisplayNameEmpty => 'Ism hali yo‘q';

  @override
  String get userProfileEditDisplayNameAction => 'Ismni tahrirlash';

  @override
  String get userProfileClearDisplayNameAction => 'Ismni o‘chirish';

  @override
  String get userProfileSaveAction => 'Saqlash';

  @override
  String get userProfileCancelAction => 'Bekor qilish';

  @override
  String get userProfileRetryAction => 'Qayta urinish';

  @override
  String get userProfileLoadError => 'Profilni yuklab bo‘lmadi.';

  @override
  String get userProfileSaveSuccess => 'Profil yangilandi.';

  @override
  String get userProfilePreferencesSaveSuccess => 'Sozlamalar saqlandi.';

  @override
  String get userProfileApiNotConfigured =>
      'Hisob serveri bu yig‘ilmada sozlanmagan. Yig‘ishda QOSHNI_API_BASE_URL ni belgilang.';

  @override
  String get userProfileErrorNetwork =>
      'Server bilan bog‘lanib bo‘lmadi. Server uyg‘onayotgan bo‘lishi mumkin — taxminan bir daqiqa kutib, qayta urinib ko‘ring.';

  @override
  String get userProfileErrorServiceUnavailable =>
      'Profil xizmati vaqtincha ishlamayapti.';

  @override
  String get userProfileNotFound =>
      'Profilingiz hali mavjud emas. Qayta urining yoki qayta kiring.';

  @override
  String get userProfilePreferencesNotFound =>
      'Sozlamalar hali mavjud emas. Qayta urining yoki qayta kiring.';

  @override
  String get userProfileErrorValidation =>
      'Qiymat qabul qilinmadi. Ism yoki tilni tekshiring.';

  @override
  String get userProfileErrorGeneric => 'Xatolik yuz berdi. Qayta urining.';

  @override
  String get userProfileSectionPersonalization => 'Shaxsiylashtirish';

  @override
  String get userProfilePersonalizationTitle => 'Shaxsiy tavsiyalar';

  @override
  String get userProfilePersonalizationBody =>
      'Yoqilganda QO‘SHNI aniq sozlamalaringiz asosida tavsiyalar berishi mumkin. Standart holatda o‘chiq.';

  @override
  String get userProfileSaving => 'Saqlanmoqda…';

  @override
  String get businessCenterOnboardingTitle => 'Biznesni ro‘yxatdan o‘tkazish';

  @override
  String get businessCenterOnboardingBody =>
      'Tasdiqlash arizasi yuboring, hujjatlarni yuklang va holatni akkauntingiz bilan kuzating.';

  @override
  String get businessCenterOnboardingAction => 'Ro‘yxatdan o‘tish';

  @override
  String get businessLiveCatalogTitle => 'Jonli katalog';

  @override
  String get businessLiveCatalogLoading =>
      'Tasdiqlangan biznes arizasi bog‘langanini tekshiryapmiz. Bu ekrandagi namuna profillar jonli katalog emas.';

  @override
  String get businessLiveCatalogApiOff =>
      'Jonli katalog API ulanmagan. Bu ekrandagi namuna profillar biznes katalogingiz emas.';

  @override
  String get businessLiveCatalogSignedOut =>
      'Jonli katalogni boshqarish uchun kiring. Namuna profillar uning o‘rniga ishlatilmaydi.';

  @override
  String get businessLiveCatalogSessionEnded =>
      'Sessiya tugadi. Jonli katalogni boshqarish uchun qayta kiring.';

  @override
  String get businessLiveCatalogNoApplication =>
      'Tasdiqlangan biznes arizasi bog‘lanmagan, shuning uchun jonli katalog mavjud emas. Namuna profillar katalog o‘rniga ishlatilmaydi.';

  @override
  String get businessLiveCatalogAmbiguous =>
      'Sizda bir nechta tasdiqlangan biznes bor. Katalog va buyurtmalarini boshqarish uchun pastdan bittasini tanlang.';

  @override
  String businessLiveCatalogLinkedTo(String title) {
    return 'Tanlangan biznes: $title';
  }

  @override
  String get businessPickerLabel => 'Biznes';

  @override
  String get businessOrdersTitle => 'Buyurtmalar';

  @override
  String get businessOrdersEmpty => 'Hozircha buyurtma yo‘q.';

  @override
  String get businessOrdersRefresh => 'Yangilash';

  @override
  String get businessOrdersAccept => 'Qabul qilish';

  @override
  String get businessOrdersReject => 'Rad etish';

  @override
  String businessOrdersTotal(String amount) {
    return 'Jami: $amount so‘m';
  }

  @override
  String businessOrdersLine(String title, int quantity) {
    return '$title × $quantity';
  }

  @override
  String get businessOrdersStatusPending => 'Javobingizni kutyapti';

  @override
  String get businessOrdersStatusAccepted => 'Qabul qilindi';

  @override
  String get businessOrdersStatusReady => 'Olib ketishga tayyor';

  @override
  String get businessOrdersStatusFulfilled => 'Topshirildi';

  @override
  String get businessOrdersMarkReady => 'Tayyor';

  @override
  String get businessOrdersMarkHandedOver => 'Topshirildi';

  @override
  String get businessOrdersStatusRejected => 'Rad etildi';

  @override
  String get businessOrdersStatusCancelled => 'Xaridor bekor qildi';

  @override
  String get businessOrdersStatusExpired =>
      'Muddati o‘tdi — vaqtida qabul qilinmadi';

  @override
  String get businessOrdersStatusUnknown => 'Noma’lum holat';

  @override
  String get businessOrdersExpiryHint =>
      '15 daqiqa ichida qabul qiling yoki rad eting. Keyin buyurtma muddati o‘tadi va mahsulot zaxiraga qaytadi.';

  @override
  String get businessOrdersLoadFailed =>
      'Buyurtmalarni yuklab bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get businessOrdersDecisionFailed =>
      'Buyurtmani o‘zgartirib bo‘lmadi. Ro‘yxatda uning hozirgi holati ko‘rsatilgan.';

  @override
  String get checkoutServerOrderPlaced =>
      'Buyurtma do‘konga yuborildi. Endi do‘kon uni qabul qilishini kutyapti.';

  @override
  String get businessLiveCatalogForbidden =>
      'Bu hisob ushbu biznes katalogini boshqara olmaydi.';

  @override
  String businessLiveCatalogReady(String applicationId) {
    return 'Jonli katalog tasdiqlangan ariza $applicationId ga bog‘langan. Bu ekrandagi namuna profillar alohida qoladi.';
  }

  @override
  String get businessLiveCatalogSectionTitle => 'Katalog itemlari';

  @override
  String get businessLiveCatalogClosed =>
      'Jonli katalog boshqaruvi yopiq. Namuna takliflar bu yerda ko‘rsatilmaydi.';

  @override
  String get businessLiveCatalogEmptyTitle => 'Jonli katalog bo‘sh';

  @override
  String get businessLiveCatalogEmptyBody =>
      'Serverda hali katalog item saqlanmagan. Namuna takliflar bu yerga qo‘shilmaydi.';

  @override
  String get businessLiveCatalogAddItem => 'Katalog item qo‘shish';

  @override
  String get businessLiveCatalogFieldStableId => 'Barqaror ID';

  @override
  String get businessLiveCatalogFieldTitle => 'Nomi';

  @override
  String get businessLiveCatalogFieldKind => 'Turi';

  @override
  String get businessLiveCatalogKindProduct => 'Mahsulot';

  @override
  String get businessLiveCatalogKindService => 'Xizmat';

  @override
  String get businessLiveCatalogFieldPrice => 'Narx, UZS';

  @override
  String get businessLiveCatalogPriceInvalid =>
      '0 dan 1000000000 gacha butun UZS kiriting.';

  @override
  String get businessLiveCatalogFieldRequired =>
      'Saqlashdan oldin barcha maydonlarni to‘ldiring.';

  @override
  String get businessLiveCatalogFieldTooLong => 'Qiymat juda uzun.';

  @override
  String get businessLiveCatalogSave => 'Saqlash';

  @override
  String get businessLiveCatalogCancel => 'Bekor qilish';

  @override
  String get businessLiveCatalogChangePrice => 'Narxni o‘zgartirish';

  @override
  String get businessLiveCatalogStatusLabel => 'Holat';

  @override
  String get businessLiveCatalogStatusActive => 'Faol';

  @override
  String get businessLiveCatalogStatusInactive => 'Nofaol';

  @override
  String get businessLiveCatalogStatusArchived => 'Arxivlangan';

  @override
  String businessLiveCatalogRevision(int revision) {
    return 'Narx tahriri $revision';
  }

  @override
  String businessLiveCatalogStableId(String stableId) {
    return 'Barqaror ID: $stableId';
  }

  @override
  String businessLiveCatalogCurrency(String currency) {
    return 'Valyuta: $currency';
  }

  @override
  String get businessLiveCatalogErrorSession =>
      'Sessiya tugadi. Jonli katalogni boshqarishdan oldin qayta kiring.';

  @override
  String get businessLiveCatalogErrorForbidden =>
      'Biznes tasdiqlanmagan yoki bu hisobda ruxsat yo‘q.';

  @override
  String get businessLiveCatalogErrorNotFound =>
      'Biznes yoki katalog item topilmadi.';

  @override
  String businessLiveCatalogErrorConflict(String serverCode) {
    return 'Server bu o‘zgarishni rad etdi ($serverCode). Avvalgi qiymatlar saqlanadi.';
  }

  @override
  String get businessLiveCatalogErrorUnavailable =>
      'Serverda jonli katalog hozir mavjud emas.';

  @override
  String get businessLiveCatalogErrorGeneric =>
      'Katalog so‘rovi bajarilmadi. Qayta urinib ko‘ring.';

  @override
  String get businessLiveCatalogErrorInvalidApplication =>
      'Onboarding ariza identifikatori noto‘g‘ri, shuning uchun katalog so‘rovi yuborilmadi.';

  @override
  String get businessLiveInventoryNotOpen =>
      'Bu item uchun ombor yozuvi hali ochilmagan.';

  @override
  String get businessLiveInventoryOpen => 'Omborni ochish';

  @override
  String get businessLiveInventoryOpenQuantity => 'Ombordagi miqdor';

  @override
  String get businessLiveInventoryOpenQuantityInvalid =>
      'Nol yoki undan katta butun miqdor kiriting.';

  @override
  String businessLiveInventoryOnHand(int quantity) {
    return 'Omborda: $quantity';
  }

  @override
  String businessLiveInventoryReserved(int quantity) {
    return 'Band: $quantity';
  }

  @override
  String businessLiveInventoryAvailable(int quantity) {
    return 'Mavjud: $quantity';
  }

  @override
  String get businessLiveInventoryReplenish => 'Omborga qo‘shish';

  @override
  String get businessLiveInventoryCount => 'Sanoqni yozish';

  @override
  String get businessLiveInventoryQuantity => 'Miqdor';

  @override
  String get businessLiveInventoryCounted => 'Sanalgan miqdor';

  @override
  String get businessLiveInventoryReason => 'Sabab';

  @override
  String get businessLiveInventorySubmit => 'Yuborish';

  @override
  String get businessLiveInventoryQuantityInvalid =>
      'Noldan katta butun miqdor kiriting.';

  @override
  String get businessLiveInventoryCountInvalid =>
      'Nol yoki undan katta butun sanalgan miqdor kiriting.';

  @override
  String get businessLiveInventoryReasonRequired =>
      'Yuborishdan oldin sababni kiriting.';

  @override
  String get businessLiveInventorySaved => 'Ombor serverdan yangilandi.';

  @override
  String get businessLiveInventoryEventsTitle => 'Ombor tarixi';

  @override
  String get businessLiveInventoryEventsEmpty =>
      'Ombor hodisalari hali yozilmagan.';

  @override
  String get businessLiveInventoryKindOpened => 'Ochilgan';

  @override
  String get businessLiveInventoryKindReplenished => 'To‘ldirilgan';

  @override
  String get businessLiveInventoryKindCountCorrected => 'Sanoq tuzatilgan';

  @override
  String businessLiveInventoryEventDelta(int delta) {
    return 'Farq: $delta';
  }

  @override
  String businessLiveInventoryEventOnHand(int quantity) {
    return 'Keyin omborda: $quantity';
  }

  @override
  String businessLiveInventoryEventReserved(int quantity) {
    return 'Keyin band: $quantity';
  }

  @override
  String businessLiveInventoryActor(String actor) {
    return 'Ijrochi: $actor';
  }

  @override
  String get businessLiveInventoryErrorSession =>
      'Sessiya tugadi. Jonli omborni o‘zgartirishdan oldin qayta kiring.';

  @override
  String get businessLiveInventoryErrorForbidden =>
      'Biznes tasdiqlanmagan yoki bu hisob omborni o‘zgartira olmaydi.';

  @override
  String get businessLiveInventoryErrorNotFound =>
      'Biznes yoki katalog item topilmadi.';

  @override
  String businessLiveInventoryErrorConflict(String serverCode) {
    return 'Server ombor o‘zgarishini rad etdi ($serverCode).';
  }

  @override
  String get businessLiveInventoryErrorUnavailable =>
      'Serverdagi ombor hozir mavjud emas.';

  @override
  String get businessLiveInventoryErrorNetwork =>
      'Ombor so‘rovi serverga yetib bormadi.';

  @override
  String get businessLiveInventoryErrorGeneric =>
      'Ombor so‘rovi bajarilmadi. Qayta urinib ko‘ring.';

  @override
  String get onboardingHubTitle => 'Biznesni ro‘yxatdan o‘tkazish';

  @override
  String get onboardingHubIntroTitle => 'Biznesingizni ro‘yxatdan o‘tkazing';

  @override
  String get onboardingHubIntroBody =>
      'Ariza yarating, shaklni to‘ldiring, hujjatlarni yuklang va tekshiruvga yuboring. Holat serverdan keladi.';

  @override
  String get onboardingHubEmptyTitle => 'Hali arizalar yo‘q';

  @override
  String get onboardingHubEmptyBody =>
      'Biznesingizni tasdiqlash uchun yangi ariza boshlang.';

  @override
  String get onboardingCreateApplication => 'Yangi ariza';

  @override
  String get onboardingUntitledApplication => 'Nomsiz ariza';

  @override
  String get onboardingSignInPrompt =>
      'Ro‘yxatdan o‘tish arizalarini ko‘rish va boshqarish uchun tizimga kiring.';

  @override
  String get onboardingApplicationTitle => 'Ariza';

  @override
  String get onboardingTabForm => 'Ma’lumotlar';

  @override
  String get onboardingTabDocuments => 'Hujjatlar';

  @override
  String get onboardingTabStatus => 'Holat';

  @override
  String get onboardingFormReadOnlyNotice =>
      'Bu ariza endi qoralama emas. Tekshiruv davomida maydonlar faqat o‘qish uchun.';

  @override
  String get onboardingFieldLegalName => 'Yuridik biznes nomi';

  @override
  String get onboardingFieldTradeName =>
      'Savdo / ko‘rsatiladigan nom (ixtiyoriy)';

  @override
  String get onboardingFieldServiceCategory => 'Xizmat kategoriyasi';

  @override
  String get onboardingFieldJurisdiction =>
      'Ro‘yxatdan o‘tish yurisdiksiyasi (ISO kodi)';

  @override
  String get onboardingFieldRegistrationId =>
      'Ro‘yxat identifikatori (ixtiyoriy)';

  @override
  String get onboardingFieldTaxIdOptional => 'Soliq identifikatori (ixtiyoriy)';

  @override
  String get onboardingFieldContactEmailOptional =>
      'Biznes aloqa emaili (ixtiyoriy)';

  @override
  String get onboardingValidationLegalNameRequired =>
      'Yuridik biznes nomini kiriting';

  @override
  String get onboardingValidationCategoryRequired =>
      'Xizmat kategoriyasini tanlang';

  @override
  String get onboardingValidationJurisdictionInvalid =>
      'Ikki harfli yurisdiksiya kodini kiriting (masalan, UZ)';

  @override
  String get onboardingValidationEmailInvalid =>
      'To‘g‘ri email manzilini kiriting';

  @override
  String get onboardingSaveDraftAction => 'Qoralamani saqlash';

  @override
  String get onboardingSubmitAction => 'Tekshiruvga yuborish';

  @override
  String get onboardingDraftSaved => 'Qoralama saqlandi.';

  @override
  String get onboardingSubmitSuccess => 'Ariza tekshiruvga yuborildi.';

  @override
  String get onboardingCategoryGroceries => 'Oziq-ovqat';

  @override
  String get onboardingCategoryRestaurants => 'Restoranlar';

  @override
  String get onboardingCategoryPharmacy => 'Dorixona';

  @override
  String get onboardingCategoryShops => 'Do‘konlar';

  @override
  String get onboardingCategoryMasters => 'Ustalar va xizmatlar';

  @override
  String get onboardingCategoryRent => 'Ijaraga berish';

  @override
  String get onboardingDocumentsIntro =>
      'Har bir hujjat turini ro‘yxatdan o‘tkazing, so‘ng 10 MiB gacha PDF, JPEG yoki PNG yuklang.';

  @override
  String get onboardingDocumentsEmpty =>
      'Hali hujjatlar yo‘q. Quyida tur qo‘shing.';

  @override
  String get onboardingRegisterDocumentTitle => 'Hujjat qo‘shish';

  @override
  String get onboardingUploadAction => 'Fayl tanlash va yuklash';

  @override
  String get onboardingUploadTooLarge =>
      'Fayl 10 MiB dan katta. Kichikroq fayl tanlang.';

  @override
  String get onboardingUploadReadFailed => 'Tanlangan faylni o‘qib bo‘lmadi.';

  @override
  String get onboardingUploadSuccess => 'Yuklash yakunlandi.';

  @override
  String get onboardingDocTypeRegistrationCertificate =>
      'Ro‘yxatdan o‘tish guvohnomasi';

  @override
  String get onboardingDocTypeTaxRegistration => 'Soliq ro‘yxati';

  @override
  String get onboardingDocTypeRepresentativeId => 'Vakil identifikatsiyasi';

  @override
  String get onboardingDocTypeOtherSupporting =>
      'Boshqa qo‘llab-quvvatlovchi hujjat';

  @override
  String get onboardingVerificationCurrentStatus => 'Joriy holat';

  @override
  String get onboardingVerificationSubmittedAt => 'Yuborilgan';

  @override
  String get onboardingVerificationReviewedAt => 'Ko‘rib chiqilgan';

  @override
  String get onboardingVerificationRejectionTitle => 'Rad etish sababi';

  @override
  String get onboardingNextStepsDraft =>
      'Shaklni to‘ldiring, hujjatlarni yuklang va tayyor bo‘lganda yuboring.';

  @override
  String get onboardingNextStepsSubmitted =>
      'Arizangiz yuborildi. Tekshiruv boshlanganda xabar olasiz.';

  @override
  String get onboardingNextStepsUnderReview =>
      'Jamoa arizangizni ko‘rib chiqmoqda. Qo‘shimcha hujjat so‘ralishi mumkin.';

  @override
  String get onboardingNextStepsVerified =>
      'Biznesingiz tasdiqlandi. Keyingi funksiyalar keyingi bosqichlarda.';

  @override
  String get onboardingNextStepsRejected =>
      'Ariza rad etildi. Sababni ko‘ring va mumkin bo‘lsa yangilang.';

  @override
  String get onboardingNextStepsSuspended =>
      'Ariza to‘xtatilgan. Keyingi qadamlar uchun qo‘llab-quvvatlashga murojaat qiling.';

  @override
  String get onboardingNextStepsGeneric =>
      'Yangilanishlar uchun keyinroq qaytib keling.';

  @override
  String get onboardingErrorNotFound => 'Ariza topilmadi.';

  @override
  String get onboardingErrorForbidden => 'Bu arizaga ruxsatingiz yo‘q.';

  @override
  String get onboardingErrorInvalidTransition =>
      'Joriy holat uchun bu amal ruxsat etilmaydi.';

  @override
  String get onboardingErrorValidation =>
      'Ba’zi maydonlar noto‘g‘ri. Shaklni tekshiring.';

  @override
  String get onboardingErrorUnavailable =>
      'Xizmat vaqtincha mavjud emas. Keyinroq urinib ko‘ring.';

  @override
  String get onboardingErrorScanUnavailable =>
      'Hujjat skaneri vaqtincha ishlamayapti.';

  @override
  String get onboardingErrorDocumentRejected =>
      'Hujjat rad etildi. Yangi hujjat ro‘yxatdan o‘tkazing va qayta yuklang.';

  @override
  String get onboardingErrorSuspended => 'Bu ariza to‘xtatilgan.';

  @override
  String get onboardingErrorSignInRequired =>
      'Davom etish uchun tizimga kiring.';

  @override
  String get onboardingErrorApiNotConfigured =>
      'Ro‘yxatdan o‘tish serveri sozlanmagan. QOSHNI_API_BASE_URL ni compile vaqtida bering.';

  @override
  String get onboardingErrorNetwork =>
      'Server bilan bog‘lanib bo‘lmadi. Server uyg‘onayotgan bo‘lishi mumkin — taxminan bir daqiqa kutib, qayta urinib ko‘ring.';

  @override
  String get onboardingErrorUnexpected => 'Xatolik yuz berdi. Qayta urining.';

  @override
  String get onboardingStatusDraft => 'Qoralama';

  @override
  String get onboardingStatusSubmitted => 'Yuborilgan';

  @override
  String get onboardingStatusUnderReview => 'Ko‘rib chiqilmoqda';

  @override
  String get onboardingStatusVerified => 'Tasdiqlangan';

  @override
  String get onboardingStatusRejected => 'Rad etilgan';

  @override
  String get onboardingStatusSuspended => 'To‘xtatilgan';

  @override
  String get onboardingDocAwaitingUpload => 'Yuklash kutilmoqda';

  @override
  String get onboardingDocUploadedPending => 'Yuklandi — tekshiruv kutilmoqda';

  @override
  String get onboardingDocQuarantined => 'Karantinda';

  @override
  String get onboardingDocRejected => 'Rad etilgan';

  @override
  String get onboardingDocAcceptedForReview => 'Tekshiruvga qabul qilindi';

  @override
  String get onboardingDocDeleted => 'O‘chirilgan';

  @override
  String get onboardingRejectionIncomplete => 'To‘liq emas';

  @override
  String get onboardingRejectionMismatch => 'Ro‘yxat mos kelmaydi';

  @override
  String get onboardingRejectionJurisdiction =>
      'Yurisdiksiya qo‘llab-quvvatlanmaydi';

  @override
  String get onboardingRejectionPolicy => 'Siyosat buzilishi';

  @override
  String get onboardingRejectionOther => 'Boshqa';

  @override
  String get businessCenterOwnerProfileTitle => 'Biznes profili';

  @override
  String get businessCenterOwnerProfileBody =>
      'Biznes darajasidagi profilni ko‘rib chiqing. Backend ulanmaguncha faqat shu sessiyada saqlanadi.';

  @override
  String get ownerProfileOverviewTitle => 'Biznes profili';

  @override
  String get ownerProfilePreviewNotice =>
      'Ko‘rinish — faqat shu sessiyada saqlanadi. Nashr etilmagan va tasdiqlanmagan.';

  @override
  String get ownerProfileStatusLabel => 'Profil holati';

  @override
  String get ownerProfileStatusPreview => 'Ko‘rinish qoralamasi';

  @override
  String get ownerProfileCompletenessLabel => 'Profil to‘liqligi';

  @override
  String get ownerProfileEditAction => 'Profilni tahrirlash';

  @override
  String get ownerProfileViewAction => 'Profilni ko‘rish';

  @override
  String get ownerProfileSectionBasics => 'Asosiy ma’lumotlar';

  @override
  String get ownerProfileSectionContact => 'Aloqa';

  @override
  String get ownerProfileSectionSettings => 'Ko‘rinish sozlamalari';

  @override
  String get ownerProfileLegalName => 'Yuridik biznes nomi';

  @override
  String get ownerProfileDisplayName => 'Ko‘rinadigan nom';

  @override
  String get ownerProfileDescription => 'Biznes tavsifi';

  @override
  String get ownerProfileCategory => 'Xizmat kategoriyasi';

  @override
  String get ownerProfileContactPhone => 'Aloqa telefoni';

  @override
  String get ownerProfileContactEmail => 'Aloqa email';

  @override
  String get ownerProfileWebsite => 'Veb-sayt (ko‘rinish)';

  @override
  String get ownerProfileVisibility => 'Profil ko‘rinishi (preview)';

  @override
  String get ownerProfileVisibilityHidden => 'Ko‘rinishda yashirin';

  @override
  String get ownerProfileVisibilityVisible => 'Faqat preview UI’da ko‘rinadi';

  @override
  String get ownerProfileEditorTitle => 'Biznes profilini tahrirlash';

  @override
  String get ownerProfileSaveAction => 'Saqlash';

  @override
  String get ownerProfileCancelAction => 'Bekor qilish';

  @override
  String get ownerProfileSaveSuccess => 'Profil shu sessiya uchun saqlandi.';

  @override
  String get ownerProfileSaveFailed =>
      'Saqlab bo‘lmadi. Tahrirlar formada qoldi.';

  @override
  String get ownerProfileDiscardConfirmTitle =>
      'O‘zgarishlar bekor qilinsinmi?';

  @override
  String get ownerProfileDiscardConfirmBody =>
      'Saqlanmagan tahrirlar yo‘qoladi.';

  @override
  String get ownerProfileDiscardConfirmAction => 'Bekor qilish';

  @override
  String get ownerProfileValidationLegalName =>
      'Yuridik biznes nomini kiriting';

  @override
  String get ownerProfileValidationDisplayName => 'Ko‘rinadigan nomni kiriting';

  @override
  String get ownerProfileValidationDescription => 'Biznes tavsifini kiriting';

  @override
  String get ownerProfileValidationEmail => 'To‘g‘ri email kiriting';

  @override
  String get ownerProfileValidationWebsite =>
      'To‘g‘ri veb-sayt manzilini kiriting';

  @override
  String get businessCenterBranchesTitle => 'Filiallar';

  @override
  String get businessCenterBranchesBody =>
      'Filial manzili, ish vaqti va kontaktlarni preview rejimida boshqaring.';

  @override
  String get branchListTitle => 'Filiallar';

  @override
  String get branchPreviewNotice =>
      'Ko‘rinish — filiallar faqat shu sessiyada saqlanadi. Qidiruv va xaritada ko‘rinmaydi.';

  @override
  String get branchProfileIncompleteNotice =>
      'Haqiqiy biznes bilan sinxronlashdan oldin biznes profil preview’ini to‘ldiring.';

  @override
  String get branchOpenBusinessProfileAction => 'Biznes profilini ochish';

  @override
  String get branchAddAction => 'Filial qo‘shish';

  @override
  String get branchEmptyTitle => 'Hali filiallar yo‘q';

  @override
  String get branchEmptyBody =>
      'Manzil va ish vaqtini rejalash uchun preview filial qo‘shing.';

  @override
  String get branchStatusActive => 'Faol';

  @override
  String get branchStatusInactive => 'Nofaol';

  @override
  String get branchScheduleClosedAllWeek => 'Butun hafta yopiq';

  @override
  String get branchDetailTitle => 'Filial tafsilotlari';

  @override
  String get branchEditAction => 'Filialni tahrirlash';

  @override
  String get branchNotFoundTitle => 'Filial topilmadi';

  @override
  String get branchNotFoundBody => 'Bu filial sessiya preview’ida yo‘q.';

  @override
  String get branchBackToListAction => 'Filiallar ro‘yxatiga';

  @override
  String get branchSectionBasics => 'Asosiy ma’lumotlar';

  @override
  String get branchSectionHours => 'Ish vaqti';

  @override
  String get branchSectionLocation => 'Joylashuv (preview)';

  @override
  String get branchFieldName => 'Filial nomi';

  @override
  String get branchFieldCity => 'Shahar';

  @override
  String get branchFieldAddress => 'Manzil';

  @override
  String get branchFieldPhone => 'Aloqa telefoni';

  @override
  String get branchFieldStatus => 'Filial holati';

  @override
  String get branchFieldOpenTime => 'Ochilish';

  @override
  String get branchFieldCloseTime => 'Yopilish';

  @override
  String get branchFieldLatitude => 'Kenglik (demo)';

  @override
  String get branchFieldLongitude => 'Uzunlik (demo)';

  @override
  String get branchDayClosed => 'Dam olish';

  @override
  String get branchLocationDemoHint =>
      'Faqat demo koordinatalar — bu bosqichda xarita va geocoding yo‘q.';

  @override
  String get branchEditorCreateTitle => 'Yangi filial';

  @override
  String get branchEditorEditTitle => 'Filialni tahrirlash';

  @override
  String get branchSaveAction => 'Filialni saqlash';

  @override
  String get branchCancelAction => 'Bekor qilish';

  @override
  String get branchSaveSuccess => 'Filial shu sessiya uchun saqlandi.';

  @override
  String get branchSaveFailed => 'Saqlab bo‘lmadi. Tahrirlar formada qoldi.';

  @override
  String get branchDiscardConfirmTitle => 'O‘zgarishlar bekor qilinsinmi?';

  @override
  String get branchDiscardConfirmBody =>
      'Saqlanmagan filial tahrirlari yo‘qoladi.';

  @override
  String get branchDiscardConfirmAction => 'Bekor qilish';

  @override
  String get branchValidationName => 'Filial nomini kiriting';

  @override
  String get branchValidationCity => 'Shaharni kiriting';

  @override
  String get branchValidationAddress => 'Manzilni kiriting';

  @override
  String get branchValidationPhone => 'To‘g‘ri telefon raqamini kiriting';

  @override
  String get branchValidationTime =>
      'Ish vaqti uchun SS:DD formatidan foydalaning';

  @override
  String get branchValidationTimeOrder =>
      'Yopilish vaqti ochilishdan keyin bo‘lishi kerak';

  @override
  String get branchValidationCoordinates => 'To‘g‘ri koordinatalarni kiriting';

  @override
  String get branchWeekdayMonday => 'Dushanba';

  @override
  String get branchWeekdayTuesday => 'Seshanba';

  @override
  String get branchWeekdayWednesday => 'Chorshanba';

  @override
  String get branchWeekdayThursday => 'Payshanba';

  @override
  String get branchWeekdayFriday => 'Juma';

  @override
  String get branchWeekdaySaturday => 'Shanba';

  @override
  String get branchWeekdaySunday => 'Yakshanba';

  @override
  String get businessCenterStaffTitle => 'Xodimlar va rollar';

  @override
  String get businessCenterStaffBody =>
      'Jamoa, rollar va filial kirishini faqat shu sessiyada ko‘rib chiqing.';

  @override
  String get staffCodeTitle => 'Kirishni tasdiqlang';

  @override
  String get staffCodeHint =>
      'Authenticator ilovasidagi 6 xonali kodni kiriting.';

  @override
  String get staffCodeConnectHint =>
      'Xodimlar sahifasi uchun telefoningizga Google Authenticator yoki shunga o‘xshash ilova o‘rnating, keyin uni ulang.';

  @override
  String get staffCodeKeyHint =>
      'Bu kalitni ilovaga kiriting va hech kimga ko‘rsatmang. U faqat hozir ko‘rinadi. Keyin ilovada chiqqan kodni yozing.';

  @override
  String get staffCodeCopyKey => 'Kalitni nusxalash';

  @override
  String get staffCodeField => '6 xonali kod';

  @override
  String get staffConfirmCode => 'Tasdiqlash';

  @override
  String get staffCodeConnect => 'Ilovani ulash';

  @override
  String get staffCodeWrong =>
      'Kod noto‘g‘ri yoki eskirgan. Ilovadagi yangi kodni kiriting.';

  @override
  String get staffCodeLocked =>
      'Juda ko‘p xato kod. 15 daqiqadan keyin urinib ko‘ring.';

  @override
  String get staffListTitle => 'Xodimlar va rollar';

  @override
  String get staffPreviewNotice =>
      'Ko‘rinish — SMS, email yoki haqiqiy taklif yo‘q. Faqat shu sessiyada saqlanadi.';

  @override
  String get staffAddAction => 'Xodim qo‘shish';

  @override
  String get staffEmptyTitle => 'Hali xodimlar yo‘q';

  @override
  String get staffEmptyBody =>
      'Preview xodim qo‘shing va filiallarni biriktiring.';

  @override
  String get staffEditAction => 'Tahrirlash';

  @override
  String get staffDetailTitle => 'Xodim';

  @override
  String get staffNotFoundTitle => 'Xodim topilmadi';

  @override
  String get staffNotFoundBody => 'Bu preview xodim sessiyada yo‘q.';

  @override
  String get staffBackToListAction => 'Xodimlar ro‘yxatiga';

  @override
  String get staffSectionBasics => 'Asosiy ma’lumotlar';

  @override
  String get staffSectionRole => 'Biznes roli';

  @override
  String get staffSectionBranches => 'Biriktirilgan filiallar';

  @override
  String get staffFieldFirstName => 'Ism';

  @override
  String get staffFieldLastName => 'Familiya';

  @override
  String get staffFieldPhone => 'Telefon';

  @override
  String get staffFieldEmail => 'Email';

  @override
  String get staffFieldEmailOptional => 'Email (ixtiyoriy)';

  @override
  String get staffFieldRole => 'Rol';

  @override
  String get staffFieldActive => 'Preview’da faol';

  @override
  String get staffFieldActiveHint =>
      'Nofaol holat xodimni preview’da o‘chirilgan deb belgilaydi.';

  @override
  String get staffBranchSelectionHint =>
      'Kamida bitta filial tanlang. Ruxsatlar faqat biriktirilgan filiallarga taalluqlidir.';

  @override
  String get staffNoBranchesAvailable => 'Avval preview filial qo‘shing.';

  @override
  String get staffEditorCreateTitle => 'Yangi xodim';

  @override
  String get staffEditorEditTitle => 'Xodimni tahrirlash';

  @override
  String get staffSaveAction => 'Xodimni saqlash';

  @override
  String get staffCancelAction => 'Bekor qilish';

  @override
  String get staffSaveSuccess => 'Xodim shu sessiya uchun saqlandi.';

  @override
  String get staffSaveFailed => 'Saqlab bo‘lmadi. Tahrirlar formada qoldi.';

  @override
  String get staffDiscardConfirmTitle => 'O‘zgarishlar bekor qilinsinmi?';

  @override
  String get staffDiscardConfirmBody =>
      'Saqlanmagan xodim tahrirlari yo‘qoladi.';

  @override
  String get staffDiscardConfirmAction => 'Bekor qilish';

  @override
  String get staffValidationFirstName => 'Ismni kiriting';

  @override
  String get staffValidationPhone => 'To‘g‘ri telefon kiriting';

  @override
  String get staffValidationEmail => 'To‘g‘ri email kiriting';

  @override
  String get staffValidationRoleNotAssignable => 'Bu rol bu yerda berilmaydi.';

  @override
  String get staffValidationBranchRequired => 'Kamida bitta filial tanlang.';

  @override
  String get staffInvalidScopeMessage =>
      'Bir yoki bir nechta filial preview doirasida mavjud emas.';

  @override
  String get staffOwnerNotEditableMessage =>
      'Preview biznes egasini bu formadan tahrirlab bo‘lmaydi.';

  @override
  String get staffRoleBusinessOwner => 'Biznes egasi';

  @override
  String get staffRoleBusinessAdmin => 'Biznes admini';

  @override
  String get staffRoleBranchManager => 'Filial menejeri';

  @override
  String get staffRoleStaff => 'Xodim';

  @override
  String get staffRoleReadOnly => 'Faqat ko‘rish';

  @override
  String get staffStatusActivePreview => 'Faol (preview)';

  @override
  String get staffStatusInvitePendingPreview =>
      'Taklif kutilmoqda (faqat preview)';

  @override
  String get staffStatusRemovedPreview => 'O‘chirilgan (preview)';

  @override
  String staffBranchesLabel(String names) {
    return 'Filiallar: $names';
  }

  @override
  String get staffPermissionPreviewTitle => 'Ruxsatlar ko‘rinishi';

  @override
  String get staffPermissionPreviewDisclaimer =>
      'Faqat demo UI — backend authorization hali ulanmagan.';

  @override
  String get staffPermSummaryOwner =>
      'Preview’da to‘liq nazorat (yangi xodimga berilmaydi).';

  @override
  String get staffPermSummaryAdmin =>
      'Biznes preview’ida filial va xodimlarni boshqarish.';

  @override
  String get staffPermSummaryBranchManager =>
      'Faqat biriktirilgan filiallar doirasida.';

  @override
  String get staffPermSummaryStaff =>
      'Biriktirilgan filiallardagi kundalik vazifalar.';

  @override
  String get staffPermSummaryReadOnly =>
      'Tahrirsiz preview ma’lumotini ko‘rish.';

  @override
  String get staffPermManageBusiness => 'Biznes preview sozlamalari';

  @override
  String get staffPermManageBranches => 'Filial preview yozuvlari';

  @override
  String get staffPermManageStaff => 'Xodim preview yozuvlari';

  @override
  String get staffPermViewReports => 'Preview hisobotlar';

  @override
  String get staffPermManageAssignedBranches =>
      'Biriktirilgan filial ma’lumotlari';

  @override
  String get staffPermViewBranchReports => 'Biriktirilgan filial hisobotlari';

  @override
  String get staffPermExecuteAssignedTasks =>
      'Biriktirilgan filiallarda vazifalar';

  @override
  String get staffPermViewAssignedBranch =>
      'Biriktirilgan filial ma’lumotini ko‘rish';

  @override
  String get staffPermViewBusinessPreview =>
      'Biznes preview ma’lumoti (read-only)';

  @override
  String get businessCenterBranchPermissionsTitle => 'Filial ruxsatlari';

  @override
  String get businessCenterBranchPermissionsBody =>
      'Xodimlarning filial bo‘yicha kirishi va amallarini faqat shu sessiyada ko‘rib chiqing.';

  @override
  String get branchPermPageTitle => 'Filial ruxsatlari';

  @override
  String get branchPermPreviewNotice =>
      'Ko‘rinish — ruxsatlar faqat shu sessiyada saqlanadi. Haqiqiy server ruxsatlari hali ulanmagan.';

  @override
  String get branchPermSelectStaff => 'Xodim';

  @override
  String get branchPermSelectBranch => 'Filial';

  @override
  String get branchPermAccessStatusTitle => 'Filialga kirish';

  @override
  String get branchPermAccessGrantedPreview =>
      'Ushbu filialga biriktirilgan (preview)';

  @override
  String get branchPermAccessNonePreview =>
      'Ruxsat yo‘q — xodim bu filialga biriktirilmagan';

  @override
  String get branchPermUnassignedBranchHint =>
      'Avval Xodimlar va rollar bo‘limida xodimni filialga biriktiring.';

  @override
  String get branchPermOwnerNotEditable =>
      'Preview biznes egasi ruxsatlari bu yerda o‘zgartirilmaydi.';

  @override
  String get branchPermRoleSuggestedHint =>
      'Rol tavsiyalari pastdagi aniq filial ruxsatlaridan farq qiladi.';

  @override
  String get branchPermSuggestedVsExplicitNotice =>
      'Rol imkoniyatlari faqat yo‘riqnoma — pastdagi toggle’lar filial uchun aniq preview ruxsatlarini belgilaydi.';

  @override
  String get branchPermGroupView => 'Ko‘rish';

  @override
  String get branchPermGroupEdit => 'Tahrirlash';

  @override
  String get branchPermGroupStaff => 'Xodimlarni boshqarish';

  @override
  String get branchPermViewBranch => 'Filialni ko‘rish';

  @override
  String get branchPermEditBranchProfile => 'Filial profilini tahrirlash';

  @override
  String get branchPermManageBranchHours => 'Ish vaqtini boshqarish';

  @override
  String get branchPermViewStaff => 'Xodimlarni ko‘rish';

  @override
  String get branchPermManageBranchStaff => 'Filial xodimlarini boshqarish';

  @override
  String get branchPermViewBusinessProfile => 'Biznes profilini ko‘rish';

  @override
  String get branchPermDescViewBranch =>
      'Preview’da filial tafsilotlarini ko‘rish.';

  @override
  String get branchPermDescEditBranchProfile =>
      'Preview’da nom, manzil va kontaktlarni tahrirlash.';

  @override
  String get branchPermDescManageBranchHours =>
      'Preview’da ish vaqtini tahrirlash.';

  @override
  String get branchPermDescViewStaff =>
      'Filial bilan bog‘liq xodimlarni ko‘rish.';

  @override
  String get branchPermDescManageBranchStaff =>
      'Preview’da filial xodimlarini biriktirish yoki olib tashlash.';

  @override
  String get branchPermDescViewBusinessProfile =>
      'Preview’da biznes profilini ko‘rish.';

  @override
  String get branchPermSaveAction => 'Ruxsatlarni saqlash';

  @override
  String get branchPermCancelAction => 'Bekor qilish';

  @override
  String get branchPermSaveSuccess =>
      'Filial ruxsatlari shu sessiya uchun saqlandi.';

  @override
  String get branchPermSaveFailed =>
      'Saqlab bo‘lmadi. O‘zgarishlar ekranda qoldi.';

  @override
  String get branchPermInvalidScopeMessage =>
      'Bu biznes preview doirasida noto‘g‘ri xodim yoki filial.';

  @override
  String get branchPermDiscardConfirmTitle => 'O‘zgarishlar bekor qilinsinmi?';

  @override
  String get branchPermDiscardConfirmBody =>
      'Saqlanmagan ruxsat o‘zgarishlari yo‘qoladi.';

  @override
  String get branchPermDiscardConfirmAction => 'Bekor qilish';

  @override
  String get businessCenterCatalogTitle => 'Katalog';

  @override
  String get businessCenterCatalogBody =>
      'Faqat shu sessiya uchun kategoriyalar va katalog statistikasi preview.';

  @override
  String get catalogHomeTitle => 'Katalog';

  @override
  String get catalogPreviewNotice =>
      'Preview — katalog ma’lumotlari faqat shu sessiyada saqlanadi. Ommaviy qidiruv va buyurtmalarga ulanmagan.';

  @override
  String get catalogHomeIntro =>
      'Biznes preview uchun mahsulot va xizmatlarni tartibga soling. Mijoz katalogi bilan sinxron keyingi bosqichda.';

  @override
  String get catalogStatCategories => 'Kategoriyalar';

  @override
  String get catalogStatProducts => 'Mahsulotlar';

  @override
  String get catalogStatServices => 'Xizmatlar';

  @override
  String get catalogStatActiveItems => 'Faol elementlar';

  @override
  String get catalogStatDraftItems => 'Qoralama elementlar';

  @override
  String get catalogManageCategoriesTitle => 'Kategoriyalarni boshqarish';

  @override
  String get catalogManageCategoriesBody =>
      'Biznes preview uchun ko‘p tilli kategoriyalarni yarating va tahrirlang.';

  @override
  String get catalogProductsSectionTitle => 'Mahsulotlar';

  @override
  String get catalogProductsSectionBody =>
      'To‘liq mahsulot boshqaruvi Phase 09.2 da.';

  @override
  String get catalogServicesSectionTitle => 'Xizmatlar';

  @override
  String get catalogServicesSectionBody =>
      'To‘liq xizmat boshqaruvi Phase 09.2 da.';

  @override
  String get catalogComingSoonLabel => 'Keyingi bosqich';

  @override
  String get catalogCategoryListTitle => 'Kategoriyalar';

  @override
  String get catalogCategoryAddAction => 'Kategoriya qo‘shish';

  @override
  String get catalogCategorySearchLabel => 'Kategoriyalarni qidirish';

  @override
  String get catalogCategoryEmptyTitle => 'Hali kategoriya yo‘q';

  @override
  String get catalogCategoryEmptyBody =>
      'Biznes katalog preview’ini tartibga solish uchun kategoriya qo‘shing.';

  @override
  String get catalogCategoryDetailTitle => 'Kategoriya';

  @override
  String get catalogCategoryEditAction => 'Tahrirlash';

  @override
  String get catalogCategoryCreateTitle => 'Yangi kategoriya';

  @override
  String get catalogCategoryEditTitle => 'Kategoriyani tahrirlash';

  @override
  String get catalogCategoryNotFoundTitle => 'Kategoriya topilmadi';

  @override
  String get catalogCategoryNotFoundBody =>
      'Bu kategoriya joriy biznes preview doirasida yo‘q.';

  @override
  String get catalogCategoryBackToListAction => 'Kategoriyalar ro‘yxatiga';

  @override
  String get catalogCategoryNamesSection => 'Nomlar';

  @override
  String get catalogCategoryDescriptionsSection => 'Tavsiflar';

  @override
  String get catalogCategoryFieldEmpty => '—';

  @override
  String get catalogLanguageUz => 'O‘zbek';

  @override
  String get catalogLanguageRu => 'Rus';

  @override
  String get catalogLanguageEn => 'Ingliz';

  @override
  String catalogCategoryParentLabel(String name) {
    return 'Ota kategoriya: $name';
  }

  @override
  String get catalogCategoryStatusActive => 'Faol';

  @override
  String get catalogCategoryStatusDraft => 'Qoralama';

  @override
  String get catalogCategoryStatusArchived => 'Arxiv';

  @override
  String get catalogCategoryFormNameHint =>
      'Kamida bitta til (o‘zbek, rus yoki ingliz) uchun nom kiriting.';

  @override
  String get catalogCategoryNameRequiredHint =>
      'Kamida bitta til uchun kategoriya nomini kiriting.';

  @override
  String get catalogCategoryNameUzLabel => 'Nom (o‘zbekcha)';

  @override
  String get catalogCategoryNameRuLabel => 'Nom (ruscha)';

  @override
  String get catalogCategoryNameEnLabel => 'Nom (inglizcha)';

  @override
  String get catalogCategoryDescUzLabel => 'Tavsif (o‘zbekcha, ixtiyoriy)';

  @override
  String get catalogCategoryDescRuLabel => 'Tavsif (ruscha, ixtiyoriy)';

  @override
  String get catalogCategoryDescEnLabel => 'Tavsif (inglizcha, ixtiyoriy)';

  @override
  String get catalogCategoryStatusLabel => 'Holat';

  @override
  String get catalogCategoryParentFieldLabel => 'Ota kategoriya (ixtiyoriy)';

  @override
  String get catalogCategoryNoParent => 'Ota kategoriya yo‘q';

  @override
  String get catalogCategorySaveAction => 'Saqlash';

  @override
  String get catalogCategoryCancelAction => 'Bekor qilish';

  @override
  String get catalogCategorySaveSuccess =>
      'Kategoriya shu sessiya uchun saqlandi.';

  @override
  String get catalogCategorySaveFailed =>
      'Saqlab bo‘lmadi. Kiritilgan ma’lumotlar ekranda qoldi.';

  @override
  String get catalogCategoryDuplicateNameError =>
      'Bu nomdagi kategoriya preview doirasida allaqachon mavjud.';

  @override
  String get catalogCategoryInvalidParentError =>
      'Aylana ierarxiyasiz to‘g‘ri ota kategoriyani tanlang.';

  @override
  String get catalogCategoryDiscardConfirmTitle =>
      'O‘zgarishlar bekor qilinsinmi?';

  @override
  String get catalogCategoryDiscardConfirmBody =>
      'Saqlanmagan kategoriya o‘zgarishlari yo‘qoladi.';

  @override
  String get catalogCategoryDiscardCancelAction =>
      'Tahrirlashni davom ettirish';

  @override
  String get catalogCategoryDiscardConfirmAction => 'Bekor qilish';

  @override
  String get catalogListingStatusActive => 'Faol';

  @override
  String get catalogListingStatusDraft => 'Qoralama';

  @override
  String get catalogListingStatusArchived => 'Arxiv';

  @override
  String get catalogStatArchivedItems => 'Arxiv elementlar';

  @override
  String get catalogListingSearchLabel => 'Nom bo‘yicha qidirish';

  @override
  String get catalogListingCategoryFilter => 'Kategoriya filtri';

  @override
  String get catalogListingStatusFilter => 'Holat filtri';

  @override
  String get catalogListingAllCategories => 'Barcha kategoriyalar';

  @override
  String get catalogListingAllStatuses => 'Barcha holatlar';

  @override
  String get catalogListingClearFilters => 'Filtrlarni tozalash';

  @override
  String catalogListingFilteredCount(int filtered, int total) {
    return 'Ko‘rsatilmoqda: $filtered / $total';
  }

  @override
  String get catalogListingCategoryField => 'Kategoriya';

  @override
  String get catalogListingCategoryRequired => 'Kategoriyani tanlang.';

  @override
  String get catalogListingInvalidCategory =>
      'Kategoriya bu biznes preview doirasida emas.';

  @override
  String catalogListingCategoryLabel(String name) {
    return 'Kategoriya: $name';
  }

  @override
  String catalogHomeFilteredCount(int filtered, int total) {
    return 'Preview’da $filtered / $total ko‘rsatilmoqda';
  }

  @override
  String get catalogProductListTitle => 'Mahsulotlar';

  @override
  String get catalogProductAddAction => 'Mahsulot qo‘shish';

  @override
  String get catalogProductEmptyBody => 'Filtrga mos mahsulot yo‘q.';

  @override
  String get catalogProductDetailTitle => 'Mahsulot';

  @override
  String get catalogProductCreateTitle => 'Yangi mahsulot';

  @override
  String get catalogProductEditTitle => 'Mahsulotni tahrirlash';

  @override
  String get catalogProductNotFoundTitle => 'Mahsulot topilmadi';

  @override
  String get catalogProductBackToListAction => 'Mahsulotlar ro‘yxatiga';

  @override
  String get catalogProductSaveSuccess =>
      'Mahsulot shu sessiya uchun saqlandi.';

  @override
  String get catalogProductSaveFailed =>
      'Saqlab bo‘lmadi. Ma’lumotlar ekranda qoldi.';

  @override
  String get catalogProductAttributeKeyLabel => 'Atribut kaliti (ixtiyoriy)';

  @override
  String get catalogProductAttributeValueLabel => 'Atribut qiymati (ixtiyoriy)';

  @override
  String catalogProductVariantsTitle(int count) {
    return 'Variantlar ($count)';
  }

  @override
  String get catalogProductVariantsManageTitle => 'Mahsulot variantlari';

  @override
  String get catalogServiceListTitle => 'Xizmatlar';

  @override
  String get catalogServiceAddAction => 'Xizmat qo‘shish';

  @override
  String get catalogServiceEmptyBody => 'Filtrga mos xizmat yo‘q.';

  @override
  String get catalogServiceDetailTitle => 'Xizmat';

  @override
  String get catalogServiceCreateTitle => 'Yangi xizmat';

  @override
  String get catalogServiceEditTitle => 'Xizmatni tahrirlash';

  @override
  String get catalogServiceBackToListAction => 'Xizmatlar ro‘yxatiga';

  @override
  String get catalogServiceSaveSuccess => 'Xizmat shu sessiya uchun saqlandi.';

  @override
  String get catalogServiceSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get catalogServiceInvalidDuration =>
      'Davomiylik musbat daqiqa soni bo‘lishi kerak.';

  @override
  String get catalogServiceDurationFieldOptional =>
      'Davomiylik (daqiqa, ixtiyoriy)';

  @override
  String catalogServiceDurationLabel(int minutes) {
    return 'Davomiylik: $minutes daq';
  }

  @override
  String get catalogVariantAddAction => 'Variant qo‘shish';

  @override
  String get catalogVariantEmptyBody => 'Hali variant yo‘q.';

  @override
  String get catalogVariantCreateTitle => 'Yangi variant';

  @override
  String get catalogVariantEditTitle => 'Variantni tahrirlash';

  @override
  String get catalogVariantLabelField => 'Variant nomi';

  @override
  String get catalogVariantSkuField => 'SKU';

  @override
  String get catalogVariantLabelRequired => 'Variant nomini kiriting.';

  @override
  String get catalogVariantSkuRequired => 'SKU kiriting.';

  @override
  String get catalogVariantSaveSuccess => 'Variant shu sessiya uchun saqlandi.';

  @override
  String get catalogVariantSaveFailed => 'Variantni saqlab bo‘lmadi.';

  @override
  String get catalogVariantDuplicateSku =>
      'Bu SKU preview doirasida allaqachon mavjud.';

  @override
  String get catalogOptionSelectionSingle => 'Bitta tanlov';

  @override
  String get catalogOptionSelectionMultiple => 'Ko‘p tanlov';

  @override
  String get catalogProductOptionsSectionTitle => 'Opsiyalar va qo‘shimchalar';

  @override
  String get catalogProductOptionsEmptyBody => 'Hali opsiya guruhi yo‘q.';

  @override
  String get catalogProductOptionsRequiresSaveHint =>
      'Opsiya va media boshqarish uchun avval mahsulotni saqlang.';

  @override
  String get catalogProductOptionGroupAddAction => 'Opsiya guruhi qo‘shish';

  @override
  String get catalogProductOptionGroupCreateTitle => 'Yangi opsiya guruhi';

  @override
  String get catalogProductOptionGroupEditTitle => 'Opsiya guruhini tahrirlash';

  @override
  String get catalogProductOptionGroupRequired => 'Majburiy';

  @override
  String get catalogProductOptionGroupOptional => 'Ixtiyoriy';

  @override
  String get catalogProductOptionSelectionModeLabel => 'Tanlov rejimi';

  @override
  String get catalogProductOptionMinSelectionsLabel => 'Minimal tanlov';

  @override
  String get catalogProductOptionMaxSelectionsLabel => 'Maksimal tanlov';

  @override
  String catalogProductOptionSelectionLimits(int min, int max) {
    return 'Tanlov $min–$max';
  }

  @override
  String get catalogProductOptionGroupSaveSuccess =>
      'Opsiya guruhi sessiya uchun saqlandi.';

  @override
  String get catalogProductOptionGroupSaveFailed =>
      'Opsiya guruhini saqlab bo‘lmadi.';

  @override
  String get catalogProductOptionGroupInvalidInput =>
      'Tanlov chegaralari va nomlarni tekshiring.';

  @override
  String get catalogProductOptionGroupArchiveTitle =>
      'Opsiya guruhini arxivlash?';

  @override
  String get catalogProductOptionGroupArchiveBody =>
      'Guruhi faol preview ro‘yxatlaridan yashiriladi.';

  @override
  String get catalogProductOptionGroupArchiveConfirm => 'Arxivlash';

  @override
  String get catalogProductOptionGroupArchiveSuccess =>
      'Opsiya guruhi arxivlandi.';

  @override
  String get catalogProductOptionAddAction => 'Opsiya qo‘shish';

  @override
  String get catalogProductOptionCreateTitle => 'Yangi opsiya';

  @override
  String get catalogProductOptionEditTitle => 'Opsiyani tahrirlash';

  @override
  String get catalogProductOptionActiveLabel => 'Faol';

  @override
  String get catalogProductOptionInactiveLabel => 'Nofaol';

  @override
  String get catalogProductOptionSaveSuccess =>
      'Opsiya sessiya uchun saqlandi.';

  @override
  String get catalogProductOptionSaveFailed => 'Opsiyani saqlab bo‘lmadi.';

  @override
  String get catalogProductOptionInvalidInput =>
      'Kamida bitta til uchun nom kiriting.';

  @override
  String get catalogProductMediaGalleryTitle => 'Media galereya';

  @override
  String get catalogProductMediaPreviewOnlyNotice =>
      'Faqat preview — yuklash keyingi bosqichda. Rasmlar sessiyada qoladi va serverga yuborilmaydi.';

  @override
  String get catalogProductMediaEmptyBody => 'Hali rasm yo‘q.';

  @override
  String get catalogProductMediaNoPrimary => 'Asosiy rasm tanlanmagan';

  @override
  String get catalogProductMediaPrimaryBadge => 'Asosiy';

  @override
  String get catalogProductMediaAddAction => 'Rasm qo‘shish';

  @override
  String get catalogProductMediaMakePrimaryAction => 'Asosiy qilish';

  @override
  String get catalogProductMediaPickFailed =>
      'Tanlangan rasmni o‘qib bo‘lmadi.';

  @override
  String get catalogProductMediaPreviewAdded =>
      'Preview rasm sessiyaga qo‘shildi.';

  @override
  String get catalogProductMediaSaveFailed =>
      'Media preview yangilab bo‘lmadi.';

  @override
  String get catalogAttributeValueKindText => 'Matn';

  @override
  String get catalogAttributeValueKindNumber => 'Raqam';

  @override
  String get catalogAttributeValueKindChoice => 'Tanlov';

  @override
  String get catalogListingAttributesSectionTitle => 'Atributlar';

  @override
  String get catalogListingAttributesEmptyBody => 'Hali atribut yo‘q.';

  @override
  String get catalogListingAttributeAddAction => 'Atribut qo‘shish';

  @override
  String get catalogListingAttributeCreateTitle => 'Yangi atribut';

  @override
  String get catalogListingAttributeEditTitle => 'Atributni tahrirlash';

  @override
  String get catalogListingAttributeKeyLabel => 'Atribut kaliti';

  @override
  String get catalogListingAttributeKeyHint =>
      'Kichik harflar, raqamlar va pastki chiziq.';

  @override
  String get catalogListingAttributeKeyRequired => 'Atribut kalitini kiriting.';

  @override
  String get catalogListingAttributeKeyInvalid => 'Kalit formati noto‘g‘ri.';

  @override
  String get catalogListingAttributeValueKindLabel => 'Qiymat turi';

  @override
  String get catalogListingAttributeTextValueLabel => 'Matn qiymati';

  @override
  String get catalogListingAttributeNumberValueLabel => 'Raqam qiymati';

  @override
  String get catalogListingAttributeChoiceValueLabel => 'Tanlov qiymati';

  @override
  String get catalogListingAttributeSaveSuccess =>
      'Atribut sessiya uchun saqlandi.';

  @override
  String get catalogListingAttributeSaveFailed => 'Atributni saqlab bo‘lmadi.';

  @override
  String get catalogListingAttributeInvalidInput =>
      'Kalit, nom va qiymatni tekshiring.';

  @override
  String get catalogListingAttributeDuplicateKey =>
      'Bu kalit ushbu pozitsiyada allaqachon mavjud.';

  @override
  String get catalogListingAttributeDeleteTitle => 'Atributni olib tashlash?';

  @override
  String get catalogListingAttributeDeleteBody =>
      'Atribut sessiya preview’dan olib tashlanadi.';

  @override
  String get catalogListingAttributeDeleteConfirm => 'Olib tashlash';

  @override
  String get catalogListingAttributeDeleteFailed =>
      'Atributni olib tashlab bo‘lmadi.';

  @override
  String get catalogInventorySectionTitle => 'Mahsulot ombori (preview)';

  @override
  String get catalogInventorySectionBody =>
      'Katalog mahsulotlari uchun filial bo‘yicha on-hand va reserved miqdorlar. Faqat demo — jonli omborga ulanmagan.';

  @override
  String get catalogInventoryListTitle => 'Ombor';

  @override
  String get catalogInventoryDemoDisclaimer =>
      'Demo ma’lumot — jonli omborga ulanmagan. O‘zgarishlar faqat sessiya preview’ida qoladi.';

  @override
  String get catalogInventoryBranchFilter => 'Filial';

  @override
  String get catalogInventoryAllBranches => 'Barcha filiallar';

  @override
  String get catalogInventoryAvailabilityFilter => 'Mavjudlik';

  @override
  String get catalogInventoryAllAvailability => 'Barcha holatlar';

  @override
  String get catalogInventoryEmptyBody =>
      'Filtrlarga mos ombor qatorlari yo‘q.';

  @override
  String get catalogInventoryLoadFailed =>
      'Preview sessiyasi uchun omborni yuklab bo‘lmadi.';

  @override
  String get catalogInventoryRetryAction => 'Qayta urinish';

  @override
  String catalogInventoryVariantLabel(String name) {
    return 'Variant: $name';
  }

  @override
  String catalogInventoryBranchLabel(String name) {
    return 'Filial: $name';
  }

  @override
  String catalogInventoryOnHandLabel(int qty) {
    return 'Qo‘lda: $qty';
  }

  @override
  String catalogInventoryReservedLabel(int qty) {
    return 'Band: $qty';
  }

  @override
  String catalogInventoryAvailableLabel(int qty) {
    return 'Mavjud: $qty';
  }

  @override
  String catalogInventoryLowStockThresholdLabel(int qty) {
    return 'Kam qoldiq: $qty';
  }

  @override
  String get catalogInventoryAvailabilityInStock => 'Yetarli';

  @override
  String get catalogInventoryAvailabilityLowStock => 'Kam qoldiq';

  @override
  String get catalogInventoryAvailabilityOutOfStock => 'Tugagan';

  @override
  String get catalogInventoryAvailabilityUnavailable => 'Mavjud emas';

  @override
  String get catalogInventoryAdjustAction => 'Miqdorni o‘zgartirish';

  @override
  String get catalogInventoryMarkUnavailableAction =>
      'Mavjud emas deb belgilash';

  @override
  String get catalogInventoryMarkAvailableAction => 'Mavjud deb belgilash';

  @override
  String get catalogInventoryShowHistoryAction => 'Tarixni ko‘rsatish';

  @override
  String get catalogInventoryHideHistoryAction => 'Tarixni yashirish';

  @override
  String get catalogInventoryHistoryEmpty =>
      'Bu preview sessiyada hali o‘zgarishlar yo‘q.';

  @override
  String catalogInventoryHistoryLine(
    int delta,
    int before,
    int after,
    String reason,
  ) {
    return 'Δ $delta · qo‘lda $before → $after · $reason';
  }

  @override
  String get catalogInventoryAdjustTitle => 'Ombor tuzatishi';

  @override
  String get catalogInventoryAdjustKindLabel => 'Tuzatish turi';

  @override
  String get catalogInventoryAdjustKindOnHand => 'On-hand miqdori';

  @override
  String get catalogInventoryAdjustKindReserved => 'Band miqdori';

  @override
  String get catalogInventoryAdjustDeltaLabel => 'O‘zgarish (+/−)';

  @override
  String get catalogInventoryAdjustDeltaHint =>
      'Kamaytirish uchun manfiy son kiriting.';

  @override
  String get catalogInventoryAdjustReasonLabel => 'Sabab';

  @override
  String get catalogInventoryAdjustConfirmAction => 'Qo‘llash';

  @override
  String get catalogInventoryAdjustReasonRequired => 'Qisqa sabab kiriting.';

  @override
  String get catalogInventoryAdjustDeltaZero =>
      'Noldan farqli o‘zgarish kiriting.';

  @override
  String get catalogInventoryAdjustDeltaInvalid => 'Butun son kiriting.';

  @override
  String get catalogInventoryAdjustInvalidQuantities =>
      'Bu o‘zgarish miqdorlarni noto‘g‘ri qiladi.';

  @override
  String get catalogInventoryAdjustSaveFailed => 'Tuzatishni qo‘llab bo‘lmadi.';

  @override
  String get catalogInventoryAdjustSuccess =>
      'Ombor preview sessiyasida yangilandi.';

  @override
  String get catalogInventoryReservationsNavAction => 'Band qilishlar';

  @override
  String get catalogInventoryReservationsTitle => 'Ombor band qilishlari';

  @override
  String get catalogInventoryReservationDemoDisclaimer =>
      'Faqat demo band qilish — jonli checkout yoki omborga ulanmagan.';

  @override
  String get catalogInventoryReservationCreateAction => 'Band qilish';

  @override
  String get catalogInventoryReservationCreateTitle => 'Demo band qilish';

  @override
  String get catalogInventoryReservationCreateConfirm => 'Band qilish';

  @override
  String get catalogInventoryReservationCreateSuccess =>
      'Band qilish preview sessiyasida yaratildi.';

  @override
  String get catalogInventoryReservationItemLabel => 'Ombor qatori';

  @override
  String get catalogInventoryReservationItemRequired =>
      'Ombor qatorini tanlang.';

  @override
  String get catalogInventoryReservationQuantityField => 'Miqdor';

  @override
  String catalogInventoryReservationQuantityLabel(int qty) {
    return 'Miqdor: $qty';
  }

  @override
  String get catalogInventoryReservationQuantityInvalid =>
      'Musbat miqdor kiriting.';

  @override
  String get catalogInventoryReservationExpiryMinutesField =>
      'Muddati (daqiqa)';

  @override
  String get catalogInventoryReservationExpiryInvalid =>
      'Muddat kelajakda bo‘lishi kerak.';

  @override
  String get catalogInventoryReservationInsufficientStock =>
      'Mavjud zaxira yetarli emas.';

  @override
  String get catalogInventoryReservationItemUnavailable =>
      'Bu qator mavjud emas deb belgilangan.';

  @override
  String get catalogInventoryReservationSaveFailed =>
      'Band qilishni saqlab bo‘lmadi.';

  @override
  String get catalogInventoryReservationEmpty =>
      'Preview sessiyada band qilishlar yo‘q.';

  @override
  String get catalogInventoryReservationStatusFilter => 'Holat';

  @override
  String get catalogInventoryReservationAllStatuses => 'Barcha holatlar';

  @override
  String get catalogInventoryReservationStatusReserved => 'Band';

  @override
  String get catalogInventoryReservationStatusConfirmed => 'Tasdiqlangan';

  @override
  String get catalogInventoryReservationStatusReleased => 'Bo‘shatilgan';

  @override
  String get catalogInventoryReservationStatusExpired => 'Muddati o‘tgan';

  @override
  String catalogInventoryReservationCreatedLabel(String date) {
    return 'Yaratilgan: $date';
  }

  @override
  String catalogInventoryReservationExpiresLabel(String date) {
    return 'Tugaydi: $date';
  }

  @override
  String get catalogInventoryReservationReleaseAction => 'Bo‘shatish';

  @override
  String get catalogInventoryReservationConfirmAction => 'Sotuvni tasdiqlash';

  @override
  String get catalogInventoryReservationExpireAction => 'Muddati o‘tish';

  @override
  String get catalogInventoryReservationExpireAllDue =>
      'Muddati o‘tganlarni yopish';

  @override
  String catalogInventoryReservationExpireAllResult(int count) {
    return 'Muddati o‘tgan band qilishlar: $count.';
  }

  @override
  String get catalogInventoryReservationReleaseSuccess =>
      'Band qilish bo‘shatildi.';

  @override
  String get catalogInventoryReservationConfirmSuccess =>
      'Band qilish demo sotuv sifatida tasdiqlandi.';

  @override
  String get catalogInventoryReservationExpireSuccess =>
      'Band qilish muddati o‘tdi.';

  @override
  String get catalogInventoryReservationHistoryEmpty =>
      'Lifecycle hodisalari yo‘q.';

  @override
  String catalogInventoryReservationHistoryLine(
    String action,
    String fromStatus,
    String toStatus,
    int quantity,
  ) {
    return '$action: $fromStatus → $toStatus · miqdor $quantity';
  }

  @override
  String get catalogInventoryReservationReconcileAction => 'Audit';

  @override
  String get catalogInventoryReservationReconcileTitle =>
      'Reserved audit (demo)';

  @override
  String get catalogInventoryReservationReconcileDemoNote =>
      'Faol band qilishlar inventory reserved bilan solishtiriladi. Stock o‘zgarmaydi.';

  @override
  String get catalogInventoryReservationReconcileClean =>
      'Nomuvofiqlik topilmadi.';

  @override
  String catalogInventoryReservationReconcileLine(
    String itemId,
    int expected,
    int actual,
  ) {
    return '$itemId: kutilgan $expected, haqiqiy $actual';
  }

  @override
  String get catalogResourceSectionTitle => 'Resurs sig‘imi (preview)';

  @override
  String get catalogResourceSectionBody =>
      'Uskuna, xodim va xizmat sig‘imi — mahsulot stock’dan alohida.';

  @override
  String get catalogResourceListTitle => 'Resurslar';

  @override
  String get catalogResourceDemoDisclaimer =>
      'Demo resurs sig‘imi — jonli bron bilan bog‘lanmagan.';

  @override
  String get catalogResourceAddAction => 'Resurs qo‘shish';

  @override
  String get catalogResourceEmptyBody => 'Filtrlarga mos resurs yo‘q.';

  @override
  String get catalogResourceBranchFilter => 'Filial';

  @override
  String get catalogResourceAllBranches => 'Barcha filiallar';

  @override
  String get catalogResourceTypeFilter => 'Resurs turi';

  @override
  String get catalogResourceAllTypes => 'Barcha turlar';

  @override
  String get catalogResourceStatusFilter => 'Holat';

  @override
  String get catalogResourceAllStatuses => 'Barcha holatlar';

  @override
  String get catalogResourceTypeEquipment => 'Uskuna';

  @override
  String get catalogResourceTypeStaff => 'Xodim';

  @override
  String get catalogResourceTypeServiceCapacity => 'Xizmat sig‘imi';

  @override
  String get catalogResourceStatusActive => 'Faol';

  @override
  String get catalogResourceStatusUnavailable => 'Mavjud emas';

  @override
  String get catalogResourceStatusArchived => 'Arxiv';

  @override
  String catalogResourceTotalLabel(int qty) {
    return 'Jami sig‘im: $qty';
  }

  @override
  String catalogResourceAllocatedLabel(int qty) {
    return 'Allocated (demo): $qty';
  }

  @override
  String catalogResourceAvailableLabel(int qty) {
    return 'Mavjud: $qty';
  }

  @override
  String catalogResourceUnitLabel(String unit) {
    return 'Birlik: $unit';
  }

  @override
  String get catalogResourceEditAction => 'Tahrirlash';

  @override
  String get catalogResourceChangeCapacityAction => 'Sig‘imni o‘zgartirish';

  @override
  String get catalogResourceMarkUnavailableAction => 'Mavjud emas';

  @override
  String get catalogResourceMarkActiveAction => 'Faol qilish';

  @override
  String get catalogResourceArchiveAction => 'Arxivlash';

  @override
  String get catalogResourceHistoryEmpty => 'Sig‘im o‘zgarishlari yo‘q.';

  @override
  String catalogResourceHistoryLine(int before, int after, String reason) {
    return 'Jami $before → $after · $reason';
  }

  @override
  String get catalogResourceCreateTitle => 'Yangi resurs';

  @override
  String get catalogResourceEditTitle => 'Resursni tahrirlash';

  @override
  String get catalogResourceNameField => 'Nom (EN preview)';

  @override
  String get catalogResourceUnitField => 'Sig‘im birligi';

  @override
  String get catalogResourceTotalField => 'Jami sig‘im';

  @override
  String get catalogResourceSaveAction => 'Saqlash';

  @override
  String get catalogResourceSaveSuccess =>
      'Resurs preview sessiyasida saqlandi.';

  @override
  String get catalogResourceSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get catalogResourceBranchRequired => 'Filialni tanlang.';

  @override
  String get catalogResourceCapacityInvalid => 'To‘g‘ri sig‘im kiriting.';

  @override
  String get catalogResourceBelowAllocated =>
      'Jami sig‘im demo allocated dan kichik bo‘lmasin.';

  @override
  String get catalogResourceChangeCapacityTitle => 'Jami sig‘imni o‘zgartirish';

  @override
  String get catalogResourceReasonField => 'Sabab';

  @override
  String get catalogResourceReasonRequired => 'Sabab kiriting.';

  @override
  String get catalogResourceNoCapacityChange => 'Boshqa sig‘im kiriting.';

  @override
  String catalogResourceAllocatedHint(int qty) {
    return 'Demo allocated: $qty (faqat o‘qish).';
  }

  @override
  String get catalogResourceCapacityChangeSuccess =>
      'Sig‘im preview sessiyasida yangilandi.';

  @override
  String get catalogPricingSectionTitle => 'Asosiy narxlar (preview)';

  @override
  String get catalogPricingSectionBody =>
      'Filial va muddat bo‘yicha narx qoidalari. Illustrative demo — checkout emas.';

  @override
  String get catalogPricingListTitle => 'Narxlar';

  @override
  String get catalogPricingDemoDisclaimer =>
      'Illustrative demo prices — not connected to live checkout.';

  @override
  String get catalogPricingAddAction => 'Narx qoidasi qo‘shish';

  @override
  String get catalogPricingEmptyBody => 'Filtrlarga mos narx yo‘q.';

  @override
  String get catalogPricingBranchFilter => 'Filial';

  @override
  String get catalogPricingAllBranches => 'Barcha filiallar';

  @override
  String get catalogPricingKindFilter => 'Listing turi';

  @override
  String get catalogPricingAllKinds => 'Barcha turlar';

  @override
  String get catalogPricingKindProduct => 'Mahsulot';

  @override
  String get catalogPricingKindService => 'Xizmat';

  @override
  String get catalogPricingStatusFilter => 'Holat';

  @override
  String get catalogPricingAllStatuses => 'Barcha holatlar';

  @override
  String get catalogPricingStatusDraft => 'Qoralama';

  @override
  String get catalogPricingStatusActive => 'Faol';

  @override
  String get catalogPricingStatusArchived => 'Arxiv';

  @override
  String catalogPricingVariantLabel(String name) {
    return 'Variant: $name';
  }

  @override
  String catalogPricingBranchLabel(String name) {
    return 'Filial: $name';
  }

  @override
  String catalogPricingAmountLabel(String amount) {
    return 'Miqdor: $amount';
  }

  @override
  String catalogPricingEffectiveIntervalLabel(String from, String until) {
    return 'Amal qilish: $from → $until';
  }

  @override
  String get catalogPricingOpenEnded => 'cheksiz';

  @override
  String catalogPricingRevisionLabel(int revision) {
    return 'Reviziya: $revision';
  }

  @override
  String catalogPricingEffectivePreviewLine(String result) {
    return 'Preview vaqtida effective: $result';
  }

  @override
  String catalogPricingEffectiveFound(String amount) {
    return '$amount';
  }

  @override
  String get catalogPricingEffectiveNotFound => 'Mos faol narx yo‘q';

  @override
  String get catalogPricingEffectiveAmbiguous =>
      'Noaniq — bir nechta faol narx';

  @override
  String get catalogPricingEditAction => 'Qoralamani tahrirlash';

  @override
  String get catalogPricingActivateAction => 'Faollashtirish';

  @override
  String get catalogPricingArchiveAction => 'Arxivlash';

  @override
  String get catalogPricingShowHistoryAction => 'Tarixni ko‘rish';

  @override
  String get catalogPricingHideHistoryAction => 'Tarixni yopish';

  @override
  String get catalogPricingHistoryEmpty => 'Tarix hali yo‘q.';

  @override
  String catalogPricingHistoryLine(String action, String before, String after) {
    return '$action: $before → $after';
  }

  @override
  String get catalogPricingPreviewTitle => 'Effective narx preview';

  @override
  String get catalogPricingPreviewBody => 'Demo as-of sanasini tanlang.';

  @override
  String catalogPricingPreviewAsOfLabel(String date) {
    return 'As of: $date';
  }

  @override
  String get catalogPricingPreviewHint => 'Variant narxi base listing ustun.';

  @override
  String get catalogPricingCreateTitle => 'Yangi narx qoidasi';

  @override
  String get catalogPricingEditTitle => 'Qoralama narx';

  @override
  String get catalogPricingVariantOptional => 'Variant (ixtiyoriy)';

  @override
  String get catalogPricingBaseListingPrice => 'Asosiy listing';

  @override
  String get catalogPricingAmountField => 'Miqdor (butun UZS so‘m)';

  @override
  String get catalogPricingEffectiveFromField =>
      'Effective from (YYYY-MM-DD UTC)';

  @override
  String get catalogPricingEffectiveUntilField => 'Effective until (ixtiyoriy)';

  @override
  String get catalogPricingCurrencyHint =>
      'Valyuta: UZS (butun so‘m, kasrsiz).';

  @override
  String get catalogPricingCancelAction => 'Bekor qilish';

  @override
  String get catalogPricingSaveAction => 'Saqlash';

  @override
  String get catalogPricingScopeRequired => 'Filial va listing tanlang.';

  @override
  String get catalogPricingAmountInvalid => 'Noto‘g‘ri miqdor.';

  @override
  String get catalogPricingDateInvalid => 'Sana: YYYY-MM-DD.';

  @override
  String get catalogPricingActiveImmutable =>
      'Faol narxni jimgina o‘zgartirib bo‘lmaydi — revision yarating.';

  @override
  String get catalogPricingSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get catalogPricingEffectiveRangeInvalid =>
      'Until from dan keyin bo‘lishi kerak.';

  @override
  String get catalogPricingActivateOverlapError =>
      'Boshqa faol interval bilan to‘qnashadi.';

  @override
  String get catalogDiscountSectionTitle => 'Chegirmalar (preview)';

  @override
  String get catalogDiscountSectionBody =>
      'Illustrative discount rules — checkout emas.';

  @override
  String get catalogDiscountListTitle => 'Chegirmalar';

  @override
  String get catalogDiscountDemoDisclaimer =>
      'Illustrative discounts only — not connected to live checkout.';

  @override
  String get catalogDiscountAddAction => 'Chegirma qoidasi';

  @override
  String get catalogDiscountEmptyBody => 'Filtrlarga mos qoida yo‘q.';

  @override
  String get catalogDiscountBranchFilter => 'Filial';

  @override
  String get catalogDiscountAllBranches => 'Barcha filiallar';

  @override
  String get catalogDiscountScopeFilter => 'Target scope';

  @override
  String get catalogDiscountAllScopes => 'Barcha scope';

  @override
  String get catalogDiscountScopeBusinessWide => 'Business-wide';

  @override
  String get catalogDiscountScopeProduct => 'Mahsulot';

  @override
  String get catalogDiscountScopeService => 'Xizmat';

  @override
  String get catalogDiscountStatusFilter => 'Holat';

  @override
  String get catalogDiscountAllStatuses => 'Barcha holatlar';

  @override
  String get catalogDiscountTypeFilter => 'Chegirma turi';

  @override
  String get catalogDiscountTypePercentage => 'Foiz';

  @override
  String get catalogDiscountTypeFixed => 'Fixed UZS';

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
    return 'Min savat: $amount';
  }

  @override
  String catalogDiscountPriorityLabel(int priority) {
    return 'Priority: $priority';
  }

  @override
  String get catalogDiscountEditAction => 'Qoralama';

  @override
  String get catalogDiscountActivateAction => 'Faollashtirish';

  @override
  String get catalogDiscountArchiveAction => 'Arxiv';

  @override
  String get catalogDiscountShowHistoryAction => 'Tarix';

  @override
  String get catalogDiscountHideHistoryAction => 'Yopish';

  @override
  String get catalogDiscountHistoryEmpty => 'Tarix yo‘q.';

  @override
  String catalogDiscountHistoryLine(
    String action,
    String before,
    String after,
  ) {
    return '$action: rev $before → $after';
  }

  @override
  String get catalogDiscountPreviewTitle => 'Chegirmadan keyin preview';

  @override
  String get catalogDiscountPreviewListingKind => 'Listing turi';

  @override
  String get catalogDiscountPreviewListing => 'Listing';

  @override
  String get catalogDiscountPreviewSubtotal => 'Subtotal (ixtiyoriy)';

  @override
  String get catalogDiscountPreviewNoBasePrice => 'Base narx yo‘q.';

  @override
  String get catalogDiscountPreviewNoDiscount => 'Preview hisoblanmadi.';

  @override
  String catalogDiscountPreviewApplied(
    String base,
    String discount,
    String finalAmount,
  ) {
    return 'Base $base · −$discount · final $finalAmount';
  }

  @override
  String get catalogDiscountPreviewNotApplied => 'Mos chegirma yo‘q.';

  @override
  String get catalogDiscountPreviewAmbiguous => 'Priority noaniq.';

  @override
  String get catalogDiscountCreateTitle => 'Yangi chegirma';

  @override
  String get catalogDiscountEditTitle => 'Qoralama';

  @override
  String get catalogDiscountBasisPointsField => 'Basis points';

  @override
  String get catalogDiscountFixedAmountField => 'Fixed UZS';

  @override
  String get catalogDiscountMinBasketField => 'Min savat';

  @override
  String get catalogDiscountPriorityField => 'Priority';

  @override
  String get catalogDiscountScopeRequired => 'Filial/target tanlang.';

  @override
  String get catalogDiscountValueInvalid => 'Noto‘g‘ri qiymat.';

  @override
  String get catalogDiscountActiveImmutable =>
      'Faol qoida jimgina o‘zgarmaydi.';

  @override
  String get catalogDiscountSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get catalogDiscountActivateOverlapError =>
      'Faol interval to‘qnashadi.';

  @override
  String get catalogPromoSectionTitle => 'Promo-kodlar (preview)';

  @override
  String get catalogPromoSectionBody =>
      'Illustrative promo-kodlar — checkout emas.';

  @override
  String get catalogPromoListTitle => 'Promo-kodlar';

  @override
  String get catalogPromoDemoDisclaimer =>
      'Promo-code preview only — no live redemption or checkout.';

  @override
  String get catalogPromoAddAction => 'Promo-kod qo‘shish';

  @override
  String get catalogPromoEmptyBody => 'Filtrlarga mos promo-kod yo‘q.';

  @override
  String get catalogPromoBranchFilter => 'Filial';

  @override
  String get catalogPromoAllBranches => 'Barcha filiallar';

  @override
  String get catalogPromoStatusFilter => 'Holat';

  @override
  String get catalogPromoAllStatuses => 'Barcha holatlar';

  @override
  String get catalogPromoPreviewTitle => 'Eligibility preview';

  @override
  String get catalogPromoPreviewCode => 'Promo-kod';

  @override
  String get catalogPromoPreviewCustomer => 'Demo mijoz reference (ixtiyoriy)';

  @override
  String catalogPromoPreviewApplied(
    String base,
    String discount,
    String finalAmount,
  ) {
    return 'Base $base · −$discount · final $finalAmount';
  }

  @override
  String catalogPromoUsageSnapshotLine(int total, int customer) {
    return 'Foydalanish: $total jami · $customer mijoz';
  }

  @override
  String catalogPromoLinkedDiscountLabel(String id) {
    return 'Chegirma: $id';
  }

  @override
  String catalogPromoMaxTotalUsesLabel(int count) {
    return 'Max jami: $count';
  }

  @override
  String catalogPromoMaxCustomerUsesLabel(int count) {
    return 'Max mijoz: $count';
  }

  @override
  String get catalogPromoEditAction => 'Qoralama';

  @override
  String get catalogPromoActivateAction => 'Faollashtirish';

  @override
  String get catalogPromoArchiveAction => 'Arxiv';

  @override
  String get catalogPromoShowHistoryAction => 'Tarix';

  @override
  String get catalogPromoShowUsageAction => 'Foydalanish';

  @override
  String catalogPromoUsageLine(String customer, String redemption) {
    return '$customer · $redemption';
  }

  @override
  String get catalogPromoCreateTitle => 'Yangi promo-kod';

  @override
  String get catalogPromoEditTitle => 'Qoralama';

  @override
  String get catalogPromoCodeField => 'Kod';

  @override
  String get catalogPromoMinBasketField => 'Min savat';

  @override
  String get catalogPromoMaxTotalUsesField => 'Max jami foydalanish';

  @override
  String get catalogPromoMaxCustomerUsesField => 'Max mijoz foydalanishi';

  @override
  String get catalogPromoActivateDiscountError =>
      'Bog‘langan chegirma mos emas.';

  @override
  String get catalogPromoSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get catalogPromoActiveImmutable => 'Faol promo jimgina o‘zgarmaydi.';

  @override
  String get catalogPromoEligibilityEligible => 'Mos — chegirma qo‘llanadi.';

  @override
  String get catalogPromoEligibilityInvalidCode => 'Noto‘g‘ri kod.';

  @override
  String get catalogPromoEligibilityInactive => 'Faol emas.';

  @override
  String get catalogPromoEligibilityNotYetValid => 'Hali amal qilmaydi.';

  @override
  String get catalogPromoEligibilityExpired => 'Muddati tugagan.';

  @override
  String get catalogPromoEligibilityScopeMismatch => 'Scope mos emas.';

  @override
  String get catalogPromoEligibilityDiscountUnavailable =>
      'Chegirma mavjud emas.';

  @override
  String get catalogPromoEligibilityMinimumBasket => 'Min savat bajarilmagan.';

  @override
  String get catalogPromoEligibilityTotalLimit => 'Jami limit to‘lgan.';

  @override
  String get catalogPromoEligibilityCustomerLimit => 'Mijoz limiti to‘lgan.';

  @override
  String get catalogPromoEligibilityNoApplicableDiscount =>
      'Chegirma listingga mos emas.';

  @override
  String get catalogPromoEligibilityBasePriceRequired => 'Base narx kerak.';

  @override
  String get catalogCommercialFeeSectionTitle => 'Commercial fee (preview)';

  @override
  String get catalogCommercialFeeSectionBody =>
      'Illustrative fee qoidalari — settlement emas.';

  @override
  String get catalogCommercialFeeListTitle => 'Commercial fee';

  @override
  String get catalogCommercialFeeDemoDisclaimer =>
      'Illustrative commercial fees only — not connected to live checkout or settlement.';

  @override
  String get catalogCommercialFeeAddAction => 'Fee qoidasi';

  @override
  String get catalogCommercialFeeEmptyBody => 'Qoida yo‘q.';

  @override
  String get catalogCommercialFeeTypeFilter => 'Fee turi';

  @override
  String get catalogCommercialFeeAllTypes => 'Barcha turlar';

  @override
  String get catalogCommercialFeeStatusFilter => 'Holat';

  @override
  String get catalogCommercialFeeAllStatuses => 'Barcha holatlar';

  @override
  String get catalogCommercialFeeBranchFilter => 'Filial';

  @override
  String get catalogCommercialFeeAllBranches => 'Barcha filiallar';

  @override
  String get catalogCommercialFeeTypePlatform => 'Platform fee';

  @override
  String get catalogCommercialFeeTypeService => 'Service fee';

  @override
  String get catalogCommercialFeeTypeDelivery => 'Delivery fee';

  @override
  String get catalogCommercialFeeTypeCommission => 'Commission';

  @override
  String get catalogCommercialFeeBearerCustomer => 'Mijoz';

  @override
  String get catalogCommercialFeeBearerBusiness => 'Business';

  @override
  String get catalogCommercialFeeBearerPlatform => 'Platform accounting';

  @override
  String get catalogCommercialFeeCalcFixed => 'Fixed UZS';

  @override
  String get catalogCommercialFeeCalcPercent => 'Foiz';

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
  String get catalogCommercialFeeEditAction => 'Qoralama';

  @override
  String get catalogCommercialFeeActivateAction => 'Faollashtirish';

  @override
  String get catalogCommercialFeeArchiveAction => 'Arxiv';

  @override
  String get catalogCommercialFeeShowHistoryAction => 'Tarix';

  @override
  String get catalogCommercialFeeHideHistoryAction => 'Yopish';

  @override
  String get catalogCommercialFeePreviewTitle => 'Fee preview';

  @override
  String get catalogCommercialFeePreviewListingBase => 'Listing base';

  @override
  String get catalogCommercialFeePreviewService => 'Service amount';

  @override
  String get catalogCommercialFeePreviewDelivery => 'Delivery basis';

  @override
  String get catalogCommercialFeePreviewCommission => 'Commission basis';

  @override
  String catalogCommercialFeePreviewLine(
    String type,
    String bearer,
    String basis,
    String fee,
  ) {
    return '$type · $bearer · $basis · $fee';
  }

  @override
  String catalogCommercialFeePreviewBasisMissing(String type, String bearer) {
    return '$type ($bearer): basis yo‘q';
  }

  @override
  String catalogCommercialFeePreviewAmbiguous(String types) {
    return 'Noaniq: $types';
  }

  @override
  String catalogCommercialFeePreviewTotal(String amount) {
    return 'Jami: $amount';
  }

  @override
  String get catalogCommercialFeeCreateTitle => 'Yangi fee';

  @override
  String get catalogCommercialFeeEditTitle => 'Qoralama';

  @override
  String get catalogCommercialFeeFixedField => 'Fixed UZS';

  @override
  String get catalogCommercialFeeBasisPointsField => 'Basis points';

  @override
  String get catalogCommercialFeePriorityField => 'Priority';

  @override
  String get catalogCommercialFeeSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get catalogCommercialFeeActiveImmutable =>
      'Faol qoida jimgina o‘zgarmaydi.';

  @override
  String get catalogCommercialFeeActivateOverlapError =>
      'Faol interval to‘qnashadi.';

  @override
  String get businessCenterFulfillmentTitle => 'Fulfillment sozlamalari';

  @override
  String get businessCenterFulfillmentBody =>
      'Delivery, pickup, joyida xizmat (preview).';

  @override
  String get businessFulfillmentListTitle => 'Fulfillment';

  @override
  String get businessFulfillmentDemoDisclaimer =>
      'Demo fulfillment settings — not connected to live orders or delivery.';

  @override
  String get businessFulfillmentAddAction => 'Konfiguratsiya qo‘shish';

  @override
  String get businessFulfillmentEmptyBody => 'Konfiguratsiya yo‘q.';

  @override
  String get businessFulfillmentBranchFilter => 'Filial';

  @override
  String get businessFulfillmentAllBranches => 'Barcha filiallar';

  @override
  String get businessFulfillmentTypeFilter => 'Fulfillment turi';

  @override
  String get businessFulfillmentAllTypes => 'Barcha turlar';

  @override
  String get businessFulfillmentStatusFilter => 'Holat';

  @override
  String get businessFulfillmentAllStatuses => 'Barcha holatlar';

  @override
  String get businessFulfillmentTypeDelivery => 'Delivery';

  @override
  String get businessFulfillmentTypePickup => 'Pickup';

  @override
  String get businessFulfillmentTypeServiceAtLocation => 'Joyida xizmat';

  @override
  String get businessFulfillmentScopeBusinessWide => 'Business-wide';

  @override
  String get businessFulfillmentScopeProduct => 'Mahsulot';

  @override
  String get businessFulfillmentScopeService => 'Xizmat';

  @override
  String businessFulfillmentTypesLabel(String modes) {
    return 'Rejimlar: $modes';
  }

  @override
  String get businessFulfillmentPreviewTitle => 'Preview';

  @override
  String get businessFulfillmentPreviewEmpty => 'Tanlanmagan';

  @override
  String businessFulfillmentPreviewSelected(String modes) {
    return 'Qo‘llab-quvvatlanadi: $modes';
  }

  @override
  String get businessFulfillmentEditAction => 'Qoralama';

  @override
  String get businessFulfillmentActivateAction => 'Faollashtirish';

  @override
  String get businessFulfillmentArchiveAction => 'Arxiv';

  @override
  String get businessFulfillmentShowHistoryAction => 'Tarix';

  @override
  String get businessFulfillmentHideHistoryAction => 'Yopish';

  @override
  String get businessFulfillmentCreateTitle => 'Yangi konfiguratsiya';

  @override
  String get businessFulfillmentEditTitle => 'Qoralama';

  @override
  String get businessFulfillmentListingIdField => 'Listing ID';

  @override
  String get businessFulfillmentTypesField => 'Fulfillment rejimlari';

  @override
  String get businessFulfillmentSaveFailed => 'Saqlab bo‘lmadi.';

  @override
  String get businessFulfillmentActivateConflictError =>
      'Faol konfiguratsiya to‘qnashadi.';

  @override
  String get businessFulfillmentSelectAtLeastOneType =>
      'Kamida bitta rejim tanlang.';

  @override
  String get businessFulfillmentDeliveryTasksLink => 'Delivery task’lar';

  @override
  String get businessFulfillmentDeliveryTasksBody =>
      'Demo delivery task lifecycle (buyurtma holatidan alohida).';

  @override
  String get businessDeliveryTaskListTitle => 'Delivery task’lar';

  @override
  String get businessDeliveryTaskDemoDisclaimer =>
      'Demo delivery tasks only — not connected to live orders, couriers or tracking.';

  @override
  String get businessDeliveryTaskEmptyBody =>
      'Filter bo‘yicha delivery task topilmadi.';

  @override
  String get businessDeliveryTaskBranchFilter => 'Filial';

  @override
  String get businessDeliveryTaskAllBranches => 'Barcha filiallar';

  @override
  String get businessDeliveryTaskStatusFilter => 'Holat';

  @override
  String get businessDeliveryTaskAllStatuses => 'Barcha holatlar';

  @override
  String get businessDeliveryTaskStatusCreated => 'Yaratilgan';

  @override
  String get businessDeliveryTaskStatusReadyForPickup => 'Pickup uchun tayyor';

  @override
  String get businessDeliveryTaskStatusAssigned => 'Tayinlangan (demo)';

  @override
  String get businessDeliveryTaskStatusPickedUp => 'Olib ketilgan';

  @override
  String get businessDeliveryTaskStatusInTransit => 'Yo‘lda';

  @override
  String get businessDeliveryTaskStatusDelivered => 'Yetkazilgan';

  @override
  String get businessDeliveryTaskStatusFailed => 'Muvaffaqiyatsiz';

  @override
  String get businessDeliveryTaskStatusCancelled => 'Bekor qilingan';

  @override
  String businessDeliveryTaskBranchLabel(String name) {
    return 'Filial: $name';
  }

  @override
  String businessDeliveryTaskStatusLine(String status) {
    return 'Holat: $status';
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
    return 'Demo tayinlash: $ref';
  }

  @override
  String businessDeliveryTaskFailureLine(String reason) {
    return 'Sabab: $reason';
  }

  @override
  String businessDeliveryTaskUpdatedAt(String timestamp) {
    return 'Yangilangan: $timestamp';
  }

  @override
  String get businessDeliveryTaskActionReadyForPickup => 'Pickup uchun tayyor';

  @override
  String get businessDeliveryTaskActionAssignDemo => 'Tayinlash (demo)';

  @override
  String get businessDeliveryTaskActionConfirmPickup => 'Pickup tasdiqlash';

  @override
  String get businessDeliveryTaskActionMarkInTransit => 'Yo‘lda deb belgilash';

  @override
  String get businessDeliveryTaskActionMarkDelivered => 'Yetkazildi';

  @override
  String get businessDeliveryTaskActionMarkFailed => 'Muvaffaqiyatsiz';

  @override
  String get businessDeliveryTaskActionCancel => 'Bekor qilish';

  @override
  String get businessDeliveryTaskShowHistoryAction => 'Tarix';

  @override
  String get businessDeliveryTaskHideHistoryAction => 'Yopish';

  @override
  String businessDeliveryTaskHistoryLine(
    String from,
    String to,
    String timestamp,
  ) {
    return '$from → $to · $timestamp';
  }

  @override
  String get businessDeliveryTaskFailureDialogTitle =>
      'Muvaffaqiyatsizlik sababi';

  @override
  String get businessDeliveryTaskFailureReasonLabel => 'Sabab (faqat demo)';

  @override
  String get businessDeliveryTaskFailureDialogCancel => 'Bekor';

  @override
  String get businessDeliveryTaskFailureDialogConfirm => 'Tasdiqlash';

  @override
  String get businessDeliveryTaskFailureReasonInvalid => 'Sabab kiriting.';

  @override
  String get businessDeliveryTaskTransitionInvalid =>
      'Bu holat o‘tishi ruxsat etilmagan.';

  @override
  String get businessDeliveryTaskTransitionSaveError =>
      'Saqlab bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get businessDeliveryExceptionDemoDisclaimer =>
      'Demo delivery exception — task failed holati bilan bir xil emas.';

  @override
  String get businessDeliveryProofDemoDisclaimer =>
      'Demo proof only — no real photo upload, OTP verification or signature storage.';

  @override
  String get businessDeliveryExceptionSectionTitle => 'Delivery exception’lar';

  @override
  String get businessDeliveryProofSectionTitle => 'Proof of delivery';

  @override
  String get businessDeliveryExceptionAddAction => 'Exception yozish';

  @override
  String get businessDeliveryProofAddAction => 'Demo proof qo‘shish';

  @override
  String get businessDeliveryExceptionEmptyForTask =>
      'Bu task uchun exception yo‘q.';

  @override
  String get businessDeliveryProofEmptyForTask => 'Bu task uchun proof yo‘q.';

  @override
  String get businessDeliveryExceptionCategoryRecipientUnavailable =>
      'Qabul qiluvchi yo‘q';

  @override
  String get businessDeliveryExceptionCategoryAddressIssue => 'Manzil muammosi';

  @override
  String get businessDeliveryExceptionCategoryAccessBlocked =>
      'Kirish bloklangan';

  @override
  String get businessDeliveryExceptionCategoryDeliveryDelayed => 'Kechikish';

  @override
  String get businessDeliveryExceptionCategoryItemIssue => 'Buyum muammosi';

  @override
  String get businessDeliveryExceptionCategoryOther => 'Boshqa';

  @override
  String get businessDeliveryExceptionStatusOpen => 'Ochiq';

  @override
  String get businessDeliveryExceptionStatusResolved => 'Hal qilindi';

  @override
  String get businessDeliveryExceptionStatusDismissed => 'Rad etildi';

  @override
  String get businessDeliveryExceptionSeverityLow => 'Past';

  @override
  String get businessDeliveryExceptionSeverityMedium => 'O‘rta';

  @override
  String get businessDeliveryExceptionSeverityHigh => 'Yuqori';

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
  String get businessDeliveryExceptionResolveAction => 'Hal qilish';

  @override
  String get businessDeliveryExceptionDismissAction => 'Yopish (dismiss)';

  @override
  String get businessDeliveryExceptionReopenAction => 'Qayta ochish';

  @override
  String get businessDeliveryProofVerifyDemoAction => 'Demo verify';

  @override
  String get businessDeliveryProofRejectDemoAction => 'Demo reject';

  @override
  String get businessDeliveryExceptionCreateTitle => 'Exception yozish';

  @override
  String get businessDeliveryExceptionReasonField => 'Sabab (demo, PII yo‘q)';

  @override
  String get businessDeliveryExceptionCategoryField => 'Kategoriya';

  @override
  String get businessDeliveryExceptionResolveTitle => 'Hal qilish';

  @override
  String get businessDeliveryExceptionResolutionField => 'Resolution note';

  @override
  String get businessDeliveryProofCreateTitle => 'Demo proof';

  @override
  String get businessDeliveryProofMethodField => 'Usul';

  @override
  String get businessDeliveryProofEvidenceField => 'Demo evidence reference';

  @override
  String get businessDeliveryProofDescriptionField => 'Tavsif';

  @override
  String get businessDeliveryProofVerifyTitle => 'Demo verification';

  @override
  String get businessDeliveryProofVerificationReasonField => 'Eslatma (demo)';

  @override
  String get businessDeliveryDialogCancel => 'Bekor';

  @override
  String get businessDeliveryDialogSave => 'Saqlash';

  @override
  String get businessDeliveryDialogConfirm => 'Tasdiqlash';

  @override
  String get businessDeliveryExceptionSaveError => 'Exception saqlanmadi.';

  @override
  String get businessDeliveryProofSaveError => 'Proof saqlanmadi.';

  @override
  String get businessDeliveryExceptionValidationError =>
      'Maydonlarni tekshiring.';

  @override
  String get businessDeliveryProofValidationError =>
      'Faqat demo reference ishlating.';

  @override
  String get businessDeliveryProofMethodPhoto => 'Photo (demo)';

  @override
  String get businessDeliveryProofMethodRecipientOtp => 'OTP (demo)';

  @override
  String get businessDeliveryProofMethodSignature => 'Signature (demo)';

  @override
  String get businessDeliveryProofMethodRecipientConfirmation => 'Confirmation';

  @override
  String get businessDeliveryProofStatusPending => 'Pending';

  @override
  String get businessDeliveryProofStatusVerified => 'Verified (demo)';

  @override
  String get businessDeliveryProofStatusRejected => 'Rejected';

  @override
  String get businessDeliveryProofStatusSuperseded => 'Superseded';

  @override
  String get businessDeliveryExceptionHistoryAction => 'Exception tarixi';

  @override
  String get businessDeliveryProofHistoryAction => 'Proof tarixi';

  @override
  String get businessCenterReviewsTitle => 'Sharhlar va baholar';

  @override
  String get businessCenterReviewsBody =>
      'Xaridorlar olgan buyurtmalari haqida nima yozgani va sizning javoblaringiz.';

  @override
  String get businessReviewListTitle => 'Sharhlar va baholar';

  @override
  String get businessReviewDemoDisclaimer =>
      'Demo reviews only — synthetic transaction evidence; no real customer reviews.';

  @override
  String get businessReviewDemoRatingNote =>
      'Demo rating — production reputation emas.';

  @override
  String get businessReviewCreateDemoAction => 'Demo review yaratish';

  @override
  String get businessReviewSummaryTitle => 'Rating summary';

  @override
  String businessReviewSummaryAverage(String average) {
    return 'O‘rtacha: $average';
  }

  @override
  String businessReviewSummaryCount(int count) {
    return 'Published: $count';
  }

  @override
  String businessReviewDistributionLine(int stars, int count) {
    return '$stars★ — $count';
  }

  @override
  String get businessReviewBranchFilter => 'Filial';

  @override
  String get businessReviewAllBranches => 'Barcha filiallar';

  @override
  String get businessReviewTargetTypeFilter => 'Target turi';

  @override
  String get businessReviewAllTargetTypes => 'Barcha turlar';

  @override
  String get businessReviewStatusFilter => 'Holat';

  @override
  String get businessReviewAllStatuses => 'Barcha holatlar';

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
  String get businessReviewStatusPendingModeration => 'Moderation kutilmoqda';

  @override
  String get businessReviewStatusPublished => 'Published';

  @override
  String get businessReviewStatusRejected => 'Rejected';

  @override
  String get businessReviewStatusHidden => 'Hidden';

  @override
  String get businessReviewEmptyBody => 'Review topilmadi.';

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
  String get businessReviewSyntheticBadge => 'Synthetic demo review.';

  @override
  String get businessReviewHistoryAction => 'Tarix';

  @override
  String businessReviewHistoryLine(String from, String to, String timestamp) {
    return '$from → $to · $timestamp';
  }

  @override
  String get businessReviewActionSubmitModeration => 'Moderationga yuborish';

  @override
  String get businessReviewActionPublish => 'Publish';

  @override
  String get businessReviewActionReject => 'Reject';

  @override
  String get businessReviewActionHide => 'Hide';

  @override
  String get businessReviewCreateDialogTitle => 'Demo review';

  @override
  String get businessReviewSyntheticEvidenceNote => 'Faqat synthetic evidence.';

  @override
  String get businessReviewTargetTypeField => 'Target turi';

  @override
  String get businessReviewTargetIdField => 'Target ID';

  @override
  String get businessReviewRatingField => 'Rating';

  @override
  String get businessReviewTitleField => 'Sarlavha';

  @override
  String get businessReviewTextField => 'Matn';

  @override
  String get businessReviewCheckEligibilityAction => 'Eligibility tekshirish';

  @override
  String get businessReviewDialogCancel => 'Bekor';

  @override
  String get businessReviewDialogSave => 'Saqlash';

  @override
  String get businessReviewDialogConfirm => 'Tasdiqlash';

  @override
  String get businessReviewSaveError => 'Saqlab bo‘lmadi.';

  @override
  String get businessReviewCreateIneligible => 'Eligible emas.';

  @override
  String get businessReviewValidationError => 'Maydonlarni tekshiring.';

  @override
  String get businessReviewModerationReasonTitle => 'Moderation eslatmasi';

  @override
  String get businessReviewModerationReasonLabel => 'Sabab';

  @override
  String get businessReviewEligibilityEligible => 'Eligible (demo).';

  @override
  String get businessReviewEligibilityEvidenceNotFound => 'Evidence topilmadi.';

  @override
  String get businessReviewEligibilityIncomplete => 'Transaction incomplete.';

  @override
  String get businessReviewEligibilityScopeMismatch => 'Scope mos emas.';

  @override
  String get businessReviewEligibilityTargetMismatch =>
      'Target/reviewer mos emas.';

  @override
  String get businessReviewEligibilityDuplicate => 'Duplicate review.';

  @override
  String get businessCenterComplaintsDisputesTitle => 'Shikoyatlar va nizolar';

  @override
  String get businessCenterComplaintsDisputesBody =>
      'Demo case boshqaruvi (preview).';

  @override
  String get businessComplaintDisputeListTitle => 'Shikoyatlar va nizolar';

  @override
  String get businessComplaintDisputeDemoDisclaimer =>
      'Demo complaints and disputes only — synthetic cases and evidence; no real customer cases.';

  @override
  String get businessComplaintDisputeDemoResolutionNote =>
      'Demo yechim haqiqiy qaror emas.';

  @override
  String get businessComplaintTab => 'Shikoyatlar';

  @override
  String get businessDisputeTab => 'Nizolar';

  @override
  String get businessComplaintCategoryFilter => 'Kategoriya';

  @override
  String get businessComplaintAllCategories => 'Barchasi';

  @override
  String get businessComplaintCategoryProductQuality => 'Mahsulot sifati';

  @override
  String get businessComplaintCategoryServiceIssue => 'Xizmat';

  @override
  String get businessComplaintCategoryBilling => 'To‘lov';

  @override
  String get businessComplaintCategoryDelivery => 'Yetkazish';

  @override
  String get businessComplaintCategoryOther => 'Boshqa';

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
  String get businessComplaintEmptyBody => 'Filtr bo‘yicha shikoyat yo‘q.';

  @override
  String get businessDisputeEmptyBody => 'Filtr bo‘yicha nizo yo‘q.';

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
    return 'Nizo: $disputeId';
  }

  @override
  String get businessComplaintNoDispute => 'Nizo yo‘q.';

  @override
  String get businessComplaintCreateDemoAction => 'Demo shikoyat';

  @override
  String get businessDisputeCreateDemoAction => 'Demo nizo';

  @override
  String get businessComplaintActionBeginReview => 'Begin review';

  @override
  String get businessComplaintActionResolve => 'Resolve';

  @override
  String get businessComplaintActionDismiss => 'Dismiss';

  @override
  String get businessDisputeActionBeginReview => 'Begin review';

  @override
  String get businessDisputeActionResolveBusiness => 'For business';

  @override
  String get businessDisputeActionResolveReporter => 'For reporter';

  @override
  String get businessDisputeActionDismiss => 'Dismiss';

  @override
  String get businessComplaintHistoryAction => 'History';

  @override
  String get businessDisputeHistoryAction => 'History';

  @override
  String businessComplaintHistoryLine(
    String from,
    String to,
    String timestamp,
  ) {
    return '$from → $to · $timestamp';
  }

  @override
  String businessDisputeHistoryLine(String from, String to, String timestamp) {
    return '$from → $to · $timestamp';
  }

  @override
  String get businessComplaintSyntheticBadge => 'Synthetic demo case.';

  @override
  String get businessComplaintClearFilters => 'Clear filters';

  @override
  String get businessComplaintSaveError => 'Saqlab bo‘lmadi.';

  @override
  String get businessDisputeSaveError => 'Saqlab bo‘lmadi.';

  @override
  String get businessDisputeDuplicateError => 'Nizo allaqachon mavjud.';

  @override
  String get businessComplaintCreateDialogTitle => 'Demo shikoyat';

  @override
  String get businessDisputeCreateDialogTitle => 'Demo nizo';

  @override
  String get businessComplaintDescriptionField => 'Tavsif';

  @override
  String get businessDisputeSummaryField => 'Xulosa';

  @override
  String get businessComplaintSelectComplaintField => 'Shikoyat';

  @override
  String get businessComplaintSyntheticEvidenceNote =>
      'Faqat synthetic evidence.';

  @override
  String get businessCenterReputationEventsTitle => 'Reputation events';

  @override
  String get businessCenterReputationEventsBody =>
      'Demo signal timeline (preview).';

  @override
  String get businessReputationEventsTitle => 'Reputation events';

  @override
  String get businessReputationEventsDemoDisclaimer =>
      'Demo reputation events only — synthetic signals; no production Trust Score is calculated.';

  @override
  String get businessReputationEventsInformationalNote =>
      'Faqat ma\'lumot signallari.';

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
  String get businessReputationEventAllTypes => 'All types';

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
  String get businessReputationEventsEmptyBody => 'Event yo‘q.';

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
    return '$from → $to';
  }

  @override
  String businessReputationEventTimestampsLine(
    String occurred,
    String recorded,
  ) {
    return '$occurred · $recorded';
  }

  @override
  String businessReputationEventProvenanceLine(String correlation) {
    return 'Correlation: $correlation';
  }

  @override
  String get businessReputationEventSyntheticBadge => 'Synthetic demo signal.';

  @override
  String get notificationInboxTitle => 'Bildirishnomalar';

  @override
  String get notificationInboxDemoDisclaimer =>
      'Faqat demo bildirishnomalar — xotiradagi maʼlumot; haqiqiy push, SMS yoki email yuborilmaydi.';

  @override
  String notificationInboxUnreadCount(int count) {
    return 'Oʻqilmagan: $count';
  }

  @override
  String get notificationInboxOpenTooltip => 'Bildirishnomalarni ochish';

  @override
  String get notificationFilterAll => 'Hammasi';

  @override
  String get notificationFilterUnread => 'Oʻqilmagan';

  @override
  String get notificationCategoryFilter => 'Kategoriya';

  @override
  String get notificationCategoryAll => 'Barcha kategoriyalar';

  @override
  String get notificationClearFilters => 'Filtrlarni tozalash';

  @override
  String get notificationCategoryOrders => 'Buyurtmalar';

  @override
  String get notificationCategoryBookings => 'Bronlar';

  @override
  String get notificationCategoryDelivery => 'Yetkazib berish';

  @override
  String get notificationCategoryWalletPayments => 'Hamyon va toʻlovlar';

  @override
  String get notificationCategoryAiAlerts => 'AI ogohlantirishlari';

  @override
  String get notificationCategoryLocation => 'Joylashuv';

  @override
  String get notificationCategoryBusiness => 'Biznes';

  @override
  String get notificationCategoryTrustReviews => 'Ishonch va sharhlar';

  @override
  String get notificationCategorySecurity => 'Xavfsizlik';

  @override
  String get notificationCategoryPromotions => 'Aksiyalar';

  @override
  String get notificationChannelInApp => 'Ilova ichida';

  @override
  String get notificationChannelPushPreview => 'Push (preview)';

  @override
  String get notificationChannelSmsPreview => 'SMS (preview)';

  @override
  String get notificationChannelEmailPreview => 'Email (preview)';

  @override
  String get notificationPriorityLow => 'Past';

  @override
  String get notificationPriorityNormal => 'Oddiy';

  @override
  String get notificationPriorityHigh => 'Yuqori';

  @override
  String get notificationPriorityUrgent => 'Shoshilinch';

  @override
  String get notificationInboxEmptyBody =>
      'Tanlangan filtrlarga mos bildirishnoma yoʻq.';

  @override
  String get notificationMarkReadAction => 'Oʻqilgan deb belgilash';

  @override
  String get notificationMarkAllReadAction => 'Hammasini oʻqilgan qilish';

  @override
  String get notificationMarkReadSuccess =>
      'Bildirishnoma oʻqilgan deb belgilandi.';

  @override
  String get notificationMarkReadAlready =>
      'Bildirishnoma allaqachon oʻqilgan.';

  @override
  String get notificationMarkReadNotFound => 'Bildirishnoma topilmadi.';

  @override
  String get notificationMarkReadInvalid =>
      'Bildirishnoma identifikatori notoʻgʻri.';

  @override
  String get notificationMarkReadFailure =>
      'Bildirishnomani oʻqilgan deb belgilab boʻlmadi.';

  @override
  String get notificationMarkAllReadSuccess =>
      'Barcha bildirishnomalar oʻqilgan deb belgilandi.';

  @override
  String get notificationMarkAllReadFailure =>
      'Barcha bildirishnomalarni oʻqilgan deb belgilab boʻlmadi.';

  @override
  String get notificationStatusUnread => 'Oʻqilmagan';

  @override
  String get notificationStatusRead => 'Oʻqilgan';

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
      'Sintetik demo bildirishnoma — haqiqiy xabar emas.';

  @override
  String get notificationOpenLinkedRouteAction =>
      'Bogʻlangan ekranni ochish uchun bosing';

  @override
  String get profileNotificationsTitle => 'Bildirishnomalar';

  @override
  String profileNotificationsUnreadCount(int count) {
    return 'Demo qutida oʻqilmagan: $count';
  }

  @override
  String get notificationPreferencesTitle => 'Bildirishnoma sozlamalari';

  @override
  String get notificationPreferencesOpenTooltip => 'Bildirishnoma sozlamalari';

  @override
  String get notificationPreferencesDemoDisclaimer =>
      'Faqat demo sozlamalar — xotirada; haqiqiy push, SMS yoki email yuborilmaydi.';

  @override
  String get notificationPreferencesInMemoryNote =>
      'Oʻzgarishlar faqat shu sessiyada; backend bilan sinxronlanmaydi.';

  @override
  String get notificationPreferencesCategoriesSection => 'Kategoriyalar';

  @override
  String get notificationPreferencesChannelsSection => 'Kanallar';

  @override
  String get notificationChannelPreviewNote =>
      'Preview kanali — haqiqiy provayderga ulanmagan.';

  @override
  String get notificationPromotionalConsentTitle =>
      'Marketing va aksiyalar roziligi';

  @override
  String get notificationPromotionalConsentBody =>
      'Promo bildirishnomalar uchun aksiyalar tugmasidan tashqari alohida rozilik kerak.';

  @override
  String get notificationQuietHoursSection => 'Tinch soatlar';

  @override
  String get notificationQuietHoursEnabled => 'Tinch soatlarni yoqish';

  @override
  String get notificationQuietHoursLocalTimeNote =>
      'Demo baholovchi uchun qurilma mahalliy vaqti ishlatiladi.';

  @override
  String get notificationQuietHoursStart => 'Tinch soatlar boshlanishi';

  @override
  String get notificationQuietHoursEnd => 'Tinch soatlar tugashi';

  @override
  String get notificationPreferencesRestoreDefaults =>
      'Demo standart sozlamalarni tiklash';

  @override
  String get notificationPreferenceSaveSuccess => 'Sozlamalar yangilandi.';

  @override
  String get notificationPreferenceSaveInvalid =>
      'Saqlab boʻlmadi — notoʻgʻri qiymatlar.';

  @override
  String get notificationPreferenceSaveFailure =>
      'Sozlamalarni saqlab boʻlmadi. Qayta urining.';

  @override
  String get notificationPreferenceRestoreSuccess =>
      'Demo sozlamalar tiklandi.';

  @override
  String get notificationEligibilityPreviewSection =>
      'Gipotetik yetkazish preview';

  @override
  String get notificationPreferencesPreviewChannel => 'Preview kanali';

  @override
  String get notificationPreferencesPreviewPriority => 'Preview ustuvorligi';

  @override
  String get notificationEligibilityPreviewTime =>
      'Mahalliy vaqt bo\'yicha baholash';

  @override
  String get notificationEligibilityPreviewAction => 'Mosligini baholash';

  @override
  String get notificationEligibilityPreviewEligible => 'Mos (giipotetik)';

  @override
  String get notificationEligibilityPreviewSuppressed =>
      'Bosib turilgan (giipotetik)';

  @override
  String get notificationEligibilityReasonEligible =>
      'Barcha qoidalar yetkazishga ruxsat beradi.';

  @override
  String get notificationEligibilityReasonCategoryDisabled =>
      'Kategoriya sozlamalarda oʻchirilgan.';

  @override
  String get notificationEligibilityReasonChannelDisabled =>
      'Kanal sozlamalarda oʻchirilgan.';

  @override
  String get notificationEligibilityReasonPromoConsentDisabled =>
      'Marketing roziligi oʻchirilgan.';

  @override
  String get notificationEligibilityReasonQuietHours =>
      'Kritik boʻlmagan bildirishnomalar uchun tinch soatlarda bloklangan.';

  @override
  String get notificationEligibilityReasonInvalid =>
      'Preview stsenariysi notoʻgʻri.';

  @override
  String get notificationDispatchDiagnosticsTitle => 'Dispatch diagnostikasi';

  @override
  String get notificationDispatchDiagnosticsOpenTooltip =>
      'Dispatch diagnostikasi';

  @override
  String get notificationDispatchDemoDisclaimer =>
      'Faqat demo dispatch — kanal natijalari simulyatsiya; haqiqiy Push, SMS yoki email yuborilmaydi.';

  @override
  String get notificationDispatchScenariosSection =>
      'Sintetik dispatch stsenariylari';

  @override
  String get notificationDispatchScenarioOrderMidday =>
      'Buyurtma (kunduzi, in-app)';

  @override
  String get notificationDispatchScenarioOrderQuiet =>
      'Buyurtma (tinch soatlar)';

  @override
  String get notificationDispatchScenarioPromotion =>
      'Aksiya (rozilik tekshiruvi)';

  @override
  String get notificationDispatchScenarioSecurityQuiet =>
      'Xavfsizlik (tinch soatlarni chetlab oʻtish)';

  @override
  String get notificationDispatchLastResultTitle => 'Soʻnggi dispatch natijasi';

  @override
  String get notificationDispatchOutcomeFilter => 'Natija';

  @override
  String get notificationDispatchFilterAll => 'Hammasi';

  @override
  String get notificationDispatchAuditSection => 'Yetkazish audit jurnali';

  @override
  String get notificationDispatchAuditEmpty =>
      'Hali dispatch audit yozuvlari yoʻq.';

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
    return 'In-app bildirishnoma: $notificationId';
  }

  @override
  String get notificationDispatchOutcomeDeliveredInbox =>
      'In-app qutiga yetkazildi';

  @override
  String get notificationDispatchOutcomeSimulatedChannel =>
      'Simulyatsiya qilingan kanal yetkazishi';

  @override
  String get notificationDispatchOutcomeSuppressed =>
      'Siyosat tomonidan bosildi';

  @override
  String get notificationDispatchOutcomeDuplicate => 'Idempotency dublikati';

  @override
  String get notificationDispatchOutcomeValidationFailed =>
      'Validatsiya xatosi';

  @override
  String get notificationDispatchOutcomeChannelFailure =>
      'Simulyatsiya qilingan kanal xatosi';

  @override
  String get notificationDispatchOutcomeInboxFailure => 'Inbox saqlanmadi';

  @override
  String get notificationDispatchOutcomeCoordinatorFailure =>
      'Dispatch koordinator xatosi';

  @override
  String get notificationDispatchSourceDiagnostics => 'Diagnostika';

  @override
  String get notificationDispatchSourceOrderScenario => 'Buyurtma stsenariysi';

  @override
  String get notificationDispatchSourcePromotionScenario =>
      'Aksiya stsenariysi';

  @override
  String get notificationDispatchSourceSecurityScenario =>
      'Xavfsizlik stsenariysi';

  @override
  String get notificationDispatchSourceTemplatePreview =>
      'Shablon oldindan ko‘rish';

  @override
  String get notificationDispatchTemplatesSection =>
      'Shablon orqali yuborish (demo)';

  @override
  String get notificationDispatchTemplateSimulateAction =>
      'Render qilingan shablon bilan simulyatsiya';

  @override
  String get notificationDispatchTemplateRenderFailed =>
      'Shablon renderi xato — yuborish bajarilmadi.';

  @override
  String get notificationTemplatesTitle => 'Bildirishnoma shablonlari';

  @override
  String get notificationTemplatesDemoDisclaimer =>
      'Faqat demo shablonlar — oldindan ko‘rishlar sintetik; haqiqiy xabarlar yuborilmaydi.';

  @override
  String get notificationTemplatesFiltersSection => 'Filtrlar';

  @override
  String get notificationTemplatesClearFilters => 'Filtrlarni tozalash';

  @override
  String get notificationTemplatesLocaleSection => 'Oldindan ko‘rish tili';

  @override
  String notificationTemplatesLocaleFallbackLine(
    String requested,
    String resolved,
  ) {
    return 'So‘ralgan $requested — zaxira $resolved ishlatilmoqda.';
  }

  @override
  String notificationTemplatesLocaleExactLine(String locale) {
    return '$locale tili (zaxirasiz).';
  }

  @override
  String get notificationTemplatesCatalogSection => 'Sintetik shablon katalogi';

  @override
  String get notificationTemplatesEmpty => 'Joriy filtrlarga mos shablon yo‘q.';

  @override
  String get notificationTemplatesPreviewSection =>
      'Render (demo o‘zgaruvchilar)';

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
  String get notificationTemplateStatusFilter => 'Shablon holati';

  @override
  String get notificationTemplateStatusDraft => 'Qoralama';

  @override
  String get notificationTemplateStatusActive => 'Faol';

  @override
  String get notificationTemplateStatusArchived => 'Arxiv';

  @override
  String get notificationTemplateLocaleEnglish => 'Inglizcha';

  @override
  String get notificationTemplateLocaleRussian => 'Ruscha';

  @override
  String get notificationTemplateLocaleUzbek => 'O‘zbekcha';

  @override
  String get notificationTemplateErrorInactive =>
      'Shablon faol emas — oldindan ko‘rish va yuborish bloklangan.';

  @override
  String notificationTemplateErrorMissingVariables(String names) {
    return 'Majburiy o‘zgaruvchilar yetishmaydi: $names.';
  }

  @override
  String get notificationTemplateErrorUndeclaredPlaceholder =>
      'Shablonda e’lon qilinmagan placeholderlar bor.';

  @override
  String get notificationTemplateErrorMalformedPlaceholder =>
      'Placeholder sintaksisi noto‘g‘ri.';

  @override
  String get notificationTemplateErrorSensitiveValue =>
      'Qiymat maxfiy ma’lumotga o‘xshaydi va rad etildi.';

  @override
  String get notificationTemplateErrorUnresolvedPlaceholder =>
      'Matnda hal qilinmagan placeholderlar qoldi.';

  @override
  String get notificationTemplateErrorIncompatibleChannel =>
      'Kategoriya va kanal birikmalari ruxsat etilmagan.';

  @override
  String get notificationTemplateErrorGeneric =>
      'Shablon renderi muvaffaqiyatsiz.';

  @override
  String get businessCenterNotificationTemplatesTitle =>
      'Bildirishnoma shablonlari';

  @override
  String get businessCenterNotificationTemplatesBody =>
      'Lokalizatsiyalangan sintetik shablonlarni ko‘rish (demo).';

  @override
  String get systemMessagesFeedTitle => 'Tizim xabarlari';

  @override
  String get systemMessagesDemoDisclaimer =>
      'Faqat demo — sintetik e’lonlar; rasmiy yoki jonli xizmat ogohlantirishlari emas.';

  @override
  String get systemMessagesOpenTooltip => 'Tizim xabarlarini ochish';

  @override
  String get systemMessagesFeedEmpty => 'Hozir ko‘rinadigan e’lonlar yo‘q.';

  @override
  String systemMessageUnreadCount(int count) {
    return 'O‘qilmagan: $count';
  }

  @override
  String get systemMessageCategoryFilter => 'Xabar kategoriyasi';

  @override
  String get systemMessageCategoryGeneral => 'Umumiy e’lon';

  @override
  String get systemMessageCategoryMaintenance => 'Texnik xizmat';

  @override
  String get systemMessageCategoryServiceUpdate => 'Xizmat yangilanishi';

  @override
  String get systemMessageCategoryPolicy => 'Siyosat ma’lumoti';

  @override
  String get systemMessageLifecycleDraft => 'Qoralama';

  @override
  String get systemMessageLifecyclePublished => 'Nashr qilingan';

  @override
  String get systemMessageLifecycleWithdrawn => 'Qaytarilgan';

  @override
  String get systemMessageLifecycleArchived => 'Arxiv';

  @override
  String get systemMessageMarkReadAction => 'O‘qilgan deb belgilash';

  @override
  String get systemMessageMarkAllReadAction =>
      'Hammasini o‘qilgan deb belgilash';

  @override
  String get systemMessageMarkReadSuccess => 'Xabar o‘qilgan deb belgilandi.';

  @override
  String get systemMessageMarkReadAlready => 'Xabar allaqachon o‘qilgan.';

  @override
  String get systemMessageMarkAllReadSuccess =>
      'Ko‘rinadigan barcha xabarlar o‘qilgan deb belgilandi.';

  @override
  String get systemMessageOpenAction => 'Bog‘langan ekranni ochish';

  @override
  String get systemMessageSimulateNotificationAction =>
      'In-app bildirishnomani simulyatsiya qilish (demo)';

  @override
  String systemMessageMetaLine(String category, String publishedAt) {
    return '$category · $publishedAt';
  }

  @override
  String get systemMessageContentUnavailable =>
      'Lokalizatsiyalangan kontent mavjud emas.';

  @override
  String get systemMessagesDemoLifecycleTitle => 'Xabar hayot sikli (demo)';

  @override
  String get systemMessagesDemoLifecycleTooltip =>
      'Demo hayot sikli boshqaruvi';

  @override
  String get systemMessagesDemoLifecycleDisclaimer =>
      'Faqat demo publish/withdraw/archive — xotirada, doimiy emas.';

  @override
  String get systemMessagePublishAction => 'Nashr qilish';

  @override
  String get systemMessageWithdrawAction => 'Qaytarish';

  @override
  String get systemMessageArchiveAction => 'Arxivlash';

  @override
  String get systemMessageMutationSuccess => 'OK';

  @override
  String get systemMessageMutationInvalidTransition =>
      'Hayot sikli o‘tishi ruxsat etilmagan.';

  @override
  String get systemMessageMutationValidationFailed =>
      'Validatsiya xato — o‘zgarishlar saqlanmadi.';

  @override
  String get systemMessageMutationNotFound => 'Xabar topilmadi.';

  @override
  String get demoConversationsListTitle => 'Xabarlar';

  @override
  String get demoConversationsDisclaimer =>
      'Faqat demo — xabarlar xotirada; haqiqiy mijoz yoki qo‘llab-quvvatlash muloqoti yo‘q.';

  @override
  String get demoConversationsEmpty =>
      'Bu ishtirokchi uchun demo suhbatlar yo‘q.';

  @override
  String get demoConversationDetailTitle => 'Suhbat';

  @override
  String get demoConversationNotFound => 'Suhbat topilmadi yoki ruxsat yo‘q.';

  @override
  String demoConversationListMetaLine(String state, String preview) {
    return '$state · $preview';
  }

  @override
  String get demoConversationTypeCustomerBusiness => 'Mijoz ↔ biznes (demo)';

  @override
  String get demoConversationTypeSupportDemo => 'Qo‘llab-quvvatlash demo';

  @override
  String get demoConversationStateOpen => 'Ochiq';

  @override
  String get demoConversationStateClosed => 'Yopiq';

  @override
  String get demoConversationStateArchived => 'Arxiv';

  @override
  String get demoConversationRoleCustomer => 'Demo mijoz';

  @override
  String get demoConversationRoleBusinessAgent => 'Demo biznes agenti';

  @override
  String get demoConversationRoleSupportAgent => 'Demo qo‘llab-quvvatlash';

  @override
  String get demoConversationComposerHint => 'Oddiy matn xabari';

  @override
  String get demoConversationComposerDisabledClosed =>
      'Suhbat yopiq yoki arxivda — yuborish o‘chirilgan.';

  @override
  String get demoConversationSendAction => 'Yuborish';

  @override
  String get demoConversationSendValidationError =>
      'To‘g‘ri matn xabarini kiriting.';

  @override
  String get demoConversationSendNotOpen =>
      'Suhbat ochiq emas — yuborib bo‘lmaydi.';

  @override
  String get demoConversationSendUnsafeContent =>
      'Xabar xavfsizlik sababli rad etildi.';

  @override
  String get demoConversationSendFailure => 'Xabar yuborilmadi.';

  @override
  String get profileDemoConversationsTitle => 'Demo xabarlar';

  @override
  String get profileDemoConversationsSubtitle =>
      'Xotiradagi suhbatlar (chat chegarasi)';

  @override
  String get platformAdminRolesTitle => 'Platforma admin rollari';

  @override
  String get platformAdminGovernanceDisclaimer =>
      'Faqat demo boshqaruv — rollar va ruxsatlar xotirada; ishlab chiqarish avtorizatsiyasi qo‘llanmaydi.';

  @override
  String get platformAdminHighRiskBoundaryNotice =>
      'Moliyaviy, hamyon, maxfiy va cheklanmagan shaxsiy ma’lumot ruxsatlari bu demo katalogda ataylab yo‘q.';

  @override
  String get platformAdminIdentitiesSectionTitle =>
      'Demo admin identifikatorlari';

  @override
  String get platformAdminIdentitiesEmpty => 'Demo adminlar yuklanmagan.';

  @override
  String get platformAdminRolesSectionTitle => 'Rollar va ruxsatlar';

  @override
  String get platformAdminRolesEmpty => 'Platforma rollari aniqlanmagan.';

  @override
  String get platformAdminRoleDetailTitle => 'Rol ruxsatlari';

  @override
  String get platformAdminPermissionCountLabel => 'ruxsat';

  @override
  String get platformAdminAuthPreviewTitle =>
      'Avtorizatsiya oldindan ko‘rish (faqat o‘qish)';

  @override
  String get platformAdminAuthPreviewHint =>
      'Faqat demo siyosati — amallar bajarilmaydi va audit saqlanmaydi.';

  @override
  String get platformAdminAuthPreviewPermissionLabel =>
      'Talab qilinadigan ruxsat';

  @override
  String get platformAdminAuthPreviewScopeKindLabel => 'Resurs doirasi';

  @override
  String get platformAdminAuthPreviewBusinessRefLabel => 'Biznes havolasi';

  @override
  String get platformAdminAuthPreviewBranchRefLabel => 'Filial havolasi';

  @override
  String get platformAdminAuthPreviewActionLabel => 'Amal yorlig‘i';

  @override
  String get platformAdminAuthPreviewSelectAdmin =>
      'Oldindan ko‘rish uchun admin tanlang.';

  @override
  String get platformAdminAuthPreviewError =>
      'Avtorizatsiyani baholab bo‘lmadi.';

  @override
  String get platformAdminAuthDecisionAllowed => 'Ruxsat (demo siyosati)';

  @override
  String get platformAdminAuthDecisionDenied => 'Rad etildi (demo siyosati)';

  @override
  String platformAdminAuthMatchedRole(String roleId) {
    return 'Mos rol: $roleId';
  }

  @override
  String get platformAdminSuspendedNotice =>
      'To‘xtatilgan adminlar rollardan qat’i nazar rad etiladi.';

  @override
  String get platformAdminStatusActive => 'Faol';

  @override
  String get platformAdminStatusSuspended => 'To‘xtatilgan';

  @override
  String get platformRoleStatusEnabled => 'Yoqilgan';

  @override
  String get platformRoleStatusDisabled => 'O‘chirilgan';

  @override
  String get platformScopeKindPlatform => 'Butun platforma';

  @override
  String get platformScopeKindBusiness => 'Tayinlangan biznes';

  @override
  String get platformScopeKindBranch => 'Tayinlangan filial';

  @override
  String get profilePlatformAdminGovernanceTitle => 'Demo platforma admini';

  @override
  String get profilePlatformAdminGovernanceSubtitle =>
      'Rollar, ruxsatlar va siyosat ko‘rinishi (xotirada)';

  @override
  String get platformRoleViewerName => 'Platforma kuzatuvchisi';

  @override
  String get platformRoleViewerPurpose =>
      'Demo admin paneli va audit yozuvlarini o‘qish.';

  @override
  String get platformRoleVerificationReviewerName =>
      'Biznes verifikatsiya ko‘rib chiquvchi';

  @override
  String get platformRoleVerificationReviewerPurpose =>
      'Tayinlangan doirada sintetik arizalarni ko‘rib chiqish.';

  @override
  String get platformRoleModeratorName => 'Kontent moderatori';

  @override
  String get platformRoleModeratorPurpose =>
      'Moderatsiya navbatlari va ruxsat etilgan demo amallar.';

  @override
  String get platformRoleSupportAgentName => 'Qo‘llab-quvvatlash agenti';

  @override
  String get platformRoleSupportAgentPurpose =>
      'Tayinlangan biznes yoki filialdagi demo support case’lar.';

  @override
  String get platformRoleOperationsAdminName =>
      'Platforma operatsiyalari admini';

  @override
  String get platformRoleOperationsAdminPurpose =>
      'Konfiguratsiyani ko‘rish va past xavfli demo sozlamalar.';

  @override
  String get platformRoleDisabledAuditName => 'O‘chirilgan audit roli (demo)';

  @override
  String get platformRoleDisabledAuditPurpose =>
      'Rad etishni tekshirish uchun o‘chirilgan rol.';

  @override
  String get platformPermissionViewDashboard => 'Admin panelini ko‘rish';

  @override
  String get platformPermissionViewVerificationQueue =>
      'Biznes verifikatsiya navbati';

  @override
  String get platformPermissionReviewVerification =>
      'Verifikatsiya arizalarini ko‘rib chiqish';

  @override
  String get platformPermissionViewModerationQueue => 'Moderatsiya navbati';

  @override
  String get platformPermissionPerformModeration =>
      'Ruxsat etilgan moderatsiya amallari';

  @override
  String get platformPermissionViewSupportCases => 'Support case’larni ko‘rish';

  @override
  String get platformPermissionRespondSupportCases =>
      'Support case’larga javob';

  @override
  String get platformPermissionViewConfiguration =>
      'Platforma konfiguratsiyasi';

  @override
  String get platformPermissionManageLowRiskConfiguration =>
      'Past xavfli konfiguratsiya';

  @override
  String get platformPermissionViewAuditRecords => 'Audit yozuvlari';

  @override
  String get platformAuthReasonAllowedExplicitGrant =>
      'Yoqilgan roldagi aniq ruxsat bilan ruxsat.';

  @override
  String get platformAuthReasonDeniedInvalidInput => 'Rad — noto‘g‘ri kirish.';

  @override
  String get platformAuthReasonDeniedAdminSuspended =>
      'Rad — admin to‘xtatilgan.';

  @override
  String get platformAuthReasonDeniedAdminNotFound => 'Rad — admin topilmadi.';

  @override
  String get platformAuthReasonDeniedNoEnabledRoles =>
      'Rad — yoqilgan rol yo‘q.';

  @override
  String get platformAuthReasonDeniedRoleDisabled => 'Rad — rol o‘chirilgan.';

  @override
  String get platformAuthReasonDeniedPermissionNotGranted =>
      'Rad — ruxsat berilmagan.';

  @override
  String get platformAuthReasonDeniedScopePlatformWideRequired =>
      'Rad — platforma doirasi talab qilinadi.';

  @override
  String get platformAuthReasonDeniedScopeBusinessReferenceRequired =>
      'Rad — biznes havolasi kerak.';

  @override
  String get platformAuthReasonDeniedScopeBranchReferenceRequired =>
      'Rad — filial havolasi kerak.';

  @override
  String get platformAuthReasonDeniedCrossBusinessAccess =>
      'Rad — boshqa biznesga ruxsat yo‘q.';

  @override
  String get platformAuthReasonDeniedCrossBranchAccess =>
      'Rad — boshqa filialga ruxsat yo‘q.';

  @override
  String get platformAuthReasonDeniedBusinessAssignmentRequired =>
      'Rad — biznes tayinlashlari kerak.';

  @override
  String get platformAuthReasonDeniedBranchAssignmentRequired =>
      'Rad — filial tayinlashlari kerak.';

  @override
  String get platformGovernanceWorkflowDisclaimer =>
      'Faqat demo — haqiqiy verifikatsiya, moderatsiya yoki qo‘llab-quvvatlash bajarilmaydi.';

  @override
  String get platformBusinessVerificationTitle =>
      'Biznes verifikatsiya navbati';

  @override
  String get platformModerationTitle => 'Moderatsiya navbati';

  @override
  String get platformSupportCasesTitle => 'Qo‘llab-quvvatlash case’lari';

  @override
  String get platformWorkflowActiveAdminLabel => 'Demo admin';

  @override
  String get platformWorkflowHistoryTitle => 'Tarix';

  @override
  String get platformWorkflowOutcomeSuccess =>
      'Demo amal xotirada qayd etildi.';

  @override
  String get platformWorkflowOutcomeAuthorizationDenied =>
      'Demo avtorizatsiya rad etdi.';

  @override
  String get platformWorkflowOutcomeInvalidTransition =>
      'Status o‘tishi noto‘g‘ri.';

  @override
  String get platformWorkflowOutcomeInvalidInput => 'Noto‘g‘ri ma’lumot.';

  @override
  String get platformWorkflowOutcomeNotFound => 'Yozuv topilmadi.';

  @override
  String get platformWorkflowOutcomeFailure =>
      'Repozitoriy xatosi — o‘zgarish yo‘q.';

  @override
  String get platformAdminNavBusinessVerification => 'Biznes verifikatsiyasi';

  @override
  String get platformAdminNavModeration => 'Moderatsiya';

  @override
  String get platformAdminNavSupportCases => 'Qo‘llab-quvvatlash';

  @override
  String get platformBverStatusPending => 'Kutilmoqda';

  @override
  String get platformBverStatusUnderReview => 'Ko‘rib chiqilmoqda';

  @override
  String get platformBverStatusApproved => 'Tasdiqlangan (demo)';

  @override
  String get platformBverStatusRejected => 'Rad etilgan (demo)';

  @override
  String get platformBverStatusNeedsInfo => 'Qo‘shimcha ma’lumot kerak';

  @override
  String get platformBverActionBeginReview => 'Ko‘rib chiqishni boshlash';

  @override
  String get platformBverActionApprove => 'Tasdiqlash (demo)';

  @override
  String get platformBverActionReject => 'Rad etish (demo)';

  @override
  String get platformModStatusPending => 'Kutilmoqda';

  @override
  String get platformModStatusUnderReview => 'Ko‘rib chiqilmoqda';

  @override
  String get platformModStatusActionProposed => 'Amal taklif qilindi';

  @override
  String get platformModStatusResolved => 'Hal qilindi (demo)';

  @override
  String get platformModStatusDismissed => 'Bekor qilindi (demo)';

  @override
  String get platformModActionBeginReview => 'Ko‘rib chiqishni boshlash';

  @override
  String get platformSupportStatusOpen => 'Ochiq';

  @override
  String get platformSupportStatusAssigned => 'Tayinlangan';

  @override
  String get platformSupportStatusInProgress => 'Jarayonda';

  @override
  String get platformSupportStatusResolved => 'Hal qilingan';

  @override
  String get platformSupportStatusClosed => 'Yopiq';

  @override
  String get platformSupportNoteHint => 'Ichki eslatma';

  @override
  String get platformSupportAddNoteAction => 'Eslatma qo‘shish (demo)';

  @override
  String get platformSupportAssignAction => 'Rol tayinlash (demo)';

  @override
  String get platformGovernancePhase15Disclaimer =>
      'Faqat demo platforma boshqaruvi — konfiguratsiya, audit va tasdiqlar xotirada; ishlab chiqarish amallari bajarilmaydi.';

  @override
  String get platformGovernanceAuditTitle => 'Platforma audit jurnali';

  @override
  String get platformGovernanceConfigurationTitle =>
      'Platforma konfiguratsiyasi';

  @override
  String get platformGovernanceApprovalsTitle => 'Tasdiq so‘rovlari';

  @override
  String get platformGovernanceOperationsTitle => 'Operatsion panel';

  @override
  String get platformGovernanceAuditEmpty =>
      'Joriy filtrlarga mos audit voqealari yo‘q.';

  @override
  String get platformGovernanceAccessDenied =>
      'Demo avtorizatsiya siyosati ruxsat bermadi.';

  @override
  String get platformGovernanceSeedBadge => 'Seed';

  @override
  String get platformConfigRestrictedNotice =>
      'Cheklangan — maker-checker talab qilinadi; bu demoda tahrirlanmaydi.';

  @override
  String platformConfigRevisionLabel(int revision) {
    return 'Reviziya $revision';
  }

  @override
  String get platformGovernanceApprovalNoExecutionNotice =>
      'Tasdiq yoki rad faqat demo so‘rovni yangilaydi. Hamyon, to‘lov yoki xavfsizlik amali bajarilmaydi.';

  @override
  String get platformGovernanceApprovalCreateAction => 'Demo taklif yuborish';

  @override
  String get platformGovernanceApprovalApproveAction =>
      'Tasdiqlash (faqat demo)';

  @override
  String get platformGovernanceApprovalRejectAction => 'Rad etish (faqat demo)';

  @override
  String get platformGovernanceOperationsSyntheticNotice =>
      'Hisoblar xotiradagi demo repozitoriyalardan — ishlab chiqarish KPI emas.';

  @override
  String get platformGovernanceOperationsRefresh => 'Xulosani yangilash';

  @override
  String get platformGovernanceOperationsEmpty => 'Xulosa mavjud emas.';

  @override
  String get platformGovernanceOperationsAsOf => 'Vaqt (UTC)';

  @override
  String get platformGovernanceOperationsPendingApprovals =>
      'Kutilayotgan tasdiqlar';

  @override
  String get platformGovernanceOperationsConfigRevisions =>
      'Konfiguratsiya reviziya yozuvlari';

  @override
  String get platformGovernanceOperationsVerificationSection =>
      'Verifikatsiya arizalari';

  @override
  String get platformGovernanceOperationsModerationSection =>
      'Moderatsiya case’lari';

  @override
  String get platformAdminNavAudit => 'Audit jurnali';

  @override
  String get platformAdminNavConfiguration => 'Platforma konfiguratsiyasi';

  @override
  String get platformAdminNavApprovals => 'Tasdiq so‘rovlari';

  @override
  String get platformAdminNavOperations => 'Operatsion panel';

  @override
  String get platformPermissionSubmitApprovalProposal =>
      'Yuqori xavfli demo taklif yuborish';

  @override
  String get platformPermissionDecideApprovalProposal =>
      'Yuqori xavfli demo taklifni hal qilish';

  @override
  String get platformRoleGovernanceApproverName => 'Governance tasdiqlovchi';

  @override
  String get platformRoleGovernanceApproverPurpose =>
      'Gipotetik takliflar uchun ikkinchi tomondan tasdiq — boshqa imtiyozsiz.';

  @override
  String get platformWorkflowOutcomeAuditPersistFailure =>
      'O‘zgarish saqlangan bo‘lishi mumkin, lekin audit yozuvi muvaffaqiyatsiz (xotira demo cheklovi).';

  @override
  String get paymentStatusPending => 'To‘lov serverda kutilmoqda.';

  @override
  String get paymentStatusHeld =>
      'To‘lov serverda ushlab turilgan. Bu hisob-kitob emas.';

  @override
  String get paymentStatusFailed => 'To‘lov serverda amalga oshmadi.';

  @override
  String get paymentStatusReleased =>
      'To‘lov ushlab turishi serverda bo‘shatildi.';

  @override
  String get paymentStatusUnknown =>
      'Server notanish to‘lov holatini qaytardi.';

  @override
  String get walletTitle => 'Hamyon';

  @override
  String get profileWalletSubtitle => 'Balans va to‘lovlar';

  @override
  String get walletAvailableBalance => 'Mavjud balans';

  @override
  String get walletHoldBalance => 'Ushlab turilgan';

  @override
  String get walletPendingBalance => 'Kutilayotgan';

  @override
  String get walletCurrencyLabel => 'Valyuta';

  @override
  String get walletStatusLabel => 'Hamyon holati';

  @override
  String get walletStatusActive => 'Faol';

  @override
  String get walletStatusFrozen => 'Muzlatilgan';

  @override
  String get walletStatusUnknown => 'Noma’lum';

  @override
  String walletAmountUzs(String amount) {
    return '$amount so‘m';
  }

  @override
  String get walletRefreshAction => 'Yangilash';

  @override
  String get walletRetryAction => 'Qayta urinish';

  @override
  String get walletSignInTitle => 'Hamyonni ko‘rish uchun tizimga kiring';

  @override
  String get walletSignInMessage =>
      'Balansingiz maxfiy va faqat tizimga kirgan hisobingiz uchun yuklanadi.';

  @override
  String get walletNotFoundTitle => 'Hamyon hali yo‘q';

  @override
  String get walletNotFoundMessage => 'Bu hisobga hali hamyon bog‘lanmagan.';

  @override
  String get walletUnavailableTitle => 'Hamyon vaqtincha mavjud emas';

  @override
  String get walletUnavailableMessage =>
      'Hamyonni hozir yuklab bo‘lmadi. Keyinroq qayta urinib ko‘ring.';

  @override
  String get walletApiNotConfigured =>
      'Bu build uchun hamyon serveri sozlanmagan.';

  @override
  String get walletServerValuesNote =>
      'Balanslar server qanday qaytargan bo‘lsa, aynan shunday ko‘rsatiladi. To‘ldirish va yechib olish hozircha mavjud emas.';

  @override
  String get accountNotificationsTitle => 'Buyurtma xabarlari';

  @override
  String get accountNotificationsEmpty => 'Hozircha buyurtma xabarlari yo‘q.';

  @override
  String get accountNotificationsLoadFailed =>
      'Buyurtma xabarlarini yuklab bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get accountNotificationsRefresh => 'Yangilash';

  @override
  String get accountNotificationsMarkAllRead => 'Hammasini o‘qilgan qilish';

  @override
  String get accountNotificationOrderPlaced => 'Yangi buyurtma';

  @override
  String get accountNotificationOrderCancelled =>
      'Xaridor buyurtmani bekor qildi';

  @override
  String get accountNotificationOrderAccepted => 'Buyurtmangiz qabul qilindi';

  @override
  String get accountNotificationOrderRejected => 'Buyurtmangiz rad etildi';

  @override
  String get accountNotificationOrderExpired =>
      'Buyurtma muddati o‘tdi — do‘kon vaqtida javob bermadi';

  @override
  String get accountNotificationOrderReady =>
      'Buyurtmangiz tayyor — olib ketishingiz mumkin';

  @override
  String get accountNotificationOrderFulfilled =>
      'Buyurtma topshirildi. Rahmat!';

  @override
  String get accountNotificationOrderUpdated => 'Buyurtma yangilandi';

  @override
  String get accountNotificationStoreFallback => 'Do‘kon';

  @override
  String accountNotificationBody(String store, String amount) {
    return '$store · $amount so‘m';
  }

  @override
  String get myOrdersTitle => 'Buyurtmalarim';

  @override
  String get myOrdersProfileSubtitle => 'Do‘konlarga yuborgan buyurtmalaringiz';

  @override
  String get myOrdersEmptyTitle => 'Hozircha buyurtma yo‘q';

  @override
  String get myOrdersEmptyBody =>
      'Bergan buyurtmalaringiz holati bilan shu yerda ko‘rinadi.';

  @override
  String get myOrdersSignInRequired =>
      'Buyurtmalaringizni ko‘rish uchun kiring.';

  @override
  String get myOrdersSignIn => 'Kirish';

  @override
  String get myOrdersLoadFailed =>
      'Buyurtmalarni yuklab bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get myOrdersRefresh => 'Yangilash';

  @override
  String myOrdersReference(String ref) {
    return 'Buyurtma #$ref';
  }

  @override
  String myOrdersUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta mahsulot',
    );
    return '$_temp0';
  }

  @override
  String get myOrdersStoreFallback => 'Do‘kon';

  @override
  String get myOrdersStatusPending => 'Do‘kon javobini kutyapti';

  @override
  String get myOrdersStatusAccepted => 'Do‘kon qabul qildi';

  @override
  String get myOrdersStatusReady => 'Tayyor — olib ketishingiz mumkin';

  @override
  String get myOrdersStatusFulfilled => 'Qabul qilib olindi';

  @override
  String get myOrdersStatusRejected => 'Do‘kon rad etdi';

  @override
  String get myOrdersStatusCancelled => 'Bekor qilindi';

  @override
  String get myOrdersStatusExpired =>
      'Muddati o‘tdi — do‘kon vaqtida javob bermadi';

  @override
  String get myOrdersStatusUnknown => 'Noma’lum holat';

  @override
  String get myOrdersCancel => 'Buyurtmani bekor qilish';

  @override
  String get myOrdersCancelConfirmTitle => 'Buyurtma bekor qilinsinmi?';

  @override
  String get myOrdersCancelConfirmBody =>
      'Do‘konga xabar boradi va mahsulotlar zaxiraga qaytadi.';

  @override
  String get myOrdersCancelKeep => 'Qoldirish';

  @override
  String get myOrdersCancelFailed =>
      'Buyurtmani bekor qilib bo‘lmadi. Ro‘yxatda uning hozirgi holati ko‘rsatilgan.';

  @override
  String get accountDeleteTitle => 'Hisobni o‘chirish';

  @override
  String get accountDeleteSubtitle =>
      'Telefon raqami, profil va saqlangan manzillarni o‘chirish';

  @override
  String get accountDeleteConfirmTitle => 'Hisob o‘chirilsinmi?';

  @override
  String get accountDeleteConfirmBody =>
      'Buni qaytarib bo‘lmaydi. Telefon raqamingiz, profilingiz, saqlangan manzillar va xabarlar o‘chiriladi, barcha qurilmalardan chiqiladi, do‘kon javobini kutayotgan buyurtmalar bekor qilinadi. Do‘konlarda yakunlangan buyurtmalar yozuvi raqamingizsiz qoladi. Keyinroq shu raqam bilan yangi hisob ochishingiz mumkin.';

  @override
  String get accountDeleteConfirmAction => 'Hisobni o‘chirish';

  @override
  String get accountDeleteCancel => 'Bekor qilish';

  @override
  String get accountDeleteDone => 'Hisobingiz o‘chirildi.';

  @override
  String get accountDeleteFailed =>
      'Hisobni o‘chirib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get accountDeleteOwnsBusiness =>
      'Bu hisobga biznes biriktirilgan. Uni yopish uchun qo‘llab-quvvatlash xizmatiga murojaat qiling.';

  @override
  String get accountDeleteWalletNotEmpty =>
      'Hamyonda hali pul bor. Hisobni yopish uchun qo‘llab-quvvatlash xizmatiga murojaat qiling.';

  @override
  String get businessLiveBranchesTitle => 'Filiallar va ish vaqti';

  @override
  String get businessLiveBranchesHint =>
      'Xaridorlar shu manzil va ish vaqtini ko\'radi.';

  @override
  String get businessLiveBranchesEmpty =>
      'Hali filial yo\'q. Birinchi filialni qo\'shing.';

  @override
  String get businessLiveBranchesAdd => 'Filial qo\'shish';

  @override
  String get businessLiveBranchesRefresh => 'Filiallarni yangilash';

  @override
  String get businessLiveBranchesLoadFailed => 'Filiallarni yuklab bo\'lmadi.';

  @override
  String get businessLiveBranchesSuspended =>
      'Biznes to\'xtatilgan, filiallarni o\'zgartirib bo\'lmaydi.';

  @override
  String get businessLiveBranchOpenNow => 'Hozir ochiq';

  @override
  String get businessLiveBranchClosedNow => 'Hozir yopiq';

  @override
  String get businessLiveBranchNoHours => 'Ish vaqti kiritilmagan';

  @override
  String get businessLiveBranchStatusActive => 'Ishlayapti';

  @override
  String get businessLiveBranchStatusTemporarilyClosed => 'Vaqtincha yopiq';

  @override
  String get businessLiveBranchStatusInactive => 'Faol emas';

  @override
  String get businessLiveBranchNewTitle => 'Yangi filial';

  @override
  String get businessLiveBranchEditTitle => 'Filialni tahrirlash';

  @override
  String get businessLiveBranchNameLabel => 'Filial nomi';

  @override
  String get businessLiveBranchCityLabel => 'Shahar';

  @override
  String get businessLiveBranchAddressLabel => 'Manzil';

  @override
  String get businessLiveBranchLandmarkLabel => 'Mo\'ljal (ixtiyoriy)';

  @override
  String get businessLiveBranchPhoneLabel => 'Telefon (ixtiyoriy)';

  @override
  String get businessLiveBranchStatusLabel => 'Holati';

  @override
  String get businessLiveBranchHoursTitle => 'Ish vaqti';

  @override
  String get businessLiveBranchHoursHint =>
      'Yopilish vaqti ochilishdan oldin bo\'lsa, filial yarim tundan keyin yopiladi.';

  @override
  String get businessLiveBranchDayOff => 'Dam olish kuni';

  @override
  String get businessLiveBranchSave => 'Saqlash';

  @override
  String get businessLiveBranchRequired => 'To\'ldiring';

  @override
  String get businessLiveBranchPhoneInvalid => '+998 va 9 ta raqam kiriting';

  @override
  String get businessLiveBranchSameTimes =>
      'Ochilish va yopilish vaqti bir xil bo\'lmasin';

  @override
  String get businessLiveBranchSaveFailed =>
      'Saqlab bo\'lmadi. Qayta urinib ko\'ring.';

  @override
  String get businessLiveBranchSaved => 'Filial saqlandi';

  @override
  String get businessLiveStaffTitle => 'Xodimlar';

  @override
  String get businessLiveStaffHint =>
      'Xodimni telefon raqami bilan taklif qiling. Ruxsati roliga bog\'liq.';

  @override
  String get businessLiveStaffEmpty => 'Hali xodim yo\'q.';

  @override
  String get businessLiveStaffAdd => 'Xodim qo\'shish';

  @override
  String get businessLiveStaffRefresh => 'Xodimlarni yangilash';

  @override
  String get businessLiveStaffLoadFailed => 'Xodimlarni yuklab bo\'lmadi.';

  @override
  String get businessLiveStaffRoleOwner => 'Egasi';

  @override
  String get businessLiveStaffRoleManager => 'Menejer';

  @override
  String get businessLiveStaffRoleOperator => 'Operator';

  @override
  String get businessLiveStaffRoleLabel => 'Rol';

  @override
  String get businessLiveStaffManagerHint =>
      'Buyurtmalar, katalog, ish vaqti va filial ma\'lumotini boshqaradi.';

  @override
  String get businessLiveStaffOperatorHint =>
      'Faqat buyurtmalar bilan ishlaydi.';

  @override
  String get businessLiveStaffAllBranches => 'Barcha filiallar';

  @override
  String get businessLiveStaffBranchHint =>
      'Xodim faqat belgilangan filiallar buyurtmalarini ko\'radi. Filiali noma\'lum buyurtmalar unga ko\'rinmaydi.';

  @override
  String get businessLiveStaffPickBranch => 'Kamida bitta filialni belgilang';

  @override
  String get businessLiveStaffInvited => 'Taklif yuborilgan, javob kutilmoqda';

  @override
  String get businessLiveStaffInviteExpired =>
      'Taklif muddati tugagan. Shu raqamni qayta taklif qiling.';

  @override
  String get businessLiveStaffEditTitle => 'Xodimni tahrirlash';

  @override
  String get businessLiveStaffPhoneLabel => 'Telefon raqami';

  @override
  String get businessLiveStaffPhoneHelp =>
      'SMS yuborilmaydi. Xodim shu raqam bilan ilovaga kirib, taklifni qabul qiladi.';

  @override
  String get businessLiveStaffInvite => 'Taklif qilish';

  @override
  String get businessLiveStaffInviteSaved => 'Taklif yaratildi';

  @override
  String get businessLiveStaffSaved => 'Xodim saqlandi';

  @override
  String get businessLiveStaffSaveFailed =>
      'Saqlab bo\'lmadi. Qayta urinib ko\'ring.';

  @override
  String get businessLiveStaffExists => 'Bu raqam allaqachon xodimlar orasida.';

  @override
  String get businessLiveStaffIsOwner =>
      'Bu sizning raqamingiz. Egasini xodim qilib bo\'lmaydi.';

  @override
  String get businessLiveStaffLimit => 'Xodimlar soni chegaraga yetdi.';

  @override
  String get businessLiveStaffRemove => 'Xodimni chiqarish';

  @override
  String get businessLiveStaffWithdraw => 'Taklifni bekor qilish';

  @override
  String get businessLiveStaffRemoveTitle => 'Chiqarilsinmi?';

  @override
  String businessLiveStaffRemoveBody(String phone) {
    return '$phone raqamli odamning bu biznesga ruxsati darhol tugaydi.';
  }

  @override
  String get businessLiveStaffRemoved => 'Xodim chiqarildi';

  @override
  String get businessLiveStaffCancel => 'Bekor qilish';

  @override
  String staffInvitationTitle(String business) {
    return '$business sizni ishga taklif qilmoqda';
  }

  @override
  String staffInvitationRole(String role) {
    return 'Rolingiz: $role';
  }

  @override
  String get staffInvitationAccept => 'Qabul qilish';

  @override
  String get staffInvitationDecline => 'Rad etish';

  @override
  String get staffInvitationFailed =>
      'Javob saqlanmadi. Qayta urinib ko\'ring.';

  @override
  String get checkoutBranchTitle => 'Filial';

  @override
  String get checkoutBranchOpen => 'Hozir ochiq';

  @override
  String get checkoutBranchPaused => 'Vaqtincha yopiq';

  @override
  String checkoutBranchOpensToday(String time) {
    return 'Yopiq. Bugun soat $time da ochiladi';
  }

  @override
  String checkoutBranchOpensTomorrow(String time) {
    return 'Yopiq. Ertaga soat $time da ochiladi';
  }

  @override
  String checkoutBranchOpensOn(String date, String time) {
    return 'Yopiq. $date, soat $time da ochiladi';
  }

  @override
  String get checkoutBranchChoose => 'Buyurtma beradigan filialni tanlang.';

  @override
  String get checkoutBranchClosed =>
      'Bu filial hozir yopiq, buyurtma qabul qilmaydi.';

  @override
  String get checkoutBranchAllClosed =>
      'Do‘kon hozir yopiq, buyurtma qabul qilmaydi.';

  @override
  String get checkoutBranchNoneAvailable =>
      'Do‘konning ishlayotgan filiali yo‘q.';

  @override
  String get checkoutBranchUnavailable =>
      'Bu filial endi buyurtma qabul qilmaydi. Boshqasini tanlang.';

  @override
  String get tradeRulesTitle => 'Savdo qoidalari';

  @override
  String get tradeRulesRefresh => 'Yangilash';

  @override
  String get tradeRulesLoadFailed =>
      'Savdo qoidalari yuklanmadi. Yangilab ko‘ring.';

  @override
  String tradeRulesAmount(String amount) {
    return '$amount so‘m';
  }

  @override
  String get tradeRulesMinimumTitle => 'Eng kam buyurtma summasi';

  @override
  String get tradeRulesMinimumNone => 'Cheklov yo‘q';

  @override
  String get tradeRulesMinimumHelp =>
      'Chegirmadan oldingi narx bo‘yicha hisoblanadi. Cheklov kerak bo‘lmasa, bo‘sh qoldiring.';

  @override
  String get tradeRulesDiscounts => 'Chegirmalar';

  @override
  String get tradeRulesNoDiscounts => 'Hozircha chegirma yo‘q.';

  @override
  String get tradeRulesAddDiscount => 'Chegirma qo‘shish';

  @override
  String get tradeRulesAllItems => 'Hamma mahsulot va xizmatlar';

  @override
  String get tradeRulesStateEnded => 'Tugagan';

  @override
  String get tradeRulesStateNoEnd => 'Muddatsiz';

  @override
  String tradeRulesStateFrom(String date) {
    return '$date da boshlanadi';
  }

  @override
  String tradeRulesStateUntil(String date) {
    return '$date gacha';
  }

  @override
  String get tradeRulesEnd => 'Tugatish';

  @override
  String get tradeRulesEndTitle => 'Chegirma tugatilsinmi?';

  @override
  String get tradeRulesEndBody =>
      'Yangi buyurtmalar chegirmasiz hisoblanadi. Tugatilgan chegirmani qayta yoqib bo‘lmaydi.';

  @override
  String get tradeRulesEnded => 'Chegirma tugatildi';

  @override
  String get tradeRulesSaved => 'Saqlandi';

  @override
  String get tradeRulesSaveFailed => 'Saqlanmadi. Qayta urinib ko‘ring.';

  @override
  String get tradeRulesKindPercent => 'Foiz';

  @override
  String get tradeRulesKindAmount => 'Summa';

  @override
  String get tradeRulesPercentLabel => 'Chegirma, %';

  @override
  String get tradeRulesAmountLabel => 'Summa, so‘m';

  @override
  String tradeRulesPercentInvalid(int max) {
    return '1 dan $max gacha butun son yozing';
  }

  @override
  String get tradeRulesAmountInvalid => 'Butun son yozing, masalan 50 000';

  @override
  String get tradeRulesAmountAbovePrice =>
      'Chegirma mahsulot narxidan kam bo‘lishi kerak';

  @override
  String get tradeRulesAppliesTo => 'Nimaga';

  @override
  String get tradeRulesItemsFailed => 'Mahsulotlar ro‘yxati yuklanmadi.';

  @override
  String get tradeRulesAmountWholeOrder =>
      'Butun buyurtmadan bir marta ayriladi.';

  @override
  String get tradeRulesAmountPerUnit => 'Har bir donadan ayriladi.';

  @override
  String get tradeRulesLastDay => 'Oxirgi kuni';

  @override
  String get tradeRulesClearLastDay => 'Muddatni olib tashlash';

  @override
  String get tradeRulesNoStacking =>
      'Chegirmalar qo‘shilmaydi: xaridorga eng foydalisi qo‘llanadi.';

  @override
  String get tradeRulesDiscountLimit =>
      'Chegirmalar soni chegaraga yetdi. Avval birini tugating.';

  @override
  String get checkoutPriceSubtotal => 'Mahsulotlar';

  @override
  String get checkoutPriceDiscount => 'Chegirma';

  @override
  String get checkoutPriceTotal => 'To‘lanadigan summa';

  @override
  String checkoutBelowMinimum(String amount) {
    return 'Do‘kon kamida $amount lik buyurtma qabul qiladi.';
  }

  @override
  String get checkoutBelowMinimumShort =>
      'Buyurtma summasi do‘kon belgilagan eng kam summadan past.';

  @override
  String get checkoutPriceChanged =>
      'Narx yangilandi. Summani tekshirib, qayta yuboring.';

  @override
  String orderDiscountLine(String amount) {
    return 'Chegirma: −$amount so‘m';
  }

  @override
  String get tradeRulesDeliveryTitle => 'Yetkazib berish';

  @override
  String get tradeRulesDeliveryOff => 'Yetkazib berilmaydi';

  @override
  String get tradeRulesDeliveryFree => 'Bepul';

  @override
  String tradeRulesDeliveryFreeOver(String fee, String amount) {
    return '$fee, $amount dan boshlab bepul';
  }

  @override
  String get tradeRulesDeliveryOffer => 'Buyurtmalarni yetkazib beramiz';

  @override
  String get tradeRulesDeliveryFee => 'Yetkazish narxi, so‘m';

  @override
  String get tradeRulesDeliveryFeeHelp => 'Bepul bo‘lsa, 0 yozing.';

  @override
  String get tradeRulesDeliveryFreeOverLabel =>
      'Shu summadan boshlab bepul, so‘m';

  @override
  String get tradeRulesDeliveryFreeOverHelp =>
      'Chegirmadan oldingi narx bo‘yicha. Kerak bo‘lmasa, bo‘sh qoldiring.';

  @override
  String get checkoutPriceDelivery => 'Yetkazib berish';

  @override
  String get checkoutDeliveryFree => 'Bepul';

  @override
  String get checkoutDeliveryUnavailable =>
      'Bu do‘kon yetkazib bermaydi. O‘zingiz olib ketishni tanlang.';

  @override
  String orderDeliveryLine(String amount) {
    return 'Yetkazib berish: $amount so‘m';
  }

  @override
  String get businessLiveCatalogCategory => 'Kategoriya';

  @override
  String get businessLiveCatalogCategoryNone => 'Tanlanmagan';

  @override
  String get businessLiveCatalogCategoriesFailed => 'Kategoriyalar yuklanmadi.';

  @override
  String get businessLiveCatalogPhotoAdd => 'Rasm qo‘shish';

  @override
  String get businessLiveCatalogPhotoRemove => 'Rasmni o‘chirish';

  @override
  String get businessLiveCatalogPhotoRemoveTitle => 'Bu rasm o‘chirilsinmi?';

  @override
  String businessLiveCatalogPhotoLabel(String title, int number) {
    return '$title, $number-rasm';
  }

  @override
  String get businessLiveCatalogPhotoInvalid =>
      'JPEG, PNG yoki WebP formatidagi rasm tanlang.';

  @override
  String get businessLiveCatalogPhotoTooLarge =>
      'Rasm 10 MB dan katta. Kichikroq rasm tanlang.';

  @override
  String businessLiveCatalogPhotoLimit(int count) {
    return 'Bitta mahsulotga $count tagacha rasm qo‘yiladi.';
  }

  @override
  String get businessLiveCatalogPhotoUnavailable =>
      'Hozir rasmlarni saqlab bo‘lmayapti. Keyinroq urinib ko‘ring.';

  @override
  String get mapPointLabel => 'Xaritadagi nuqta';

  @override
  String get mapPointHelp =>
      'Pastdagi tugmani bosing yoki xarita ilovasidan koordinatani nusxalab qo‘ying.';

  @override
  String get mapPointRequired => 'Xaritadagi nuqta kerak';

  @override
  String get mapPointInvalid => 'Masalan: 41.311081, 69.240562';

  @override
  String get mapPointUseDevice => 'Hozirgi joylashuvimni qo‘yish';

  @override
  String get mapPointDeviceFailed =>
      'Joylashuv aniqlanmadi. Brauzer yoki telefonda ruxsat bering, yoki koordinatani o‘zingiz yozing.';

  @override
  String get addressNewTitle => 'Manzil qo‘shish';

  @override
  String get addressEditTitle => 'Manzilni o‘zgartirish';

  @override
  String get addressLabel => 'Manzil nomi';

  @override
  String get addressDefaultLabel => 'Uy';

  @override
  String get addressRegion => 'Viloyat yoki shahar';

  @override
  String get addressDistrict => 'Tuman';

  @override
  String get addressMahalla => 'Mahalla';

  @override
  String get addressStreet => 'Ko‘cha';

  @override
  String get addressHouse => 'Uy raqami';

  @override
  String get addressEntrance => 'Kirish (podyezd)';

  @override
  String get addressFloor => 'Qavat';

  @override
  String get addressApartment => 'Xonadon';

  @override
  String get addressLandmark => 'Mo‘ljal';

  @override
  String get addressContactPhone => 'Bog‘lanish uchun telefon';

  @override
  String get addressContactPhoneHelp =>
      'Do‘kon buyurtmani yetkazish uchun shu raqamga qo‘ng‘iroq qiladi.';

  @override
  String get addressContactPhoneInvalid => 'Telefon raqamini yozing';

  @override
  String get addressStreetOrLandmark => 'Ko‘cha yoki mo‘ljalni yozing';

  @override
  String get addressSaveFailed => 'O‘zgarish saqlanmadi. Qayta urinib ko‘ring.';

  @override
  String addressEntranceValue(String value) {
    return '$value-kirish';
  }

  @override
  String addressFloorValue(String value) {
    return '$value-qavat';
  }

  @override
  String addressApartmentValue(String value) {
    return '$value-xonadon';
  }

  @override
  String addressLandmarkValue(String value) {
    return 'Mo‘ljal: $value';
  }

  @override
  String get checkoutAddressTitle => 'Qayerga olib boramiz';

  @override
  String get checkoutAddressSignIn =>
      'Manzil tanlash uchun akkauntingizga kiring.';

  @override
  String get checkoutAddressLoadFailed => 'Manzillar yuklanmadi.';

  @override
  String get checkoutAddressRequired =>
      'Yetkazish manzilini qo‘shing yoki tanlang.';

  @override
  String get checkoutOutOfDeliveryArea =>
      'Do‘kon bu manzilgacha yetkazmaydi. Boshqa manzil yoki olib ketishni tanlang.';

  @override
  String get checkoutTooManyOpenOrders =>
      'Avval ochiq buyurtmalaringiz tugashini kuting. Birinchi buyurtmani olganingizdan keyin cheklov bo‘lmaydi.';

  @override
  String get checkoutPaymentCash =>
      'To‘lov: naqd, buyurtmani olganda do‘konga berasiz.';

  @override
  String get myOrdersStatusPacked => 'Tayyor — tez orada yo‘lga chiqadi';

  @override
  String get myOrdersStatusOut => 'Yo‘lda';

  @override
  String get accountNotificationOrderOut => 'Buyurtmangiz yo‘lga chiqdi';

  @override
  String get businessOrdersStatusPacked => 'Tayyor, hali yuborilmagan';

  @override
  String get businessOrdersStatusOut => 'Yo‘lda';

  @override
  String get businessOrdersMarkOut => 'Yo‘lga chiqdi';

  @override
  String get businessOrdersPaid => 'Pul olindi';

  @override
  String get businessOrdersTakeCash => 'Naqd pul olindi';

  @override
  String businessOrdersPhone(String phone) {
    return 'Telefon: $phone';
  }

  @override
  String businessOrdersPoint(String point) {
    return 'Xaritada: $point';
  }

  @override
  String businessOrdersDistance(String km) {
    return 'Masofa: $km km (to‘g‘ri chiziqda)';
  }

  @override
  String tradeRulesDeliveryPerKm(String fee, String perKm) {
    return '$fee + har km uchun $perKm';
  }

  @override
  String tradeRulesDeliveryRadius(String km) {
    return '$km km gacha';
  }

  @override
  String get tradeRulesDeliveryStartFee => 'Boshlang‘ich narx, so‘m';

  @override
  String get tradeRulesDeliveryByDistance => 'Narx masofaga qarab oshadi';

  @override
  String get tradeRulesPerKm => 'Har bir km uchun, so‘m';

  @override
  String get tradeRulesPerKmHelp =>
      'Masofa filialdan to‘g‘ri chiziqda o‘lchanadi va butun km gacha yaxlitlanadi.';

  @override
  String get tradeRulesRadius => 'Eng uzoq masofa, km';

  @override
  String get tradeRulesRadiusHelp => 'Cheklov kerak bo‘lmasa, bo‘sh qoldiring.';

  @override
  String get tradeRulesRadiusHelpDistance =>
      'Bundan uzoqdagi manzillarga buyurtma olinmaydi.';

  @override
  String tradeRulesRadiusInvalid(int max) {
    return '1 dan $max gacha butun son yozing';
  }

  @override
  String get tradeRulesBranchPointNeeded =>
      'Avval har bir filialga xaritadagi nuqtani kiriting.';

  @override
  String get addressDelete => 'O‘chirish';

  @override
  String get addressDeleteQuestion => 'Bu manzil o‘chirilsinmi?';

  @override
  String get addressDeleteKeep => 'Qoldirish';

  @override
  String get tradeRulesDeliveryStartFeeHelp =>
      'Masofa puli shuning ustiga qo‘shiladi.';

  @override
  String myOrdersPayWith(String provider) {
    return '$provider orqali to‘lash';
  }

  @override
  String get myOrdersPaid => 'To‘langan';

  @override
  String get myOrdersPaymentPending => 'To‘lov ketmoqda';

  @override
  String get myOrdersRefunded => 'Pul qaytarildi';

  @override
  String get myOrdersPayFailed =>
      'To‘lov sahifasini ochib bo‘lmadi. Ro‘yxatda buyurtmaning hozirgi holati ko‘rsatilgan.';

  @override
  String get myOrdersPayLinkCopied =>
      'To‘lov havolasi nusxalandi. Uni brauzerda oching.';

  @override
  String get reviewsTitle => 'Xaridorlar sharhlari';

  @override
  String get reviewsEmpty => 'Hozircha sharh yo‘q.';

  @override
  String get reviewsLoadFailed => 'Sharhlarni yuklab bo‘lmadi.';

  @override
  String get reviewsRetry => 'Qayta urinish';

  @override
  String get reviewsShowMore => 'Yana ko‘rsatish';

  @override
  String reviewStars(int count) {
    return '5 dan $count';
  }

  @override
  String reviewSummary(String average, int count) {
    return '$average · sharhlar: $count';
  }

  @override
  String get reviewHidden => 'Moderator yashirgan. Xaridorlarga ko‘rinmaydi.';

  @override
  String reviewShopReply(String text) {
    return 'Do‘kon javobi: $text';
  }

  @override
  String get reviewReply => 'Javob yozish';

  @override
  String get reviewReplyChange => 'Javobni o‘zgartirish';

  @override
  String get reviewReplyTitle => 'Sharhga javob';

  @override
  String get reviewReplyHint => 'Uni hamma ko‘radi.';

  @override
  String get reviewReplyFailed => 'Javobni saqlab bo‘lmadi.';

  @override
  String get reviewReport => 'Sharh ustidan shikoyat';

  @override
  String get reviewDialogTitle => 'Buyurtma qanday bo‘ldi?';

  @override
  String get reviewTextLabel => 'Izoh (ixtiyoriy)';

  @override
  String get reviewCancel => 'Yopish';

  @override
  String get reviewSend => 'Yuborish';

  @override
  String get reportShop => 'Do‘kon ustidan shikoyat';

  @override
  String get reportTitle => 'Nima noto‘g‘ri?';

  @override
  String get reportReasonLabel => 'Sabab';

  @override
  String get reportTextLabel => 'Tafsilot (ixtiyoriy)';

  @override
  String get reportReasonSpam => 'Spam yoki reklama';

  @override
  String get reportReasonAbuse => 'Haqorat yoki tahdid';

  @override
  String get reportReasonFalse => 'Yolg‘on ma’lumot';

  @override
  String get reportReasonProhibited => 'Taqiqlangan mahsulot';

  @override
  String get reportReasonFraud => 'Firibgarlik';

  @override
  String get reportReasonPersonalData => 'Birovning shaxsiy ma’lumoti';

  @override
  String get reportReasonOther => 'Boshqa';

  @override
  String get reportSent => 'Shikoyat yuborildi. Moderatorlar ko‘rib chiqadi.';

  @override
  String get reportFailed => 'Shikoyatni yuborib bo‘lmadi.';

  @override
  String get reportTooMany =>
      'Bugun shikoyat ko‘p yuborildi. Ertaga urinib ko‘ring.';

  @override
  String get reportSignIn => 'Shikoyat yuborish uchun hisobingizga kiring.';

  @override
  String get myOrdersReview => 'Baholash';

  @override
  String myOrdersMyRating(int count) {
    return 'Bahoyingiz: 5 dan $count';
  }

  @override
  String get myOrdersReviewFailed =>
      'Sharhni yuborib bo‘lmadi. Ro‘yxatda buyurtmaning hozirgi holati ko‘rsatilgan.';

  @override
  String get accountNotificationReviewReceived => 'Do‘koningizga yangi sharh';

  @override
  String get accountNotificationReviewReplied =>
      'Do‘kon sharhingizga javob berdi';

  @override
  String get businessReviewsUnavailable =>
      'Tasdiqlangan biznesingiz ulangach, sharhlar shu yerda ko‘rinadi.';

  @override
  String get helpTitle => 'Yordam';

  @override
  String get helpProfileSubtitle => 'Ko‘p so‘raladigan savollar va murojaat';

  @override
  String get helpCancelQuestion => 'Buyurtmani qanday bekor qilaman?';

  @override
  String get helpCancelAnswer =>
      '«Buyurtmalarim» bo‘limini ochib, bekor qilish tugmasini bosing. Bu do‘kon buyurtmani qabul qilguncha mumkin. Keyin bizga yozing.';

  @override
  String get helpPayQuestion => 'Qanday to‘layman?';

  @override
  String get helpPayAnswer =>
      'Buyurtmani olganda naqd pul bilan. Do‘kon onlayn to‘lovni qabul qilsa, qabul qilingan buyurtmada tugma chiqadi.';

  @override
  String get helpDeliveryQuestion => 'Yetkazib berish qancha turadi?';

  @override
  String get helpDeliveryAnswer =>
      'Narxni har bir do‘kon o‘zi belgilaydi. Uni buyurtma berishdan oldin ko‘rasiz.';

  @override
  String get helpExpiredQuestion => 'Do‘kon javob bermasa-chi?';

  @override
  String get helpExpiredAnswer =>
      'Buyurtma bir muddatdan keyin o‘zi yopiladi, siz hech narsa to‘lamaysiz.';

  @override
  String get supportAsk => 'Yordamga yozish';

  @override
  String get supportCategoryLabel => 'Mavzu';

  @override
  String get supportCategoryOrder => 'Buyurtma';

  @override
  String get supportCategoryPayment => 'To‘lov';

  @override
  String get supportCategoryDelivery => 'Yetkazib berish';

  @override
  String get supportCategoryBusiness => 'Biznesim';

  @override
  String get supportCategoryAccount => 'Hisob';

  @override
  String get supportCategoryOther => 'Boshqa';

  @override
  String get supportTextLabel => 'Nima bo‘ldi?';

  @override
  String get supportSent => 'Yuborildi. Javob «Yordam» bo‘limida chiqadi.';

  @override
  String get supportFailed => 'Yuborib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get supportTooMany =>
      'Bugun murojaat ko‘p yuborildi. Ertaga urinib ko‘ring.';

  @override
  String get supportSignIn => 'Yordamga yozish uchun hisobingizga kiring.';

  @override
  String get supportLoadFailed => 'Murojaatlaringizni yuklab bo‘lmadi.';

  @override
  String get supportMine => 'Murojaatlarim';

  @override
  String get supportWaiting => 'Javob kutilmoqda';

  @override
  String supportAnswer(String text) {
    return 'Javob: $text';
  }

  @override
  String get myOrdersProblem => 'Muammo haqida yozish';

  @override
  String get accountNotificationSupportAnswered => 'Yordam xizmati javob berdi';

  @override
  String get accountNotificationSupportBody =>
      'Profil → Yordam bo‘limida o‘qing';

  @override
  String get staffTitle => 'Xodimlar paneli';

  @override
  String get staffTabApplications => 'Arizalar';

  @override
  String get staffTabReports => 'Shikoyatlar';

  @override
  String get staffTabAudit => 'Amallar jurnali';

  @override
  String get staffTabTickets => 'Murojaatlar';

  @override
  String get staffTabSearch => 'Qidiruv';

  @override
  String get staffNoRole => 'Hisobingizda xodim huquqi yo‘q.';

  @override
  String get staffSignIn => 'Avval hisobingizga kiring.';

  @override
  String get staffLoadFailed => 'Yuklab bo‘lmadi.';

  @override
  String get staffActionFailed =>
      'Bajarilmadi. Ro‘yxatda hozirgi holat ko‘rsatilgan.';

  @override
  String get staffEmpty => 'Bu yerda hech narsa yo‘q.';

  @override
  String staffFirstRows(int count) {
    return 'Faqat $count ta qator ko‘rsatilgan.';
  }

  @override
  String get staffNothingFound => 'Hech narsa topilmadi.';

  @override
  String get staffConfirm => 'Ha';

  @override
  String get staffLegalName => 'Yuridik nomi';

  @override
  String get staffRegistrationId => 'Ro‘yxatdan o‘tish raqami';

  @override
  String get staffTaxId => 'STIR';

  @override
  String get staffEmail => 'Pochta';

  @override
  String get staffStatusDraft => 'Qoralama';

  @override
  String get staffStatusSubmitted => 'Yuborilgan';

  @override
  String get staffStatusUnderReview => 'Tekshirilmoqda';

  @override
  String get staffStatusVerified => 'Tasdiqlangan';

  @override
  String get staffStatusRejected => 'Rad etilgan';

  @override
  String get staffStatusSuspended => 'To‘xtatilgan';

  @override
  String get staffBeginReview => 'Tekshirishni boshlash';

  @override
  String get staffVerify => 'Tasdiqlash';

  @override
  String get staffReject => 'Rad etish';

  @override
  String get staffSuspend => 'To‘xtatish';

  @override
  String get staffReinstate => 'Tekshiruvga qaytarish';

  @override
  String get staffRejectReason => 'Nega rad etilyapti?';

  @override
  String get staffRejectIncomplete => 'Ma’lumot to‘liq emas';

  @override
  String get staffRejectMismatch => 'Ro‘yxatdan o‘tish ma’lumoti mos emas';

  @override
  String get staffRejectJurisdiction => 'Bu davlat qo‘llab-quvvatlanmaydi';

  @override
  String get staffRejectPolicy => 'Qoidaga zid';

  @override
  String get staffDecisionReason => 'Qaror sababi';

  @override
  String get staffHideReview => 'Sharhni yashirish';

  @override
  String get staffReportJustified => 'Shikoyat o‘rinli';

  @override
  String get staffReportDismiss => 'Shikoyatni rad etish';

  @override
  String get staffAnswerTitle => 'Javob';

  @override
  String get staffAnswerHint => 'Foydalanuvchiga xabar boradi.';

  @override
  String staffOrderNumber(String id) {
    return 'Buyurtma: $id';
  }

  @override
  String staffOrderCount(int count) {
    return 'buyurtmalar: $count';
  }

  @override
  String get staffShowOrders => 'Buyurtmalarini ko‘rsatish';

  @override
  String get staffSearchLabel => 'Telefon, buyurtma raqami yoki biznes nomi';

  @override
  String get staffSearchHint =>
      'Telefonni +998 bilan to‘liq yozing. Telefon bo‘yicha har bir qidiruv jurnalga yoziladi.';

  @override
  String get legalTerms => 'Foydalanish shartlari';

  @override
  String get legalPrivacy => 'Maxfiylik siyosati';
}
