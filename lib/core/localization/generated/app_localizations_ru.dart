// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'QO\'SHNI';

  @override
  String get homeSubtitle => 'Магазины и услуги рядом с вами.';

  @override
  String get homeMainHeading => 'Что вам нужно сейчас?';

  @override
  String get homeSearchHint => 'Найти сервис или магазин';

  @override
  String get homeNearbyTitle => 'Рядом с вами';

  @override
  String get mapPreviewTitle => 'Искать на карте';

  @override
  String get mapPreviewSubtitle => 'Сервисы и магазины рядом';

  @override
  String get openMap => 'Открыть карту';

  @override
  String get homeMapPreviewStatusNotConfigured =>
      'Mapbox — укажите MAPBOX_ACCESS_TOKEN для карты.';

  @override
  String get homeMapPreviewStatusConfigured =>
      'Mapbox — вид по Узбекистану (не ваше местоположение).';

  @override
  String get homeMapPreviewStatusLocated =>
      'На карте показано приблизительное местоположение устройства — не сохранённый адрес.';

  @override
  String get mapNearbyLoadingVerified => 'Магазины загружаются…';

  @override
  String get mapNearbyNoVerifiedBranches => 'На карте пока нет магазинов.';

  @override
  String get mapPlaceholderTitle => 'Карта';

  @override
  String get mapboxConfigRequiredTitle => 'Нужен токен Mapbox';

  @override
  String get mapboxConfigRequiredBody =>
      'Передайте pk-токен через --dart-define=MAPBOX_ACCESS_TOKEN=…';

  @override
  String get mapboxDefaultViewNotYourLocation =>
      'Карта по умолчанию — не ваше местоположение';

  @override
  String get mapLocationMyLocationAction => 'Моё местоположение';

  @override
  String get mapLocationAcquiring =>
      'Определяем приблизительное местоположение…';

  @override
  String get mapLocationDeviceFixLabel =>
      'Приблизительное местоположение устройства — не сохранённый адрес';

  @override
  String get mapLocationPermissionDenied =>
      'Нет доступа к геолокации. Карта остаётся в виде по умолчанию. Разрешите доступ и попробуйте снова.';

  @override
  String get mapLocationPermissionDeniedForever =>
      'Доступ к геолокации для Qoshni заблокирован. Откройте настройки или используйте карту по умолчанию.';

  @override
  String get mapLocationServicesDisabled =>
      'Службы геолокации на устройстве выключены. Включите их или используйте карту по умолчанию.';

  @override
  String get mapLocationTimeout =>
      'Не удалось получить координаты вовремя. Проверьте сигнал и повторите.';

  @override
  String get mapLocationUnavailable =>
      'Геолокация сейчас недоступна. Попробуйте позже.';

  @override
  String get mapLocationRetry => 'Повторить';

  @override
  String get mapLocationOpenSettings => 'Открыть настройки';

  @override
  String get geocodingSearchTitle => 'Поиск адреса';

  @override
  String get geocodingSearchHint => 'Улица, район или название места';

  @override
  String get geocodingUnavailableBody =>
      'Для поиска адреса нужен публичный токен Mapbox. Точку можно выбрать на карте вручную.';

  @override
  String get geocodingSuggestionDisclaimer =>
      'Подсказка Mapbox — подтвердите перед сохранением';

  @override
  String get savedPlaceConfirmTitle => 'Сохранить место';

  @override
  String get savedPlaceLabelField => 'Название';

  @override
  String get savedPlaceSaveAction => 'Сохранить';

  @override
  String savedPlacesCountLabel(int count) {
    return 'Сохранённых мест: $count';
  }

  @override
  String get searchNearbyEnableLabel => 'Поиск рядом';

  @override
  String get searchNearbyOriginNone =>
      'Выберите местоположение устройства или сохранённое место';

  @override
  String get searchNearbyOriginDevice =>
      'Приблизительное местоположение устройства';

  @override
  String get searchNearbyOriginSavedPlacePrefix => 'Сохранённое место:';

  @override
  String get searchNearbyOriginManual => 'Точка на карте';

  @override
  String get searchNearbySavedPlaceLabel => 'Сохранённое место';

  @override
  String get searchNearbyUseDeviceAction => 'Использовать GPS';

  @override
  String get searchShowOnMapAction => 'Показать на карте';

  @override
  String searchMapVerifiedBranchFocusLabel(String title) {
    return 'Проверенный филиал: $title — не ваш GPS';
  }

  @override
  String get mapboxLoadErrorBody =>
      'Карта не загрузилась. Проверьте токен и сеть.';

  @override
  String get categoryGroceries => 'Продукты';

  @override
  String get categoryRestaurants => 'Рестораны';

  @override
  String get categoryShops => 'Магазины';

  @override
  String get categoryMasters => 'Мастера';

  @override
  String get categoryRent => 'Аренда';

  @override
  String get businessDetailSectionLocation => 'Адрес';

  @override
  String get businessDetailNotFoundTitle => 'Бизнес не найден';

  @override
  String get businessDetailNotFoundBody =>
      'Вернитесь назад и выберите другую запись в поиске или категориях.';

  @override
  String get categoryListingEmptyTitle => 'Пока нет объявлений';

  @override
  String get categoryListingEmptyBody =>
      'Новые партнёры в этой категории скоро появятся здесь.';

  @override
  String get categoryListingUnknownTitle => 'Категория не найдена';

  @override
  String get categoryListingUnknownBody =>
      'Вернитесь назад и выберите категорию на главном экране.';

  @override
  String get toggleThemeTooltip => 'Сменить тему';

  @override
  String get languageTooltip => 'Язык';

  @override
  String get navHome => 'Главная';

  @override
  String get searchTitle => 'Поиск';

  @override
  String get searchClearQuery => 'Очистить запрос';

  @override
  String get searchInitialTitle => 'Что вы ищете?';

  @override
  String get searchInitialBody =>
      'Напишите название магазина, товара или услуги.';

  @override
  String get searchEmptyTitle => 'Ничего не найдено';

  @override
  String get searchEmptyBody => 'Попробуйте другой запрос.';

  @override
  String get searchLoadMore => 'Показать ещё';

  @override
  String get searchRemoteRetry => 'Повторить';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get favoritesAddTooltip => 'Добавить в избранное';

  @override
  String get favoritesRemoveTooltip => 'Удалить из избранного';

  @override
  String get favoritesEmptyTitle => 'Пока нет сохранённых мест';

  @override
  String get favoritesEmptyBody =>
      'Нажмите сердечко на странице бизнеса, чтобы сохранить его здесь.';

  @override
  String get favoritesGoHome => 'На главную';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profileGuestTitle => 'Гостевой пользователь';

  @override
  String get profileGuestBody =>
      'Смотреть магазины можно без входа. Чтобы сделать заказ, войдите по номеру телефона.';

  @override
  String get profileSectionShortcuts => 'Быстрые ссылки';

  @override
  String profileFavoritesSavedCount(int count) {
    return 'Сохранено: $count';
  }

  @override
  String get profileSectionAppearance => 'Оформление';

  @override
  String get profileThemeSystem => 'Системная';

  @override
  String get profileThemeLight => 'Светлая';

  @override
  String get profileThemeDark => 'Тёмная';

  @override
  String get profileSectionLanguage => 'Язык';

  @override
  String get profileLanguageSystem => 'Как в системе';

  @override
  String get profileLanguageUz => 'O‘zbekcha';

  @override
  String get profileLanguageRu => 'Русский';

  @override
  String get profileLanguageEn => 'English';

  @override
  String get profileAboutTitle => 'О приложении';

  @override
  String get profileAboutGuestNote =>
      'Гостевой режим — личные данные не сохраняются после текущего сеанса.';

  @override
  String get businessDetailSectionCatalog => 'Товары и услуги';

  @override
  String get businessDetailCatalogEmptyTitle => 'Пока нет товаров и услуг';

  @override
  String get catalogItemTypeProduct => 'Товар';

  @override
  String get catalogItemTypeService => 'Услуга';

  @override
  String get catalogItemDetailNotFoundTitle => 'Предложение не найдено';

  @override
  String get catalogItemDetailNotFoundBody =>
      'Этот товар или услуга больше не продаётся.';

  @override
  String get cartTitle => 'Корзина';

  @override
  String get cartOpenTooltip => 'Корзина';

  @override
  String get cartAddToCart => 'В корзину';

  @override
  String cartAddedSnackBar(String itemName) {
    return '$itemName: добавлено в корзину';
  }

  @override
  String get cartEmptyTitle => 'Корзина пуста';

  @override
  String get cartEmptyBody =>
      'Откройте магазин и добавьте в корзину нужный товар или услугу.';

  @override
  String get cartBrowseHome => 'На главную';

  @override
  String get cartQuantityIncrease => 'Увеличить количество';

  @override
  String get cartQuantityDecrease => 'Уменьшить количество';

  @override
  String get cartRemoveItem => 'Удалить из корзины';

  @override
  String get cartClearAction => 'Очистить';

  @override
  String get cartClearConfirmTitle => 'Очистить корзину?';

  @override
  String get cartClearConfirmBody => 'Из корзины будут убраны все товары.';

  @override
  String get cartClearConfirmYes => 'Очистить';

  @override
  String get cartClearConfirmCancel => 'Отмена';

  @override
  String cartLineSubtotal(String amount) {
    return 'Итого: $amount';
  }

  @override
  String cartEstimatedTotalLabel(String amount) {
    return 'Итого: $amount';
  }

  @override
  String get cartProceedCheckout => 'Перейти к оформлению';

  @override
  String get checkoutTitle => 'Оформление';

  @override
  String checkoutQuantityLabel(int quantity) {
    return 'Кол-во: $quantity';
  }

  @override
  String get checkoutEmptyTitle => 'Нечего оформлять';

  @override
  String get checkoutEmptyBody => 'Корзина пуста. Сначала добавьте товар.';

  @override
  String get checkoutFulfillmentLabel => 'Способ получения';

  @override
  String get checkoutFulfillmentPickup => 'Самовывоз';

  @override
  String get checkoutFulfillmentDelivery => 'Доставка';

  @override
  String get checkoutFulfillmentServiceAtLocation => 'Услуга на месте';

  @override
  String get checkoutRecalculateAction => 'Обновить расчёт';

  @override
  String get checkoutQuoteStaleTitle => 'Корзина изменилась';

  @override
  String get checkoutQuoteStaleBody =>
      'Корзина изменилась. Обновите расчёт перед заказом.';

  @override
  String get checkoutPricingErrorTitle => 'Расчёт недоступен';

  @override
  String get checkoutPricingErrorBody =>
      'Не удалось рассчитать заказ. Проверьте корзину и попробуйте ещё раз.';

  @override
  String get checkoutUnsupportedFulfillmentTitle =>
      'Способ получения не поддерживается';

  @override
  String get checkoutUnsupportedFulfillmentBody =>
      'Этот способ получения не поддерживается для товаров в корзине.';

  @override
  String get checkoutServerOrderTryAction => 'Заказать';

  @override
  String get checkoutServerOrderCatalogUnavailable =>
      'Сейчас магазины не принимают заказы. Попробуйте позже.';

  @override
  String checkoutServerOrderSuccess(String orderId) {
    return 'Номер заказа: $orderId';
  }

  @override
  String get checkoutServerOrderNotConfigured => 'Нет связи с сервером.';

  @override
  String get checkoutServerOrderSignInRequired =>
      'Чтобы сделать заказ, войдите по номеру телефона.';

  @override
  String get businessCenterTitle => 'Бизнес-центр';

  @override
  String get profileBusinessCenterSubtitle =>
      'Регистрация бизнеса и отслеживание заявок';

  @override
  String get authSignInAction => 'Войти';

  @override
  String get authSignInTitle => 'Вход';

  @override
  String get authSignOutAction => 'Выйти';

  @override
  String get authPhonePrompt =>
      'Введите номер телефона в международном формате. Когда сервис будет доступен, мы отправим одноразовый код.';

  @override
  String get authPhoneFieldLabel => 'Номер телефона';

  @override
  String get authPhoneHint => '+998901234567';

  @override
  String get authPhoneInvalid =>
      'Введите корректный международный номер, например +998901234567.';

  @override
  String get authRequestOtpAction => 'Отправить код';

  @override
  String get authOtpPrompt => 'Введите код из SMS, когда доставка настроена.';

  @override
  String get authOtpFieldLabel => 'Код подтверждения';

  @override
  String get authVerifyAction => 'Подтвердить';

  @override
  String get authChangePhoneAction => 'Другой номер';

  @override
  String get authContinueAsGuest => 'Продолжить как гость';

  @override
  String get authApiNotConfigured =>
      'Для этой сборки сервер входа не настроен. Укажите QOSHNI_API_BASE_URL при сборке.';

  @override
  String get authErrorServiceUnavailable =>
      'Вход временно недоступен. SMS-шлюз может быть ещё не настроен.';

  @override
  String get authErrorRateLimited =>
      'Слишком много попыток. Подождите и попробуйте снова.';

  @override
  String get authErrorCodeIncorrect => 'Неверный код подтверждения.';

  @override
  String get authErrorChallengeExpired =>
      'Срок действия кода истёк. Запросите новый.';

  @override
  String get authErrorChallengeLocked =>
      'Слишком много неверных попыток. Запросите новый код.';

  @override
  String get authErrorNetwork =>
      'Не удалось связаться с сервером. Возможно, он просыпается — подождите около минуты и повторите.';

  @override
  String get authErrorGeneric => 'Не удалось выполнить вход. Попробуйте снова.';

  @override
  String get authSignedInBody => 'Телефон подтверждён для текущей сессии.';

  @override
  String get authSessionsAction => 'Управление сессиями';

  @override
  String get authSessionsTitle => 'Ваши сессии';

  @override
  String get authSessionsEmpty => 'Нет сессий для отображения.';

  @override
  String get authSessionUnknownDevice => 'Неизвестное устройство';

  @override
  String get authSessionStateActive => 'Активна';

  @override
  String get authSessionStateExpired => 'Истекла';

  @override
  String get authSessionStateRevoked => 'Отозвана';

  @override
  String get authSessionCurrentBadge => 'Текущая';

  @override
  String get authSessionExpiredNotice =>
      'Сессия завершена. Вы сможете войти снова, когда сервис будет доступен.';

  @override
  String get userProfileDisplayNameHint => 'Отображаемое имя';

  @override
  String get userProfileDisplayNameEmpty => 'Имя не задано';

  @override
  String get userProfileEditDisplayNameAction => 'Изменить имя';

  @override
  String get userProfileClearDisplayNameAction => 'Удалить имя';

  @override
  String get userProfileSaveAction => 'Сохранить';

  @override
  String get userProfileCancelAction => 'Отмена';

  @override
  String get userProfileRetryAction => 'Повторить';

  @override
  String get userProfileSaveSuccess => 'Профиль обновлён.';

  @override
  String get userProfilePreferencesSaveSuccess => 'Настройки сохранены.';

  @override
  String get userProfileApiNotConfigured =>
      'Сервер аккаунта не настроен для этой сборки. Укажите QOSHNI_API_BASE_URL при сборке.';

  @override
  String get userProfileErrorNetwork =>
      'Не удалось связаться с сервером. Возможно, он просыпается — подождите около минуты и повторите.';

  @override
  String get userProfileErrorServiceUnavailable =>
      'Сервис профиля временно недоступен.';

  @override
  String get userProfileNotFound =>
      'Профиль пока недоступен. Повторите попытку или войдите снова.';

  @override
  String get userProfilePreferencesNotFound =>
      'Настройки пока недоступны. Повторите попытку или войдите снова.';

  @override
  String get userProfileErrorValidation =>
      'Недопустимое значение. Проверьте имя или язык.';

  @override
  String get userProfileErrorGeneric =>
      'Что-то пошло не так. Попробуйте снова.';

  @override
  String get userProfileSectionPersonalization => 'Персонализация';

  @override
  String get userProfilePersonalizationTitle => 'Персональные подсказки';

  @override
  String get userProfilePersonalizationBody =>
      'Если включено, QO‘SHNI может использовать ваши явные настройки для подсказок. По умолчанию выключено.';

  @override
  String get userProfileSaving => 'Сохранение…';

  @override
  String get businessCenterOnboardingTitle => 'Регистрация бизнеса';

  @override
  String get businessCenterOnboardingBody =>
      'Подайте заявку на проверку, загрузите документы и отслеживайте статус под своим аккаунтом.';

  @override
  String get businessLiveCatalogTitle => 'Живой каталог';

  @override
  String get businessLiveCatalogLoading => 'Проверяем ваш магазин…';

  @override
  String get businessLiveCatalogApiOff => 'Нет связи с сервером.';

  @override
  String get businessLiveCatalogSignedOut =>
      'Войдите, чтобы управлять каталогом.';

  @override
  String get businessLiveCatalogSessionEnded =>
      'Сессия закончилась. Войдите снова, чтобы управлять живым каталогом.';

  @override
  String get businessLiveCatalogNoApplication =>
      'Каталог откроется, когда заявку магазина подтвердят.';

  @override
  String get businessLiveCatalogAmbiguous =>
      'У вас несколько подтверждённых бизнесов. Выберите один ниже, чтобы управлять каталогом и заказами.';

  @override
  String businessLiveCatalogLinkedTo(String title) {
    return 'Выбранный бизнес: $title';
  }

  @override
  String get businessPickerLabel => 'Бизнес';

  @override
  String get businessOrdersTitle => 'Заказы';

  @override
  String get businessOrdersEmpty => 'Заказов пока нет.';

  @override
  String get businessOrdersRefresh => 'Обновить';

  @override
  String get businessOrdersAccept => 'Принять';

  @override
  String get businessOrdersReject => 'Отклонить';

  @override
  String businessOrdersTotal(String amount) {
    return 'Итого: $amount сум';
  }

  @override
  String businessOrdersLine(String title, int quantity) {
    return '$title × $quantity';
  }

  @override
  String get businessOrdersStatusPending => 'Ждёт вашего решения';

  @override
  String get businessOrdersStatusAccepted => 'Принят';

  @override
  String get businessOrdersStatusReady => 'Готов к выдаче';

  @override
  String get businessOrdersStatusFulfilled => 'Выдан';

  @override
  String get businessOrdersMarkReady => 'Готов';

  @override
  String get businessOrdersMarkHandedOver => 'Выдан';

  @override
  String get businessOrdersStatusRejected => 'Отклонён';

  @override
  String get businessOrdersStatusCancelled => 'Отменён покупателем';

  @override
  String get businessOrdersStatusExpired => 'Истёк — не принят вовремя';

  @override
  String get businessOrdersStatusUnknown => 'Неизвестный статус';

  @override
  String get businessOrdersExpiryHint =>
      'Примите или отклоните заказ в течение 15 минут. Потом он истекает, а товар возвращается в остаток.';

  @override
  String get businessOrdersLoadFailed =>
      'Не удалось загрузить заказы. Попробуйте ещё раз.';

  @override
  String get businessOrdersDecisionFailed =>
      'Не удалось изменить заказ. В списке показан его текущий статус.';

  @override
  String get checkoutServerOrderPlaced =>
      'Заказ отправлен в магазин. Теперь он ждёт подтверждения магазина.';

  @override
  String get businessLiveCatalogForbidden =>
      'Этот аккаунт не может управлять каталогом этого бизнеса.';

  @override
  String get businessLiveCatalogSectionTitle => 'Позиции каталога';

  @override
  String get businessLiveCatalogClosed => 'Сейчас каталогом управлять нельзя.';

  @override
  String get businessLiveCatalogEmptyTitle => 'Живой каталог пуст';

  @override
  String get businessLiveCatalogEmptyBody => 'Товаров и услуг пока нет.';

  @override
  String get businessLiveCatalogAddItem => 'Добавить позицию';

  @override
  String get businessLiveCatalogFieldStableId => 'Стабильный ID';

  @override
  String get businessLiveCatalogFieldTitle => 'Название';

  @override
  String get businessLiveCatalogFieldKind => 'Тип';

  @override
  String get businessLiveCatalogKindProduct => 'Товар';

  @override
  String get businessLiveCatalogKindService => 'Услуга';

  @override
  String get businessLiveCatalogFieldPrice => 'Цена в UZS';

  @override
  String get businessLiveCatalogPriceInvalid =>
      'Введите целое число UZS от 0 до 1000000000.';

  @override
  String get businessLiveCatalogFieldRequired =>
      'Заполните все поля перед сохранением.';

  @override
  String get businessLiveCatalogFieldTooLong => 'Значение слишком длинное.';

  @override
  String get businessLiveCatalogSave => 'Сохранить';

  @override
  String get businessLiveCatalogCancel => 'Отмена';

  @override
  String get businessLiveCatalogChangePrice => 'Изменить цену';

  @override
  String get businessLiveCatalogStatusLabel => 'Статус';

  @override
  String get businessLiveCatalogStatusActive => 'Активна';

  @override
  String get businessLiveCatalogStatusInactive => 'Неактивна';

  @override
  String get businessLiveCatalogStatusArchived => 'В архиве';

  @override
  String businessLiveCatalogRevision(int revision) {
    return 'Редакция цены $revision';
  }

  @override
  String businessLiveCatalogStableId(String stableId) {
    return 'Стабильный ID: $stableId';
  }

  @override
  String businessLiveCatalogCurrency(String currency) {
    return 'Валюта: $currency';
  }

  @override
  String get businessLiveCatalogErrorSession =>
      'Сессия закончилась. Войдите снова, прежде чем управлять живым каталогом.';

  @override
  String get businessLiveCatalogErrorForbidden =>
      'Бизнес не подтверждён или у этого аккаунта нет права.';

  @override
  String get businessLiveCatalogErrorNotFound =>
      'Бизнес или позиция каталога не найдены.';

  @override
  String businessLiveCatalogErrorConflict(String serverCode) {
    return 'Сервер отклонил изменение ($serverCode). Прежние значения остаются.';
  }

  @override
  String get businessLiveCatalogErrorUnavailable =>
      'Живой каталог сейчас недоступен на сервере.';

  @override
  String get businessLiveCatalogErrorGeneric =>
      'Запрос каталога не выполнен. Попробуйте ещё раз.';

  @override
  String get businessLiveCatalogErrorInvalidApplication =>
      'Идентификатор заявки неверный, поэтому запрос каталога не отправлен.';

  @override
  String get businessLiveInventoryNotOpen =>
      'Запись склада для этой позиции ещё не открыта.';

  @override
  String get businessLiveInventoryOpen => 'Открыть склад';

  @override
  String get businessLiveInventoryOpenQuantity => 'Количество на складе';

  @override
  String get businessLiveInventoryOpenQuantityInvalid =>
      'Введите целое количество от нуля.';

  @override
  String businessLiveInventoryOnHand(int quantity) {
    return 'На складе: $quantity';
  }

  @override
  String businessLiveInventoryReserved(int quantity) {
    return 'Зарезервировано: $quantity';
  }

  @override
  String businessLiveInventoryAvailable(int quantity) {
    return 'Доступно: $quantity';
  }

  @override
  String get businessLiveInventoryReplenish => 'Пополнить склад';

  @override
  String get businessLiveInventoryCount => 'Записать пересчёт';

  @override
  String get businessLiveInventoryQuantity => 'Количество';

  @override
  String get businessLiveInventoryCounted => 'Фактическое количество';

  @override
  String get businessLiveInventoryReason => 'Причина';

  @override
  String get businessLiveInventorySubmit => 'Отправить';

  @override
  String get businessLiveInventoryQuantityInvalid =>
      'Введите целое количество больше нуля.';

  @override
  String get businessLiveInventoryCountInvalid =>
      'Введите целое фактическое количество от нуля.';

  @override
  String get businessLiveInventoryReasonRequired =>
      'Укажите причину перед отправкой.';

  @override
  String get businessLiveInventorySaved => 'Склад обновлён с сервера.';

  @override
  String get businessLiveInventoryEventsTitle => 'История склада';

  @override
  String get businessLiveInventoryEventsEmpty =>
      'События склада ещё не записаны.';

  @override
  String get businessLiveInventoryKindOpened => 'Открыто';

  @override
  String get businessLiveInventoryKindReplenished => 'Пополнение';

  @override
  String get businessLiveInventoryKindCountCorrected => 'Пересчёт';

  @override
  String businessLiveInventoryEventDelta(int delta) {
    return 'Разница: $delta';
  }

  @override
  String businessLiveInventoryEventOnHand(int quantity) {
    return 'На складе после: $quantity';
  }

  @override
  String businessLiveInventoryEventReserved(int quantity) {
    return 'Резерв после: $quantity';
  }

  @override
  String businessLiveInventoryActor(String actor) {
    return 'Автор: $actor';
  }

  @override
  String get businessLiveInventoryErrorSession =>
      'Сессия закончилась. Войдите снова, прежде чем менять живой склад.';

  @override
  String get businessLiveInventoryErrorForbidden =>
      'Бизнес не подтверждён или этот аккаунт не может менять склад.';

  @override
  String get businessLiveInventoryErrorNotFound =>
      'Бизнес или позиция каталога не найдены.';

  @override
  String businessLiveInventoryErrorConflict(String serverCode) {
    return 'Сервер отклонил изменение склада ($serverCode).';
  }

  @override
  String get businessLiveInventoryErrorUnavailable =>
      'Авторитетный склад сейчас недоступен на сервере.';

  @override
  String get businessLiveInventoryErrorNetwork =>
      'Запрос склада не дошёл до сервера.';

  @override
  String get businessLiveInventoryErrorGeneric =>
      'Запрос склада не выполнен. Попробуйте ещё раз.';

  @override
  String get onboardingHubTitle => 'Регистрация бизнеса';

  @override
  String get onboardingHubIntroTitle => 'Зарегистрируйте бизнес';

  @override
  String get onboardingHubIntroBody =>
      'Создайте заявку, заполните форму, загрузите документы и отправьте на проверку. Статус приходит с сервера.';

  @override
  String get onboardingHubEmptyTitle => 'Заявок пока нет';

  @override
  String get onboardingHubEmptyBody =>
      'Начните новую заявку для проверки вашего бизнеса.';

  @override
  String get onboardingCreateApplication => 'Новая заявка';

  @override
  String get onboardingUntitledApplication => 'Без названия';

  @override
  String get onboardingSignInPrompt =>
      'Войдите, чтобы просматривать и управлять заявками на регистрацию.';

  @override
  String get onboardingApplicationTitle => 'Заявка';

  @override
  String get onboardingTabForm => 'Данные';

  @override
  String get onboardingTabDocuments => 'Документы';

  @override
  String get onboardingTabStatus => 'Статус';

  @override
  String get onboardingFormReadOnlyNotice =>
      'Заявка больше не черновик. Поля доступны только для чтения во время проверки.';

  @override
  String get onboardingFieldLegalName => 'Юридическое название';

  @override
  String get onboardingFieldTradeName =>
      'Торговое / отображаемое имя (необяз.)';

  @override
  String get onboardingFieldServiceCategory => 'Категория услуг';

  @override
  String get onboardingFieldJurisdiction => 'Юрисдикция регистрации (ISO)';

  @override
  String get onboardingFieldRegistrationId => 'Регистрационный номер (необяз.)';

  @override
  String get onboardingFieldTaxIdOptional => 'ИНН / налоговый ID (необяз.)';

  @override
  String get onboardingFieldContactEmailOptional =>
      'Контактный email (необяз.)';

  @override
  String get onboardingValidationLegalNameRequired =>
      'Введите юридическое название';

  @override
  String get onboardingValidationCategoryRequired => 'Выберите категорию';

  @override
  String get onboardingValidationJurisdictionInvalid =>
      'Введите двухбуквенный код (например, UZ)';

  @override
  String get onboardingValidationEmailInvalid => 'Введите корректный email';

  @override
  String get onboardingSaveDraftAction => 'Сохранить черновик';

  @override
  String get onboardingSubmitAction => 'Отправить на проверку';

  @override
  String get onboardingDraftSaved => 'Черновик сохранён.';

  @override
  String get onboardingSubmitSuccess => 'Заявка отправлена на проверку.';

  @override
  String get onboardingCategoryGroceries => 'Продукты';

  @override
  String get onboardingCategoryRestaurants => 'Рестораны';

  @override
  String get onboardingCategoryPharmacy => 'Аптека';

  @override
  String get onboardingCategoryShops => 'Магазины';

  @override
  String get onboardingCategoryMasters => 'Мастера и услуги';

  @override
  String get onboardingCategoryRent => 'Аренда';

  @override
  String get onboardingDocumentsIntro =>
      'Зарегистрируйте тип документа, затем загрузите PDF, JPEG или PNG до 10 МиБ.';

  @override
  String get onboardingDocumentsEmpty =>
      'Документов пока нет. Добавьте тип ниже.';

  @override
  String get onboardingRegisterDocumentTitle => 'Добавить документ';

  @override
  String get onboardingUploadAction => 'Выбрать файл и загрузить';

  @override
  String get onboardingUploadTooLarge =>
      'Файл больше 10 МиБ. Выберите меньший файл.';

  @override
  String get onboardingUploadReadFailed => 'Не удалось прочитать файл.';

  @override
  String get onboardingUploadSuccess => 'Загрузка завершена.';

  @override
  String get onboardingDocTypeRegistrationCertificate =>
      'Свидетельство о регистрации';

  @override
  String get onboardingDocTypeTaxRegistration => 'Налоговая регистрация';

  @override
  String get onboardingDocTypeRepresentativeId => 'ID представителя';

  @override
  String get onboardingDocTypeOtherSupporting => 'Другой документ';

  @override
  String get onboardingVerificationCurrentStatus => 'Текущий статус';

  @override
  String get onboardingVerificationSubmittedAt => 'Отправлено';

  @override
  String get onboardingVerificationReviewedAt => 'Проверено';

  @override
  String get onboardingVerificationRejectionTitle => 'Причина отказа';

  @override
  String get onboardingNextStepsDraft =>
      'Заполните форму, загрузите документы и отправьте, когда будете готовы.';

  @override
  String get onboardingNextStepsSubmitted =>
      'Заявка отправлена. Мы сообщим, когда начнётся проверка.';

  @override
  String get onboardingNextStepsUnderReview =>
      'Команда проверяет заявку. Могут запросить дополнительные документы.';

  @override
  String get onboardingNextStepsVerified =>
      'Бизнес подтверждён. Дальнейшие функции появятся позже.';

  @override
  String get onboardingNextStepsRejected =>
      'Заявка отклонена. Изучите причину и обновите данные, если возможно.';

  @override
  String get onboardingNextStepsSuspended =>
      'Заявка приостановлена. Обратитесь в поддержку.';

  @override
  String get onboardingNextStepsGeneric => 'Загляните позже за обновлениями.';

  @override
  String get onboardingErrorNotFound => 'Заявка не найдена.';

  @override
  String get onboardingErrorForbidden => 'Нет доступа к этой заявке.';

  @override
  String get onboardingErrorInvalidTransition =>
      'Действие недоступно для текущего статуса.';

  @override
  String get onboardingErrorValidation =>
      'Некоторые поля неверны. Проверьте форму.';

  @override
  String get onboardingErrorUnavailable => 'Сервис временно недоступен.';

  @override
  String get onboardingErrorScanUnavailable =>
      'Сканирование документов временно недоступно.';

  @override
  String get onboardingErrorDocumentRejected =>
      'Документ отклонён. Зарегистрируйте новый и загрузите снова.';

  @override
  String get onboardingErrorSuspended => 'Заявка приостановлена.';

  @override
  String get onboardingErrorSignInRequired => 'Войдите, чтобы продолжить.';

  @override
  String get onboardingErrorApiNotConfigured =>
      'Сервер регистрации не настроен. Укажите QOSHNI_API_BASE_URL при сборке.';

  @override
  String get onboardingErrorNetwork =>
      'Не удалось связаться с сервером. Возможно, он просыпается — подождите около минуты и повторите.';

  @override
  String get onboardingErrorUnexpected =>
      'Что-то пошло не так. Попробуйте снова.';

  @override
  String get onboardingStatusDraft => 'Черновик';

  @override
  String get onboardingStatusSubmitted => 'Отправлена';

  @override
  String get onboardingStatusUnderReview => 'На проверке';

  @override
  String get onboardingStatusVerified => 'Подтверждена';

  @override
  String get onboardingStatusRejected => 'Отклонена';

  @override
  String get onboardingStatusSuspended => 'Приостановлена';

  @override
  String get onboardingDocAwaitingUpload => 'Ожидает загрузки';

  @override
  String get onboardingDocUploadedPending => 'Загружен — проверка';

  @override
  String get onboardingDocQuarantined => 'Карантин';

  @override
  String get onboardingDocRejected => 'Отклонён';

  @override
  String get onboardingDocAcceptedForReview => 'Принят к проверке';

  @override
  String get onboardingDocDeleted => 'Удалён';

  @override
  String get onboardingRejectionIncomplete => 'Неполные данные';

  @override
  String get onboardingRejectionMismatch => 'Несоответствие регистрации';

  @override
  String get onboardingRejectionJurisdiction => 'Неподдерживаемая юрисдикция';

  @override
  String get onboardingRejectionPolicy => 'Нарушение правил';

  @override
  String get onboardingRejectionOther => 'Другое';

  @override
  String get branchWeekdayMonday => 'Понедельник';

  @override
  String get branchWeekdayTuesday => 'Вторник';

  @override
  String get branchWeekdayWednesday => 'Среда';

  @override
  String get branchWeekdayThursday => 'Четверг';

  @override
  String get branchWeekdayFriday => 'Пятница';

  @override
  String get branchWeekdaySaturday => 'Суббота';

  @override
  String get branchWeekdaySunday => 'Воскресенье';

  @override
  String get staffCodeTitle => 'Подтвердите вход';

  @override
  String get staffCodeHint =>
      'Введите 6-значный код из приложения-аутентификатора.';

  @override
  String get staffCodeConnectHint =>
      'Для страницы сотрудников установите на телефон Google Authenticator или похожее приложение, затем подключите его.';

  @override
  String get staffCodeKeyHint =>
      'Введите этот ключ в приложение и никому его не показывайте. Он виден только сейчас. Затем введите код из приложения.';

  @override
  String get staffCodeCopyKey => 'Скопировать ключ';

  @override
  String get staffCodeField => '6-значный код';

  @override
  String get staffConfirmCode => 'Подтвердить';

  @override
  String get staffCodeConnect => 'Подключить приложение';

  @override
  String get staffCodeWrong =>
      'Код неверный или устарел. Введите новый код из приложения.';

  @override
  String get staffCodeLocked =>
      'Слишком много неверных кодов. Попробуйте через 15 минут.';

  @override
  String get businessCenterReviewsTitle => 'Отзывы и оценки';

  @override
  String get businessCenterReviewsBody =>
      'Что покупатели написали о полученных заказах, и ваши ответы.';

  @override
  String get businessReviewListTitle => 'Отзывы и оценки';

  @override
  String get notificationInboxTitle => 'Уведомления';

  @override
  String get notificationInboxOpenTooltip => 'Открыть уведомления';

  @override
  String get profileNotificationsTitle => 'Уведомления';

  @override
  String profileNotificationsUnreadCount(int count) {
    return 'Непрочитано: $count';
  }

  @override
  String get platformAdminRolesTitle => 'Роли платформенного админа';

  @override
  String get platformAdminGovernanceDisclaimer =>
      'Только демо управления — роли и права в памяти; производственная авторизация не применяется.';

  @override
  String get platformAdminHighRiskBoundaryNotice =>
      'Права на финансы, кошелёк, секреты и неограниченный доступ к личным данным намеренно отсутствуют в этом демо-каталоге.';

  @override
  String get platformAdminIdentitiesSectionTitle => 'Демо-идентичности админов';

  @override
  String get platformAdminIdentitiesEmpty => 'Демо-админы не загружены.';

  @override
  String get platformAdminRolesSectionTitle => 'Роли и права';

  @override
  String get platformAdminRolesEmpty => 'Роли платформы не определены.';

  @override
  String get platformAdminRoleDetailTitle => 'Права роли';

  @override
  String get platformAdminPermissionCountLabel => 'прав';

  @override
  String get platformAdminAuthPreviewTitle =>
      'Предпросмотр авторизации (только чтение)';

  @override
  String get platformAdminAuthPreviewHint =>
      'Только демо-политика — действия не выполняются и аудит не сохраняется.';

  @override
  String get platformAdminAuthPreviewPermissionLabel => 'Требуемое право';

  @override
  String get platformAdminAuthPreviewScopeKindLabel => 'Область ресурса';

  @override
  String get platformAdminAuthPreviewBusinessRefLabel => 'Ссылка на бизнес';

  @override
  String get platformAdminAuthPreviewBranchRefLabel => 'Ссылка на филиал';

  @override
  String get platformAdminAuthPreviewActionLabel => 'Метка действия';

  @override
  String get platformAdminAuthPreviewSelectAdmin =>
      'Выберите админа для предпросмотра.';

  @override
  String get platformAdminAuthPreviewError => 'Не удалось оценить авторизацию.';

  @override
  String get platformAdminAuthDecisionAllowed => 'Разрешено (демо-политика)';

  @override
  String get platformAdminAuthDecisionDenied => 'Отказано (демо-политика)';

  @override
  String platformAdminAuthMatchedRole(String roleId) {
    return 'Совпавшая роль: $roleId';
  }

  @override
  String get platformAdminSuspendedNotice =>
      'Приостановленные админы отклоняются независимо от ролей.';

  @override
  String get platformAdminStatusActive => 'Активен';

  @override
  String get platformAdminStatusSuspended => 'Приостановлен';

  @override
  String get platformRoleStatusEnabled => 'Включена';

  @override
  String get platformRoleStatusDisabled => 'Отключена';

  @override
  String get platformScopeKindPlatform => 'Вся платформа';

  @override
  String get platformScopeKindBusiness => 'Назначенный бизнес';

  @override
  String get platformScopeKindBranch => 'Назначенный филиал';

  @override
  String get platformRoleViewerName => 'Наблюдатель платформы';

  @override
  String get platformRoleViewerPurpose =>
      'Только чтение демо-панели и записей аудита.';

  @override
  String get platformRoleVerificationReviewerName =>
      'Ревьюер верификации бизнеса';

  @override
  String get platformRoleVerificationReviewerPurpose =>
      'Проверка синтетических заявок в назначенной области.';

  @override
  String get platformRoleModeratorName => 'Модератор контента';

  @override
  String get platformRoleModeratorPurpose =>
      'Очереди модерации и разрешённые демо-действия.';

  @override
  String get platformRoleSupportAgentName => 'Агент поддержки';

  @override
  String get platformRoleSupportAgentPurpose =>
      'Демо-кейсы поддержки в назначенном бизнесе или филиале.';

  @override
  String get platformRoleOperationsAdminName => 'Админ операций платформы';

  @override
  String get platformRoleOperationsAdminPurpose =>
      'Просмотр конфигурации и низкорисковые демо-настройки.';

  @override
  String get platformRoleDisabledAuditName => 'Отключённая роль аудита (демо)';

  @override
  String get platformRoleDisabledAuditPurpose =>
      'Роль отключена для проверки отказа.';

  @override
  String get platformPermissionViewDashboard => 'Просмотр панели админа';

  @override
  String get platformPermissionViewVerificationQueue =>
      'Очередь верификации бизнеса';

  @override
  String get platformPermissionReviewVerification => 'Ревью заявок верификации';

  @override
  String get platformPermissionViewModerationQueue => 'Очередь модерации';

  @override
  String get platformPermissionPerformModeration =>
      'Разрешённые действия модерации';

  @override
  String get platformPermissionViewSupportCases => 'Просмотр кейсов поддержки';

  @override
  String get platformPermissionRespondSupportCases => 'Ответы в поддержке';

  @override
  String get platformPermissionViewConfiguration => 'Просмотр конфигурации';

  @override
  String get platformPermissionManageLowRiskConfiguration =>
      'Низкорисковая конфигурация';

  @override
  String get platformPermissionViewAuditRecords => 'Просмотр записей аудита';

  @override
  String get platformAuthReasonAllowedExplicitGrant =>
      'Разрешено явным правом на включённой роли.';

  @override
  String get platformAuthReasonDeniedInvalidInput =>
      'Отказ — неверные входные данные.';

  @override
  String get platformAuthReasonDeniedAdminSuspended =>
      'Отказ — админ приостановлен.';

  @override
  String get platformAuthReasonDeniedAdminNotFound =>
      'Отказ — админ не найден.';

  @override
  String get platformAuthReasonDeniedNoEnabledRoles =>
      'Отказ — нет включённых ролей.';

  @override
  String get platformAuthReasonDeniedRoleDisabled => 'Отказ — роль отключена.';

  @override
  String get platformAuthReasonDeniedPermissionNotGranted =>
      'Отказ — право не назначено.';

  @override
  String get platformAuthReasonDeniedScopePlatformWideRequired =>
      'Отказ — нужна область всей платформы.';

  @override
  String get platformAuthReasonDeniedScopeBusinessReferenceRequired =>
      'Отказ — нужна ссылка на бизнес.';

  @override
  String get platformAuthReasonDeniedScopeBranchReferenceRequired =>
      'Отказ — нужна ссылка на филиал.';

  @override
  String get platformAuthReasonDeniedCrossBusinessAccess =>
      'Отказ — доступ к другому бизнесу запрещён.';

  @override
  String get platformAuthReasonDeniedCrossBranchAccess =>
      'Отказ — доступ к другому филиалу запрещён.';

  @override
  String get platformAuthReasonDeniedBusinessAssignmentRequired =>
      'Отказ — нужны назначения бизнеса.';

  @override
  String get platformAuthReasonDeniedBranchAssignmentRequired =>
      'Отказ — нужны назначения филиала.';

  @override
  String get platformGovernanceWorkflowDisclaimer =>
      'Только демо — реальная верификация, модерация и поддержка не выполняются.';

  @override
  String get platformBusinessVerificationTitle => 'Очередь верификации бизнеса';

  @override
  String get platformModerationTitle => 'Очередь модерации';

  @override
  String get platformSupportCasesTitle => 'Кейсы поддержки';

  @override
  String get platformWorkflowActiveAdminLabel => 'Демо-админ';

  @override
  String get platformWorkflowHistoryTitle => 'История';

  @override
  String get platformWorkflowOutcomeSuccess =>
      'Демо-действие сохранено в памяти.';

  @override
  String get platformWorkflowOutcomeAuthorizationDenied =>
      'Отказано демо-политикой авторизации.';

  @override
  String get platformWorkflowOutcomeInvalidTransition =>
      'Недопустимый переход статуса.';

  @override
  String get platformWorkflowOutcomeInvalidInput => 'Неверные данные.';

  @override
  String get platformWorkflowOutcomeNotFound => 'Запись не найдена.';

  @override
  String get platformWorkflowOutcomeFailure =>
      'Ошибка репозитория — без изменений.';

  @override
  String get platformAdminNavBusinessVerification => 'Верификация бизнеса';

  @override
  String get platformAdminNavModeration => 'Модерация';

  @override
  String get platformAdminNavSupportCases => 'Поддержка';

  @override
  String get platformBverStatusPending => 'Ожидает';

  @override
  String get platformBverStatusUnderReview => 'На проверке';

  @override
  String get platformBverStatusApproved => 'Одобрено (демо)';

  @override
  String get platformBverStatusRejected => 'Отклонено (демо)';

  @override
  String get platformBverStatusNeedsInfo => 'Нужна информация';

  @override
  String get platformBverActionBeginReview => 'Начать проверку';

  @override
  String get platformBverActionApprove => 'Одобрить (демо)';

  @override
  String get platformBverActionReject => 'Отклонить (демо)';

  @override
  String get platformModStatusPending => 'Ожидает';

  @override
  String get platformModStatusUnderReview => 'На проверке';

  @override
  String get platformModStatusActionProposed => 'Действие предложено';

  @override
  String get platformModStatusResolved => 'Решено (демо)';

  @override
  String get platformModStatusDismissed => 'Отклонено (демо)';

  @override
  String get platformModActionBeginReview => 'Начать проверку';

  @override
  String get platformSupportStatusOpen => 'Открыт';

  @override
  String get platformSupportStatusAssigned => 'Назначен';

  @override
  String get platformSupportStatusInProgress => 'В работе';

  @override
  String get platformSupportStatusResolved => 'Решён';

  @override
  String get platformSupportStatusClosed => 'Закрыт';

  @override
  String get platformSupportNoteHint => 'Внутренняя заметка';

  @override
  String get platformSupportAddNoteAction => 'Добавить заметку (демо)';

  @override
  String get platformSupportAssignAction => 'Назначить роль (демо)';

  @override
  String get platformGovernancePhase15Disclaimer =>
      'Только демо управления платформой — конфигурация, аудит и согласования в памяти; производственные действия не выполняются.';

  @override
  String get platformGovernanceAuditTitle => 'Журнал аудита платформы';

  @override
  String get platformGovernanceConfigurationTitle => 'Конфигурация платформы';

  @override
  String get platformGovernanceApprovalsTitle => 'Запросы на согласование';

  @override
  String get platformGovernanceOperationsTitle => 'Операционная панель';

  @override
  String get platformGovernanceAuditEmpty =>
      'Нет событий аудита по текущим фильтрам.';

  @override
  String get platformGovernanceAccessDenied =>
      'Доступ запрещён демо-политикой авторизации.';

  @override
  String get platformGovernanceSeedBadge => 'Seed';

  @override
  String get platformConfigRestrictedNotice =>
      'Ограничено — нужно согласование; в этом демо не редактируется.';

  @override
  String platformConfigRevisionLabel(int revision) {
    return 'Ревизия $revision';
  }

  @override
  String get platformGovernanceApprovalNoExecutionNotice =>
      'Согласование меняет только демо-запрос. Кошелёк, платежи и безопасность не выполняются.';

  @override
  String get platformGovernanceApprovalCreateAction =>
      'Создать демо-предложение';

  @override
  String get platformGovernanceApprovalApproveAction =>
      'Одобрить (только демо)';

  @override
  String get platformGovernanceApprovalRejectAction =>
      'Отклонить (только демо)';

  @override
  String get platformGovernanceOperationsSyntheticNotice =>
      'Счётчики из демо-репозиториев в памяти — не KPI продакшена.';

  @override
  String get platformGovernanceOperationsRefresh => 'Обновить сводку';

  @override
  String get platformGovernanceOperationsEmpty => 'Сводка недоступна.';

  @override
  String get platformGovernanceOperationsAsOf => 'На момент (UTC)';

  @override
  String get platformGovernanceOperationsPendingApprovals =>
      'Ожидающие согласования';

  @override
  String get platformGovernanceOperationsConfigRevisions =>
      'Записи ревизий конфигурации';

  @override
  String get platformGovernanceOperationsVerificationSection =>
      'Заявки верификации';

  @override
  String get platformGovernanceOperationsModerationSection => 'Кейсы модерации';

  @override
  String get platformAdminNavAudit => 'Журнал аудита';

  @override
  String get platformAdminNavConfiguration => 'Конфигурация платформы';

  @override
  String get platformAdminNavApprovals => 'Согласования';

  @override
  String get platformAdminNavOperations => 'Операционная панель';

  @override
  String get platformPermissionSubmitApprovalProposal =>
      'Создать предложение высокого риска (демо)';

  @override
  String get platformPermissionDecideApprovalProposal =>
      'Решить по предложению высокого риска (демo)';

  @override
  String get platformRoleGovernanceApproverName => 'Согласующий governance';

  @override
  String get platformRoleGovernanceApproverPurpose =>
      'Второе лицо для гипотетических предложений — без других привилегий.';

  @override
  String get platformWorkflowOutcomeAuditPersistFailure =>
      'Изменение могло сохраниться, но запись аудита не удалась (ограничение демо в памяти).';

  @override
  String get paymentStatusPending => 'Платёж ожидает на сервере.';

  @override
  String get paymentStatusHeld => 'Платёж удержан на сервере. Это не расчёт.';

  @override
  String get paymentStatusFailed => 'Платёж на сервере не прошёл.';

  @override
  String get paymentStatusReleased => 'Удержание платежа снято на сервере.';

  @override
  String get paymentStatusUnknown =>
      'Сервер вернул нераспознанный статус платежа.';

  @override
  String get walletTitle => 'Кошелёк';

  @override
  String get profileWalletSubtitle => 'Баланс и платежи';

  @override
  String get walletAvailableBalance => 'Доступный баланс';

  @override
  String get walletHoldBalance => 'Удержано';

  @override
  String get walletPendingBalance => 'Ожидает зачисления';

  @override
  String get walletCurrencyLabel => 'Валюта';

  @override
  String get walletStatusLabel => 'Статус кошелька';

  @override
  String get walletStatusActive => 'Активен';

  @override
  String get walletStatusFrozen => 'Заморожен';

  @override
  String get walletStatusUnknown => 'Неизвестно';

  @override
  String walletAmountUzs(String amount) {
    return '$amount сум';
  }

  @override
  String get walletRefreshAction => 'Обновить';

  @override
  String get walletRetryAction => 'Повторить';

  @override
  String get walletSignInTitle => 'Войдите, чтобы увидеть кошелёк';

  @override
  String get walletSignInMessage =>
      'Баланс виден только вам и загружается для вашего аккаунта после входа.';

  @override
  String get walletNotFoundTitle => 'Кошелька пока нет';

  @override
  String get walletNotFoundMessage =>
      'К этому аккаунту ещё не привязан кошелёк.';

  @override
  String get walletUnavailableTitle => 'Кошелёк временно недоступен';

  @override
  String get walletUnavailableMessage =>
      'Не удалось загрузить кошелёк. Попробуйте позже.';

  @override
  String get walletApiNotConfigured =>
      'Сервер кошелька не настроен для этой сборки.';

  @override
  String get walletServerValuesNote =>
      'Балансы показаны точно так, как их передаёт сервер. Пополнение и вывод пока недоступны.';

  @override
  String get accountNotificationsTitle => 'Уведомления о заказах';

  @override
  String get accountNotificationsEmpty => 'Пока нет уведомлений о заказах.';

  @override
  String get accountNotificationsLoadFailed =>
      'Не удалось загрузить уведомления. Попробуйте ещё раз.';

  @override
  String get accountNotificationsRefresh => 'Обновить';

  @override
  String get accountNotificationsMarkAllRead => 'Прочитать все';

  @override
  String get accountNotificationOrderPlaced => 'Новый заказ';

  @override
  String get accountNotificationOrderCancelled => 'Покупатель отменил заказ';

  @override
  String get accountNotificationOrderAccepted => 'Ваш заказ принят';

  @override
  String get accountNotificationOrderRejected => 'Ваш заказ отклонён';

  @override
  String get accountNotificationOrderExpired =>
      'Срок заказа истёк — магазин не ответил вовремя';

  @override
  String get accountNotificationOrderReady => 'Ваш заказ готов — можно забрать';

  @override
  String get accountNotificationOrderFulfilled => 'Заказ выдан. Спасибо!';

  @override
  String get accountNotificationOrderUpdated => 'Обновление заказа';

  @override
  String get accountNotificationStoreFallback => 'Магазин';

  @override
  String accountNotificationBody(String store, String amount) {
    return '$store · $amount сум';
  }

  @override
  String get myOrdersTitle => 'Мои заказы';

  @override
  String get myOrdersProfileSubtitle => 'Заказы, отправленные в магазины';

  @override
  String get myOrdersEmptyTitle => 'Заказов пока нет';

  @override
  String get myOrdersEmptyBody =>
      'Ваши заказы появятся здесь вместе со статусом.';

  @override
  String get myOrdersSignInRequired => 'Войдите, чтобы увидеть свои заказы.';

  @override
  String get myOrdersSignIn => 'Войти';

  @override
  String get myOrdersLoadFailed =>
      'Не удалось загрузить заказы. Попробуйте ещё раз.';

  @override
  String get myOrdersRefresh => 'Обновить';

  @override
  String myOrdersReference(String ref) {
    return 'Заказ #$ref';
  }

  @override
  String myOrdersUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count товаров',
      few: '$count товара',
      one: '$count товар',
    );
    return '$_temp0';
  }

  @override
  String get myOrdersStoreFallback => 'Магазин';

  @override
  String get myOrdersStatusPending => 'Ждёт ответа магазина';

  @override
  String get myOrdersStatusAccepted => 'Принят магазином';

  @override
  String get myOrdersStatusReady => 'Готов — можно забрать';

  @override
  String get myOrdersStatusFulfilled => 'Получен';

  @override
  String get myOrdersStatusRejected => 'Отклонён магазином';

  @override
  String get myOrdersStatusCancelled => 'Отменён';

  @override
  String get myOrdersStatusExpired => 'Истёк — магазин не ответил вовремя';

  @override
  String get myOrdersStatusUnknown => 'Неизвестный статус';

  @override
  String get myOrdersCancel => 'Отменить заказ';

  @override
  String get myOrdersCancelConfirmTitle => 'Отменить этот заказ?';

  @override
  String get myOrdersCancelConfirmBody =>
      'Магазин получит уведомление, товары вернутся на склад.';

  @override
  String get myOrdersCancelKeep => 'Оставить';

  @override
  String get myOrdersCancelFailed =>
      'Не удалось отменить заказ. В списке показан его текущий статус.';

  @override
  String get accountDeleteTitle => 'Удалить аккаунт';

  @override
  String get accountDeleteSubtitle =>
      'Удалить номер телефона, профиль и сохранённые адреса';

  @override
  String get accountDeleteConfirmTitle => 'Удалить аккаунт?';

  @override
  String get accountDeleteConfirmBody =>
      'Это действие нельзя отменить. Номер телефона, профиль, сохранённые адреса и уведомления будут удалены, все устройства выйдут из аккаунта, а заказы, ожидающие ответа магазина, будут отменены. У магазинов останется запись о завершённых заказах без вашего номера. Позже вы можете зарегистрироваться с тем же номером как новый пользователь.';

  @override
  String get accountDeleteConfirmAction => 'Удалить аккаунт';

  @override
  String get accountDeleteCancel => 'Отмена';

  @override
  String get accountDeleteDone => 'Ваш аккаунт удалён.';

  @override
  String get accountDeleteFailed =>
      'Не удалось удалить аккаунт. Попробуйте ещё раз.';

  @override
  String get accountDeleteOwnsBusiness =>
      'К этому аккаунту привязан бизнес. Чтобы закрыть его, обратитесь в поддержку.';

  @override
  String get accountDeleteWalletNotEmpty =>
      'В кошельке ещё есть деньги. Чтобы закрыть аккаунт, обратитесь в поддержку.';

  @override
  String get businessLiveBranchesTitle => 'Филиалы и часы работы';

  @override
  String get businessLiveBranchesHint =>
      'Покупатели видят эти адреса и часы работы.';

  @override
  String get businessLiveBranchesEmpty =>
      'Филиалов пока нет. Добавьте первый филиал.';

  @override
  String get businessLiveBranchesAdd => 'Добавить филиал';

  @override
  String get businessLiveBranchesRefresh => 'Обновить филиалы';

  @override
  String get businessLiveBranchesLoadFailed => 'Не удалось загрузить филиалы.';

  @override
  String get businessLiveBranchesSuspended =>
      'Бизнес приостановлен, филиалы изменить нельзя.';

  @override
  String get businessLiveBranchOpenNow => 'Сейчас открыто';

  @override
  String get businessLiveBranchClosedNow => 'Сейчас закрыто';

  @override
  String get businessLiveBranchNoHours => 'Часы работы не указаны';

  @override
  String get businessLiveBranchStatusActive => 'Работает';

  @override
  String get businessLiveBranchStatusTemporarilyClosed => 'Временно закрыт';

  @override
  String get businessLiveBranchStatusInactive => 'Не активен';

  @override
  String get businessLiveBranchNewTitle => 'Новый филиал';

  @override
  String get businessLiveBranchEditTitle => 'Изменить филиал';

  @override
  String get businessLiveBranchNameLabel => 'Название филиала';

  @override
  String get businessLiveBranchCityLabel => 'Город';

  @override
  String get businessLiveBranchAddressLabel => 'Адрес';

  @override
  String get businessLiveBranchLandmarkLabel => 'Ориентир (необязательно)';

  @override
  String get businessLiveBranchPhoneLabel => 'Телефон (необязательно)';

  @override
  String get businessLiveBranchStatusLabel => 'Статус';

  @override
  String get businessLiveBranchHoursTitle => 'Часы работы';

  @override
  String get businessLiveBranchHoursHint =>
      'Если время закрытия раньше открытия, филиал закрывается после полуночи.';

  @override
  String get businessLiveBranchDayOff => 'Выходной';

  @override
  String get businessLiveBranchSave => 'Сохранить';

  @override
  String get businessLiveBranchRequired => 'Заполните поле';

  @override
  String get businessLiveBranchPhoneInvalid => 'Введите +998 и 9 цифр';

  @override
  String get businessLiveBranchSameTimes =>
      'Время открытия и закрытия должно различаться';

  @override
  String get businessLiveBranchSaveFailed =>
      'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get businessLiveBranchSaved => 'Филиал сохранён';

  @override
  String get businessLiveStaffTitle => 'Сотрудники';

  @override
  String get businessLiveStaffHint =>
      'Пригласите сотрудника по номеру телефона. Доступ зависит от роли.';

  @override
  String get businessLiveStaffEmpty => 'Сотрудников пока нет.';

  @override
  String get businessLiveStaffAdd => 'Добавить сотрудника';

  @override
  String get businessLiveStaffRefresh => 'Обновить сотрудников';

  @override
  String get businessLiveStaffLoadFailed => 'Не удалось загрузить сотрудников.';

  @override
  String get businessLiveStaffRoleOwner => 'Владелец';

  @override
  String get businessLiveStaffRoleManager => 'Менеджер';

  @override
  String get businessLiveStaffRoleOperator => 'Оператор';

  @override
  String get businessLiveStaffRoleLabel => 'Роль';

  @override
  String get businessLiveStaffManagerHint =>
      'Управляет заказами, каталогом, часами работы и данными филиала.';

  @override
  String get businessLiveStaffOperatorHint => 'Работает только с заказами.';

  @override
  String get businessLiveStaffAllBranches => 'Все филиалы';

  @override
  String get businessLiveStaffBranchHint =>
      'Сотрудник видит заказы только отмеченных филиалов. Заказы без филиала ему не видны.';

  @override
  String get businessLiveStaffPickBranch => 'Отметьте хотя бы один филиал';

  @override
  String get businessLiveStaffInvited => 'Приглашение отправлено, ждём ответа';

  @override
  String get businessLiveStaffInviteExpired =>
      'Срок приглашения истёк. Пригласите этот номер ещё раз.';

  @override
  String get businessLiveStaffEditTitle => 'Изменить сотрудника';

  @override
  String get businessLiveStaffPhoneLabel => 'Номер телефона';

  @override
  String get businessLiveStaffPhoneHelp =>
      'SMS не отправляется. Сотрудник входит в приложение с этим номером и принимает приглашение.';

  @override
  String get businessLiveStaffInvite => 'Пригласить';

  @override
  String get businessLiveStaffInviteSaved => 'Приглашение создано';

  @override
  String get businessLiveStaffSaved => 'Сотрудник сохранён';

  @override
  String get businessLiveStaffSaveFailed =>
      'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get businessLiveStaffExists => 'Этот номер уже среди сотрудников.';

  @override
  String get businessLiveStaffIsOwner =>
      'Это ваш номер. Владельца нельзя добавить как сотрудника.';

  @override
  String get businessLiveStaffLimit => 'Достигнут предел числа сотрудников.';

  @override
  String get businessLiveStaffRemove => 'Удалить сотрудника';

  @override
  String get businessLiveStaffWithdraw => 'Отозвать приглашение';

  @override
  String get businessLiveStaffRemoveTitle => 'Удалить?';

  @override
  String businessLiveStaffRemoveBody(String phone) {
    return 'Доступ номера $phone к этому бизнесу сразу прекратится.';
  }

  @override
  String get businessLiveStaffRemoved => 'Сотрудник удалён';

  @override
  String get businessLiveStaffCancel => 'Отмена';

  @override
  String staffInvitationTitle(String business) {
    return '$business приглашает вас в команду';
  }

  @override
  String staffInvitationRole(String role) {
    return 'Ваша роль: $role';
  }

  @override
  String get staffInvitationAccept => 'Принять';

  @override
  String get staffInvitationDecline => 'Отклонить';

  @override
  String get staffInvitationFailed => 'Ответ не сохранён. Попробуйте ещё раз.';

  @override
  String get checkoutBranchTitle => 'Филиал';

  @override
  String get checkoutBranchOpen => 'Сейчас открыто';

  @override
  String get checkoutBranchPaused => 'Временно закрыто';

  @override
  String checkoutBranchOpensToday(String time) {
    return 'Закрыто. Откроется сегодня в $time';
  }

  @override
  String checkoutBranchOpensTomorrow(String time) {
    return 'Закрыто. Откроется завтра в $time';
  }

  @override
  String checkoutBranchOpensOn(String date, String time) {
    return 'Закрыто. Откроется $date в $time';
  }

  @override
  String get checkoutBranchChoose => 'Выберите филиал для заказа.';

  @override
  String get checkoutBranchClosed =>
      'Этот филиал сейчас закрыт и не принимает заказы.';

  @override
  String get checkoutBranchAllClosed =>
      'Магазин сейчас закрыт и не принимает заказы.';

  @override
  String get checkoutBranchNoneAvailable =>
      'У магазина нет работающих филиалов.';

  @override
  String get checkoutBranchUnavailable =>
      'Этот филиал больше не принимает заказы. Выберите другой.';

  @override
  String get tradeRulesTitle => 'Правила продаж';

  @override
  String get tradeRulesRefresh => 'Обновить';

  @override
  String get tradeRulesLoadFailed =>
      'Правила продаж не загрузились. Попробуйте обновить.';

  @override
  String tradeRulesAmount(String amount) {
    return '$amount сум';
  }

  @override
  String get tradeRulesMinimumTitle => 'Минимальная сумма заказа';

  @override
  String get tradeRulesMinimumNone => 'Без ограничений';

  @override
  String get tradeRulesMinimumHelp =>
      'Считается по цене до скидки. Оставьте пустым, если минимум не нужен.';

  @override
  String get tradeRulesDiscounts => 'Скидки';

  @override
  String get tradeRulesNoDiscounts => 'Скидок пока нет.';

  @override
  String get tradeRulesAddDiscount => 'Добавить скидку';

  @override
  String get tradeRulesAllItems => 'Все товары и услуги';

  @override
  String get tradeRulesStateEnded => 'Завершена';

  @override
  String get tradeRulesStateNoEnd => 'Без срока';

  @override
  String tradeRulesStateFrom(String date) {
    return 'Начнётся $date';
  }

  @override
  String tradeRulesStateUntil(String date) {
    return 'До $date';
  }

  @override
  String get tradeRulesEnd => 'Завершить';

  @override
  String get tradeRulesEndTitle => 'Завершить скидку?';

  @override
  String get tradeRulesEndBody =>
      'Новые заказы будут считаться без скидки. Завершённую скидку нельзя включить снова.';

  @override
  String get tradeRulesEnded => 'Скидка завершена';

  @override
  String get tradeRulesSaved => 'Сохранено';

  @override
  String get tradeRulesSaveFailed => 'Не сохранилось. Попробуйте ещё раз.';

  @override
  String get tradeRulesKindPercent => 'Процент';

  @override
  String get tradeRulesKindAmount => 'Сумма';

  @override
  String get tradeRulesPercentLabel => 'Скидка, %';

  @override
  String get tradeRulesAmountLabel => 'Сумма, сум';

  @override
  String tradeRulesPercentInvalid(int max) {
    return 'Введите целое число от 1 до $max';
  }

  @override
  String get tradeRulesAmountInvalid => 'Введите целое число, например 50 000';

  @override
  String get tradeRulesAmountAbovePrice =>
      'Скидка должна быть меньше цены товара';

  @override
  String get tradeRulesAppliesTo => 'На что';

  @override
  String get tradeRulesItemsFailed => 'Список товаров не загрузился.';

  @override
  String get tradeRulesAmountWholeOrder =>
      'Вычитается один раз из всего заказа.';

  @override
  String get tradeRulesAmountPerUnit => 'Вычитается с каждой единицы.';

  @override
  String get tradeRulesLastDay => 'Последний день';

  @override
  String get tradeRulesClearLastDay => 'Убрать срок';

  @override
  String get tradeRulesNoStacking =>
      'Скидки не суммируются: применяется самая выгодная для покупателя.';

  @override
  String get tradeRulesDiscountLimit =>
      'Достигнут предел числа скидок. Сначала завершите одну.';

  @override
  String get checkoutPriceSubtotal => 'Товары';

  @override
  String get checkoutPriceDiscount => 'Скидка';

  @override
  String get checkoutPriceTotal => 'К оплате';

  @override
  String checkoutBelowMinimum(String amount) {
    return 'Магазин принимает заказы от $amount.';
  }

  @override
  String get checkoutBelowMinimumShort =>
      'Сумма заказа меньше минимальной суммы магазина.';

  @override
  String get checkoutPriceChanged =>
      'Цена обновилась. Проверьте сумму и отправьте снова.';

  @override
  String orderDiscountLine(String amount) {
    return 'Скидка: −$amount сум';
  }

  @override
  String get tradeRulesDeliveryTitle => 'Доставка';

  @override
  String get tradeRulesDeliveryOff => 'Не доставляем';

  @override
  String get tradeRulesDeliveryFree => 'Бесплатно';

  @override
  String tradeRulesDeliveryFreeOver(String fee, String amount) {
    return '$fee, бесплатно от $amount';
  }

  @override
  String get tradeRulesDeliveryOffer => 'Мы доставляем заказы';

  @override
  String get tradeRulesDeliveryFee => 'Стоимость доставки, сум';

  @override
  String get tradeRulesDeliveryFeeHelp => 'Если бесплатно, введите 0.';

  @override
  String get tradeRulesDeliveryFreeOverLabel => 'Бесплатно от суммы, сум';

  @override
  String get tradeRulesDeliveryFreeOverHelp =>
      'По цене до скидки. Оставьте пустым, если не нужно.';

  @override
  String get checkoutPriceDelivery => 'Доставка';

  @override
  String get checkoutDeliveryFree => 'Бесплатно';

  @override
  String get checkoutDeliveryUnavailable =>
      'Этот магазин не доставляет. Выберите самовывоз.';

  @override
  String orderDeliveryLine(String amount) {
    return 'Доставка: $amount сум';
  }

  @override
  String get businessLiveCatalogCategory => 'Категория';

  @override
  String get businessLiveCatalogCategoryNone => 'Не выбрана';

  @override
  String get businessLiveCatalogCategoriesFailed => 'Категории не загрузились.';

  @override
  String get businessLiveCatalogPhotoAdd => 'Добавить фото';

  @override
  String get businessLiveCatalogPhotoRemove => 'Удалить фото';

  @override
  String get businessLiveCatalogPhotoRemoveTitle => 'Удалить это фото?';

  @override
  String businessLiveCatalogPhotoLabel(String title, int number) {
    return '$title, фото $number';
  }

  @override
  String get businessLiveCatalogPhotoInvalid =>
      'Выберите фото в формате JPEG, PNG или WebP.';

  @override
  String get businessLiveCatalogPhotoTooLarge =>
      'Фото больше 10 МБ. Выберите файл поменьше.';

  @override
  String businessLiveCatalogPhotoLimit(int count) {
    return 'У товара может быть до $count фото.';
  }

  @override
  String get businessLiveCatalogPhotoUnavailable =>
      'Сейчас фото не сохраняются. Попробуйте позже.';

  @override
  String get mapPointLabel => 'Точка на карте';

  @override
  String get mapPointHelp =>
      'Нажмите кнопку ниже или вставьте координаты из приложения карт.';

  @override
  String get mapPointRequired => 'Нужна точка на карте';

  @override
  String get mapPointInvalid => 'Например: 41.311081, 69.240562';

  @override
  String get mapPointUseDevice => 'Взять моё местоположение';

  @override
  String get mapPointDeviceFailed =>
      'Не удалось определить местоположение. Разрешите доступ в браузере или телефоне либо введите координаты сами.';

  @override
  String get addressNewTitle => 'Добавить адрес';

  @override
  String get addressEditTitle => 'Изменить адрес';

  @override
  String get addressLabel => 'Название адреса';

  @override
  String get addressDefaultLabel => 'Дом';

  @override
  String get addressRegion => 'Область или город';

  @override
  String get addressDistrict => 'Район';

  @override
  String get addressMahalla => 'Махалля';

  @override
  String get addressStreet => 'Улица';

  @override
  String get addressHouse => 'Дом';

  @override
  String get addressEntrance => 'Подъезд';

  @override
  String get addressFloor => 'Этаж';

  @override
  String get addressApartment => 'Квартира';

  @override
  String get addressLandmark => 'Ориентир';

  @override
  String get addressContactPhone => 'Телефон для связи';

  @override
  String get addressContactPhoneHelp =>
      'По этому номеру магазин позвонит о доставке.';

  @override
  String get addressContactPhoneInvalid => 'Введите номер телефона';

  @override
  String get addressStreetOrLandmark => 'Укажите улицу или ориентир';

  @override
  String get addressSaveFailed => 'Изменение не сохранено. Попробуйте ещё раз.';

  @override
  String addressEntranceValue(String value) {
    return 'подъезд $value';
  }

  @override
  String addressFloorValue(String value) {
    return 'этаж $value';
  }

  @override
  String addressApartmentValue(String value) {
    return 'кв. $value';
  }

  @override
  String addressLandmarkValue(String value) {
    return 'Ориентир: $value';
  }

  @override
  String get checkoutAddressTitle => 'Куда доставить';

  @override
  String get checkoutAddressSignIn => 'Войдите, чтобы выбрать адрес.';

  @override
  String get checkoutAddressLoadFailed => 'Адреса не загрузились.';

  @override
  String get checkoutAddressRequired => 'Добавьте или выберите адрес доставки.';

  @override
  String get checkoutOutOfDeliveryArea =>
      'Магазин не доставляет по этому адресу. Выберите другой адрес или самовывоз.';

  @override
  String get checkoutTooManyOpenOrders =>
      'Дождитесь завершения открытых заказов. После первого полученного заказа ограничения не будет.';

  @override
  String get checkoutPaymentCash => 'Оплата: наличными магазину при получении.';

  @override
  String get myOrdersStatusPacked => 'Готов — скоро отправят';

  @override
  String get myOrdersStatusOut => 'В пути';

  @override
  String get accountNotificationOrderOut => 'Ваш заказ в пути';

  @override
  String get businessOrdersStatusPacked => 'Готов, ещё не отправлен';

  @override
  String get businessOrdersStatusOut => 'В пути';

  @override
  String get businessOrdersMarkOut => 'Отправлен';

  @override
  String get businessOrdersPaid => 'Деньги получены';

  @override
  String get businessOrdersTakeCash => 'Наличные получены';

  @override
  String businessOrdersPhone(String phone) {
    return 'Телефон: $phone';
  }

  @override
  String businessOrdersPoint(String point) {
    return 'На карте: $point';
  }

  @override
  String businessOrdersDistance(String km) {
    return 'Расстояние: $km км (по прямой)';
  }

  @override
  String tradeRulesDeliveryPerKm(String fee, String perKm) {
    return '$fee + $perKm за км';
  }

  @override
  String tradeRulesDeliveryRadius(String km) {
    return 'до $km км';
  }

  @override
  String get tradeRulesDeliveryStartFee => 'Начальная цена, сум';

  @override
  String get tradeRulesDeliveryByDistance => 'Цена зависит от расстояния';

  @override
  String get tradeRulesPerKm => 'За каждый км, сум';

  @override
  String get tradeRulesPerKmHelp =>
      'Расстояние от филиала по прямой, округляется вверх до целого км.';

  @override
  String get tradeRulesRadius => 'Самое большое расстояние, км';

  @override
  String get tradeRulesRadiusHelp => 'Оставьте пустым, если ограничения нет.';

  @override
  String get tradeRulesRadiusHelpDistance =>
      'Заказы дальше этого расстояния не принимаются.';

  @override
  String tradeRulesRadiusInvalid(int max) {
    return 'Введите целое число от 1 до $max';
  }

  @override
  String get tradeRulesBranchPointNeeded =>
      'Сначала укажите точку на карте для каждого филиала.';

  @override
  String get addressDelete => 'Удалить';

  @override
  String get addressDeleteQuestion => 'Удалить этот адрес?';

  @override
  String get addressDeleteKeep => 'Оставить';

  @override
  String get tradeRulesDeliveryStartFeeHelp =>
      'Плата за расстояние добавляется к этой сумме.';

  @override
  String myOrdersPayWith(String provider) {
    return 'Оплатить через $provider';
  }

  @override
  String get myOrdersPaid => 'Оплачено';

  @override
  String get myOrdersPaymentPending => 'Идёт оплата';

  @override
  String get myOrdersRefunded => 'Деньги возвращены';

  @override
  String get myOrdersPayFailed =>
      'Не удалось открыть страницу оплаты. В списке показано текущее состояние заказа.';

  @override
  String get myOrdersPayLinkCopied =>
      'Ссылка на оплату скопирована. Откройте её в браузере.';

  @override
  String get reviewsTitle => 'Отзывы покупателей';

  @override
  String get reviewsEmpty => 'Отзывов пока нет.';

  @override
  String get reviewsLoadFailed => 'Не удалось загрузить отзывы.';

  @override
  String get reviewsRetry => 'Повторить';

  @override
  String get reviewsShowMore => 'Показать ещё';

  @override
  String reviewStars(int count) {
    return '$count из 5';
  }

  @override
  String reviewSummary(String average, int count) {
    return '$average · отзывов: $count';
  }

  @override
  String get reviewHidden => 'Скрыт модератором. Покупатели его не видят.';

  @override
  String reviewShopReply(String text) {
    return 'Ответ магазина: $text';
  }

  @override
  String get reviewReply => 'Ответить';

  @override
  String get reviewReplyChange => 'Изменить ответ';

  @override
  String get reviewReplyTitle => 'Ответ на отзыв';

  @override
  String get reviewReplyHint => 'Его увидят все.';

  @override
  String get reviewReplyFailed => 'Не удалось сохранить ответ.';

  @override
  String get reviewReport => 'Пожаловаться на отзыв';

  @override
  String get reviewDialogTitle => 'Как вам заказ?';

  @override
  String get reviewTextLabel => 'Комментарий (необязательно)';

  @override
  String get reviewCancel => 'Закрыть';

  @override
  String get reviewSend => 'Отправить';

  @override
  String get reportShop => 'Пожаловаться на магазин';

  @override
  String get reportTitle => 'Что не так?';

  @override
  String get reportReasonLabel => 'Причина';

  @override
  String get reportTextLabel => 'Подробности (необязательно)';

  @override
  String get reportReasonSpam => 'Спам или реклама';

  @override
  String get reportReasonAbuse => 'Оскорбления или угрозы';

  @override
  String get reportReasonFalse => 'Ложная информация';

  @override
  String get reportReasonProhibited => 'Запрещённые товары';

  @override
  String get reportReasonFraud => 'Мошенничество';

  @override
  String get reportReasonPersonalData => 'Чужие личные данные';

  @override
  String get reportReasonOther => 'Другое';

  @override
  String get reportSent => 'Жалоба отправлена. Модераторы её рассмотрят.';

  @override
  String get reportFailed => 'Не удалось отправить жалобу.';

  @override
  String get reportTooMany =>
      'Слишком много жалоб за сегодня. Попробуйте завтра.';

  @override
  String get reportSignIn => 'Войдите, чтобы отправить жалобу.';

  @override
  String get myOrdersReview => 'Оценить заказ';

  @override
  String myOrdersMyRating(int count) {
    return 'Ваша оценка: $count из 5';
  }

  @override
  String get myOrdersReviewFailed =>
      'Не удалось отправить отзыв. В списке показано текущее состояние заказа.';

  @override
  String get accountNotificationReviewReceived =>
      'Новый отзыв о вашем магазине';

  @override
  String get accountNotificationReviewReplied => 'Магазин ответил на ваш отзыв';

  @override
  String get businessReviewsUnavailable =>
      'Отзывы появятся здесь, когда будет подключён ваш проверенный бизнес.';

  @override
  String get helpTitle => 'Помощь';

  @override
  String get helpProfileSubtitle => 'Частые вопросы и поддержка';

  @override
  String get helpCancelQuestion => 'Как отменить заказ?';

  @override
  String get helpCancelAnswer =>
      'Откройте «Мои заказы» и нажмите отмену. Это возможно, пока магазин не принял заказ. После этого напишите нам.';

  @override
  String get helpPayQuestion => 'Как оплатить?';

  @override
  String get helpPayAnswer =>
      'Наличными при получении. Если магазин принимает онлайн-оплату, на принятом заказе появится кнопка.';

  @override
  String get helpDeliveryQuestion => 'Сколько стоит доставка?';

  @override
  String get helpDeliveryAnswer =>
      'Каждый магазин назначает свою цену. Вы видите её до оформления заказа.';

  @override
  String get helpExpiredQuestion => 'Что, если магазин не отвечает?';

  @override
  String get helpExpiredAnswer =>
      'Через некоторое время заказ закроется сам, и вы ничего не платите.';

  @override
  String get supportAsk => 'Написать в поддержку';

  @override
  String get supportCategoryLabel => 'Тема';

  @override
  String get supportCategoryOrder => 'Заказ';

  @override
  String get supportCategoryPayment => 'Оплата';

  @override
  String get supportCategoryDelivery => 'Доставка';

  @override
  String get supportCategoryBusiness => 'Мой бизнес';

  @override
  String get supportCategoryAccount => 'Аккаунт';

  @override
  String get supportCategoryOther => 'Другое';

  @override
  String get supportTextLabel => 'Что случилось?';

  @override
  String get supportSent => 'Отправлено. Ответ появится в разделе «Помощь».';

  @override
  String get supportFailed => 'Не удалось отправить. Попробуйте ещё раз.';

  @override
  String get supportTooMany =>
      'Слишком много обращений за сегодня. Попробуйте завтра.';

  @override
  String get supportSignIn => 'Войдите, чтобы написать в поддержку.';

  @override
  String get supportLoadFailed => 'Не удалось загрузить ваши обращения.';

  @override
  String get supportMine => 'Мои обращения';

  @override
  String get supportWaiting => 'Ожидает ответа';

  @override
  String supportAnswer(String text) {
    return 'Ответ: $text';
  }

  @override
  String get myOrdersProblem => 'Сообщить о проблеме';

  @override
  String get accountNotificationSupportAnswered => 'Поддержка вам ответила';

  @override
  String get accountNotificationSupportBody =>
      'Читайте в разделе «Профиль» → «Помощь»';

  @override
  String get staffTitle => 'Сотрудники';

  @override
  String get staffTabApplications => 'Заявки';

  @override
  String get staffTabReports => 'Жалобы';

  @override
  String get staffTabAudit => 'Журнал действий';

  @override
  String get staffTabTickets => 'Обращения';

  @override
  String get staffTabSearch => 'Поиск';

  @override
  String get staffNoRole => 'У вашего аккаунта нет роли сотрудника.';

  @override
  String get staffSignIn => 'Сначала войдите.';

  @override
  String get staffLoadFailed => 'Не удалось загрузить.';

  @override
  String get staffActionFailed =>
      'Не получилось. В списке показано текущее состояние.';

  @override
  String get staffEmpty => 'Здесь пусто.';

  @override
  String staffFirstRows(int count) {
    return 'Показаны только $count строк.';
  }

  @override
  String get staffNothingFound => 'Ничего не найдено.';

  @override
  String get staffConfirm => 'Да';

  @override
  String get staffLegalName => 'Юридическое название';

  @override
  String get staffRegistrationId => 'Регистрационный номер';

  @override
  String get staffTaxId => 'ИНН';

  @override
  String get staffEmail => 'Почта';

  @override
  String get staffStatusDraft => 'Черновик';

  @override
  String get staffStatusSubmitted => 'Подана';

  @override
  String get staffStatusUnderReview => 'На проверке';

  @override
  String get staffStatusVerified => 'Подтверждён';

  @override
  String get staffStatusRejected => 'Отклонён';

  @override
  String get staffStatusSuspended => 'Приостановлен';

  @override
  String get staffBeginReview => 'Начать проверку';

  @override
  String get staffVerify => 'Подтвердить';

  @override
  String get staffReject => 'Отклонить';

  @override
  String get staffSuspend => 'Приостановить';

  @override
  String get staffReinstate => 'Вернуть на проверку';

  @override
  String get staffRejectReason => 'Почему отклонить?';

  @override
  String get staffRejectIncomplete => 'Неполные данные';

  @override
  String get staffRejectMismatch => 'Данные регистрации не совпадают';

  @override
  String get staffRejectJurisdiction => 'Страна не поддерживается';

  @override
  String get staffRejectPolicy => 'Нарушает правила';

  @override
  String get staffDecisionReason => 'Причина решения';

  @override
  String get staffHideReview => 'Скрыть отзыв';

  @override
  String get staffReportJustified => 'Жалоба верна';

  @override
  String get staffReportDismiss => 'Отклонить жалобу';

  @override
  String get staffAnswerTitle => 'Ответ';

  @override
  String get staffAnswerHint => 'Человек получит уведомление.';

  @override
  String staffOrderNumber(String id) {
    return 'Заказ: $id';
  }

  @override
  String staffOrderCount(int count) {
    return 'заказов: $count';
  }

  @override
  String get staffShowOrders => 'Показать заказы';

  @override
  String get staffSearchLabel => 'Телефон, номер заказа или название бизнеса';

  @override
  String get staffSearchHint =>
      'Номер телефона вводите полностью, с +998. Каждый поиск по телефону записывается.';

  @override
  String get legalTerms => 'Условия использования';

  @override
  String get legalPrivacy => 'Политика конфиденциальности';

  @override
  String get shopsTitle => 'Все магазины';

  @override
  String get shopsEmptyTitle => 'Пока нет магазинов';

  @override
  String get shopsEmptyBody => 'Первые магазины скоро появятся здесь.';

  @override
  String get shopsLoadFailedTitle => 'Магазины не загрузились';

  @override
  String get shopsLoadFailedBody => 'Проверьте интернет и попробуйте ещё раз.';

  @override
  String shopDistanceMeters(String meters) {
    return '$meters м';
  }

  @override
  String shopDistanceKm(String km) {
    return '$km км';
  }

  @override
  String get shopNoAddress => 'Магазин ещё не указал адрес.';

  @override
  String get shopItemSoldOut => 'Закончилось';

  @override
  String get shopItemNotOrderable => 'Пока нельзя заказать';

  @override
  String get cartOtherShopTitle => 'Заменить корзину?';

  @override
  String cartOtherShopBody(String shop) {
    return 'В корзине товары магазина «$shop». Один заказ можно сделать только в одном магазине. Если продолжить, старая корзина очистится.';
  }

  @override
  String get cartOtherShopConfirm => 'Заменить';

  @override
  String get cartLimitReached => 'Больше добавить в корзину нельзя.';

  @override
  String get cartTotalNote =>
      'Скидка и доставка рассчитываются на следующей странице.';

  @override
  String get checkoutSignInAction => 'Войти';

  @override
  String get notificationsSignInTitle => 'Войдите в аккаунт';

  @override
  String get notificationsSignInBody =>
      'Войдите, чтобы видеть новости о заказах.';
}
