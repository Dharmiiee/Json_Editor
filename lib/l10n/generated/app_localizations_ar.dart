// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'مساحة عمل JSON الخاصة بك';

  @override
  String get splashSubtitle => 'مساحة عمل JSON الخاصة بك';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonSaved => 'تم الحفظ';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonRename => 'إعادة تسمية';

  @override
  String get commonOpen => 'فتح';

  @override
  String get commonOk => 'موافق';

  @override
  String get commonNext => 'التالي';

  @override
  String get commonSkip => 'تخطي';

  @override
  String get commonSubmit => 'إرسال';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonShare => 'مشاركة';

  @override
  String get commonCopy => 'نسخ';

  @override
  String get commonUndo => 'تراجع';

  @override
  String get commonRedo => 'إعادة';

  @override
  String get commonFormat => 'تنسيق';

  @override
  String get commonMinify => 'تصغير';

  @override
  String get commonValidate => 'تحقق';

  @override
  String get commonMoreOptions => 'المزيد من الخيارات';

  @override
  String get onboardingTitle1 => 'تحرير JSON بكل بساطة.';

  @override
  String get onboardingDesc1 =>
      'مساحة عمل نظيفة وقوية لإنشاء ملفات JSON وتحريرها وإدارتها.';

  @override
  String get onboardingTitle2 => 'كل ما تحتاجه للتحرير.';

  @override
  String get onboardingDesc2 =>
      'قم بتنسيق JSON والتحقق منه وتجميله وتصغيره باستخدام أدوات مدمجة قوية.';

  @override
  String get onboardingTitle3 => 'ملفاتك، مساحتك.';

  @override
  String get onboardingDesc3 =>
      'استورد ونظّم واحفظ ملفات JSON الخاصة بك وافتحها في أي وقت.';

  @override
  String get onboardingTitle4 => 'ابدأ ببناء شيء رائع.';

  @override
  String get onboardingDesc4 =>
      'كل ما تحتاجه لتجربة تحرير JSON سلسة في متناول يدك.';

  @override
  String get onboardingGetStarted => 'ابدأ الآن';

  @override
  String get onboardingChipBeautify => 'تجميل';

  @override
  String get homeCloseSearch => 'إغلاق البحث';

  @override
  String get homeSearchFiles => 'البحث في الملفات';

  @override
  String get homeSearchHint => 'البحث في ملفات JSON...';

  @override
  String get homeWelcomeEyebrow => 'مرحبًا بك في\nمساحة عملك';

  @override
  String get homeWelcomeTitle1 => 'اجعل JSON';

  @override
  String get homeWelcomeTitle2 => 'أكثر سهولة.';

  @override
  String get homeWelcomeSubtitle => 'أنشئ بياناتك وحررها واستكشفها دون عناء.';

  @override
  String get homeGetStarted => 'ابدأ الآن';

  @override
  String get homeCreateNewFile => 'إنشاء ملف جديد';

  @override
  String get homeStartFromScratch => 'البدء من الصفر';

  @override
  String get homeImportFile => 'استيراد ملف';

  @override
  String get homeBrowseDeviceStorage => 'تصفح تخزين الجهاز';

  @override
  String get homeQuickAccess => 'وصول سريع';

  @override
  String get homeRecentFiles => 'الملفات الأخيرة';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفات · أكمل من حيث توقفت',
      one: 'ملف واحد · أكمل من حيث توقفت',
      zero: '0 ملفات · أكمل من حيث توقفت',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'فتح ملف عبر رابط';

  @override
  String get homeOpenWithUrlSubtitle => 'تحميل JSON مباشرة من رابط ويب';

  @override
  String get homeExploreJson => 'استكشاف JSON';

  @override
  String get homeEditor => 'المحرر';

  @override
  String get homeTreeView => 'عرض شجري';

  @override
  String get homeNoMatchingFiles => 'لا توجد ملفات مطابقة';

  @override
  String get homeTryDifferentFilename => 'جرّب اسم ملف آخر.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navNew => 'جديد';

  @override
  String get navFiles => 'الملفات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get dialogSaveNewFile => 'حفظ ملف جديد';

  @override
  String get dialogEnterFileName => 'أدخل اسمًا لملف JSON الجديد.';

  @override
  String get errorEmptyFileName => 'يرجى إدخال اسم ملف.';

  @override
  String get errorNameBeforeJson => 'يرجى إدخال اسم قبل .json.';

  @override
  String get errorFileExists => 'يوجد ملف بهذا الاسم بالفعل.';

  @override
  String get errorCouldNotReadFile => 'تعذر قراءة الملف المحدد.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'ملف JSON غير صالح: $message';
  }

  @override
  String get errorInvalidUtf8 => 'الملف المحدد ليس نص UTF-8 صالحًا.';

  @override
  String errorImportFailed(String error) {
    return 'فشل استيراد الملف: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'الصق رابطًا مباشرًا لملف JSON.';

  @override
  String get errorInvalidUrl => 'أدخل رابط http:// أو https:// صالحًا.';

  @override
  String errorHttpStatus(int code) {
    return 'أعاد الخادم HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'لم يُعد الرابط JSON صالحًا.';

  @override
  String get errorNetwork => 'خطأ في الشبكة. تحقق من اتصالك.';

  @override
  String get errorCouldNotLoadUrl => 'تعذر تحميل JSON من هذا الرابط.';

  @override
  String get filesTitle => 'ملفاتي';

  @override
  String get filesSortTooltip => 'ترتيب الملفات';

  @override
  String get sortRecentlyModified => 'آخر تعديل';

  @override
  String get sortRecentlyOpened => 'آخر فتح';

  @override
  String get sortNameAsc => 'الاسم: أ–ي';

  @override
  String get sortNameDesc => 'الاسم: ي–أ';

  @override
  String get sortOldestFirst => 'الأقدم أولًا';

  @override
  String get sortNewestFirst => 'الأحدث أولًا';

  @override
  String get filesEmptyTitle => 'لا توجد ملفات JSON بعد';

  @override
  String get filesEmptySubtitle => 'أنشئ ملفًا جديدًا من الشاشة الرئيسية.';

  @override
  String get filesNoMatchingSubtitle => 'جرّب عبارة بحث أخرى.';

  @override
  String get filesSectionRecent => 'الملفات الأخيرة';

  @override
  String get filesSectionAll => 'جميع الملفات';

  @override
  String get filesRenameTitle => 'إعادة تسمية الملف';

  @override
  String get filesRenameEmptyError => 'لا يمكن أن يكون اسم الملف فارغًا.';

  @override
  String get filesRenameInvalidCharsError => 'أحرف غير صالحة في اسم الملف.';

  @override
  String get filesDeleteTitle => 'حذف الملف';

  @override
  String filesDeleteConfirm(String name) {
    return 'هل أنت متأكد من حذف \"$name\"؟';
  }

  @override
  String get editorCodeTab => 'الكود';

  @override
  String get editorTreeTab => 'الشجرة';

  @override
  String get editorFindHint => 'بحث في JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count نتائج';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'غير محفوظ · $bytes بايت';
  }

  @override
  String editorDraft(int bytes) {
    return 'مسودة · $bytes بايت';
  }

  @override
  String editorSaved(int bytes) {
    return 'محفوظ · $bytes بايت';
  }

  @override
  String get editorStructure => 'البنية';

  @override
  String get editorJsonSource => 'مصدر JSON';

  @override
  String get editorRootKeys => 'المفاتيح الجذرية';

  @override
  String editorSpacesUpper(int count) {
    return '$count مسافات';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'سطر $line، عمود $col';
  }

  @override
  String editorPath(String path) {
    return 'المسار: $path';
  }

  @override
  String get editorTreeHint => 'اضغط على السهم لتوسيع المجموعة أو طيها.';

  @override
  String get editorTreeSyntaxError =>
      'أصلح أخطاء الصياغة في عرض الكود لعرض الشجرة.';

  @override
  String get editorNothingToUndo => 'لا يوجد ما يمكن التراجع عنه';

  @override
  String get editorNothingToRedo => 'لا يوجد ما يمكن إعادته';

  @override
  String editorFormattedWith(int count) {
    return 'تم التنسيق بـ $count مسافات';
  }

  @override
  String get editorFixBeforeFormat => 'أصلح أخطاء الصياغة قبل التنسيق';

  @override
  String get editorMinified => 'تم تصغير JSON';

  @override
  String get editorFixBeforeMinify => 'أصلح أخطاء الصياغة قبل التصغير';

  @override
  String get editorCopiedJson => 'تم نسخ JSON إلى الحافظة';

  @override
  String editorRenamedTo(String name) {
    return 'تمت إعادة التسمية إلى $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return 'تم حفظ $name على الجهاز';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'فشل الحفظ على الجهاز: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return 'تم حفظ $name في التطبيق';
  }

  @override
  String editorFailedSave(String error) {
    return 'فشل حفظ الملف: $error';
  }

  @override
  String get editorValidJson => 'JSON صالح';

  @override
  String get editorEmpty => 'المحرر فارغ';

  @override
  String get editorSyntaxError => 'تم العثور على خطأ في الصياغة';

  @override
  String editorIndentSet(int count) {
    return 'تم تعيين المسافة البادئة إلى $count مسافات';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return 'تمت مشاركة $name عبر $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'حذف \"$name\"؟';
  }

  @override
  String get editorDeleteConfirmBody =>
      'سيؤدي هذا إلى إزالة الملف نهائيًا من JSON Editor.';

  @override
  String get menuMinifyJson => 'تصغير JSON';

  @override
  String get menuCopyJson => 'نسخ JSON';

  @override
  String get menuFormatJson => 'تنسيق JSON';

  @override
  String get menuValidateJson => 'التحقق من JSON';

  @override
  String get menuShareFile => 'مشاركة الملف';

  @override
  String get sheetDocumentTools => 'أدوات المستند';

  @override
  String get sheetDocumentActions => 'إجراءات المستند';

  @override
  String get sheetFormatSubtitle => 'تطبيق مسافة بادئة متسقة';

  @override
  String get sheetMinifySubtitle => 'إزالة المسافات وفواصل الأسطر';

  @override
  String get sheetValidateSubtitle => 'التحقق من أخطاء الصياغة';

  @override
  String get sheetCopySubtitle => 'نسخ النص إلى الحافظة';

  @override
  String get sheetShareSubtitle => 'إرسال نسخة .json';

  @override
  String get sheetSaveJsonUpper => 'حفظ JSON';

  @override
  String get sheetRenameFileUpper => 'إعادة تسمية الملف';

  @override
  String get sheetSaveJson => 'حفظ JSON';

  @override
  String get sheetRenameJson => 'إعادة تسمية JSON';

  @override
  String get sheetFileName => 'اسم الملف';

  @override
  String get sheetFileNameEmpty => 'لا يمكن أن يكون اسم الملف فارغًا.';

  @override
  String get sheetInvalidChars => 'تجنب الأحرف: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'وجهة الحفظ';

  @override
  String get sheetInApp => 'داخل التطبيق';

  @override
  String get sheetInAppSubtitle => 'حفظ خاص داخل JSON Editor.';

  @override
  String get sheetOnDevice => 'على جهازي';

  @override
  String get sheetOnDeviceSubtitle => 'اختر مجلدًا على هاتفك.';

  @override
  String get sheetShareCopyUpper => 'مشاركة نسخة';

  @override
  String get sheetShareJson => 'مشاركة JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'مستند JSON · $bytes بايت';
  }

  @override
  String get treeNoActiveFile => 'لا يوجد ملف نشط';

  @override
  String get treeNoJsonOpen => 'لا يوجد ملف JSON مفتوح.';

  @override
  String get treeFileEmpty => 'هذا الملف فارغ.';

  @override
  String get treeExpandAll => 'توسيع الكل';

  @override
  String get treeCollapseAll => 'طي الكل';

  @override
  String get treeOpenInEditor => 'فتح في المحرر';

  @override
  String get treeSearchHint => 'البحث في المفاتيح أو القيم…';

  @override
  String get treeCopyNode => 'نسخ العقدة';

  @override
  String treeCopiedLabel(String label) {
    return 'تم نسخ $label';
  }

  @override
  String get treeCannotBuild => 'تعذر بناء العرض الشجري';

  @override
  String get treeNoActiveJsonFile => 'لا يوجد ملف JSON نشط';

  @override
  String get treeUnableToParse => 'تعذر تحليل JSON.';

  @override
  String get treeFixInEditor => 'إصلاح في المحرر';

  @override
  String get treeCreateOpenFile => 'إنشاء / فتح ملف';

  @override
  String get validateTitle => 'التحقق من JSON';

  @override
  String get validateRevalidate => 'إعادة التحقق';

  @override
  String get validateValid => 'JSON صالح';

  @override
  String get validateInvalid => 'JSON غير صالح';

  @override
  String get validateNoFile => 'لا يوجد ملف نشط';

  @override
  String get validateEmptyDraft => 'مسودة فارغة';

  @override
  String validatePassed(String name) {
    return 'اجتاز $name التحقق دون أخطاء.';
  }

  @override
  String get validateErrorFound => 'تم العثور على خطأ في الصياغة.';

  @override
  String get validateCreatePrompt => 'أنشئ أو افتح ملف JSON للتحقق منه.';

  @override
  String get validateAddContentPrompt => 'أضف محتوى JSON في المحرر للتحقق.';

  @override
  String get validateRootType => 'النوع الجذري';

  @override
  String get validateKeysItems => 'المفاتيح / العناصر';

  @override
  String get validateMaxDepth => 'أقصى عمق';

  @override
  String get validateFileSize => 'حجم الملف';

  @override
  String validateBytes(int bytes) {
    return '$bytes بايت';
  }

  @override
  String validateLine(int line) {
    return 'سطر $line';
  }

  @override
  String validateCol(int col) {
    return 'عمود $col';
  }

  @override
  String get validateOpenEditor => 'فتح المحرر';

  @override
  String get validateToastValid => 'JSON صالح.';

  @override
  String get validateToastInvalid => 'تم اكتشاف JSON غير صالح.';

  @override
  String get validateToastEmpty => 'لا يوجد محتوى JSON للتحقق.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsSubscription => 'الاشتراك / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'فتح جميع الميزات';

  @override
  String get settingsContactUs => 'اتصل بنا';

  @override
  String get settingsShareApp => 'مشاركة التطبيق';

  @override
  String get settingsRateUs => 'قيّمنا';

  @override
  String get settingsLegal => 'سياسة الخصوصية والشروط';

  @override
  String get settingsAboutApp => 'حول التطبيق';

  @override
  String get settingsContactDesc => 'هل لديك أسئلة أو اقتراحات؟ يسعدنا سماعك.';

  @override
  String get settingsCopyEmail => 'نسخ البريد الإلكتروني';

  @override
  String get settingsEmailCopied => 'تم نسخ البريد الإلكتروني';

  @override
  String get settingsLinkCopied => 'تم نسخ الرابط بنجاح';

  @override
  String get settingsLinkCopyFailed => 'تعذر نسخ الرابط';

  @override
  String get settingsPageLink => 'رابط الصفحة';

  @override
  String get settingsCopyLink => 'نسخ الرابط';

  @override
  String settingsRateTitle(String appName) {
    return 'تقييم $appName';
  }

  @override
  String get settingsRateDesc => 'هل أعجبك التطبيق؟ اضغط على نجمة للتقييم.';

  @override
  String settingsRateThanks(int stars) {
    return 'شكرًا لتقييمك $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'محرر JSON سريع ونظيف للهاتف مع تمييز الصياغة والتحقق والثيمات.\n\nالإصدار $version';
  }

  @override
  String get appearanceSubtitle => 'اختر مظهر JSON Editor على هذا الجهاز.';

  @override
  String get appearanceThemeSection => 'سمة التطبيق';

  @override
  String get appearanceSystem => 'النظام';

  @override
  String get appearanceSystemSubtitle => 'مطابقة مظهر الجهاز';

  @override
  String get appearanceDark => 'داكن';

  @override
  String get appearanceDarkSubtitle => 'محرر وقوائم مريحة للعين';

  @override
  String get appearanceLight => 'فاتح';

  @override
  String get appearanceLightSubtitle => 'خلفية ساطعة وتباين عالٍ';

  @override
  String get appearanceEditorSection => 'تفضيلات المحرر';

  @override
  String get appearanceFontSize => 'حجم الخط';

  @override
  String get appearanceIndentation => 'المسافة البادئة';

  @override
  String appearanceSpaces(int count) {
    return '$count مسافات';
  }

  @override
  String get appearanceLineNumbers => 'أرقام الأسطر';

  @override
  String get appearanceWordWrap => 'التفاف النص';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageHeading => 'اختر لغتك';

  @override
  String get languageSubtitle => 'اختر لغتك المفضلة لـ JSON Editor.';

  @override
  String get languageSearchHint => 'البحث في اللغات...';

  @override
  String get languageSavedNote => 'يتم حفظ تفضيل اللغة على هذا الجهاز.';

  @override
  String get languageNoResults => 'لم يتم العثور على لغات';

  @override
  String get legalTitle => 'سياسة الخصوصية والشروط';

  @override
  String get legalPrivacyTitle => 'سياسة الخصوصية';

  @override
  String legalPrivacyBody(String appName) {
    return 'يتم تخزين جميع ملفات JSON والتفضيلات محليًا على جهازك. لا يشارك $appName ملفاتك مع أطراف خارجية.';
  }

  @override
  String get legalTermsTitle => 'الشروط والأحكام';

  @override
  String legalTermsBody(String appName) {
    return 'يتم توفير $appName \"كما هو\" دون ضمانات. احتفظ دائمًا بنسخ احتياطية.';
  }

  @override
  String get subTitle => 'الاشتراك / PRO';

  @override
  String get subHeroTitle => 'أطلق الإمكانات الكاملة\nلـ JSON Editor';

  @override
  String get subHeroSubtitle =>
      'احصل على مزيد من التحكم والإنتاجية والأدوات القوية مع PRO.';

  @override
  String get subIncludedUpper => 'مضمن في مساحة العمل';

  @override
  String get subBenefit1Title => 'محرر كود JSON';

  @override
  String get subBenefit1Subtitle =>
      'تمييز الصياغة وأرقام الأسطر والتحقق الفوري';

  @override
  String get subBenefit2Title => 'عرض شجري تفاعلي';

  @override
  String get subBenefit2Subtitle =>
      'استكشف عقد JSON المتداخلة وابحث فيها وانسخها';

  @override
  String get subBenefit3Title => 'مدقق الصياغة';

  @override
  String get subBenefit3Subtitle => 'تحديد الأخطاء برقم السطر والعمود';

  @override
  String get subBillingTitle => 'الفوترة غير متصلة';

  @override
  String get subBillingSubtitle =>
      'ستظهر الخطط والمشتريات هنا عند تفعيل الفوترة داخل التطبيق.';
}
