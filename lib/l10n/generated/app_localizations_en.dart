// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Your JSON workspace';

  @override
  String get splashSubtitle => 'Your JSON Workspace';

  @override
  String get commonBack => 'Back';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonClose => 'Close';

  @override
  String get commonSave => 'Save';

  @override
  String get commonSaved => 'Saved';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonOpen => 'Open';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Next';

  @override
  String get commonSkip => 'Skip';

  @override
  String get commonSubmit => 'Submit';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonShare => 'Share';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonRedo => 'Redo';

  @override
  String get commonFormat => 'Format';

  @override
  String get commonMinify => 'Minify';

  @override
  String get commonValidate => 'Validate';

  @override
  String get commonMoreOptions => 'More options';

  @override
  String get onboardingTitle1 => 'JSON Editing, Simplified.';

  @override
  String get onboardingDesc1 =>
      'A clean and powerful workspace to create, edit, and manage your JSON files.';

  @override
  String get onboardingTitle2 => 'Everything You Need to Edit.';

  @override
  String get onboardingDesc2 =>
      'Format, validate, beautify, and minify JSON with powerful built-in tools.';

  @override
  String get onboardingTitle3 => 'Your Files, Your Workspace.';

  @override
  String get onboardingDesc3 =>
      'Import, organize, save, and access your JSON files whenever you need them.';

  @override
  String get onboardingTitle4 => 'Start Building Something Great.';

  @override
  String get onboardingDesc4 =>
      'Everything you need for a smoother JSON editing experience, right at your fingertips.';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingChipBeautify => 'Beautify';

  @override
  String get homeCloseSearch => 'Close search';

  @override
  String get homeSearchFiles => 'Search files';

  @override
  String get homeSearchHint => 'Search JSON files...';

  @override
  String get homeWelcomeEyebrow => 'WELCOME TO\nYOUR WORKSPACE';

  @override
  String get homeWelcomeTitle1 => 'Make JSON';

  @override
  String get homeWelcomeTitle2 => 'feel simple.';

  @override
  String get homeWelcomeSubtitle =>
      'Create, edit and explore your data effortlessly.';

  @override
  String get homeGetStarted => 'Get Started';

  @override
  String get homeCreateNewFile => 'Create New File';

  @override
  String get homeStartFromScratch => 'Start from scratch';

  @override
  String get homeImportFile => 'Import File';

  @override
  String get homeBrowseDeviceStorage => 'Browse device storage';

  @override
  String get homeQuickAccess => 'Quick Access';

  @override
  String get homeRecentFiles => 'Recent Files';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files · Continue where you left off',
      one: '1 file · Continue where you left off',
      zero: '0 files · Continue where you left off',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'Open File with URL';

  @override
  String get homeOpenWithUrlSubtitle => 'Load JSON directly from a web link';

  @override
  String get homeExploreJson => 'Explore JSON';

  @override
  String get homeEditor => 'Editor';

  @override
  String get homeTreeView => 'Tree View';

  @override
  String get homeNoMatchingFiles => 'No matching files';

  @override
  String get homeTryDifferentFilename => 'Try a different filename.';

  @override
  String get navHome => 'Home';

  @override
  String get navNew => 'New';

  @override
  String get navFiles => 'Files';

  @override
  String get navSettings => 'Settings';

  @override
  String get dialogSaveNewFile => 'Save New File';

  @override
  String get dialogEnterFileName => 'Enter a name for your new JSON file.';

  @override
  String get errorEmptyFileName => 'Please enter a file name.';

  @override
  String get errorNameBeforeJson => 'Please enter a name before .json.';

  @override
  String get errorFileExists => 'A file with this name already exists.';

  @override
  String get errorCouldNotReadFile => 'Could not read the selected file.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Invalid JSON file: $message';
  }

  @override
  String get errorInvalidUtf8 => 'The selected file is not valid UTF-8 text.';

  @override
  String errorImportFailed(String error) {
    return 'Failed to import file: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'Paste a direct link to a JSON file.';

  @override
  String get errorInvalidUrl => 'Enter a valid http:// or https:// URL.';

  @override
  String errorHttpStatus(int code) {
    return 'Server returned HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'The URL did not return valid JSON.';

  @override
  String get errorNetwork => 'Network error. Check your connection.';

  @override
  String get errorCouldNotLoadUrl => 'Could not load JSON from this URL.';

  @override
  String get filesTitle => 'My Files';

  @override
  String get filesSortTooltip => 'Sort files';

  @override
  String get sortRecentlyModified => 'Recently Modified';

  @override
  String get sortRecentlyOpened => 'Recently Opened';

  @override
  String get sortNameAsc => 'Name: A–Z';

  @override
  String get sortNameDesc => 'Name: Z–A';

  @override
  String get sortOldestFirst => 'Oldest First';

  @override
  String get sortNewestFirst => 'Newest First';

  @override
  String get filesEmptyTitle => 'No JSON files yet';

  @override
  String get filesEmptySubtitle => 'Create a new file from the Home screen.';

  @override
  String get filesNoMatchingSubtitle => 'Try a different search term.';

  @override
  String get filesSectionRecent => 'RECENT FILES';

  @override
  String get filesSectionAll => 'ALL FILES';

  @override
  String get filesRenameTitle => 'Rename File';

  @override
  String get filesRenameEmptyError => 'Filename cannot be empty.';

  @override
  String get filesRenameInvalidCharsError => 'Invalid characters in filename.';

  @override
  String get filesDeleteTitle => 'Delete File';

  @override
  String filesDeleteConfirm(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get editorCodeTab => 'Code';

  @override
  String get editorTreeTab => 'Tree';

  @override
  String get editorFindHint => 'Find in JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count hits';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Unsaved · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Draft · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Saved · $bytes B';
  }

  @override
  String get editorStructure => 'STRUCTURE';

  @override
  String get editorJsonSource => 'JSON SOURCE';

  @override
  String get editorRootKeys => 'ROOT KEYS';

  @override
  String editorSpacesUpper(int count) {
    return '$count SPACES';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Ln $line, Col $col';
  }

  @override
  String editorPath(String path) {
    return 'Path: $path';
  }

  @override
  String get editorTreeHint => 'Tap a chevron to expand or collapse a group.';

  @override
  String get editorTreeSyntaxError =>
      'Fix syntax errors in Code view to inspect the JSON tree.';

  @override
  String get editorNothingToUndo => 'Nothing to undo';

  @override
  String get editorNothingToRedo => 'Nothing to redo';

  @override
  String editorFormattedWith(int count) {
    return 'Formatted with $count spaces';
  }

  @override
  String get editorFixBeforeFormat => 'Fix syntax errors before formatting';

  @override
  String get editorMinified => 'Minified JSON';

  @override
  String get editorFixBeforeMinify => 'Fix syntax errors before minifying';

  @override
  String get editorCopiedJson => 'Copied JSON to clipboard';

  @override
  String editorRenamedTo(String name) {
    return 'Renamed to $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return 'Saved $name to device';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Failed to save to device: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return 'Saved $name in app';
  }

  @override
  String editorFailedSave(String error) {
    return 'Failed to save file: $error';
  }

  @override
  String get editorValidJson => 'Valid JSON';

  @override
  String get editorEmpty => 'Editor is empty';

  @override
  String get editorSyntaxError => 'Syntax error found';

  @override
  String editorIndentSet(int count) {
    return 'Indentation set to $count spaces';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return 'Shared $name via $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'This will permanently remove this file from JSON Editor.';

  @override
  String get menuMinifyJson => 'Minify JSON';

  @override
  String get menuCopyJson => 'Copy JSON';

  @override
  String get menuFormatJson => 'Format JSON';

  @override
  String get menuValidateJson => 'Validate JSON';

  @override
  String get menuShareFile => 'Share file';

  @override
  String get sheetDocumentTools => 'DOCUMENT TOOLS';

  @override
  String get sheetDocumentActions => 'Document actions';

  @override
  String get sheetFormatSubtitle => 'Apply consistent indentation';

  @override
  String get sheetMinifySubtitle => 'Remove spaces and line breaks';

  @override
  String get sheetValidateSubtitle => 'Check for syntax errors';

  @override
  String get sheetCopySubtitle => 'Copy text to the clipboard';

  @override
  String get sheetShareSubtitle => 'Send a .json copy';

  @override
  String get sheetSaveJsonUpper => 'SAVE JSON';

  @override
  String get sheetRenameFileUpper => 'RENAME FILE';

  @override
  String get sheetSaveJson => 'Save JSON';

  @override
  String get sheetRenameJson => 'Rename JSON';

  @override
  String get sheetFileName => 'File name';

  @override
  String get sheetFileNameEmpty => 'File name cannot be empty.';

  @override
  String get sheetInvalidChars => 'Avoid characters: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Storage destination';

  @override
  String get sheetInApp => 'In App';

  @override
  String get sheetInAppSubtitle => 'Save privately inside JSON Editor.';

  @override
  String get sheetOnDevice => 'On My Device';

  @override
  String get sheetOnDeviceSubtitle => 'Choose a folder on your phone.';

  @override
  String get sheetShareCopyUpper => 'SHARE A COPY';

  @override
  String get sheetShareJson => 'Share JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON document · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'No active file';

  @override
  String get treeNoJsonOpen => 'No JSON file is open.';

  @override
  String get treeFileEmpty => 'This file is empty.';

  @override
  String get treeExpandAll => 'Expand All';

  @override
  String get treeCollapseAll => 'Collapse All';

  @override
  String get treeOpenInEditor => 'Open in Editor';

  @override
  String get treeSearchHint => 'Search keys or values…';

  @override
  String get treeCopyNode => 'Copy node';

  @override
  String treeCopiedLabel(String label) {
    return 'Copied $label';
  }

  @override
  String get treeCannotBuild => 'Cannot build Tree View';

  @override
  String get treeNoActiveJsonFile => 'No Active JSON File';

  @override
  String get treeUnableToParse => 'Unable to parse JSON.';

  @override
  String get treeFixInEditor => 'Fix in Editor';

  @override
  String get treeCreateOpenFile => 'Create / Open File';

  @override
  String get validateTitle => 'Validate JSON';

  @override
  String get validateRevalidate => 'Revalidate';

  @override
  String get validateValid => 'Valid JSON';

  @override
  String get validateInvalid => 'Invalid JSON';

  @override
  String get validateNoFile => 'No Active File';

  @override
  String get validateEmptyDraft => 'Empty Draft';

  @override
  String validatePassed(String name) {
    return '$name passed syntax validation with zero errors.';
  }

  @override
  String get validateErrorFound => 'A syntax error was found.';

  @override
  String get validateCreatePrompt =>
      'Create or open a JSON file to validate it.';

  @override
  String get validateAddContentPrompt =>
      'Add JSON content in the editor to validate.';

  @override
  String get validateRootType => 'Root Type';

  @override
  String get validateKeysItems => 'Keys / Items';

  @override
  String get validateMaxDepth => 'Max Depth';

  @override
  String get validateFileSize => 'File Size';

  @override
  String validateBytes(int bytes) {
    return '$bytes bytes';
  }

  @override
  String validateLine(int line) {
    return 'Line $line';
  }

  @override
  String validateCol(int col) {
    return 'Col $col';
  }

  @override
  String get validateOpenEditor => 'Open Editor';

  @override
  String get validateToastValid => 'JSON is valid.';

  @override
  String get validateToastInvalid => 'Invalid JSON detected.';

  @override
  String get validateToastEmpty => 'No JSON content to validate.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsSubscription => 'Subscription / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Unlock all features';

  @override
  String get settingsContactUs => 'Contact Us';

  @override
  String get settingsShareApp => 'Share App';

  @override
  String get settingsRateUs => 'Rate Us';

  @override
  String get settingsLegal => 'Privacy Policy & Terms and Conditions';

  @override
  String get settingsAboutApp => 'About App';

  @override
  String get settingsContactDesc =>
      'Have questions or suggestions? We\'d love to hear from you.';

  @override
  String get settingsCopyEmail => 'Copy Email';

  @override
  String get settingsEmailCopied => 'Email copied to clipboard';

  @override
  String get settingsLinkCopied => 'Link copied successfully';

  @override
  String get settingsLinkCopyFailed => 'Could not copy link';

  @override
  String get settingsPageLink => 'Page Link';

  @override
  String get settingsCopyLink => 'Copy Link';

  @override
  String settingsRateTitle(String appName) {
    return 'Rate $appName';
  }

  @override
  String get settingsRateDesc =>
      'Enjoying the app? Tap a star to rate your experience.';

  @override
  String settingsRateThanks(int stars) {
    return 'Thanks for rating us $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'A clean, fast mobile JSON Editor with live syntax highlighting, validation, and customizable themes.\n\nVersion $version';
  }

  @override
  String get appearanceSubtitle =>
      'Choose how JSON Editor looks on this device.';

  @override
  String get appearanceThemeSection => 'APP THEME';

  @override
  String get appearanceSystem => 'System';

  @override
  String get appearanceSystemSubtitle => 'Match your device appearance';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get appearanceDarkSubtitle => 'Low-glare editor and menus';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceLightSubtitle => 'Bright canvas and high contrast';

  @override
  String get appearanceEditorSection => 'EDITOR PREFERENCES';

  @override
  String get appearanceFontSize => 'Font size';

  @override
  String get appearanceIndentation => 'Indentation';

  @override
  String appearanceSpaces(int count) {
    return '$count spaces';
  }

  @override
  String get appearanceLineNumbers => 'Line numbers';

  @override
  String get appearanceWordWrap => 'Word wrap';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageHeading => 'Choose your language';

  @override
  String get languageSubtitle =>
      'Select your preferred language for JSON Editor.';

  @override
  String get languageSearchHint => 'Search languages...';

  @override
  String get languageSavedNote =>
      'Your language preference is saved on this device.';

  @override
  String get languageNoResults => 'No languages found';

  @override
  String get legalTitle => 'Privacy Policy & Terms';

  @override
  String get legalPrivacyTitle => 'Privacy Policy';

  @override
  String legalPrivacyBody(String appName) {
    return 'All JSON files and preferences are stored locally on your device. $appName does not upload or share your files with third parties.';
  }

  @override
  String get legalTermsTitle => 'Terms and Conditions';

  @override
  String legalTermsBody(String appName) {
    return '$appName is provided \"as is\" without warranties of any kind. Always keep backups of critical data files.';
  }

  @override
  String get subTitle => 'Subscription / PRO';

  @override
  String get subHeroTitle => 'Unlock the full potential\nof JSON Editor';

  @override
  String get subHeroSubtitle =>
      'Get more control, productivity and powerful tools with PRO.';

  @override
  String get subIncludedUpper => 'INCLUDED IN WORKSPACE';

  @override
  String get subBenefit1Title => 'JSON Code Editor';

  @override
  String get subBenefit1Subtitle =>
      'Syntax highlighting, line numbers and live validation';

  @override
  String get subBenefit2Title => 'Interactive Tree View';

  @override
  String get subBenefit2Subtitle =>
      'Explore, search and copy nested JSON nodes effortlessly';

  @override
  String get subBenefit3Title => 'Syntax Validator';

  @override
  String get subBenefit3Subtitle =>
      'Pinpoint errors with line and column diagnostics';

  @override
  String get subBillingTitle => 'Store billing not connected';

  @override
  String get subBillingSubtitle =>
      'Subscription plans and purchases will appear here once in-app billing is configured for this release.';
}
