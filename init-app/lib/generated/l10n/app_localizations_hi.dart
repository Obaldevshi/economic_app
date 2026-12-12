// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get passwordTooLong =>
      'पासवर्ड बहुत लंबा है: अधिकतम 72 UTF-8 बाइट। एक अक्षर कई बाइट ले सकता है।';

  @override
  String get downloadAndroidApp => 'Android के लिए डाउनलोड करें · APK';

  @override
  String get lastNameOptional => 'उपनाम (वैकल्पिक)';

  @override
  String get lightPalette => 'हल्की थीम के रंग';

  @override
  String get darkPalette => 'गहरी थीम के रंग';

  @override
  String get customColor => 'अपना रंग · HEX';

  @override
  String get colorHue => 'रंगत';

  @override
  String get resetPalette => 'रंग रीसेट करें';

  @override
  String get invalidColor => '6 अक्षर दर्ज करें: 0–9, A–F';

  @override
  String get pinCreate => 'PIN बनाएँ';

  @override
  String get pinEnter => 'PIN दर्ज करें';

  @override
  String get pinHint =>
      'चार अंक केवल इस डिवाइस को लॉक करते हैं। लॉगिन और सिंक के लिए खाते का पासवर्ड ज़रूरी है।';

  @override
  String get pinConfirm => 'PIN की पुष्टि करें';

  @override
  String get pinFourDigits => 'PIN · 4 अंक';

  @override
  String get pinMismatch => 'PIN मेल नहीं खाते। फिर से शुरू करें।';

  @override
  String get pinIncorrect => 'गलत PIN';

  @override
  String pinWait(int seconds) {
    return '$seconds सेकंड बाद फिर प्रयास करें।';
  }

  @override
  String get pinStorageError =>
      'PIN पढ़ा या सहेजा नहीं जा सका। पासवर्ड से लॉगिन करें।';

  @override
  String get pinLater => 'बाद में / रद्द करें';

  @override
  String get pinUsePassword => 'पासवर्ड से लॉगिन';

  @override
  String get pinSettings => 'PIN सेट / बदलें';

  @override
  String get pinRemove => 'PIN बंद करें';

  @override
  String get pinVerifyFirst => 'पहले वर्तमान PIN की पुष्टि करें';

  @override
  String get continueAction => 'जारी रखें';

  @override
  String get offlineStorageError => 'डेटा सहेजा नहीं जा सका। खाली जगह जाँचें।';

  @override
  String get offlineAvailable =>
      'ऑफ़लाइन: डाउनलोड किया डेटा उपलब्ध है। नई प्रविष्टियाँ इस डिवाइस पर रहती हैं।';

  @override
  String get syncConflict =>
      'बदलाव सिंक नहीं हुए। सर्वर का रिकॉर्ड बदला है या समीक्षा चाहिए।';

  @override
  String get syncLogin =>
      'सिंक के लिए दोबारा लॉगिन करें। स्थानीय प्रविष्टियाँ सुरक्षित हैं।';

  @override
  String syncPending(int count) {
    return 'सिंक की प्रतीक्षा: $count';
  }

  @override
  String get syncInProgress => 'सिंक हो रहा है…';

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncKeepLocal => 'मेरा संस्करण रखें';

  @override
  String get syncOverwriteWarning =>
      'आपका संस्करण सर्वर के इस रिकॉर्ड को बदल देगा। जारी रखें?';

  @override
  String get syncKeepServer => 'कतार से हटाएँ';

  @override
  String get syncDiscardWarning =>
      'विफल कार्रवाई और उससे जुड़ी स्थानीय प्रविष्टियाँ हटाएँ? सर्वर के रिकॉर्ड नहीं हटेंगे। रद्द स्थानीय बदलाव खो जाएँगे।';

  @override
  String get offlineInitialData =>
      'इस खाते का रिकॉर्ड डाउनलोड करने के लिए पहले इंटरनेट से जुड़ें।';

  @override
  String get syncBeforeCurrency =>
      'मुद्रा बदलने से पहले इंटरनेट से जुड़ें और सिंक करें।';

  @override
  String get localAccountChanged => 'खाता बदल गया। यह स्क्रीन फिर खोलें।';

  @override
  String get savedOnDevice => 'इस डिवाइस पर सहेजा गया';

  @override
  String get impulseIconAlcohol => 'शराब';

  @override
  String get impulseIconSnacks => 'स्नैक्स और मिठाई';

  @override
  String get impulseIconBakery => 'बेकरी';

  @override
  String get impulseIconSoda => 'शीतल पेय';

  @override
  String get impulseIconEnergyDrink => 'ऊर्जा पेय';

  @override
  String get impulseIconFastFood => 'फ़ास्ट फ़ूड';

  @override
  String get impulseIconCinema => 'सिनेमा';

  @override
  String get impulseIconGames => 'गेम और इन-ऐप खरीदारी';

  @override
  String get impulseIconClothes => 'कपड़े';

  @override
  String get impulseIconCosmetics => 'सौंदर्य प्रसाधन';

  @override
  String get impulseIconGadgets => 'गैजेट';

  @override
  String get impulseIconGifts => 'उपहार';

  @override
  String get impulseIconHobbies => 'किताबें और शौक';

  @override
  String projectionPeriod(int years) {
    return '$years वर्ष';
  }

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get financialSettings => 'वित्तीय सेटिंग';

  @override
  String get financialRegion => 'वित्तीय क्षेत्र';

  @override
  String get recordCurrency => 'रिकॉर्ड की मुद्रा';

  @override
  String get displayCurrency => 'दिखाने की मुद्रा';

  @override
  String get currencyLedgerHint =>
      'रिकॉर्ड की मुद्रा बदलने पर अलग बही खुलती है। पुराने रिकॉर्ड और लक्ष्य अपनी मुद्रा में रहते हैं। समान मूल्य देखने के लिए दिखाने की मुद्रा बदलें।';

  @override
  String get regionalDefaultsHint =>
      'क्षेत्र मुद्रा, शुरुआती कीमतें और संदर्भ दर सुझाता है। कीमतें केवल खाली बही में जुड़ती हैं; आपके बदलाव सुरक्षित रहते हैं।';

  @override
  String get applyRegionDefaults => 'क्षेत्रीय सेटिंग लागू करें';

  @override
  String get conversionHint =>
      'रूस के केंद्रीय बैंक की नवीनतम आधिकारिक दर से रूपांतरण। रिकॉर्ड नहीं बदलते। यह बैंक की खरीद दर या भविष्यवाणी नहीं है; जमा ब्याज, कर और शुल्क नहीं बदलते।';

  @override
  String get rateReferenceHint =>
      'ब्याज दर बदलने योग्य अनुमान है, लाभ का वादा नहीं। स्रोत और अवधि नीचे दिए हैं।';

  @override
  String get rateNeedsInput =>
      'इस क्षेत्र के लिए सत्यापित संदर्भ नहीं: शुरुआती दर 0%। अपनी जमा की शर्तें दर्ज करें।';

  @override
  String exchangeRateDate(String date) {
    return 'रूसी केंद्रीय बैंक दर · $date';
  }

  @override
  String get currencyChanged =>
      'रिकॉर्ड की मुद्रा बदल गई। रीफ़्रेश करके फिर प्रयास करें।';

  @override
  String get starterPricesHint =>
      'मूल कीमतें बदलने योग्य शुरुआती अनुमान हैं, सांख्यिकीय औसत नहीं। इन्हें अपनी खरीद के अनुसार बदलें।';

  @override
  String get widgetEmptyHint =>
      'आवेगपूर्ण खरीद में अधिकतम तीन पसंदीदा चुनें। बचत की पुष्टि के लिए टैप करें।';

  @override
  String get chooseLanguage => 'भाषा चुनें';

  @override
  String get coinLanguageHint =>
      'लोगो का मुद्रा चिह्न एक क्षेत्रीय संकेत है। भाषा बदलने से रकम का रूपांतरण या रिकॉर्ड की मुद्रा नहीं बदलती।';

  @override
  String get appName => 'खर्च नहीं किया';

  @override
  String get appTagline => 'छोटे फैसले। बड़ी बचत।';

  @override
  String get welcomeBack => 'फिर से स्वागत है';

  @override
  String get loginSubtitle => 'जारी रखने के लिए लॉग इन करें';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get registerSubtitle => 'शुरू करने के लिए जानकारी भरें';

  @override
  String get login => 'लॉग इन';

  @override
  String get register => 'पंजीकरण';

  @override
  String get email => 'ईमेल';

  @override
  String get emailHint => 'अपना ईमेल दर्ज करें';

  @override
  String get password => 'पासवर्ड';

  @override
  String get passwordHint => 'अपना पासवर्ड दर्ज करें';

  @override
  String get createPasswordHint => 'पासवर्ड बनाएं';

  @override
  String get firstName => 'नाम';

  @override
  String get firstNameHint => 'अपना नाम दर्ज करें';

  @override
  String get lastName => 'उपनाम';

  @override
  String get lastNameHint => 'अपना उपनाम दर्ज करें';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get dontHaveAccount => 'खाता नहीं है?';

  @override
  String get alreadyHaveAccount => 'पहले से खाता है?';

  @override
  String get signUp => 'साइन अप करें';

  @override
  String get signIn => 'लॉग इन करें';

  @override
  String get or => 'या';

  @override
  String get createAccountButton => 'खाता बनाएं';

  @override
  String get accountCreatedSuccessfully => 'खाता बन गया';

  @override
  String get home => 'बचत';

  @override
  String get homeWelcome => 'डिज़ाइन सिस्टम';

  @override
  String get homeDescription =>
      'रंग, टाइपोग्राफी और घटक देखें। थीम और भाषा तुरंत बदलें।';

  @override
  String get homeFeatureCategories => 'श्रेणियां और पृष्ठ प्रबंधित करें';

  @override
  String get homeFeatureProfile => 'प्रोफ़ाइल, थीम और भाषा';

  @override
  String get homeUiKitTitle => 'यूआई किट';

  @override
  String get homeUiKitSubtitle => 'डिज़ाइन सिस्टम';

  @override
  String get homeUiKitDescription =>
      'सुगम उपयोग के लिए हल्की सतहें, शैलियां और घटक।';

  @override
  String get homeSectionAppearance => 'दिखावट';

  @override
  String get homeSectionColors => 'रंग';

  @override
  String get homeSectionTypography => 'टाइपोग्राफी';

  @override
  String get homeSectionComponents => 'घटक';

  @override
  String get homeSectionTokens => 'डिज़ाइन मान';

  @override
  String get colorPrimary => 'मुख्य';

  @override
  String get colorPrimaryLight => 'हल्का मुख्य रंग';

  @override
  String get colorPrimaryDark => 'गहरा मुख्य रंग';

  @override
  String get colorSecondary => 'द्वितीयक';

  @override
  String get colorSuccess => 'सफलता';

  @override
  String get colorWarning => 'चेतावनी';

  @override
  String get colorError => 'त्रुटि';

  @override
  String get colorSurface => 'सतह';

  @override
  String get colorBackground => 'पृष्ठभूमि';

  @override
  String get homeShowDialog => 'संवाद दिखाएं';

  @override
  String get homeDialogDemoTitle => 'संवाद उदाहरण';

  @override
  String get homeDialogDemoContent => 'यूआई किट का पुष्टि संवाद।';

  @override
  String get homeFontFamily => 'फ़ॉन्ट परिवार';

  @override
  String get homeFontRegular => 'सामान्य';

  @override
  String get homeFontMedium => 'मध्यम';

  @override
  String get homeFontBold => 'मोटा';

  @override
  String get homeSpacing => 'अंतर';

  @override
  String get homeRadius => 'किनारे की त्रिज्या';

  @override
  String get homeGlassTokens => 'सतहें';

  @override
  String get homeDemoInputLabel => 'उदाहरण फ़ील्ड';

  @override
  String get homeDemoInputHint => 'कुछ लिखें…';

  @override
  String get homeToggleLoading => 'लोडिंग बदलें';

  @override
  String get homeGlassOnLight => 'डिफ़ॉल्ट';

  @override
  String get homeGlassPanel => 'पैनल';

  @override
  String get homeGlassOnGradient => 'विशेष रंग';

  @override
  String get homeTypographySample => 'छोटे फैसले, बड़े बदलाव';

  @override
  String get categories => 'श्रेणियां';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get profileSectionAccount => 'खाता';

  @override
  String get addCategory => 'श्रेणी जोड़ें';

  @override
  String get editCategory => 'श्रेणी संपादित करें';

  @override
  String get deleteCategory => 'श्रेणी हटाएं';

  @override
  String get categoryName => 'श्रेणी का नाम';

  @override
  String get categoryNameRequired => 'श्रेणी का नाम आवश्यक है';

  @override
  String get categoryNameTooShort => 'नाम बहुत छोटा है';

  @override
  String get updateCategory => 'श्रेणी अपडेट करें';

  @override
  String get deleteCategoryConfirmation => 'यह श्रेणी हटाएं?';

  @override
  String get categoryDeletedSuccessfully => 'श्रेणी हटा दी गई';

  @override
  String get categoryUpdatedSuccessfully => 'श्रेणी अपडेट हो गई';

  @override
  String get noCategoriesYet => 'अभी कोई श्रेणी नहीं';

  @override
  String get noCategoriesFound => 'कोई श्रेणी नहीं मिली';

  @override
  String get addFirstCategory => 'पहली श्रेणी जोड़ें';

  @override
  String get tryDifferentSearch => 'दूसरी खोज आज़माएं';

  @override
  String get searchCategories => 'श्रेणियां खोजें';

  @override
  String get addNewCategoryTooltip => 'श्रेणी जोड़ें';

  @override
  String get editProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get updatePersonalInfo => 'व्यक्तिगत जानकारी अपडेट करें';

  @override
  String get personalInformation => 'व्यक्तिगत जानकारी';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get changePassword => 'पासवर्ड बदलें';

  @override
  String get changePasswordTitle => 'पासवर्ड बदलें';

  @override
  String get changePasswordButton => 'पासवर्ड अपडेट करें';

  @override
  String get security => 'सुरक्षा';

  @override
  String get logout => 'लॉग आउट';

  @override
  String get logoutConfirmation => 'लॉग आउट करें?';

  @override
  String get delete => 'हटाएं';

  @override
  String get edit => 'संपादित करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get error => 'त्रुटि';

  @override
  String get loading => 'लोड हो रहा है';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get version => 'संस्करण';

  @override
  String get currentPassword => 'वर्तमान पासवर्ड';

  @override
  String get newPassword => 'नया पासवर्ड';

  @override
  String get confirmNewPassword => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get enterCurrentPassword => 'वर्तमान पासवर्ड दर्ज करें';

  @override
  String get enterNewPassword => 'नया पासवर्ड दर्ज करें';

  @override
  String get confirmYourNewPassword => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get currentPasswordRequired => 'वर्तमान पासवर्ड आवश्यक है';

  @override
  String get newPasswordRequired => 'नया पासवर्ड आवश्यक है';

  @override
  String get passwordChangedSuccessfully => 'पासवर्ड बदल गया';

  @override
  String get profileUpdatedSuccessfully => 'प्रोफ़ाइल अपडेट हो गई';

  @override
  String get accountDeletedSuccessfully => 'खाता हटा दिया गया';

  @override
  String get deleteAccount => 'खाता हटाएं';

  @override
  String get deleteAccountConfirmation => 'अपना खाता हटाएं?';

  @override
  String get deleteAccountDescription => 'खाता और सभी डेटा स्थायी रूप से हटाएं';

  @override
  String get deleteAccountWarning =>
      'यह कार्रवाई वापस नहीं की जा सकती। आपका सभी डेटा स्थायी रूप से हटा दिया जाएगा।';

  @override
  String get dangerZone => 'सावधानी क्षेत्र';

  @override
  String get manageAccount => 'खाता प्रबंधित करें';

  @override
  String get emailRequired => 'ईमेल आवश्यक है';

  @override
  String get emailInvalid => 'मान्य ईमेल दर्ज करें';

  @override
  String get passwordRequired => 'पासवर्ड आवश्यक है';

  @override
  String passwordTooShort(int minLength) {
    return 'पासवर्ड में कम से कम $minLength अक्षर होने चाहिए';
  }

  @override
  String newPasswordTooShort(int minLength) {
    return 'नए पासवर्ड में कम से कम $minLength अक्षर होने चाहिए';
  }

  @override
  String fieldRequired(String fieldName) {
    return '$fieldName आवश्यक है';
  }

  @override
  String fieldTooShort(String fieldName, int minLength) {
    return '$fieldName में कम से कम $minLength अक्षर होने चाहिए';
  }

  @override
  String nameLettersOnly(String fieldName) {
    return '$fieldName में केवल अक्षर होने चाहिए';
  }

  @override
  String numberRequired(Object fieldName) {
    return '$fieldName आवश्यक है';
  }

  @override
  String numberInvalid(Object fieldName) {
    return '$fieldName में मान्य संख्या दर्ज करें';
  }

  @override
  String numberMustBePositive(Object fieldName) {
    return '$fieldName शून्य से बड़ा होना चाहिए';
  }

  @override
  String get passwordsDontMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get last7Days => 'पिछले 7 दिन';

  @override
  String get last30Days => 'पिछले 30 दिन';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get past => 'पहले';

  @override
  String get ok => 'ठीक है';

  @override
  String get offlineBanner => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get loadMore => 'और लोड करें';

  @override
  String get appearance => 'दिखावट';

  @override
  String get appearanceDescription => 'हल्की, गहरी या सिस्टम थीम';

  @override
  String get language => 'भाषा';

  @override
  String get languageDescription => 'इंटरफ़ेस की भाषा';

  @override
  String get languageSystem => 'सिस्टम (बिना चिह्न)';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get errorBadRequest => 'अमान्य अनुरोध';

  @override
  String get errorUnauthorized => 'लॉग इन आवश्यक है';

  @override
  String get errorAccessDenied => 'प्रवेश अस्वीकृत';

  @override
  String get errorNotFound => 'नहीं मिला';

  @override
  String get errorTimeout => 'अनुरोध का समय समाप्त';

  @override
  String get errorValidation => 'सत्यापन त्रुटि';

  @override
  String get errorTooManyRequests => 'बहुत अधिक अनुरोध';

  @override
  String get errorServer => 'सर्वर त्रुटि';

  @override
  String get errorBadGateway => 'गेटवे त्रुटि';

  @override
  String get errorServiceUnavailable => 'सेवा उपलब्ध नहीं है';

  @override
  String get errorGatewayTimeout => 'गेटवे का समय समाप्त';

  @override
  String get errorClient => 'क्लाइंट त्रुटि';

  @override
  String get errorRequestCancelled => 'अनुरोध रद्द';

  @override
  String get errorInvalidCredentials => 'लॉग इन जानकारी गलत है';

  @override
  String get errorResourceExists => 'यह संसाधन पहले से मौजूद है';

  @override
  String get savingsTagline => 'हर टाली गई आवेगपूर्ण खरीद से अपना भविष्य बनाएं';

  @override
  String get recordSaving => 'मैंने खर्च नहीं किया';

  @override
  String get savedToday => 'आज की बचत';

  @override
  String get savedThisMonth => 'इस महीने';

  @override
  String get savedTotal => 'कुल दर्ज बचत';

  @override
  String get investedTotal => 'वास्तव में अलग रखी रकम';

  @override
  String get monthlyPace => 'मासिक गति';

  @override
  String get futureProjection => 'भविष्य की बचत';

  @override
  String get yearsAtCurrentPace => 'वर्ष, वर्तमान गति पर';

  @override
  String get interestIncome => 'ब्याज आय';

  @override
  String get contributions => 'आपके योगदान';

  @override
  String get savingsDynamics => 'महीने के अनुसार बचत';

  @override
  String get recentSavings => 'हाल के फैसले';

  @override
  String get noSavingsYet => 'अभी कोई बचत दर्ज नहीं';

  @override
  String get habits => 'आवेगपूर्ण खरीद';

  @override
  String get habitsDescription =>
      'उन खरीदों की कीमतें और शॉर्टकट बदलें जिन्हें टालना चाहते हैं';

  @override
  String get history => 'इतिहास';

  @override
  String get historyDescription => 'आपके भविष्य के लिए लिया हर छोटा फैसला';

  @override
  String get goals => 'लक्ष्य';

  @override
  String get addGoal => 'लक्ष्य जोड़ें';

  @override
  String get goalName => 'लक्ष्य का नाम';

  @override
  String get targetAmount => 'लक्ष्य राशि';

  @override
  String get noGoalsYet => 'प्रगति देखने के लिए लक्ष्य जोड़ें';

  @override
  String get impulseItem => 'कौन सी खरीद टाली?';

  @override
  String get amount => 'राशि';

  @override
  String get actuallySetAside => 'मैंने यह पैसा वास्तव में अलग रखा';

  @override
  String get actuallySetAsideDescription =>
      'संभावित बचत को वास्तविक पूंजी से अलग करता है';

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get record => 'दर्ज करें';

  @override
  String get editHabit => 'आवेगपूर्ण खरीद संपादित करें';

  @override
  String get addHabit => 'आवेगपूर्ण खरीद जोड़ें';

  @override
  String get habitName => 'खरीद का नाम';

  @override
  String get defaultPrice => 'सामान्य कीमत';

  @override
  String get timesPerWeek => 'प्रति सप्ताह बार';

  @override
  String get frequencyZeroHint => '0 का अर्थ महीने में एक बार है';

  @override
  String get oncePerMonth => 'महीने में एक बार';

  @override
  String get chooseIcon => 'आइकन';

  @override
  String get deleteHabitConfirmation =>
      'यह शॉर्टकट हटाएं? पुराना इतिहास बना रहेगा।';

  @override
  String get deleteSavingConfirmation => 'यह बचत रिकॉर्ड हटाएं?';

  @override
  String get noHabits => 'अभी कोई खरीद शॉर्टकट नहीं';

  @override
  String get noHistory => 'आपकी बचत का इतिहास यहां दिखेगा';

  @override
  String get weekShort => 'सप्ताह';

  @override
  String get rateAndHorizon => 'दर और अवधि';

  @override
  String get annualRate => 'जमा की वार्षिक ब्याज दर';

  @override
  String get projectionYears => 'अनुमान के वर्ष';

  @override
  String get apply => 'लागू करें';

  @override
  String get noData => 'अभी पर्याप्त डेटा नहीं है';

  @override
  String get quickChoices => 'त्वरित चुनाव';

  @override
  String get quickChoicesDescription => 'अभी टाली गई खरीद चुनें';

  @override
  String get recordThisSaving => 'खर्च नहीं किया';

  @override
  String get annualPotential => 'वार्षिक संभावना';

  @override
  String get weeklyPotential => 'सामान्य सप्ताह';

  @override
  String get savingsBreakdown => 'आपकी पूंजी कैसे बनती है';

  @override
  String get topSavingsSources => 'बचत के प्रमुख स्रोत';

  @override
  String get currentPace => 'वर्तमान गति';

  @override
  String get decisionCount => 'भविष्य के लिए फैसले';

  @override
  String get allSavings => 'सभी फैसले';

  @override
  String get realSavings => 'वास्तव में अलग रखी रकम';

  @override
  String get potentialSavings => 'अभी अलग नहीं रखी';

  @override
  String get compoundEffect => 'चक्रवृद्धि ब्याज का प्रभाव';

  @override
  String get projectionExplanation =>
      'यह एक अनुमान है, खाते का शेष नहीं: हर दर्ज बचत अलग रखी जाती है, पिछले 90 दिनों की गति जारी रहती है और ब्याज मासिक चक्रवृद्धि होता है। दर काल्पनिक है; रिटर्न की गारंटी नहीं है।';

  @override
  String get impulseAnnualHint => 'चुनी गई टालने की आवृत्ति पर';

  @override
  String projectionScenario(int years, String rate) {
    return 'मासिक जमा के साथ $rate% वार्षिक दर पर $years वर्ष बाद। माना गया है कि सारी बचत अलग रखी जाती है; रिटर्न की गारंटी नहीं है।';
  }

  @override
  String projectionAfterYears(int years) {
    return 'ब्याज सहित $years वर्ष बाद';
  }

  @override
  String get oneSkippedPurchase => 'एक टाली गई खरीद';

  @override
  String get regularlySkippedPurchases => 'नियमित रूप से टाली गई खरीद';

  @override
  String get editImpulse => 'बदलें';

  @override
  String get historyOverview => 'आपके फैसलों का सार';

  @override
  String get noFilteredHistory =>
      'लोड किए गए रिकॉर्ड में इस समूह का कोई फैसला नहीं';

  @override
  String get loadMoreHistory => 'और दिखाएं';

  @override
  String historyLoadedCount(int count, int total) {
    return '$total में से $count फैसले लोड हुए';
  }

  @override
  String get projectionTableTitle => 'वर्ष के अनुसार राशि';

  @override
  String get projectionTableYear => 'वर्ष';

  @override
  String get projectionTableTotal => 'कुल';

  @override
  String get habitPaused => 'रुकी हुई · कुल संभावना में शामिल नहीं';

  @override
  String get showPassword => 'पासवर्ड दिखाएं';

  @override
  String get hidePassword => 'पासवर्ड छिपाएं';

  @override
  String get editSaving => 'रिकॉर्ड संपादित करें';

  @override
  String get moneyFormatError =>
      'अधिकतम 10 अंकों और 2 दशमलव स्थानों वाली राशि दर्ज करें';

  @override
  String get frequencyRangeError => '0 से 50 तक पूर्णांक दर्ज करें';

  @override
  String get habitActive => 'यह आदत शामिल करें';

  @override
  String get habitActiveDescription =>
      'रोकने पर त्वरित चुनाव और कुल संभावना से हटता है; इतिहास रहता है';

  @override
  String get editGoal => 'लक्ष्य संपादित करें';

  @override
  String get goalReached => 'लक्ष्य राशि अलग रखी गई है';

  @override
  String goalRemaining(String amount) {
    return 'अभी अलग रखनी है: $amount';
  }

  @override
  String get goalProgressExplanation =>
      'प्रगति केवल इस लक्ष्य को आवंटित पैसे से गिनी जाती है। एक ही राशि कई लक्ष्यों में नहीं गिनी जाती।';

  @override
  String get rateFormatError =>
      'अधिकतम दो दशमलव स्थानों के साथ 0 से 100% तक दर दर्ज करें';

  @override
  String get savingRecordedMessage => 'फैसला दर्ज हुआ';

  @override
  String get savingUpdatedMessage => 'रिकॉर्ड अपडेट हुआ';

  @override
  String get habitSavedMessage => 'आदत सहेजी गई';

  @override
  String get goalSavedMessage => 'लक्ष्य सहेजा गया';

  @override
  String get settingsSavedMessage => 'अनुमान अपडेट हुआ';

  @override
  String get entryDeletedMessage => 'रिकॉर्ड हटाया गया';

  @override
  String get changesSavedMessage => 'बदलाव सहेजे गए';

  @override
  String get savingsSummaryUnavailable =>
      'कुल रकम उपलब्ध नहीं; आपका इतिहास मौजूद है';

  @override
  String get savingsDataLoadFailed =>
      'डेटा लोड नहीं हुआ। कनेक्शन जांचकर फिर कोशिश करें।';

  @override
  String get refresh => 'ताज़ा करें';

  @override
  String get monthlyAmounts => 'मासिक रकम';

  @override
  String get customSaving => 'दूसरा फैसला';

  @override
  String get customSavingHint => 'एक बार का रिकॉर्ड: नई आदत नहीं बनेगी।';

  @override
  String oneDecisionProjection(int years, String amount) {
    return 'एक टाली गई खरीद: $years वर्ष में $amount।';
  }

  @override
  String oneDecisionProjectionHint(String rate) {
    return 'यदि यह राशि अभी $rate% वार्षिक दर पर मासिक चक्रवृद्धि के साथ अलग रखी जाए, बिना आगे योगदान के। यह काल्पनिक अनुमान है, रिटर्न का वादा नहीं।';
  }

  @override
  String get impulseIconCoffee => 'कॉफ़ी';

  @override
  String get impulseIconRestaurant => 'कैफ़े और रेस्टोरेंट';

  @override
  String get impulseIconDelivery => 'खाने की डिलीवरी';

  @override
  String get impulseIconSmoking => 'सिगरेट';

  @override
  String get impulseIconTaxi => 'टैक्सी';

  @override
  String get impulseIconShopping => 'खरीदारी';

  @override
  String get impulseIconSubscription => 'सदस्यताएं';

  @override
  String get impulseIconOther => 'अन्य';

  @override
  String get scenarioComparison => 'अगर मैं कम बार खरीदूं तो?';

  @override
  String scenarioPrice(String amount, String rate) {
    return 'कीमत: $amount · काल्पनिक दर: $rate%';
  }

  @override
  String get scenarioBaseline => 'अभी';

  @override
  String get scenarioModerate => 'मध्यम विकल्प';

  @override
  String get scenarioMinimal => 'न्यूनतम विकल्प';

  @override
  String scenarioFrequency(String name, int count) {
    return '$name: प्रति सप्ताह $count खरीद';
  }

  @override
  String get scenarioOwnMoney => 'योगदान';

  @override
  String get scenarioAssumptions =>
      'वर्तमान आवृत्ति से अंतर। साल में 52 सप्ताह; सारी बचत हर महीने के अंत में जमा होती है और ब्याज मासिक चक्रवृद्धि है। शुरुआती पूंजी, कर या महंगाई शामिल नहीं; रिटर्न की गारंटी नहीं। यह गणना इतिहास में रिकॉर्ड नहीं बनाती।';

  @override
  String get allocateGoal => 'पैसा आवंटित करें';

  @override
  String get allocatedAmount => 'इस लक्ष्य को कुल आवंटित राशि';

  @override
  String unallocatedMoney(String amount) {
    return 'लक्ष्यों के लिए उपलब्ध: $amount';
  }

  @override
  String allocationCapacity(String amount) {
    return 'इस लक्ष्य को अधिकतम $amount आवंटित कर सकते हैं';
  }

  @override
  String get allocationInvalid =>
      'अधिकतम दो दशमलव स्थानों वाली 0 या अधिक राशि दर्ज करें';

  @override
  String get allocationTooLarge => 'उपलब्ध रकम कम है या लक्ष्य राशि पार हो गई';

  @override
  String get goalBelowAllocation => 'पहले अतिरिक्त आवंटन वापस करें';

  @override
  String get releaseAllocationsFirst =>
      'यह पैसा लक्ष्यों को आवंटित है। पहले आवंटन घटाएं।';

  @override
  String get releaseGoalMoney => 'इस लक्ष्य का पैसा वापस करें';

  @override
  String get allocationHint =>
      'कुल आवंटन तय करें, अतिरिक्त जमा नहीं। 0 से पैसा उपलब्ध शेष में लौटता है। कोई बैंक ट्रांसफ़र नहीं होता।';

  @override
  String get allocationSaved => 'पैसा आवंटित हुआ';

  @override
  String get savingReceipt => 'टाली गई खरीद की रसीद';

  @override
  String get weeklyReceipt => '7 दिनों के मेरे फैसले';

  @override
  String get receiptPurchaseNotMade => 'खरीद नहीं की गई';

  @override
  String get receiptPrivateDecision => 'खुद के लिए एक फैसला';

  @override
  String get receiptFooter =>
      'टाली गई खरीद का निजी रिकॉर्ड। यह बैंक विवरण या कर रसीद नहीं है।';

  @override
  String get receiptHideName => 'खरीद का नाम छिपाएं';

  @override
  String get receiptExport => 'PNG सहेजें / साझा करें';

  @override
  String get receiptExportFailed => 'रसीद एक्सपोर्ट नहीं हुई। फिर कोशिश करें।';

  @override
  String get favoriteActions => 'मेरे तीन त्वरित फैसले';

  @override
  String get favoriteActionsHint =>
      'आदत के मेन्यू में पसंदीदा में जोड़ें चुनें। अधिकतम तीन क्रियाएं यहां और फ़ोन विजेट में दिखेंगी। जोड़ने के लिए होम स्क्रीन दबाकर रखें → विजेट → खर्च नहीं किया।';

  @override
  String get addFavorite => 'पसंदीदा / विजेट में जोड़ें';

  @override
  String get removeFavorite => 'पसंदीदा से हटाएं';

  @override
  String get favoriteLimit => 'तीन पसंदीदा पहले से हैं। पहले एक हटाएं।';

  @override
  String get widgetItemUnavailable =>
      'यह आइटम हटाया गया, रोका गया या इस खाते के लिए उपलब्ध नहीं है';

  @override
  String get spentTab => 'खर्च किया';

  @override
  String get forecastTab => 'पूर्वानुमान';

  @override
  String get homeActualHint =>
      'संभावनाएँ पूर्वानुमान में हैं। यहाँ आपके वास्तविक निर्णय हैं: दर्ज बचत का मतलब यह नहीं कि रकम अलग रख दी गई है।';

  @override
  String get recordSpent => 'खरीद दर्ज करें';

  @override
  String get openForecast => 'पूर्वानुमान देखें';

  @override
  String get spentIntro =>
      'केवल आवेगपूर्ण खरीद, रोज़ के खर्च नहीं। खुद को दोष दिए बिना आदत समझें। दर्ज बचत और लक्ष्य नहीं बदलेंगे।';

  @override
  String get spentPrincipal => 'आवेगपूर्ण खरीद पर खर्च';

  @override
  String get spentHistory => 'आवेगपूर्ण खरीद का इतिहास';

  @override
  String get noSpentYet =>
      'अभी कोई खरीद नहीं। अगर इच्छा जीत जाए, तो उसे यहाँ शांति से दर्ज करें।';

  @override
  String get spentOpportunity => 'संभावित छूटा अवसर';

  @override
  String get spentMissedInterest => 'संभावित छूटा ब्याज';

  @override
  String spentPossibleTotal(String amount) {
    return 'मूलधन + ब्याज: $amount';
  }

  @override
  String spentAssumptions(String rate) {
    return 'आज से एक अनुमान: पूरी रकम अभी $rate% वार्षिक दर पर मासिक चक्रवृद्धि के साथ रखें, बिना नई जमा, कर या महँगाई के। यह वास्तविक कर्ज़ या गारंटी वाली आय नहीं है। खरीद की रकम खुद छूटा ब्याज नहीं है।';
  }

  @override
  String get spentFormHint =>
      'केवल गैरज़रूरी आवेगपूर्ण खरीद दर्ज करें। यह बचत या आपके लक्ष्यों से निकासी नहीं है।';

  @override
  String get deleteSpentConfirm =>
      'यह खरीद हटाएँ? दर्ज बचत और लक्ष्य नहीं बदलेंगे।';

  @override
  String spentLoadedCount(int count, int total) {
    return '$total में से $count खरीद लोड हुईं';
  }

  @override
  String spentMissedLine(String amount, int years) {
    return '$years वर्ष में संभावित ब्याज: $amount';
  }

  @override
  String get spentRecordedMessage => 'खरीद दर्ज हुई';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get resetPasswordTitle => 'पासवर्ड रीसेट करें';

  @override
  String get resetPasswordDescription =>
      'ईमेल कोड से पहुँच वापस पाएँ। इंटरनेट ज़रूरी है।';

  @override
  String get sendResetCode => 'कोड भेजें';

  @override
  String resetCodeNotice(String email) {
    return 'अगर $email पंजीकृत है, तो कोड आएगा। स्पैम फ़ोल्डर भी देखें। यह 10 मिनट मान्य है; दोबारा भेजने पर नया कोड इस्तेमाल करें।';
  }

  @override
  String get resetCodeLabel => 'ईमेल का कोड';

  @override
  String get resetCodeHint => '6 अंक';

  @override
  String get resetCodeFormat => 'ईमेल में आया छह अंकों का कोड दर्ज करें';

  @override
  String get resetPasswordSubmit => 'नया पासवर्ड सेट करें';

  @override
  String get resetPasswordSuccess => 'पासवर्ड बदल गया';

  @override
  String get resetPasswordSuccessHint =>
      'नए पासवर्ड से प्रवेश करें। पुराने सर्वर सत्र रद्द हो गए हैं; बचत और स्थानीय डायरी सुरक्षित हैं।';

  @override
  String get resetResendCode => 'कोड दोबारा भेजें';

  @override
  String resetResendCountdown(int seconds) {
    return '$seconds सेकंड में दोबारा भेजें';
  }

  @override
  String get resetChangeEmail => 'ईमेल बदलें';

  @override
  String get resetBackLogin => 'प्रवेश पर लौटें';

  @override
  String get resetCodeInvalid =>
      'कोड गलत, समाप्त या पहले इस्तेमाल हो चुका है। पाँच गलत प्रयासों के बाद नया कोड माँगें।';

  @override
  String get resetMailUnavailable =>
      'पुनर्प्राप्ति ईमेल अभी उपलब्ध नहीं है। बाद में कोशिश करें या mnyvault@gmail.com से संपर्क करें।';

  @override
  String get resetTooManyRequests =>
      'बहुत अधिक प्रयास। बाद में फिर कोशिश करें।';

  @override
  String get resetPasswordByteLimit =>
      'पासवर्ड अधिकतम 72 UTF-8 बाइट का हो सकता है। गैर-लैटिन अक्षरों के लिए छोटा पासवर्ड ज़रूरी हो सकता है।';
}
