// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'आपका JSON कार्यक्षेत्र';

  @override
  String get splashSubtitle => 'आपका JSON कार्यक्षेत्र';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonSaved => 'सहेजा गया';

  @override
  String get commonDelete => 'हटाएँ';

  @override
  String get commonRename => 'नाम बदलें';

  @override
  String get commonOpen => 'खोलें';

  @override
  String get commonOk => 'ठीक है';

  @override
  String get commonNext => 'आगे';

  @override
  String get commonSkip => 'छोड़ें';

  @override
  String get commonSubmit => 'सबमिट करें';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonShare => 'साझा करें';

  @override
  String get commonCopy => 'कॉपी करें';

  @override
  String get commonUndo => 'पूर्ववत करें';

  @override
  String get commonRedo => 'फिर से करें';

  @override
  String get commonFormat => 'फ़ॉर्मेट';

  @override
  String get commonMinify => 'मिनिफ़ाई';

  @override
  String get commonValidate => 'सत्यापित करें';

  @override
  String get commonMoreOptions => 'अधिक विकल्प';

  @override
  String get onboardingTitle1 => 'JSON संपादन, अब सरल।';

  @override
  String get onboardingDesc1 =>
      'अपनी JSON फ़ाइलों को बनाने, संपादित करने और प्रबंधित करने के लिए एक स्वच्छ और शक्तिशाली कार्यक्षेत्र।';

  @override
  String get onboardingTitle2 => 'संपादन के लिए सब कुछ।';

  @override
  String get onboardingDesc2 =>
      'शक्तिशाली अंतर्निहित टूल के साथ JSON को फ़ॉर्मेट, सत्यापित, ब्यूटीफ़ाई और मिनिफ़ाई करें।';

  @override
  String get onboardingTitle3 => 'आपकी फ़ाइलें, आपका कार्यक्षेत्र।';

  @override
  String get onboardingDesc3 =>
      'जब भी आवश्यकता हो अपनी JSON फ़ाइलें आयात, व्यवस्थित, सहेजें और एक्सेस करें।';

  @override
  String get onboardingTitle4 => 'कुछ बेहतरीन बनाना शुरू करें।';

  @override
  String get onboardingDesc4 =>
      'सहज JSON संपादन अनुभव के लिए आपको जो कुछ भी चाहिए, वह आपकी उंगलियों पर है।';

  @override
  String get onboardingGetStarted => 'शुरू करें';

  @override
  String get onboardingChipBeautify => 'ब्यूटीफ़ाई';

  @override
  String get homeCloseSearch => 'खोज बंद करें';

  @override
  String get homeSearchFiles => 'फ़ाइलें खोजें';

  @override
  String get homeSearchHint => 'JSON फ़ाइलें खोजें...';

  @override
  String get homeWelcomeEyebrow => 'आपके कार्यक्षेत्र में\nस्वागत है';

  @override
  String get homeWelcomeTitle1 => 'JSON को बनाएँ';

  @override
  String get homeWelcomeTitle2 => 'बेहद आसान।';

  @override
  String get homeWelcomeSubtitle =>
      'आसानी से अपना डेटा बनाएँ, संपादित करें और एक्सप्लोर करें।';

  @override
  String get homeGetStarted => 'शुरू करें';

  @override
  String get homeCreateNewFile => 'नई फ़ाइल बनाएँ';

  @override
  String get homeStartFromScratch => 'शुरुआत से शुरू करें';

  @override
  String get homeImportFile => 'फ़ाइल आयात करें';

  @override
  String get homeBrowseDeviceStorage => 'डिवाइस स्टोरेज ब्राउज़ करें';

  @override
  String get homeQuickAccess => 'त्वरित पहुँच';

  @override
  String get homeRecentFiles => 'हाल की फ़ाइलें';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें · जहाँ छोड़ा था वहाँ से जारी रखें',
      one: '1 फ़ाइल · जहाँ छोड़ा था वहाँ से जारी रखें',
      zero: '0 फ़ाइलें · जहाँ छोड़ा था वहाँ से जारी रखें',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'URL से फ़ाइल खोलें';

  @override
  String get homeOpenWithUrlSubtitle => 'वेब लिंक से सीधे JSON लोड करें';

  @override
  String get homeExploreJson => 'JSON एक्सप्लोर करें';

  @override
  String get homeEditor => 'एडिटर';

  @override
  String get homeTreeView => 'ट्री व्यू';

  @override
  String get homeNoMatchingFiles => 'कोई मेल खाने वाली फ़ाइल नहीं';

  @override
  String get homeTryDifferentFilename => 'कोई अन्य फ़ाइल नाम आज़माएँ।';

  @override
  String get navHome => 'होम';

  @override
  String get navNew => 'नया';

  @override
  String get navFiles => 'फ़ाइलें';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get dialogSaveNewFile => 'नई फ़ाइल सहेजें';

  @override
  String get dialogEnterFileName =>
      'अपनी नई JSON फ़ाइल के लिए एक नाम दर्ज करें।';

  @override
  String get errorEmptyFileName => 'कृपया एक फ़ाइल नाम दर्ज करें।';

  @override
  String get errorNameBeforeJson => 'कृपया .json से पहले एक नाम दर्ज करें।';

  @override
  String get errorFileExists => 'इस नाम की फ़ाइल पहले से मौजूद है।';

  @override
  String get errorCouldNotReadFile => 'चयनित फ़ाइल को पढ़ा नहीं जा सका।';

  @override
  String errorInvalidJsonFile(String message) {
    return 'अमान्य JSON फ़ाइल: $message';
  }

  @override
  String get errorInvalidUtf8 => 'चयनित फ़ाइल मान्य UTF-8 टेक्स्ट नहीं है।';

  @override
  String errorImportFailed(String error) {
    return 'फ़ाइल आयात करने में विफल: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'JSON फ़ाइल का सीधा लिंक पेस्ट करें।';

  @override
  String get errorInvalidUrl => 'एक मान्य http:// या https:// URL दर्ज करें।';

  @override
  String errorHttpStatus(int code) {
    return 'सर्वर ने HTTP $code लौटाया।';
  }

  @override
  String get errorUrlNotJson => 'URL ने मान्य JSON नहीं लौटाया।';

  @override
  String get errorNetwork => 'नेटवर्क त्रुटि। अपना कनेक्शन जांचें।';

  @override
  String get errorCouldNotLoadUrl => 'इस URL से JSON लोड नहीं हो सका।';

  @override
  String get filesTitle => 'मेरी फ़ाइलें';

  @override
  String get filesSortTooltip => 'फ़ाइलें क्रमबद्ध करें';

  @override
  String get sortRecentlyModified => 'हाल ही में संशोधित';

  @override
  String get sortRecentlyOpened => 'हाल ही में खोली गई';

  @override
  String get sortNameAsc => 'नाम: A–Z';

  @override
  String get sortNameDesc => 'नाम: Z–A';

  @override
  String get sortOldestFirst => 'सबसे पुरानी पहले';

  @override
  String get sortNewestFirst => 'सबसे नई पहले';

  @override
  String get filesEmptyTitle => 'अभी कोई JSON फ़ाइल नहीं';

  @override
  String get filesEmptySubtitle => 'होम स्क्रीन से एक नई फ़ाइल बनाएँ।';

  @override
  String get filesNoMatchingSubtitle => 'कोई अन्य खोज शब्द आज़माएँ।';

  @override
  String get filesSectionRecent => 'हाल की फ़ाइलें';

  @override
  String get filesSectionAll => 'सभी फ़ाइलें';

  @override
  String get filesRenameTitle => 'फ़ाइल का नाम बदलें';

  @override
  String get filesRenameEmptyError => 'फ़ाइल नाम खाली नहीं हो सकता।';

  @override
  String get filesRenameInvalidCharsError => 'फ़ाइल नाम में अमान्य वर्ण।';

  @override
  String get filesDeleteTitle => 'फ़ाइल हटाएँ';

  @override
  String filesDeleteConfirm(String name) {
    return 'क्या आप वाकई \"$name\" को हटाना चाहते हैं?';
  }

  @override
  String get editorCodeTab => 'कोड';

  @override
  String get editorTreeTab => 'ट्री';

  @override
  String get editorFindHint => 'JSON में खोजें...';

  @override
  String editorSearchHits(int count) {
    return '$count परिणाम';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'असहेजा · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'ड्राफ़्ट · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'सहेजा गया · $bytes B';
  }

  @override
  String get editorStructure => 'संरचना';

  @override
  String get editorJsonSource => 'JSON स्रोत';

  @override
  String get editorRootKeys => 'रूट कुंजियाँ';

  @override
  String editorSpacesUpper(int count) {
    return '$count स्पेस';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'पंक्ति $line, कॉलम $col';
  }

  @override
  String editorPath(String path) {
    return 'पथ: $path';
  }

  @override
  String get editorTreeHint =>
      'समूह को बड़ा या छोटा करने के लिए तीर पर टैप करें।';

  @override
  String get editorTreeSyntaxError =>
      'JSON ट्री देखने के लिए कोड व्यू में सिंटैक्स त्रुटियाँ ठीक करें।';

  @override
  String get editorNothingToUndo => 'पूर्ववत करने के लिए कुछ नहीं';

  @override
  String get editorNothingToRedo => 'फिर से करने के लिए कुछ नहीं';

  @override
  String editorFormattedWith(int count) {
    return '$count स्पेस के साथ फ़ॉर्मेट किया गया';
  }

  @override
  String get editorFixBeforeFormat =>
      'फ़ॉर्मेट करने से पहले सिंटैक्स त्रुटियाँ ठीक करें';

  @override
  String get editorMinified => 'JSON मिनिफ़ाई किया गया';

  @override
  String get editorFixBeforeMinify =>
      'मिनिफ़ाई करने से पहले सिंटैक्स त्रुटियाँ ठीक करें';

  @override
  String get editorCopiedJson => 'JSON क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String editorRenamedTo(String name) {
    return 'नाम बदलकर $name किया गया';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name डिवाइस में सहेजा गया';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'डिवाइस में सहेजने में विफल: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name ऐप में सहेजा गया';
  }

  @override
  String editorFailedSave(String error) {
    return 'फ़ाइल सहेजने में विफल: $error';
  }

  @override
  String get editorValidJson => 'मान्य JSON';

  @override
  String get editorEmpty => 'एडिटर खाली है';

  @override
  String get editorSyntaxError => 'सिंटैक्स त्रुटि मिली';

  @override
  String editorIndentSet(int count) {
    return 'इंडेंटेशन $count स्पेस पर सेट किया गया';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$name को $dest के माध्यम से साझा किया गया';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '\"$name\" हटाएँ?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'यह इस फ़ाइल को JSON Editor से स्थायी रूप से हटा देगा।';

  @override
  String get menuMinifyJson => 'JSON मिनिफ़ाई करें';

  @override
  String get menuCopyJson => 'JSON कॉपी करें';

  @override
  String get menuFormatJson => 'JSON फ़ॉर्मेट करें';

  @override
  String get menuValidateJson => 'JSON सत्यापित करें';

  @override
  String get menuShareFile => 'फ़ाइल साझा करें';

  @override
  String get sheetDocumentTools => 'दस्तावेज़ टूल';

  @override
  String get sheetDocumentActions => 'दस्तावेज़ क्रियाएँ';

  @override
  String get sheetFormatSubtitle => 'समान इंडेंटेशन लागू करें';

  @override
  String get sheetMinifySubtitle => 'स्पेस और लाइन ब्रेक हटाएँ';

  @override
  String get sheetValidateSubtitle => 'सिंटैक्स त्रुटियों की जाँच करें';

  @override
  String get sheetCopySubtitle => 'टेक्स्ट क्लिपबोर्ड पर कॉपी करें';

  @override
  String get sheetShareSubtitle => '.json कॉपी भेजें';

  @override
  String get sheetSaveJsonUpper => 'JSON सहेजें';

  @override
  String get sheetRenameFileUpper => 'फ़ाइल का नाम बदलें';

  @override
  String get sheetSaveJson => 'JSON सहेजें';

  @override
  String get sheetRenameJson => 'JSON का नाम बदलें';

  @override
  String get sheetFileName => 'फ़ाइल नाम';

  @override
  String get sheetFileNameEmpty => 'फ़ाइल नाम खाली नहीं हो सकता।';

  @override
  String get sheetInvalidChars => 'इन वर्णों से बचें: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'स्टोरेज स्थान';

  @override
  String get sheetInApp => 'ऐप में';

  @override
  String get sheetInAppSubtitle => 'JSON Editor के भीतर निजी रूप से सहेजें।';

  @override
  String get sheetOnDevice => 'मेरे डिवाइस पर';

  @override
  String get sheetOnDeviceSubtitle => 'अपने फ़ोन पर एक फ़ोल्डर चुनें।';

  @override
  String get sheetShareCopyUpper => 'एक कॉपी साझा करें';

  @override
  String get sheetShareJson => 'JSON साझा करें';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON दस्तावेज़ · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'कोई सक्रिय फ़ाइल नहीं';

  @override
  String get treeNoJsonOpen => 'कोई JSON फ़ाइल खुली नहीं है।';

  @override
  String get treeFileEmpty => 'यह फ़ाइल खाली है।';

  @override
  String get treeExpandAll => 'सभी विस्तार करें';

  @override
  String get treeCollapseAll => 'सभी संक्षिप्त करें';

  @override
  String get treeOpenInEditor => 'एडिटर में खोलें';

  @override
  String get treeSearchHint => 'कुंजियाँ या मान खोजें…';

  @override
  String get treeCopyNode => 'नोड कॉपी करें';

  @override
  String treeCopiedLabel(String label) {
    return '$label कॉपी किया गया';
  }

  @override
  String get treeCannotBuild => 'ट्री व्यू नहीं बन सकता';

  @override
  String get treeNoActiveJsonFile => 'कोई सक्रिय JSON फ़ाइल नहीं';

  @override
  String get treeUnableToParse => 'JSON पार्स करने में असमर्थ।';

  @override
  String get treeFixInEditor => 'एडिटर में ठीक करें';

  @override
  String get treeCreateOpenFile => 'फ़ाइल बनाएँ / खोलें';

  @override
  String get validateTitle => 'JSON सत्यापित करें';

  @override
  String get validateRevalidate => 'पुनः सत्यापित करें';

  @override
  String get validateValid => 'मान्य JSON';

  @override
  String get validateInvalid => 'अमान्य JSON';

  @override
  String get validateNoFile => 'कोई सक्रिय फ़ाइल नहीं';

  @override
  String get validateEmptyDraft => 'खाली ड्राफ़्ट';

  @override
  String validatePassed(String name) {
    return '$name ने बिना किसी त्रुटि के सिंटैक्स सत्यापन पास किया।';
  }

  @override
  String get validateErrorFound => 'एक सिंटैक्स त्रुटि मिली।';

  @override
  String get validateCreatePrompt =>
      'सत्यापित करने के लिए एक JSON फ़ाइल बनाएँ या खोलें।';

  @override
  String get validateAddContentPrompt =>
      'सत्यापित करने के लिए एडिटर में JSON सामग्री जोड़ें।';

  @override
  String get validateRootType => 'रूट प्रकार';

  @override
  String get validateKeysItems => 'कुंजियाँ / आइटम';

  @override
  String get validateMaxDepth => 'अधिकतम गहराई';

  @override
  String get validateFileSize => 'फ़ाइल आकार';

  @override
  String validateBytes(int bytes) {
    return '$bytes बाइट्स';
  }

  @override
  String validateLine(int line) {
    return 'पंक्ति $line';
  }

  @override
  String validateCol(int col) {
    return 'कॉलम $col';
  }

  @override
  String get validateOpenEditor => 'एडिटर खोलें';

  @override
  String get validateToastValid => 'JSON मान्य है।';

  @override
  String get validateToastInvalid => 'अमान्य JSON का पता चला।';

  @override
  String get validateToastEmpty =>
      'सत्यापित करने के लिए कोई JSON सामग्री नहीं।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsAppearance => 'दिखावट';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsSubscription => 'सदस्यता / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'सभी सुविधाएँ अनलॉक करें';

  @override
  String get settingsContactUs => 'संपर्क करें';

  @override
  String get settingsShareApp => 'ऐप साझा करें';

  @override
  String get settingsRateUs => 'हमें रेट करें';

  @override
  String get settingsLegal => 'गोपनीयता नीति और नियम व शर्तें';

  @override
  String get settingsAboutApp => 'ऐप के बारे में';

  @override
  String get settingsContactDesc =>
      'कोई प्रश्न या सुझाव है? हमें आपकी बात सुनना अच्छा लगेगा।';

  @override
  String get settingsCopyEmail => 'ईमेल कॉपी करें';

  @override
  String get settingsEmailCopied => 'ईमेल क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get settingsLinkCopied => 'लिंक सफलतापूर्वक कॉपी किया गया';

  @override
  String get settingsLinkCopyFailed => 'लिंक कॉपी नहीं हो सका';

  @override
  String get settingsPageLink => 'पेज लिंक';

  @override
  String get settingsCopyLink => 'लिंक कॉपी करें';

  @override
  String settingsRateTitle(String appName) {
    return '$appName को रेट करें';
  }

  @override
  String get settingsRateDesc =>
      'ऐप पसंद आ रहा है? अपना अनुभव रेट करने के लिए स्टार पर टैप करें।';

  @override
  String settingsRateThanks(int stars) {
    return 'हमें $stars/5 रेट करने के लिए धन्यवाद!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'लाइव सिंटैक्स हाइलाइटिंग, सत्यापन और अनुकूलन योग्य थीम के साथ एक स्वच्छ, तेज़ मोबाइल JSON Editor।\n\nसंस्करण $version';
  }

  @override
  String get appearanceSubtitle =>
      'चुनें कि इस डिवाइस पर JSON Editor कैसा दिखे।';

  @override
  String get appearanceThemeSection => 'ऐप थीम';

  @override
  String get appearanceSystem => 'सिस्टम';

  @override
  String get appearanceSystemSubtitle => 'अपने डिवाइस की दिखावट से मिलाएँ';

  @override
  String get appearanceDark => 'डार्क';

  @override
  String get appearanceDarkSubtitle => 'कम चमक वाला एडिटर और मेनू';

  @override
  String get appearanceLight => 'लाइट';

  @override
  String get appearanceLightSubtitle => 'चमकदार कैनवास और उच्च कंट्रास्ट';

  @override
  String get appearanceEditorSection => 'एडिटर प्राथमिकताएँ';

  @override
  String get appearanceFontSize => 'फ़ॉन्ट आकार';

  @override
  String get appearanceIndentation => 'इंडेंटेशन';

  @override
  String appearanceSpaces(int count) {
    return '$count स्पेस';
  }

  @override
  String get appearanceLineNumbers => 'पंक्ति संख्या';

  @override
  String get appearanceWordWrap => 'वर्ड रैप';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageHeading => 'अपनी भाषा चुनें';

  @override
  String get languageSubtitle => 'JSON Editor के लिए अपनी पसंदीदा भाषा चुनें।';

  @override
  String get languageSearchHint => 'भाषाएँ खोजें...';

  @override
  String get languageSavedNote =>
      'आपकी भाषा प्राथमिकता इस डिवाइस पर सहेजी जाती है।';

  @override
  String get languageNoResults => 'कोई भाषा नहीं मिली';

  @override
  String get legalTitle => 'गोपनीयता नीति और नियम';

  @override
  String get legalPrivacyTitle => 'गोपनीयता नीति';

  @override
  String legalPrivacyBody(String appName) {
    return 'सभी JSON फ़ाइलें और प्राथमिकताएँ आपके डिवाइस पर स्थानीय रूप से संग्रहीत हैं। $appName आपकी फ़ाइलों को तीसरे पक्ष के साथ अपलोड या साझा नहीं करता है।';
  }

  @override
  String get legalTermsTitle => 'नियम और शर्तें';

  @override
  String legalTermsBody(String appName) {
    return '$appName बिना किसी वारंटी के \"जैसा है\" प्रदान किया जाता है। हमेशा महत्वपूर्ण डेटा फ़ाइलों का बैकअप रखें।';
  }

  @override
  String get subTitle => 'सदस्यता / PRO';

  @override
  String get subHeroTitle => 'JSON Editor की\nपूरी क्षमता अनलॉक करें';

  @override
  String get subHeroSubtitle =>
      'PRO के साथ अधिक नियंत्रण, उत्पादकता और शक्तिशाली टूल प्राप्त करें।';

  @override
  String get subIncludedUpper => 'कार्यक्षेत्र में शामिल';

  @override
  String get subBenefit1Title => 'JSON कोड एडिटर';

  @override
  String get subBenefit1Subtitle =>
      'सिंटैक्स हाइलाइटिंग, लाइन नंबर और लाइव सत्यापन';

  @override
  String get subBenefit2Title => 'इंटरैक्टिव ट्री व्यू';

  @override
  String get subBenefit2Subtitle =>
      'नेस्टेड JSON नोड्स को आसानी से एक्सप्लोर, खोजें और कॉपी करें';

  @override
  String get subBenefit3Title => 'सिंटैक्स सत्यापनकर्ता';

  @override
  String get subBenefit3Subtitle =>
      'लाइन और कॉलम विवरण के साथ त्रुटियों को पहचानें';

  @override
  String get subBillingTitle => 'स्टोर बिलिंग कनेक्ट नहीं है';

  @override
  String get subBillingSubtitle =>
      'इस रिलीज़ के लिए इन-ऐप बिलिंग कॉन्फ़िगर होने पर सदस्यता योजनाएँ और खरीदारी यहाँ दिखाई देंगी।';
}
