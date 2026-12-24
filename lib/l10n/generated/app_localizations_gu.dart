// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'તમારું JSON વર્કસ્પેસ';

  @override
  String get splashSubtitle => 'તમારું JSON વર્કસ્પેસ';

  @override
  String get commonBack => 'પાછળ';

  @override
  String get commonCancel => 'રદ કરો';

  @override
  String get commonClose => 'બંધ કરો';

  @override
  String get commonSave => 'સાચવો';

  @override
  String get commonSaved => 'સાચવેલ';

  @override
  String get commonDelete => 'કાઢી નાખો';

  @override
  String get commonRename => 'નામ બદલો';

  @override
  String get commonOpen => 'ખોલો';

  @override
  String get commonOk => 'બરાબર';

  @override
  String get commonNext => 'આગળ';

  @override
  String get commonSkip => 'છોડો';

  @override
  String get commonSubmit => 'સબમિટ કરો';

  @override
  String get commonSearch => 'શોધો';

  @override
  String get commonShare => 'શેર કરો';

  @override
  String get commonCopy => 'કોપી કરો';

  @override
  String get commonUndo => 'પૂર્વવત કરો';

  @override
  String get commonRedo => 'ફરીથી કરો';

  @override
  String get commonFormat => 'ફોર્મેટ';

  @override
  String get commonMinify => 'મિનિફાય';

  @override
  String get commonValidate => 'ચકાસો';

  @override
  String get commonMoreOptions => 'વધુ વિકલ્પો';

  @override
  String get onboardingTitle1 => 'JSON સંપાદન, હવે સરળ.';

  @override
  String get onboardingDesc1 =>
      'તમારી JSON ફાઇલો બનાવવા, સંપાદિત કરવા અને સંચાલિત કરવા માટે સ્વચ્છ અને શક્તિશાળી વર્કસ્પેસ.';

  @override
  String get onboardingTitle2 => 'સંપાદન માટે બધું જ.';

  @override
  String get onboardingDesc2 =>
      'શક્તિશાળી ઇનબિલ્ટ ટૂલ્સ સાથે JSON ફોર્મેટ, ચકાસો, બ્યુટીફાય અને મિનિફાય કરો.';

  @override
  String get onboardingTitle3 => 'તમારી ફાઇલો, તમારું વર્કસ્પેસ.';

  @override
  String get onboardingDesc3 =>
      'જ્યારે જરૂર હોય ત્યારે તમારી JSON ફાઇલો આયાત કરો, ગોઠવો, સાચવો અને એક્સેસ કરો.';

  @override
  String get onboardingTitle4 => 'કંઈક શ્રેષ્ઠ બનાવવાનું શરૂ કરો.';

  @override
  String get onboardingDesc4 =>
      'સરળ JSON સંપાદન અનુભવ માટે જરૂરી બધું તમારી આંગળીના ટેરવે છે.';

  @override
  String get onboardingGetStarted => 'શરૂ કરો';

  @override
  String get onboardingChipBeautify => 'બ્યુટીફાય';

  @override
  String get homeCloseSearch => 'શોધ બંધ કરો';

  @override
  String get homeSearchFiles => 'ફાઇલો શોધો';

  @override
  String get homeSearchHint => 'JSON ફાઇલો શોધો...';

  @override
  String get homeWelcomeEyebrow => 'તમારા વર્કસ્પેસમાં\nસ્વાગત છે';

  @override
  String get homeWelcomeTitle1 => 'JSON બનાવો';

  @override
  String get homeWelcomeTitle2 => 'એકદમ સરળ.';

  @override
  String get homeWelcomeSubtitle =>
      'સરળતાથી તમારો ડેટા બનાવો, સંપાદિત કરો અને એક્સપ્લોર કરો.';

  @override
  String get homeGetStarted => 'શરૂ કરો';

  @override
  String get homeCreateNewFile => 'નવી ફાઇલ બનાવો';

  @override
  String get homeStartFromScratch => 'શરૂઆતથી શરૂ કરો';

  @override
  String get homeImportFile => 'ફાઇલ આયાત કરો';

  @override
  String get homeBrowseDeviceStorage => 'ડિવાઇસ સ્ટોરેજ બ્રાઉઝ કરો';

  @override
  String get homeQuickAccess => 'ઝડપી એક્સેસ';

  @override
  String get homeRecentFiles => 'તાજેતરની ફાઇલો';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ફાઇલો · જ્યાંથી છોડ્યું હતું ત્યાંથી ચાલુ રાખો',
      one: '1 ફાઇલ · જ્યાંથી છોડ્યું હતું ત્યાંથી ચાલુ રાખો',
      zero: '0 ફાઇલો · જ્યાંથી છોડ્યું હતું ત્યાંથી ચાલુ રાખો',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'URL થી ફાઇલ ખોલો';

  @override
  String get homeOpenWithUrlSubtitle => 'વેબ લિંકથી સીધું JSON લોડ કરો';

  @override
  String get homeExploreJson => 'JSON એક્સપ્લોર કરો';

  @override
  String get homeEditor => 'એડિટર';

  @override
  String get homeTreeView => 'ટ્રી વ્યૂ';

  @override
  String get homeNoMatchingFiles => 'કોઈ મેળ ખાતી ફાઇલ નથી';

  @override
  String get homeTryDifferentFilename => 'બીજું ફાઇલ નામ અજમાવો.';

  @override
  String get navHome => 'હોમ';

  @override
  String get navNew => 'નવું';

  @override
  String get navFiles => 'ફાઇલો';

  @override
  String get navSettings => 'સેટિંગ્સ';

  @override
  String get dialogSaveNewFile => 'નવી ફાઇલ સાચવો';

  @override
  String get dialogEnterFileName => 'તમારી નવી JSON ફાઇલ માટે નામ દાખલ કરો.';

  @override
  String get errorEmptyFileName => 'કૃપા કરીને ફાઇલ નામ દાખલ કરો.';

  @override
  String get errorNameBeforeJson => 'કૃપા કરીને .json પહેલાં નામ દાખલ કરો.';

  @override
  String get errorFileExists => 'આ નામની ફાઇલ પહેલેથી અસ્તિત્વમાં છે.';

  @override
  String get errorCouldNotReadFile => 'પસંદ કરેલી ફાઇલ વાંચી શકાઈ નથી.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'અમાન્ય JSON ફાઇલ: $message';
  }

  @override
  String get errorInvalidUtf8 => 'પસંદ કરેલી ફાઇલ માન્ય UTF-8 ટેક્સ્ટ નથી.';

  @override
  String errorImportFailed(String error) {
    return 'ફાઇલ આયાત કરવામાં નિષ્ફળ: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'JSON ફાઇલની સીધી લિંક પેસ્ટ કરો.';

  @override
  String get errorInvalidUrl => 'માન્ય http:// અથવા https:// URL દાખલ કરો.';

  @override
  String errorHttpStatus(int code) {
    return 'સર્વરે HTTP $code પરત કર્યું.';
  }

  @override
  String get errorUrlNotJson => 'URL એ માન્ય JSON પરત કર્યું નથી.';

  @override
  String get errorNetwork => 'નેટવર્ક ભૂલ. તમારું કનેક્શન તપાસો.';

  @override
  String get errorCouldNotLoadUrl => 'આ URL થી JSON લોડ કરી શકાયું નથી.';

  @override
  String get filesTitle => 'મારી ફાઇલો';

  @override
  String get filesSortTooltip => 'ફાઇલો ક્રમબદ્ધ કરો';

  @override
  String get sortRecentlyModified => 'તાજેતરમાં બદલેલી';

  @override
  String get sortRecentlyOpened => 'તાજેતરમાં ખોલેલી';

  @override
  String get sortNameAsc => 'નામ: A–Z';

  @override
  String get sortNameDesc => 'નામ: Z–A';

  @override
  String get sortOldestFirst => 'સૌથી જૂની પહેલા';

  @override
  String get sortNewestFirst => 'સૌથી નવી પહેલા';

  @override
  String get filesEmptyTitle => 'હજુ કોઈ JSON ફાઇલ નથી';

  @override
  String get filesEmptySubtitle => 'હોમ સ્ક્રીનથી નવી ફાઇલ બનાવો.';

  @override
  String get filesNoMatchingSubtitle => 'બીજો શોધ શબ્દ અજમાવો.';

  @override
  String get filesSectionRecent => 'તાજેતરની ફાઇલો';

  @override
  String get filesSectionAll => 'બધી ફાઇલો';

  @override
  String get filesRenameTitle => 'ફાઇલનું નામ બદલો';

  @override
  String get filesRenameEmptyError => 'ફાઇલ નામ ખાલી ન હોઈ શકે.';

  @override
  String get filesRenameInvalidCharsError => 'ફાઇલ નામમાં અમાન્ય અક્ષરો.';

  @override
  String get filesDeleteTitle => 'ફાઇલ કાઢી નાખો';

  @override
  String filesDeleteConfirm(String name) {
    return 'શું તમે ખરેખર \"$name\" કાઢી નાખવા માંગો છો?';
  }

  @override
  String get editorCodeTab => 'કોડ';

  @override
  String get editorTreeTab => 'ટ્રી';

  @override
  String get editorFindHint => 'JSON માં શોધો...';

  @override
  String editorSearchHits(int count) {
    return '$count પરિણામ';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'વણસાચવેલ · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'ડ્રાફ્ટ · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'સાચવેલ · $bytes B';
  }

  @override
  String get editorStructure => 'માળખું';

  @override
  String get editorJsonSource => 'JSON સ્ત્રોત';

  @override
  String get editorRootKeys => 'રૂટ કીઝ';

  @override
  String editorSpacesUpper(int count) {
    return '$count સ્પેસ';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'લીટી $line, કૉલમ $col';
  }

  @override
  String editorPath(String path) {
    return 'પાથ: $path';
  }

  @override
  String get editorTreeHint =>
      'જૂથને વિસ્તૃત અથવા સંકોચવા માટે તીર પર ટેપ કરો.';

  @override
  String get editorTreeSyntaxError =>
      'JSON ટ્રી જોવા માટે કોડ વ્યૂમાં સિન્ટેક્સ ભૂલો સુધારો.';

  @override
  String get editorNothingToUndo => 'પૂર્વવત કરવા માટે કંઈ નથી';

  @override
  String get editorNothingToRedo => 'ફરીથી કરવા માટે કંઈ નથી';

  @override
  String editorFormattedWith(int count) {
    return '$count સ્પેસ સાથે ફોર્મેટ કર્યું';
  }

  @override
  String get editorFixBeforeFormat =>
      'ફોર્મેટ કરતા પહેલા સિન્ટેક્સ ભૂલો સુધારો';

  @override
  String get editorMinified => 'JSON મિનિફાય કર્યું';

  @override
  String get editorFixBeforeMinify =>
      'મિનિફાય કરતા પહેલા સિન્ટેક્સ ભૂલો સુધારો';

  @override
  String get editorCopiedJson => 'JSON ક્લિપબોર્ડ પર કોપી થયું';

  @override
  String editorRenamedTo(String name) {
    return 'નામ બદલીને $name કર્યું';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name ડિવાઇસમાં સાચવ્યું';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'ડિવાઇસમાં સાચવવામાં નિષ્ફળ: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name એપમાં સાચવ્યું';
  }

  @override
  String editorFailedSave(String error) {
    return 'ફાઇલ સાચવવામાં નિષ્ફળ: $error';
  }

  @override
  String get editorValidJson => 'માન્ય JSON';

  @override
  String get editorEmpty => 'એડિટર ખાલી છે';

  @override
  String get editorSyntaxError => 'સિન્ટેક્સ ભૂલ મળી';

  @override
  String editorIndentSet(int count) {
    return 'ઇન્ડેન્ટેશન $count સ્પેસ પર સેટ કર્યું';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$name ને $dest દ્વારા શેર કર્યું';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '\"$name\" કાઢી નાખવું છે?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'આ JSON Editor માંથી આ ફાઇલને કાયમી ધોરણે દૂર કરશે.';

  @override
  String get menuMinifyJson => 'JSON મિનિફાય કરો';

  @override
  String get menuCopyJson => 'JSON કોપી કરો';

  @override
  String get menuFormatJson => 'JSON ફોર્મેટ કરો';

  @override
  String get menuValidateJson => 'JSON ચકાસો';

  @override
  String get menuShareFile => 'ફાઇલ શેર કરો';

  @override
  String get sheetDocumentTools => 'દસ્તાવેજ ટૂલ્સ';

  @override
  String get sheetDocumentActions => 'દસ્તાવેજ ક્રિયાઓ';

  @override
  String get sheetFormatSubtitle => 'સુસંગત ઇન્ડેન્ટેશન લાગુ કરો';

  @override
  String get sheetMinifySubtitle => 'સ્પેસ અને લાઇન બ્રેક દૂર કરો';

  @override
  String get sheetValidateSubtitle => 'સિન્ટેક્સ ભૂલો તપાસો';

  @override
  String get sheetCopySubtitle => 'ટેક્સ્ટ ક્લિપબોર્ડ પર કોપી કરો';

  @override
  String get sheetShareSubtitle => '.json કોપી મોકલો';

  @override
  String get sheetSaveJsonUpper => 'JSON સાચવો';

  @override
  String get sheetRenameFileUpper => 'ફાઇલનું નામ બદલો';

  @override
  String get sheetSaveJson => 'JSON સાચવો';

  @override
  String get sheetRenameJson => 'JSON નું નામ બદલો';

  @override
  String get sheetFileName => 'ફાઇલ નામ';

  @override
  String get sheetFileNameEmpty => 'ફાઇલ નામ ખાલી ન હોઈ શકે.';

  @override
  String get sheetInvalidChars => 'આ અક્ષરો ટાળો: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'સ્ટોરેજ સ્થાન';

  @override
  String get sheetInApp => 'એપમાં';

  @override
  String get sheetInAppSubtitle => 'JSON Editor ની અંદર ખાનગી રીતે સાચવો.';

  @override
  String get sheetOnDevice => 'મારા ડિવાઇસ પર';

  @override
  String get sheetOnDeviceSubtitle => 'તમારા ફોન પર ફોલ્ડર પસંદ કરો.';

  @override
  String get sheetShareCopyUpper => 'એક કોપી શેર કરો';

  @override
  String get sheetShareJson => 'JSON શેર કરો';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON દસ્તાવેજ · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'કોઈ સક્રિય ફાઇલ નથી';

  @override
  String get treeNoJsonOpen => 'કોઈ JSON ફાઇલ ખુલ્લી નથી.';

  @override
  String get treeFileEmpty => 'આ ફાઇલ ખાલી છે.';

  @override
  String get treeExpandAll => 'બધા વિસ્તૃત કરો';

  @override
  String get treeCollapseAll => 'બધા સંકોચો';

  @override
  String get treeOpenInEditor => 'એડિટરમાં ખોલો';

  @override
  String get treeSearchHint => 'કીઝ અથવા મૂલ્યો શોધો…';

  @override
  String get treeCopyNode => 'નોડ કોપી કરો';

  @override
  String treeCopiedLabel(String label) {
    return '$label કોપી કર્યું';
  }

  @override
  String get treeCannotBuild => 'ટ્રી વ્યૂ બનાવી શકાયું નથી';

  @override
  String get treeNoActiveJsonFile => 'કોઈ સક્રિય JSON ફાઇલ નથી';

  @override
  String get treeUnableToParse => 'JSON પાર્સ કરવામાં અસમર્થ.';

  @override
  String get treeFixInEditor => 'એડિટરમાં સુધારો';

  @override
  String get treeCreateOpenFile => 'ફાઇલ બનાવો / ખોલો';

  @override
  String get validateTitle => 'JSON ચકાસો';

  @override
  String get validateRevalidate => 'ફરી ચકાસો';

  @override
  String get validateValid => 'માન્ય JSON';

  @override
  String get validateInvalid => 'અમાન્ય JSON';

  @override
  String get validateNoFile => 'કોઈ સક્રિય ફાઇલ નથી';

  @override
  String get validateEmptyDraft => 'ખાલી ડ્રાફ્ટ';

  @override
  String validatePassed(String name) {
    return '$name એ કોઈપણ ભૂલ વિના સિન્ટેક્સ ચકાસણી પાસ કરી.';
  }

  @override
  String get validateErrorFound => 'એક સિન્ટેક્સ ભૂલ મળી.';

  @override
  String get validateCreatePrompt => 'ચકાસવા માટે JSON ફાઇલ બનાવો અથવા ખોલો.';

  @override
  String get validateAddContentPrompt =>
      'ચકાસવા માટે એડિટરમાં JSON સામગ્રી ઉમેરો.';

  @override
  String get validateRootType => 'રૂટ પ્રકાર';

  @override
  String get validateKeysItems => 'કીઝ / આઇટમ્સ';

  @override
  String get validateMaxDepth => 'મહત્તમ ઊંડાઈ';

  @override
  String get validateFileSize => 'ફાઇલ કદ';

  @override
  String validateBytes(int bytes) {
    return '$bytes બાઇટ્સ';
  }

  @override
  String validateLine(int line) {
    return 'લીટી $line';
  }

  @override
  String validateCol(int col) {
    return 'કૉલમ $col';
  }

  @override
  String get validateOpenEditor => 'એડિટર ખોલો';

  @override
  String get validateToastValid => 'JSON માન્ય છે.';

  @override
  String get validateToastInvalid => 'અમાન્ય JSON મળ્યું.';

  @override
  String get validateToastEmpty => 'ચકાસવા માટે કોઈ JSON સામગ્રી નથી.';

  @override
  String get settingsTitle => 'સેટિંગ્સ';

  @override
  String get settingsAppearance => 'દેખાવ';

  @override
  String get settingsLanguage => 'ભાષા';

  @override
  String get settingsSubscription => 'સબ્સ્ક્રિપ્શન / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'બધી સુવિધાઓ અનલોક કરો';

  @override
  String get settingsContactUs => 'અમારો સંપર્ક કરો';

  @override
  String get settingsShareApp => 'એપ શેર કરો';

  @override
  String get settingsRateUs => 'અમને રેટ કરો';

  @override
  String get settingsLegal => 'ગોપનીયતા નીતિ અને નિયમો અને શરતો';

  @override
  String get settingsAboutApp => 'એપ વિશે';

  @override
  String get settingsContactDesc =>
      'કોઈ પ્રશ્નો અથવા સૂચનો છે? અમને તમારી વાત સાંભળવી ગમશે.';

  @override
  String get settingsCopyEmail => 'ઇમેઇલ કોપી કરો';

  @override
  String get settingsEmailCopied => 'ઇમેઇલ ક્લિપબોર્ડ પર કોપી થયું';

  @override
  String get settingsLinkCopied => 'લિંક સફળતાપૂર્વક કોપી થઈ';

  @override
  String get settingsLinkCopyFailed => 'લિંક કોપી થઈ શકી નથી';

  @override
  String get settingsPageLink => 'પેજ લિંક';

  @override
  String get settingsCopyLink => 'લિંક કોપી કરો';

  @override
  String settingsRateTitle(String appName) {
    return '$appName ને રેટ કરો';
  }

  @override
  String get settingsRateDesc =>
      'એપ ગમી રહી છે? તમારો અનુભવ રેટ કરવા માટે સ્ટાર પર ટેપ કરો.';

  @override
  String settingsRateThanks(int stars) {
    return 'અમને $stars/5 રેટ કરવા બદલ આભાર!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'લાઇવ સિન્ટેક્સ હાઇલાઇટિંગ, ચકાસણી અને કસ્ટમાઇઝ કરી શકાય તેવી થીમ સાથે સ્વચ્છ, ઝડપી મોબાઇલ JSON Editor.\n\nઆવૃત્તિ $version';
  }

  @override
  String get appearanceSubtitle =>
      'આ ડિવાઇસ પર JSON Editor કેવું દેખાય તે પસંદ કરો.';

  @override
  String get appearanceThemeSection => 'એપ થીમ';

  @override
  String get appearanceSystem => 'સિસ્ટમ';

  @override
  String get appearanceSystemSubtitle => 'તમારા ડિવાઇસના દેખાવ સાથે મેળ ખાય';

  @override
  String get appearanceDark => 'ડાર્ક';

  @override
  String get appearanceDarkSubtitle => 'ઓછી ચમક વાળું એડિટર અને મેનૂ';

  @override
  String get appearanceLight => 'લાઇટ';

  @override
  String get appearanceLightSubtitle => 'તેજસ્વી કેનવાસ અને ઉચ્ચ કોન્ટ્રાસ્ટ';

  @override
  String get appearanceEditorSection => 'એડિટર પસંદગીઓ';

  @override
  String get appearanceFontSize => 'ફોન્ટ કદ';

  @override
  String get appearanceIndentation => 'ઇન્ડેન્ટેશન';

  @override
  String appearanceSpaces(int count) {
    return '$count સ્પેસ';
  }

  @override
  String get appearanceLineNumbers => 'લાઇન નંબરો';

  @override
  String get appearanceWordWrap => 'વર્ડ રેપ';

  @override
  String get languageTitle => 'ભાષા';

  @override
  String get languageHeading => 'તમારી ભાષા પસંદ કરો';

  @override
  String get languageSubtitle =>
      'JSON Editor માટે તમારી પસંદગીની ભાષા પસંદ કરો.';

  @override
  String get languageSearchHint => 'ભાષાઓ શોધો...';

  @override
  String get languageSavedNote => 'તમારી ભાષા પસંદગી આ ડિવાઇસ પર સાચવેલ છે.';

  @override
  String get languageNoResults => 'કોઈ ભાષા મળી નથી';

  @override
  String get legalTitle => 'ગોપનીયતા નીતિ અને નિયમો';

  @override
  String get legalPrivacyTitle => 'ગોપનીયતા નીતિ';

  @override
  String legalPrivacyBody(String appName) {
    return 'બધી JSON ફાઇલો અને પસંદગીઓ તમારા ડિવાઇસ પર સ્થાનિક રીતે સંગ્રહિત છે. $appName તમારી ફાઇલોને તૃતીય પક્ષો સાથે અપલોડ કે શેર કરતું નથી.';
  }

  @override
  String get legalTermsTitle => 'નિયમો અને શરતો';

  @override
  String legalTermsBody(String appName) {
    return '$appName કોઈપણ વોરંટી વિના \"જેવું છે તેમ\" પ્રદાન કરવામાં આવે છે. હંમેશા મહત્વપૂર્ણ ડેટા ફાઇલોનો બેકઅપ રાખો.';
  }

  @override
  String get subTitle => 'સબ્સ્ક્રિપ્શન / PRO';

  @override
  String get subHeroTitle => 'JSON Editor ની\nસંપૂર્ણ ક્ષમતા અનલોક કરો';

  @override
  String get subHeroSubtitle =>
      'PRO સાથે વધુ નિયંત્રણ, ઉત્પાદકતા અને શક્તિશાળી ટૂલ્સ મેળવો.';

  @override
  String get subIncludedUpper => 'વર્કસ્પેસમાં સમાવેલ';

  @override
  String get subBenefit1Title => 'JSON કોડ એડિટર';

  @override
  String get subBenefit1Subtitle =>
      'સિન્ટેક્સ હાઇલાઇટિંગ, લાઇન નંબરો અને લાઇવ ચકાસણી';

  @override
  String get subBenefit2Title => 'ઇન્ટરેક્ટિવ ટ્રી વ્યૂ';

  @override
  String get subBenefit2Subtitle =>
      'નેસ્ટેડ JSON નોડ્સને સરળતાથી એક્સપ્લોર, શોધો અને કોપી કરો';

  @override
  String get subBenefit3Title => 'સિન્ટેક્સ વેલિડેટર';

  @override
  String get subBenefit3Subtitle => 'લાઇન અને કૉલમ વિગતો સાથે ભૂલો શોધો';

  @override
  String get subBillingTitle => 'સ્ટોર બિલિંગ જોડાયેલ નથી';

  @override
  String get subBillingSubtitle =>
      'આ રિલીઝ માટે ઇન-એપ બિલિંગ ગોઠવાયા પછી સબ્સ્ક્રિપ્શન પ્લાન અને ખરીદી અહીં દેખાશે.';
}
