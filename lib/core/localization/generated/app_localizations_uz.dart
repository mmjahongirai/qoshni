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
  String get homeSubtitle => 'Mahallangizdagi do‘konlar va xizmatlar.';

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
  String get mapNearbyLoadingVerified => 'Do‘konlar yuklanmoqda…';

  @override
  String get mapNearbyNoVerifiedBranches =>
      'Xaritaga qo‘yilgan do‘kon hali yo‘q.';

  @override
  String get mapPlaceholderTitle => 'Xarita';

  @override
  String get mapboxConfigRequiredTitle => 'Mapbox token kerak';

  @override
  String get mapboxConfigRequiredBody =>
      '--dart-define=MAPBOX_ACCESS_TOKEN=… orqali pk token bering.';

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
  String get searchNearbyUseDeviceAction => 'Qurilma joyidan foydalanish';

  @override
  String get searchShowOnMapAction => 'Xaritada ko‘rsatish';

  @override
  String searchMapVerifiedBranchFocusLabel(String title) {
    return 'Tasdiqlangan filial: $title — bu sizning GPS emas';
  }

  @override
  String get mapboxLoadErrorBody =>
      'Xarita yuklanmadi. Token va tarmoqni tekshiring.';

  @override
  String get categoryGroceries => 'Oziq-ovqat';

  @override
  String get categoryRestaurants => 'Restoranlar';

  @override
  String get categoryShops => 'Do‘konlar';

  @override
  String get categoryMasters => 'Ustalar';

  @override
  String get categoryRent => 'Ijara';

  @override
  String get businessDetailSectionLocation => 'Manzil';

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
  String get searchTitle => 'Qidiruv';

  @override
  String get searchClearQuery => 'So‘rovni tozalash';

  @override
  String get searchInitialTitle => 'Nima qidiryapsiz?';

  @override
  String get searchInitialBody => 'Do‘kon, mahsulot yoki xizmat nomini yozing.';

  @override
  String get searchEmptyTitle => 'Natija topilmadi';

  @override
  String get searchEmptyBody => 'Boshqa so‘z bilan qidirib ko‘ring.';

  @override
  String get searchLoadMore => 'Yana ko‘rsatish';

  @override
  String get searchRemoteRetry => 'Qayta urinish';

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
  String get profileGuestTitle => 'Mehmon foydalanuvchi';

  @override
  String get profileGuestBody =>
      'Do‘konlarni kirmasdan ko‘rishingiz mumkin. Buyurtma berish uchun telefon raqamingiz bilan kiring.';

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
      'Hozircha mahsulot yoki xizmat yo‘q';

  @override
  String get catalogItemTypeProduct => 'Mahsulot';

  @override
  String get catalogItemTypeService => 'Xizmat';

  @override
  String get catalogItemDetailNotFoundTitle => 'Taklif topilmadi';

  @override
  String get catalogItemDetailNotFoundBody =>
      'Bu mahsulot yoki xizmat endi sotuvda yo‘q.';

  @override
  String get cartTitle => 'Savat';

  @override
  String get cartOpenTooltip => 'Savat';

  @override
  String get cartAddToCart => 'Savatga qo‘shish';

  @override
  String cartAddedSnackBar(String itemName) {
    return '$itemName savatga qo‘shildi';
  }

  @override
  String get cartEmptyTitle => 'Savat bo‘sh';

  @override
  String get cartEmptyBody =>
      'Do‘konni oching va kerakli mahsulot yoki xizmatni savatga qo‘shing.';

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
  String get cartClearConfirmBody => 'Hamma mahsulot savatdan olib tashlanadi.';

  @override
  String get cartClearConfirmYes => 'Savatni tozalash';

  @override
  String get cartClearConfirmCancel => 'Bekor qilish';

  @override
  String cartLineSubtotal(String amount) {
    return 'Jami: $amount';
  }

  @override
  String cartEstimatedTotalLabel(String amount) {
    return 'Jami: $amount';
  }

  @override
  String get cartProceedCheckout => 'Buyurtmani rasmiylashtirish';

  @override
  String get checkoutTitle => 'Buyurtma';

  @override
  String checkoutQuantityLabel(int quantity) {
    return 'Miqdor: $quantity';
  }

  @override
  String get checkoutEmptyTitle => 'Buyurtma uchun hech narsa yo‘q';

  @override
  String get checkoutEmptyBody => 'Savat bo‘sh. Avval mahsulot qo‘shing.';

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
      'Savat o‘zgardi. Buyurtma berishdan oldin hisobni yangilang.';

  @override
  String get checkoutPricingErrorTitle => 'Narx hisoblanmadi';

  @override
  String get checkoutPricingErrorBody =>
      'Buyurtmani hisoblab bo‘lmadi. Savatni tekshirib, qayta urinib ko‘ring.';

  @override
  String get checkoutUnsupportedFulfillmentTitle =>
      'Usul qo‘llab-quvvatlanmaydi';

  @override
  String get checkoutUnsupportedFulfillmentBody =>
      'Savatdagi mahsulotlar uchun bu yetkazish usuli qo‘llab-quvvatlanmaydi.';

  @override
  String get checkoutServerOrderTryAction => 'Buyurtma berish';

  @override
  String get checkoutServerOrderCatalogUnavailable =>
      'Do‘konlar hozir buyurtma qabul qilmayapti. Keyinroq urinib ko‘ring.';

  @override
  String checkoutServerOrderSuccess(String orderId) {
    return 'Buyurtma raqami: $orderId';
  }

  @override
  String get checkoutServerOrderNotConfigured => 'Server bilan aloqa yo‘q.';

  @override
  String get checkoutServerOrderSignInRequired =>
      'Buyurtma berish uchun telefon raqamingiz bilan kiring.';

  @override
  String get businessCenterTitle => 'Biznesni boshqarish';

  @override
  String get profileBusinessCenterSubtitle =>
      'Biznesni ro‘yxatdan o‘tkazish va arizalarni kuzatish';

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
  String get businessLiveCatalogTitle => 'Jonli katalog';

  @override
  String get businessLiveCatalogLoading => 'Do‘koningiz tekshirilmoqda…';

  @override
  String get businessLiveCatalogApiOff => 'Server bilan aloqa yo‘q.';

  @override
  String get businessLiveCatalogSignedOut =>
      'Katalogni boshqarish uchun kiring.';

  @override
  String get businessLiveCatalogSessionEnded =>
      'Sessiya tugadi. Jonli katalogni boshqarish uchun qayta kiring.';

  @override
  String get businessLiveCatalogNoApplication =>
      'Katalog do‘kon arizangiz tasdiqlangach ochiladi.';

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
  String get businessLiveCatalogSectionTitle => 'Katalog itemlari';

  @override
  String get businessLiveCatalogClosed =>
      'Katalogni hozir boshqarib bo‘lmaydi.';

  @override
  String get businessLiveCatalogEmptyTitle => 'Jonli katalog bo‘sh';

  @override
  String get businessLiveCatalogEmptyBody =>
      'Hali mahsulot yoki xizmat qo‘shilmagan.';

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
  String get businessCenterReviewsTitle => 'Sharhlar va baholar';

  @override
  String get businessCenterReviewsBody =>
      'Xaridorlar olgan buyurtmalari haqida nima yozgani va sizning javoblaringiz.';

  @override
  String get businessReviewListTitle => 'Sharhlar va baholar';

  @override
  String get notificationInboxTitle => 'Bildirishnomalar';

  @override
  String get notificationInboxOpenTooltip => 'Bildirishnomalarni ochish';

  @override
  String get profileNotificationsTitle => 'Bildirishnomalar';

  @override
  String profileNotificationsUnreadCount(int count) {
    return 'O‘qilmagan: $count';
  }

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

  @override
  String get shopsTitle => 'Hamma do‘konlar';

  @override
  String get shopsEmptyTitle => 'Hozircha do‘konlar yo‘q';

  @override
  String get shopsEmptyBody =>
      'Birinchi do‘konlar tez orada shu yerda paydo bo‘ladi.';

  @override
  String get shopsLoadFailedTitle => 'Do‘konlar yuklanmadi';

  @override
  String get shopsLoadFailedBody =>
      'Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String shopDistanceMeters(String meters) {
    return '$meters m';
  }

  @override
  String shopDistanceKm(String km) {
    return '$km km';
  }

  @override
  String get shopNoAddress => 'Do‘kon hali manzil kiritmagan.';

  @override
  String get shopItemSoldOut => 'Tugagan';

  @override
  String get shopItemNotOrderable => 'Hozircha buyurtma berib bo‘lmaydi';

  @override
  String get cartOtherShopTitle => 'Savat almashtirilsinmi?';

  @override
  String cartOtherShopBody(String shop) {
    return 'Savatda “$shop” do‘konining mahsulotlari bor. Bitta buyurtma faqat bitta do‘kondan beriladi. Davom etsangiz, eski savat tozalanadi.';
  }

  @override
  String get cartOtherShopConfirm => 'Almashtirish';

  @override
  String get cartLimitReached => 'Savatga bundan ko‘p qo‘shib bo‘lmaydi.';

  @override
  String get cartTotalNote =>
      'Chegirma va yetkazib berish narxi keyingi sahifada hisoblanadi.';

  @override
  String get checkoutSignInAction => 'Kirish';

  @override
  String get notificationsSignInTitle => 'Hisobingizga kiring';

  @override
  String get notificationsSignInBody =>
      'Buyurtma xabarlarini ko‘rish uchun kiring.';
}
