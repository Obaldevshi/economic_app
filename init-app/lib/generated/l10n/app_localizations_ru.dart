// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get passwordTooLong =>
      'Пароль слишком длинный: максимум 72 байта UTF-8 (один символ может занимать несколько байтов).';

  @override
  String get downloadAndroidApp => 'Скачать для Android · APK';

  @override
  String get lastNameOptional => 'Фамилия (необязательно)';

  @override
  String get lightPalette => 'Палитра светлой темы';

  @override
  String get darkPalette => 'Палитра тёмной темы';

  @override
  String get customColor => 'Свой цвет · HEX';

  @override
  String get colorHue => 'Оттенок';

  @override
  String get resetPalette => 'Сбросить палитру';

  @override
  String get invalidColor => 'Введите 6 символов: 0–9, A–F';

  @override
  String get pinCreate => 'Создайте PIN-код';

  @override
  String get pinEnter => 'Введите PIN-код';

  @override
  String get pinHint =>
      'Четыре цифры для локальной блокировки. Пароль аккаунта остаётся нужен для входа и синхронизации.';

  @override
  String get pinConfirm => 'Повторите PIN-код';

  @override
  String get pinFourDigits => 'PIN-код · 4 цифры';

  @override
  String get pinMismatch => 'PIN-коды не совпадают. Начните заново.';

  @override
  String get pinIncorrect => 'Неверный PIN-код';

  @override
  String pinWait(int seconds) {
    return 'Повторите через $seconds с.';
  }

  @override
  String get pinStorageError =>
      'Не удалось прочитать или сохранить PIN. Войдите с паролем.';

  @override
  String get pinLater => 'Позже / отменить';

  @override
  String get pinUsePassword => 'Войти с паролем';

  @override
  String get pinSettings => 'Настроить / изменить PIN';

  @override
  String get pinRemove => 'Отключить PIN';

  @override
  String get pinVerifyFirst => 'Сначала подтвердите текущий PIN';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get offlineStorageError =>
      'Не удалось сохранить данные на телефоне. Проверьте свободное место.';

  @override
  String get offlineAvailable =>
      'Офлайн: доступны загруженные данные. Новые записи сохраняются на телефоне.';

  @override
  String get syncConflict =>
      'Изменения не синхронизированы. Серверная запись изменилась или требует проверки.';

  @override
  String get syncLogin =>
      'Войдите снова для синхронизации. Локальные записи сохранены.';

  @override
  String syncPending(int count) {
    return 'Ожидают синхронизации: $count';
  }

  @override
  String get syncInProgress => 'Синхронизация…';

  @override
  String get syncNow => 'Синхронизировать';

  @override
  String get syncKeepLocal => 'Оставить мою версию';

  @override
  String get syncOverwriteWarning =>
      'Моя версия заменит данные этой записи на сервере. Продолжить?';

  @override
  String get syncKeepServer => 'Убрать из очереди';

  @override
  String get syncDiscardWarning =>
      'Убрать проблемную операцию и связанные с ней локальные записи из очереди? Серверные записи не удаляются. Отменённые локальные изменения будут потеряны.';

  @override
  String get offlineInitialData =>
      'Сначала подключитесь к интернету и загрузите журнал этого аккаунта.';

  @override
  String get syncBeforeCurrency =>
      'Перед сменой валюты синхронизируйте записи и подключитесь к интернету.';

  @override
  String get localAccountChanged => 'Аккаунт изменился. Откройте экран заново.';

  @override
  String get savedOnDevice => 'Сохранено на телефоне';

  @override
  String get impulseIconAlcohol => 'Алкоголь';

  @override
  String get impulseIconSnacks => 'Снеки и сладости';

  @override
  String get impulseIconBakery => 'Выпечка';

  @override
  String get impulseIconSoda => 'Газировка';

  @override
  String get impulseIconEnergyDrink => 'Энергетики';

  @override
  String get impulseIconFastFood => 'Фастфуд';

  @override
  String get impulseIconCinema => 'Кино';

  @override
  String get impulseIconGames => 'Игры и донаты';

  @override
  String get impulseIconClothes => 'Одежда';

  @override
  String get impulseIconCosmetics => 'Косметика';

  @override
  String get impulseIconGadgets => 'Гаджеты';

  @override
  String get impulseIconGifts => 'Подарки';

  @override
  String get impulseIconHobbies => 'Книги и хобби';

  @override
  String projectionPeriod(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years лет',
      many: '$years лет',
      few: '$years года',
      one: '$years год',
    );
    return '$_temp0';
  }

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get financialSettings => 'Финансовые настройки';

  @override
  String get financialRegion => 'Финансовый регион';

  @override
  String get recordCurrency => 'Валюта записей';

  @override
  String get displayCurrency => 'Валюта просмотра';

  @override
  String get currencyLedgerHint =>
      'Валюта записей переключает отдельный журнал. Старые записи и цели остаются в прежней валюте. Для просмотра эквивалента используйте валюту просмотра.';

  @override
  String get regionalDefaultsHint =>
      'Регион предлагает валюту, стартовые цены и ориентир ставки. Цены добавляются только в пустой журнал; ваши правки сохраняются.';

  @override
  String get applyRegionDefaults => 'Применить настройки региона';

  @override
  String get conversionHint =>
      'Пересчёт по одному последнему официальному курсу ЦБ. Записи не меняются. Это не курс покупки в банке и не прогноз курса; ставка вклада, налоги и комиссии не пересчитываются.';

  @override
  String get rateReferenceHint =>
      'Ставка — редактируемый сценарий, не обещание доходности. Источник и период ориентира указаны ниже.';

  @override
  String get rateNeedsInput =>
      'Для региона нет подтверждённого ориентира: стартовая ставка 0%. Укажите условия своего вклада.';

  @override
  String exchangeRateDate(String date) {
    return 'Курс ЦБ · $date';
  }

  @override
  String get currencyChanged =>
      'Валюта записей изменилась. Обновите данные и повторите действие.';

  @override
  String get starterPricesHint =>
      'Цены в стандартном списке — ориентировочные стартовые значения, не статистические средние. Отредактируйте их под свои покупки.';

  @override
  String get widgetEmptyHint =>
      'Выберите до трёх избранных импульсов. Нажатие откроет подтверждение экономии.';

  @override
  String get chooseLanguage => 'Выбрать язык';

  @override
  String get coinLanguageHint =>
      'Знак валюты в логотипе — условная региональная ассоциация. Язык не пересчитывает суммы и не меняет валюту ваших записей.';

  @override
  String get appName => 'Не потратил';

  @override
  String get appTagline => 'Маленькие решения. Большие накопления.';

  @override
  String get welcomeBack => 'С возвращением';

  @override
  String get loginSubtitle => 'Войдите, чтобы продолжить';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get registerSubtitle => 'Заполните данные для регистрации';

  @override
  String get login => 'Вход';

  @override
  String get register => 'Регистрация';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'Введите email';

  @override
  String get password => 'Пароль';

  @override
  String get passwordHint => 'Введите пароль';

  @override
  String get createPasswordHint => 'Придумайте пароль';

  @override
  String get firstName => 'Имя';

  @override
  String get firstNameHint => 'Введите имя';

  @override
  String get lastName => 'Фамилия';

  @override
  String get lastNameHint => 'Введите фамилию';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get dontHaveAccount => 'Нет аккаунта?';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт?';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get signIn => 'Войти';

  @override
  String get or => 'или';

  @override
  String get createAccountButton => 'Создать аккаунт';

  @override
  String get accountCreatedSuccessfully => 'Аккаунт создан';

  @override
  String get home => 'Экономия';

  @override
  String get homeWelcome => 'Design System';

  @override
  String get homeDescription =>
      'Цвета, типографика и компоненты. Меняйте тему и язык в реальном времени.';

  @override
  String get homeFeatureCategories =>
      'Управление категориями: CRUD и пагинация';

  @override
  String get homeFeatureProfile => 'Профиль, тема и язык';

  @override
  String get homeUiKitTitle => 'UI Kit';

  @override
  String get homeUiKitSubtitle => 'Дизайн-система';

  @override
  String get homeUiKitDescription =>
      'Лёгкие сплошные поверхности, токены и компоненты для плавной работы.';

  @override
  String get homeSectionAppearance => 'Оформление';

  @override
  String get homeSectionColors => 'Цвета';

  @override
  String get homeSectionTypography => 'Типографика';

  @override
  String get homeSectionComponents => 'Компоненты';

  @override
  String get homeSectionTokens => 'Токены';

  @override
  String get colorPrimary => 'Primary';

  @override
  String get colorPrimaryLight => 'Primary Light';

  @override
  String get colorPrimaryDark => 'Primary Dark';

  @override
  String get colorSecondary => 'Secondary';

  @override
  String get colorSuccess => 'Success';

  @override
  String get colorWarning => 'Warning';

  @override
  String get colorError => 'Error';

  @override
  String get colorSurface => 'Surface';

  @override
  String get colorBackground => 'Background';

  @override
  String get homeShowDialog => 'Показать диалог';

  @override
  String get homeDialogDemoTitle => 'Демо диалога';

  @override
  String get homeDialogDemoContent => 'Это диалог подтверждения из UI Kit.';

  @override
  String get homeFontFamily => 'Шрифт';

  @override
  String get homeFontRegular => 'Regular';

  @override
  String get homeFontMedium => 'Medium';

  @override
  String get homeFontBold => 'Bold';

  @override
  String get homeSpacing => 'Отступы';

  @override
  String get homeRadius => 'Скругление';

  @override
  String get homeGlassTokens => 'Поверхности';

  @override
  String get homeDemoInputLabel => 'Пример поля';

  @override
  String get homeDemoInputHint => 'Введите текст…';

  @override
  String get homeToggleLoading => 'Переключить загрузку';

  @override
  String get homeGlassOnLight => 'Обычная';

  @override
  String get homeGlassPanel => 'Панель';

  @override
  String get homeGlassOnGradient => 'Акцентная';

  @override
  String get homeTypographySample =>
      'Съешь же ещё этих мягких французских булок';

  @override
  String get categories => 'Категории';

  @override
  String get profile => 'Профиль';

  @override
  String get profileSectionAccount => 'Аккаунт';

  @override
  String get addCategory => 'Добавить категорию';

  @override
  String get editCategory => 'Редактировать категорию';

  @override
  String get deleteCategory => 'Удалить категорию';

  @override
  String get categoryName => 'Название категории';

  @override
  String get categoryNameRequired => 'Укажите название категории';

  @override
  String get categoryNameTooShort => 'Название слишком короткое';

  @override
  String get updateCategory => 'Обновить категорию';

  @override
  String get deleteCategoryConfirmation => 'Удалить эту категорию?';

  @override
  String get categoryDeletedSuccessfully => 'Категория удалена';

  @override
  String get categoryUpdatedSuccessfully => 'Категория обновлена';

  @override
  String get noCategoriesYet => 'Категорий пока нет';

  @override
  String get noCategoriesFound => 'Категории не найдены';

  @override
  String get addFirstCategory => 'Добавьте первую категорию';

  @override
  String get tryDifferentSearch => 'Попробуйте другой запрос';

  @override
  String get searchCategories => 'Поиск категорий';

  @override
  String get addNewCategoryTooltip => 'Добавить категорию';

  @override
  String get editProfile => 'Редактировать профиль';

  @override
  String get updatePersonalInfo => 'Обновить личные данные';

  @override
  String get personalInformation => 'Личная информация';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get changePassword => 'Сменить пароль';

  @override
  String get changePasswordTitle => 'Смена пароля';

  @override
  String get changePasswordButton => 'Обновить пароль';

  @override
  String get security => 'Безопасность';

  @override
  String get logout => 'Выйти';

  @override
  String get logoutConfirmation => 'Вы уверены, что хотите выйти?';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get error => 'Ошибка';

  @override
  String get loading => 'Загрузка';

  @override
  String get retry => 'Повторить';

  @override
  String get version => 'Версия';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get confirmNewPassword => 'Подтвердите новый пароль';

  @override
  String get enterCurrentPassword => 'Введите текущий пароль';

  @override
  String get enterNewPassword => 'Введите новый пароль';

  @override
  String get confirmYourNewPassword => 'Подтвердите новый пароль';

  @override
  String get currentPasswordRequired => 'Укажите текущий пароль';

  @override
  String get newPasswordRequired => 'Укажите новый пароль';

  @override
  String get passwordChangedSuccessfully => 'Пароль изменён';

  @override
  String get profileUpdatedSuccessfully => 'Профиль обновлён';

  @override
  String get accountDeletedSuccessfully => 'Аккаунт удалён';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountConfirmation => 'Удалить аккаунт безвозвратно?';

  @override
  String get deleteAccountDescription =>
      'Безвозвратно удалить аккаунт и все данные';

  @override
  String get deleteAccountWarning =>
      'Это действие нельзя отменить. Все данные будут удалены.';

  @override
  String get dangerZone => 'Опасная зона';

  @override
  String get manageAccount => 'Управление аккаунтом';

  @override
  String get emailRequired => 'Укажите email';

  @override
  String get emailInvalid => 'Введите корректный email';

  @override
  String get passwordRequired => 'Укажите пароль';

  @override
  String passwordTooShort(int minLength) {
    return 'Пароль должен быть не короче $minLength символов';
  }

  @override
  String newPasswordTooShort(int minLength) {
    return 'Новый пароль должен быть не короче $minLength символов';
  }

  @override
  String fieldRequired(String fieldName) {
    return 'Поле «$fieldName» обязательно';
  }

  @override
  String fieldTooShort(String fieldName, int minLength) {
    return 'Поле «$fieldName» должно быть не короче $minLength символов';
  }

  @override
  String nameLettersOnly(String fieldName) {
    return 'Поле «$fieldName» должно содержать только буквы';
  }

  @override
  String numberRequired(Object fieldName) {
    return 'Поле «$fieldName» обязательно';
  }

  @override
  String numberInvalid(Object fieldName) {
    return 'Поле «$fieldName» должно быть числом';
  }

  @override
  String numberMustBePositive(Object fieldName) {
    return 'Поле «$fieldName» должно быть больше нуля';
  }

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get last7Days => 'Последние 7 дней';

  @override
  String get last30Days => 'Последние 30 дней';

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String get past => 'Ранее';

  @override
  String get ok => 'ОК';

  @override
  String get offlineBanner => 'Нет подключения к интернету';

  @override
  String get loadMore => 'Загрузить ещё';

  @override
  String get appearance => 'Оформление';

  @override
  String get appearanceDescription => 'Светлая, тёмная или системная тема';

  @override
  String get language => 'Язык';

  @override
  String get languageDescription => 'Язык интерфейса';

  @override
  String get languageSystem => 'Системный';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get errorBadRequest => 'Некорректный запрос';

  @override
  String get errorUnauthorized => 'Не авторизован';

  @override
  String get errorAccessDenied => 'Доступ запрещён';

  @override
  String get errorNotFound => 'Не найдено';

  @override
  String get errorTimeout => 'Превышено время ожидания';

  @override
  String get errorValidation => 'Ошибка валидации';

  @override
  String get errorTooManyRequests => 'Слишком много запросов';

  @override
  String get errorServer => 'Ошибка сервера';

  @override
  String get errorBadGateway => 'Ошибка шлюза';

  @override
  String get errorServiceUnavailable => 'Сервис недоступен';

  @override
  String get errorGatewayTimeout => 'Таймаут шлюза';

  @override
  String get errorClient => 'Ошибка клиента';

  @override
  String get errorRequestCancelled => 'Запрос отменён';

  @override
  String get errorInvalidCredentials => 'Неверные учётные данные';

  @override
  String get errorResourceExists => 'Ресурс уже существует';

  @override
  String get savingsTagline =>
      'Превращайте каждый отказ от импульса в будущий капитал';

  @override
  String get recordSaving => 'Я не потратил';

  @override
  String get savedToday => 'Сэкономлено сегодня';

  @override
  String get savedThisMonth => 'За этот месяц';

  @override
  String get savedTotal => 'Всего сэкономлено';

  @override
  String get investedTotal => 'Реально отложено';

  @override
  String get monthlyPace => 'Темп за месяц';

  @override
  String get futureProjection => 'Будущие накопления';

  @override
  String get yearsAtCurrentPace => 'лет при текущем темпе';

  @override
  String get interestIncome => 'Доход по процентам';

  @override
  String get contributions => 'Ваши пополнения';

  @override
  String get savingsDynamics => 'Экономия по месяцам';

  @override
  String get recentSavings => 'Последние решения';

  @override
  String get noSavingsYet => 'Экономии пока нет';

  @override
  String get habits => 'Импульсы';

  @override
  String get habitsDescription =>
      'Настройте цены и быстрые действия для покупок, от которых хотите отказаться';

  @override
  String get history => 'История';

  @override
  String get historyDescription =>
      'Все небольшие решения в пользу вашего будущего';

  @override
  String get goals => 'Цели';

  @override
  String get addGoal => 'Добавить цель';

  @override
  String get goalName => 'Название цели';

  @override
  String get targetAmount => 'Целевая сумма';

  @override
  String get noGoalsYet => 'Добавьте цель, чтобы видеть прогресс';

  @override
  String get impulseItem => 'От чего отказались?';

  @override
  String get amount => 'Сумма';

  @override
  String get actuallySetAside => 'Я действительно отложил эти деньги';

  @override
  String get actuallySetAsideDescription =>
      'Отделяет потенциальную экономию от реального капитала';

  @override
  String get noteOptional => 'Комментарий (необязательно)';

  @override
  String get record => 'Записать';

  @override
  String get editHabit => 'Изменить импульс';

  @override
  String get addHabit => 'Добавить импульс';

  @override
  String get habitName => 'Название импульса';

  @override
  String get defaultPrice => 'Обычная цена';

  @override
  String get timesPerWeek => 'Раз в неделю';

  @override
  String get frequencyZeroHint => '0 — один раз в месяц';

  @override
  String get oncePerMonth => 'раз в месяц';

  @override
  String get chooseIcon => 'Иконка';

  @override
  String get deleteHabitConfirmation =>
      'Удалить это быстрое действие? Существующая история сохранится.';

  @override
  String get deleteSavingConfirmation => 'Удалить эту запись об экономии?';

  @override
  String get noHabits => 'Импульсивных трат пока нет';

  @override
  String get noHistory => 'Здесь появится история вашей экономии';

  @override
  String get weekShort => 'нед.';

  @override
  String get rateAndHorizon => 'Ставка и горизонт';

  @override
  String get annualRate => 'Годовая ставка по вкладу';

  @override
  String get projectionYears => 'Горизонт прогноза, лет';

  @override
  String get apply => 'Применить';

  @override
  String get noData => 'Пока недостаточно данных';

  @override
  String get quickChoices => 'Быстрый выбор';

  @override
  String get quickChoicesDescription =>
      'Отметьте покупку, от которой отказались прямо сейчас';

  @override
  String get recordThisSaving => 'Не потратил';

  @override
  String get annualPotential => 'Потенциал за год';

  @override
  String get weeklyPotential => 'Обычно за неделю';

  @override
  String get savingsBreakdown => 'Из чего складывается капитал';

  @override
  String get topSavingsSources => 'Что приносит больше экономии';

  @override
  String get currentPace => 'Текущий темп';

  @override
  String get decisionCount => 'Решений в пользу себя';

  @override
  String get allSavings => 'Все решения';

  @override
  String get realSavings => 'Реально отложено';

  @override
  String get potentialSavings => 'Пока не отложено';

  @override
  String get compoundEffect => 'Эффект сложного процента';

  @override
  String get projectionExplanation =>
      'Это сценарий, а не баланс счёта: вся учтённая экономия откладывается, темп последних 90 дней сохраняется, проценты начисляются ежемесячно. Ставка условная, доходность не гарантирована.';

  @override
  String get impulseAnnualHint => 'Если отказываться с выбранной частотой';

  @override
  String projectionScenario(int years, String rate) {
    return 'Через $years г. при $rate% годовых и ежемесячном пополнении. Предполагается, что вся экономия откладывается; доходность не гарантирована.';
  }

  @override
  String projectionAfterYears(int years) {
    return 'Через $years г. с процентами';
  }

  @override
  String get oneSkippedPurchase => 'Один отказ';

  @override
  String get regularlySkippedPurchases => 'Регулярные отказы';

  @override
  String get editImpulse => 'Настроить';

  @override
  String get historyOverview => 'Итог ваших решений';

  @override
  String get noFilteredHistory =>
      'В загруженных записях этой группы пока нет решений';

  @override
  String get loadMoreHistory => 'Показать ещё';

  @override
  String historyLoadedCount(int count, int total) {
    return 'Загружено $count из $total решений';
  }

  @override
  String get projectionTableTitle => 'Суммы по годам';

  @override
  String get projectionTableYear => 'Год';

  @override
  String get projectionTableTotal => 'Итого';

  @override
  String get habitPaused => 'На паузе · не входит в общий потенциал';

  @override
  String get showPassword => 'Показать пароль';

  @override
  String get hidePassword => 'Скрыть пароль';

  @override
  String get editSaving => 'Изменить запись';

  @override
  String get moneyFormatError =>
      'Укажите сумму: до 10 цифр и не более 2 знаков после запятой';

  @override
  String get frequencyRangeError => 'Укажите целое число от 0 до 50';

  @override
  String get habitActive => 'Учитывать эту привычку';

  @override
  String get habitActiveDescription =>
      'На паузе она не входит в быстрый выбор и общий потенциал; история остаётся';

  @override
  String get editGoal => 'Изменить цель';

  @override
  String get goalReached => 'Сумма для цели уже отложена';

  @override
  String goalRemaining(String amount) {
    return 'Осталось отложить $amount';
  }

  @override
  String get goalProgressExplanation =>
      'Прогресс учитывает только деньги, выделенные на эту цель. Одна сумма не считается сразу в нескольких целях.';

  @override
  String get rateFormatError =>
      'Укажите ставку от 0 до 100% с точностью до двух знаков';

  @override
  String get savingRecordedMessage => 'Решение записано';

  @override
  String get savingUpdatedMessage => 'Запись обновлена';

  @override
  String get habitSavedMessage => 'Привычка сохранена';

  @override
  String get goalSavedMessage => 'Цель сохранена';

  @override
  String get settingsSavedMessage => 'Прогноз обновлён';

  @override
  String get entryDeletedMessage => 'Запись удалена';

  @override
  String get changesSavedMessage => 'Изменения сохранены';

  @override
  String get savingsSummaryUnavailable =>
      'Общие суммы пока недоступны — записи истории сохранены';

  @override
  String get savingsDataLoadFailed =>
      'Не удалось загрузить данные. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get refresh => 'Обновить';

  @override
  String get monthlyAmounts => 'Суммы по месяцам';

  @override
  String get customSaving => 'Другое решение';

  @override
  String get customSavingHint => 'Разовая запись: новая привычка не создаётся.';

  @override
  String oneDecisionProjection(int years, String amount) {
    return 'Один отказ: $amount через $years г.';
  }

  @override
  String oneDecisionProjectionHint(String rate) {
    return 'Если отложить эту сумму сейчас под $rate% годовых с ежемесячной капитализацией, без новых пополнений. Это условный сценарий, не обещание доходности.';
  }

  @override
  String get impulseIconCoffee => 'Кофе';

  @override
  String get impulseIconRestaurant => 'Кафе и рестораны';

  @override
  String get impulseIconDelivery => 'Доставка еды';

  @override
  String get impulseIconSmoking => 'Сигареты';

  @override
  String get impulseIconTaxi => 'Такси';

  @override
  String get impulseIconShopping => 'Покупки';

  @override
  String get impulseIconSubscription => 'Подписки';

  @override
  String get impulseIconOther => 'Другое';

  @override
  String get scenarioComparison => 'А если покупать реже?';

  @override
  String scenarioPrice(String amount, String rate) {
    return 'Цена: $amount · условная ставка: $rate%';
  }

  @override
  String get scenarioBaseline => 'Сейчас';

  @override
  String get scenarioModerate => 'Умеренный вариант';

  @override
  String get scenarioMinimal => 'Минимальный вариант';

  @override
  String scenarioFrequency(String name, int count) {
    return '$name: $count покупок в неделю';
  }

  @override
  String get scenarioOwnMoney => 'Свои деньги';

  @override
  String get scenarioAssumptions =>
      'Разница относительно текущей частоты. 52 недели в году, вся экономия откладывается в конце каждого месяца, проценты капитализируются ежемесячно. Без начального капитала, налогов и инфляции; доходность не гарантирована. Это расчёт, не запись в истории.';

  @override
  String get allocateGoal => 'Выделить деньги';

  @override
  String get allocatedAmount => 'Всего выделено на цель';

  @override
  String unallocatedMoney(String amount) {
    return 'Свободно для целей: $amount';
  }

  @override
  String allocationCapacity(String amount) {
    return 'Можно выделить на эту цель до $amount';
  }

  @override
  String get allocationInvalid =>
      'Введите сумму от 0, не более двух знаков после запятой';

  @override
  String get allocationTooLarge =>
      'Не хватает свободных денег или превышена сумма цели';

  @override
  String get goalBelowAllocation => 'Сначала освободите лишние деньги из цели';

  @override
  String get releaseAllocationsFirst =>
      'Эти деньги распределены по целям. Сначала уменьшите выделенные суммы.';

  @override
  String get releaseGoalMoney => 'Освободить деньги этой цели';

  @override
  String get allocationHint =>
      'Вы задаёте итоговую выделенную сумму, а не добавляете её повторно. 0 возвращает деньги в свободный остаток. Перевод в банке не выполняется.';

  @override
  String get allocationSaved => 'Деньги распределены';

  @override
  String get savingReceipt => 'Чек несостоявшейся покупки';

  @override
  String get weeklyReceipt => 'Мои решения за 7 дней';

  @override
  String get receiptPurchaseNotMade => 'Покупка не состоялась';

  @override
  String get receiptPrivateDecision => 'Решение в пользу себя';

  @override
  String get receiptFooter =>
      'Личная запись об отказе от покупки. Не банковский баланс и не кассовый чек.';

  @override
  String get receiptHideName => 'Скрыть название покупки';

  @override
  String get receiptExport => 'Сохранить / отправить PNG';

  @override
  String get receiptExportFailed =>
      'Не удалось сохранить чек. Попробуйте ещё раз.';

  @override
  String get favoriteActions => 'Мои три быстрых решения';

  @override
  String get favoriteActionsHint =>
      'В меню привычки выберите «В избранное». До трёх действий появятся здесь и в виджете телефона. Для виджета удерживайте рабочий стол → Виджеты → Не потратил.';

  @override
  String get addFavorite => 'В избранное / виджет';

  @override
  String get removeFavorite => 'Убрать из избранного';

  @override
  String get favoriteLimit =>
      'В избранном уже три действия. Сначала уберите одно.';

  @override
  String get widgetItemUnavailable =>
      'Этот импульс удалён, на паузе или недоступен этому аккаунту';

  @override
  String get spentTab => 'Потратил';

  @override
  String get forecastTab => 'Прогноз';

  @override
  String get homeActualHint =>
      'Ожидания — во вкладке «Прогноз». Здесь только ваши решения: учтённая экономия ещё не означает перевод денег на накопления.';

  @override
  String get recordSpent => 'Записать покупку';

  @override
  String get openForecast => 'Посмотреть прогноз';

  @override
  String get spentIntro =>
      'Здесь только импульсивные покупки, не повседневные расходы. Запись помогает заметить привычку, а не ругать себя. Учтённая экономия и цели не меняются.';

  @override
  String get spentPrincipal => 'Потрачено на импульсы';

  @override
  String get spentHistory => 'История импульсивных покупок';

  @override
  String get noSpentYet =>
      'Пока покупок нет. Если импульс победил, его можно спокойно записать здесь.';

  @override
  String get spentOpportunity => 'Возможный упущенный эффект';

  @override
  String get spentMissedInterest => 'Возможные недополученные проценты';

  @override
  String spentPossibleTotal(String amount) {
    return 'Сама сумма + проценты: $amount';
  }

  @override
  String spentAssumptions(String rate) {
    return 'Сценарий с сегодняшнего дня: если бы всю потраченную сумму отложить сейчас под $rate% годовых с ежемесячной капитализацией, без новых пополнений, налогов и инфляции. Это не реальный долг и не гарантированный доход. Сама покупка не считается потерянными процентами.';
  }

  @override
  String get spentFormHint =>
      'Запишите только необязательную импульсивную покупку. Это не запись экономии и не списание с ваших целей.';

  @override
  String get deleteSpentConfirm =>
      'Удалить запись о покупке? Учтённая экономия и цели не изменятся.';

  @override
  String spentLoadedCount(int count, int total) {
    return 'Загружено $count из $total покупок';
  }

  @override
  String spentMissedLine(String amount, int years) {
    return 'Возможные проценты за $years г.: $amount';
  }

  @override
  String get spentRecordedMessage => 'Покупка записана';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get resetPasswordTitle => 'Восстановление пароля';

  @override
  String get resetPasswordDescription =>
      'Верните доступ по коду из письма. Нужен интернет.';

  @override
  String get sendResetCode => 'Отправить код';

  @override
  String resetCodeNotice(String email) {
    return 'Если адрес $email зарегистрирован, на него придёт код. Проверьте также папку «Спам». Код действует 10 минут; после повторной отправки используйте самый новый.';
  }

  @override
  String get resetCodeLabel => 'Код из письма';

  @override
  String get resetCodeHint => '6 цифр';

  @override
  String get resetCodeFormat => 'Введите шестизначный код из письма';

  @override
  String get resetPasswordSubmit => 'Установить новый пароль';

  @override
  String get resetPasswordSuccess => 'Пароль изменён';

  @override
  String get resetPasswordSuccessHint =>
      'Войдите с новым паролем. Старые серверные сеансы отозваны; записи экономии и локальный журнал сохранены.';

  @override
  String get resetResendCode => 'Отправить код повторно';

  @override
  String resetResendCountdown(int seconds) {
    return 'Повторить через $seconds с';
  }

  @override
  String get resetChangeEmail => 'Изменить email';

  @override
  String get resetBackLogin => 'Вернуться ко входу';

  @override
  String get resetCodeInvalid =>
      'Код неверный, истёк или уже использован. После пяти ошибок запросите новый.';

  @override
  String get resetMailUnavailable =>
      'Отправка писем для восстановления пока недоступна. Попробуйте позже или напишите mnyvault@gmail.com.';

  @override
  String get resetTooManyRequests => 'Слишком много попыток. Повторите позже.';

  @override
  String get resetPasswordByteLimit =>
      'Пароль должен занимать не более 72 байт UTF-8. Для нелатинских символов допустимая длина меньше.';
}
