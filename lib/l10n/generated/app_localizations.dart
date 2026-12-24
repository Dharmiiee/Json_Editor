import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_zh.dart';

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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('gu'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('mr'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('te'),
    Locale('tr'),
    Locale('ur'),
    Locale('zh'),
    Locale('zh', 'TW')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'JSON Editor'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your JSON workspace'**
  String get appSubtitle;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your JSON Workspace'**
  String get splashSubtitle;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get commonSaved;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get commonRename;

  /// No description provided for @commonOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get commonOpen;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @commonSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// No description provided for @commonSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get commonSubmit;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// No description provided for @commonCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// No description provided for @commonUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// No description provided for @commonRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get commonRedo;

  /// No description provided for @commonFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get commonFormat;

  /// No description provided for @commonMinify.
  ///
  /// In en, this message translates to:
  /// **'Minify'**
  String get commonMinify;

  /// No description provided for @commonValidate.
  ///
  /// In en, this message translates to:
  /// **'Validate'**
  String get commonValidate;

  /// No description provided for @commonMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get commonMoreOptions;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'JSON Editing, Simplified.'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'A clean and powerful workspace to create, edit, and manage your JSON files.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Everything You Need to Edit.'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Format, validate, beautify, and minify JSON with powerful built-in tools.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Your Files, Your Workspace.'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Import, organize, save, and access your JSON files whenever you need them.'**
  String get onboardingDesc3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In en, this message translates to:
  /// **'Start Building Something Great.'**
  String get onboardingTitle4;

  /// No description provided for @onboardingDesc4.
  ///
  /// In en, this message translates to:
  /// **'Everything you need for a smoother JSON editing experience, right at your fingertips.'**
  String get onboardingDesc4;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingChipBeautify.
  ///
  /// In en, this message translates to:
  /// **'Beautify'**
  String get onboardingChipBeautify;

  /// No description provided for @homeCloseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get homeCloseSearch;

  /// No description provided for @homeSearchFiles.
  ///
  /// In en, this message translates to:
  /// **'Search files'**
  String get homeSearchFiles;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search JSON files...'**
  String get homeSearchHint;

  /// No description provided for @homeWelcomeEyebrow.
  ///
  /// In en, this message translates to:
  /// **'WELCOME TO\nYOUR WORKSPACE'**
  String get homeWelcomeEyebrow;

  /// No description provided for @homeWelcomeTitle1.
  ///
  /// In en, this message translates to:
  /// **'Make JSON'**
  String get homeWelcomeTitle1;

  /// No description provided for @homeWelcomeTitle2.
  ///
  /// In en, this message translates to:
  /// **'feel simple.'**
  String get homeWelcomeTitle2;

  /// No description provided for @homeWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create, edit and explore your data effortlessly.'**
  String get homeWelcomeSubtitle;

  /// No description provided for @homeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get homeGetStarted;

  /// No description provided for @homeCreateNewFile.
  ///
  /// In en, this message translates to:
  /// **'Create New File'**
  String get homeCreateNewFile;

  /// No description provided for @homeStartFromScratch.
  ///
  /// In en, this message translates to:
  /// **'Start from scratch'**
  String get homeStartFromScratch;

  /// No description provided for @homeImportFile.
  ///
  /// In en, this message translates to:
  /// **'Import File'**
  String get homeImportFile;

  /// No description provided for @homeBrowseDeviceStorage.
  ///
  /// In en, this message translates to:
  /// **'Browse device storage'**
  String get homeBrowseDeviceStorage;

  /// No description provided for @homeQuickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get homeQuickAccess;

  /// No description provided for @homeRecentFiles.
  ///
  /// In en, this message translates to:
  /// **'Recent Files'**
  String get homeRecentFiles;

  /// No description provided for @homeRecentFilesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 files · Continue where you left off} =1{1 file · Continue where you left off} other{{count} files · Continue where you left off}}'**
  String homeRecentFilesSubtitle(int count);

  /// No description provided for @homeOpenWithUrl.
  ///
  /// In en, this message translates to:
  /// **'Open File with URL'**
  String get homeOpenWithUrl;

  /// No description provided for @homeOpenWithUrlSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Load JSON directly from a web link'**
  String get homeOpenWithUrlSubtitle;

  /// No description provided for @homeExploreJson.
  ///
  /// In en, this message translates to:
  /// **'Explore JSON'**
  String get homeExploreJson;

  /// No description provided for @homeEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get homeEditor;

  /// No description provided for @homeTreeView.
  ///
  /// In en, this message translates to:
  /// **'Tree View'**
  String get homeTreeView;

  /// No description provided for @homeNoMatchingFiles.
  ///
  /// In en, this message translates to:
  /// **'No matching files'**
  String get homeNoMatchingFiles;

  /// No description provided for @homeTryDifferentFilename.
  ///
  /// In en, this message translates to:
  /// **'Try a different filename.'**
  String get homeTryDifferentFilename;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get navNew;

  /// No description provided for @navFiles.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get navFiles;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @dialogSaveNewFile.
  ///
  /// In en, this message translates to:
  /// **'Save New File'**
  String get dialogSaveNewFile;

  /// No description provided for @dialogEnterFileName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for your new JSON file.'**
  String get dialogEnterFileName;

  /// No description provided for @errorEmptyFileName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a file name.'**
  String get errorEmptyFileName;

  /// No description provided for @errorNameBeforeJson.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name before .json.'**
  String get errorNameBeforeJson;

  /// No description provided for @errorFileExists.
  ///
  /// In en, this message translates to:
  /// **'A file with this name already exists.'**
  String get errorFileExists;

  /// No description provided for @errorCouldNotReadFile.
  ///
  /// In en, this message translates to:
  /// **'Could not read the selected file.'**
  String get errorCouldNotReadFile;

  /// No description provided for @errorInvalidJsonFile.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON file: {message}'**
  String errorInvalidJsonFile(String message);

  /// No description provided for @errorInvalidUtf8.
  ///
  /// In en, this message translates to:
  /// **'The selected file is not valid UTF-8 text.'**
  String get errorInvalidUtf8;

  /// No description provided for @errorImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import file: {error}'**
  String errorImportFailed(String error);

  /// No description provided for @dialogPasteJsonUrl.
  ///
  /// In en, this message translates to:
  /// **'Paste a direct link to a JSON file.'**
  String get dialogPasteJsonUrl;

  /// No description provided for @errorInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid http:// or https:// URL.'**
  String get errorInvalidUrl;

  /// No description provided for @errorHttpStatus.
  ///
  /// In en, this message translates to:
  /// **'Server returned HTTP {code}.'**
  String errorHttpStatus(int code);

  /// No description provided for @errorUrlNotJson.
  ///
  /// In en, this message translates to:
  /// **'The URL did not return valid JSON.'**
  String get errorUrlNotJson;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection.'**
  String get errorNetwork;

  /// No description provided for @errorCouldNotLoadUrl.
  ///
  /// In en, this message translates to:
  /// **'Could not load JSON from this URL.'**
  String get errorCouldNotLoadUrl;

  /// No description provided for @filesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Files'**
  String get filesTitle;

  /// No description provided for @filesSortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort files'**
  String get filesSortTooltip;

  /// No description provided for @sortRecentlyModified.
  ///
  /// In en, this message translates to:
  /// **'Recently Modified'**
  String get sortRecentlyModified;

  /// No description provided for @sortRecentlyOpened.
  ///
  /// In en, this message translates to:
  /// **'Recently Opened'**
  String get sortRecentlyOpened;

  /// No description provided for @sortNameAsc.
  ///
  /// In en, this message translates to:
  /// **'Name: A–Z'**
  String get sortNameAsc;

  /// No description provided for @sortNameDesc.
  ///
  /// In en, this message translates to:
  /// **'Name: Z–A'**
  String get sortNameDesc;

  /// No description provided for @sortOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get sortOldestFirst;

  /// No description provided for @sortNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get sortNewestFirst;

  /// No description provided for @filesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No JSON files yet'**
  String get filesEmptyTitle;

  /// No description provided for @filesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new file from the Home screen.'**
  String get filesEmptySubtitle;

  /// No description provided for @filesNoMatchingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get filesNoMatchingSubtitle;

  /// No description provided for @filesSectionRecent.
  ///
  /// In en, this message translates to:
  /// **'RECENT FILES'**
  String get filesSectionRecent;

  /// No description provided for @filesSectionAll.
  ///
  /// In en, this message translates to:
  /// **'ALL FILES'**
  String get filesSectionAll;

  /// No description provided for @filesRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename File'**
  String get filesRenameTitle;

  /// No description provided for @filesRenameEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Filename cannot be empty.'**
  String get filesRenameEmptyError;

  /// No description provided for @filesRenameInvalidCharsError.
  ///
  /// In en, this message translates to:
  /// **'Invalid characters in filename.'**
  String get filesRenameInvalidCharsError;

  /// No description provided for @filesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete File'**
  String get filesDeleteTitle;

  /// No description provided for @filesDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String filesDeleteConfirm(String name);

  /// No description provided for @editorCodeTab.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get editorCodeTab;

  /// No description provided for @editorTreeTab.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get editorTreeTab;

  /// No description provided for @editorFindHint.
  ///
  /// In en, this message translates to:
  /// **'Find in JSON...'**
  String get editorFindHint;

  /// No description provided for @editorSearchHits.
  ///
  /// In en, this message translates to:
  /// **'{count} hits'**
  String editorSearchHits(int count);

  /// No description provided for @editorUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Unsaved · {bytes} B'**
  String editorUnsaved(int bytes);

  /// No description provided for @editorDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft · {bytes} B'**
  String editorDraft(int bytes);

  /// No description provided for @editorSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved · {bytes} B'**
  String editorSaved(int bytes);

  /// No description provided for @editorStructure.
  ///
  /// In en, this message translates to:
  /// **'STRUCTURE'**
  String get editorStructure;

  /// No description provided for @editorJsonSource.
  ///
  /// In en, this message translates to:
  /// **'JSON SOURCE'**
  String get editorJsonSource;

  /// No description provided for @editorRootKeys.
  ///
  /// In en, this message translates to:
  /// **'ROOT KEYS'**
  String get editorRootKeys;

  /// No description provided for @editorSpacesUpper.
  ///
  /// In en, this message translates to:
  /// **'{count} SPACES'**
  String editorSpacesUpper(int count);

  /// No description provided for @editorLineCol.
  ///
  /// In en, this message translates to:
  /// **'Ln {line}, Col {col}'**
  String editorLineCol(int line, int col);

  /// No description provided for @editorPath.
  ///
  /// In en, this message translates to:
  /// **'Path: {path}'**
  String editorPath(String path);

  /// No description provided for @editorTreeHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a chevron to expand or collapse a group.'**
  String get editorTreeHint;

  /// No description provided for @editorTreeSyntaxError.
  ///
  /// In en, this message translates to:
  /// **'Fix syntax errors in Code view to inspect the JSON tree.'**
  String get editorTreeSyntaxError;

  /// No description provided for @editorNothingToUndo.
  ///
  /// In en, this message translates to:
  /// **'Nothing to undo'**
  String get editorNothingToUndo;

  /// No description provided for @editorNothingToRedo.
  ///
  /// In en, this message translates to:
  /// **'Nothing to redo'**
  String get editorNothingToRedo;

  /// No description provided for @editorFormattedWith.
  ///
  /// In en, this message translates to:
  /// **'Formatted with {count} spaces'**
  String editorFormattedWith(int count);

  /// No description provided for @editorFixBeforeFormat.
  ///
  /// In en, this message translates to:
  /// **'Fix syntax errors before formatting'**
  String get editorFixBeforeFormat;

  /// No description provided for @editorMinified.
  ///
  /// In en, this message translates to:
  /// **'Minified JSON'**
  String get editorMinified;

  /// No description provided for @editorFixBeforeMinify.
  ///
  /// In en, this message translates to:
  /// **'Fix syntax errors before minifying'**
  String get editorFixBeforeMinify;

  /// No description provided for @editorCopiedJson.
  ///
  /// In en, this message translates to:
  /// **'Copied JSON to clipboard'**
  String get editorCopiedJson;

  /// No description provided for @editorRenamedTo.
  ///
  /// In en, this message translates to:
  /// **'Renamed to {name}'**
  String editorRenamedTo(String name);

  /// No description provided for @editorSavedToDevice.
  ///
  /// In en, this message translates to:
  /// **'Saved {name} to device'**
  String editorSavedToDevice(String name);

  /// No description provided for @editorFailedSaveDevice.
  ///
  /// In en, this message translates to:
  /// **'Failed to save to device: {error}'**
  String editorFailedSaveDevice(String error);

  /// No description provided for @editorSavedInApp.
  ///
  /// In en, this message translates to:
  /// **'Saved {name} in app'**
  String editorSavedInApp(String name);

  /// No description provided for @editorFailedSave.
  ///
  /// In en, this message translates to:
  /// **'Failed to save file: {error}'**
  String editorFailedSave(String error);

  /// No description provided for @editorValidJson.
  ///
  /// In en, this message translates to:
  /// **'Valid JSON'**
  String get editorValidJson;

  /// No description provided for @editorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Editor is empty'**
  String get editorEmpty;

  /// No description provided for @editorSyntaxError.
  ///
  /// In en, this message translates to:
  /// **'Syntax error found'**
  String get editorSyntaxError;

  /// No description provided for @editorIndentSet.
  ///
  /// In en, this message translates to:
  /// **'Indentation set to {count} spaces'**
  String editorIndentSet(int count);

  /// No description provided for @editorSharedVia.
  ///
  /// In en, this message translates to:
  /// **'Shared {name} via {dest}'**
  String editorSharedVia(String name, String dest);

  /// No description provided for @editorDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String editorDeleteConfirmTitle(String name);

  /// No description provided for @editorDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove this file from JSON Editor.'**
  String get editorDeleteConfirmBody;

  /// No description provided for @menuMinifyJson.
  ///
  /// In en, this message translates to:
  /// **'Minify JSON'**
  String get menuMinifyJson;

  /// No description provided for @menuCopyJson.
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get menuCopyJson;

  /// No description provided for @menuFormatJson.
  ///
  /// In en, this message translates to:
  /// **'Format JSON'**
  String get menuFormatJson;

  /// No description provided for @menuValidateJson.
  ///
  /// In en, this message translates to:
  /// **'Validate JSON'**
  String get menuValidateJson;

  /// No description provided for @menuShareFile.
  ///
  /// In en, this message translates to:
  /// **'Share file'**
  String get menuShareFile;

  /// No description provided for @sheetDocumentTools.
  ///
  /// In en, this message translates to:
  /// **'DOCUMENT TOOLS'**
  String get sheetDocumentTools;

  /// No description provided for @sheetDocumentActions.
  ///
  /// In en, this message translates to:
  /// **'Document actions'**
  String get sheetDocumentActions;

  /// No description provided for @sheetFormatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Apply consistent indentation'**
  String get sheetFormatSubtitle;

  /// No description provided for @sheetMinifySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove spaces and line breaks'**
  String get sheetMinifySubtitle;

  /// No description provided for @sheetValidateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check for syntax errors'**
  String get sheetValidateSubtitle;

  /// No description provided for @sheetCopySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy text to the clipboard'**
  String get sheetCopySubtitle;

  /// No description provided for @sheetShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a .json copy'**
  String get sheetShareSubtitle;

  /// No description provided for @sheetSaveJsonUpper.
  ///
  /// In en, this message translates to:
  /// **'SAVE JSON'**
  String get sheetSaveJsonUpper;

  /// No description provided for @sheetRenameFileUpper.
  ///
  /// In en, this message translates to:
  /// **'RENAME FILE'**
  String get sheetRenameFileUpper;

  /// No description provided for @sheetSaveJson.
  ///
  /// In en, this message translates to:
  /// **'Save JSON'**
  String get sheetSaveJson;

  /// No description provided for @sheetRenameJson.
  ///
  /// In en, this message translates to:
  /// **'Rename JSON'**
  String get sheetRenameJson;

  /// No description provided for @sheetFileName.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get sheetFileName;

  /// No description provided for @sheetFileNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'File name cannot be empty.'**
  String get sheetFileNameEmpty;

  /// No description provided for @sheetInvalidChars.
  ///
  /// In en, this message translates to:
  /// **'Avoid characters: \\ / : * ? \" < > |'**
  String get sheetInvalidChars;

  /// No description provided for @sheetStorageDestination.
  ///
  /// In en, this message translates to:
  /// **'Storage destination'**
  String get sheetStorageDestination;

  /// No description provided for @sheetInApp.
  ///
  /// In en, this message translates to:
  /// **'In App'**
  String get sheetInApp;

  /// No description provided for @sheetInAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save privately inside JSON Editor.'**
  String get sheetInAppSubtitle;

  /// No description provided for @sheetOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On My Device'**
  String get sheetOnDevice;

  /// No description provided for @sheetOnDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder on your phone.'**
  String get sheetOnDeviceSubtitle;

  /// No description provided for @sheetShareCopyUpper.
  ///
  /// In en, this message translates to:
  /// **'SHARE A COPY'**
  String get sheetShareCopyUpper;

  /// No description provided for @sheetShareJson.
  ///
  /// In en, this message translates to:
  /// **'Share JSON'**
  String get sheetShareJson;

  /// No description provided for @sheetJsonDocBytes.
  ///
  /// In en, this message translates to:
  /// **'JSON document · {bytes} B'**
  String sheetJsonDocBytes(int bytes);

  /// No description provided for @treeNoActiveFile.
  ///
  /// In en, this message translates to:
  /// **'No active file'**
  String get treeNoActiveFile;

  /// No description provided for @treeNoJsonOpen.
  ///
  /// In en, this message translates to:
  /// **'No JSON file is open.'**
  String get treeNoJsonOpen;

  /// No description provided for @treeFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'This file is empty.'**
  String get treeFileEmpty;

  /// No description provided for @treeExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand All'**
  String get treeExpandAll;

  /// No description provided for @treeCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse All'**
  String get treeCollapseAll;

  /// No description provided for @treeOpenInEditor.
  ///
  /// In en, this message translates to:
  /// **'Open in Editor'**
  String get treeOpenInEditor;

  /// No description provided for @treeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search keys or values…'**
  String get treeSearchHint;

  /// No description provided for @treeCopyNode.
  ///
  /// In en, this message translates to:
  /// **'Copy node'**
  String get treeCopyNode;

  /// No description provided for @treeCopiedLabel.
  ///
  /// In en, this message translates to:
  /// **'Copied {label}'**
  String treeCopiedLabel(String label);

  /// No description provided for @treeCannotBuild.
  ///
  /// In en, this message translates to:
  /// **'Cannot build Tree View'**
  String get treeCannotBuild;

  /// No description provided for @treeNoActiveJsonFile.
  ///
  /// In en, this message translates to:
  /// **'No Active JSON File'**
  String get treeNoActiveJsonFile;

  /// No description provided for @treeUnableToParse.
  ///
  /// In en, this message translates to:
  /// **'Unable to parse JSON.'**
  String get treeUnableToParse;

  /// No description provided for @treeFixInEditor.
  ///
  /// In en, this message translates to:
  /// **'Fix in Editor'**
  String get treeFixInEditor;

  /// No description provided for @treeCreateOpenFile.
  ///
  /// In en, this message translates to:
  /// **'Create / Open File'**
  String get treeCreateOpenFile;

  /// No description provided for @validateTitle.
  ///
  /// In en, this message translates to:
  /// **'Validate JSON'**
  String get validateTitle;

  /// No description provided for @validateRevalidate.
  ///
  /// In en, this message translates to:
  /// **'Revalidate'**
  String get validateRevalidate;

  /// No description provided for @validateValid.
  ///
  /// In en, this message translates to:
  /// **'Valid JSON'**
  String get validateValid;

  /// No description provided for @validateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON'**
  String get validateInvalid;

  /// No description provided for @validateNoFile.
  ///
  /// In en, this message translates to:
  /// **'No Active File'**
  String get validateNoFile;

  /// No description provided for @validateEmptyDraft.
  ///
  /// In en, this message translates to:
  /// **'Empty Draft'**
  String get validateEmptyDraft;

  /// No description provided for @validatePassed.
  ///
  /// In en, this message translates to:
  /// **'{name} passed syntax validation with zero errors.'**
  String validatePassed(String name);

  /// No description provided for @validateErrorFound.
  ///
  /// In en, this message translates to:
  /// **'A syntax error was found.'**
  String get validateErrorFound;

  /// No description provided for @validateCreatePrompt.
  ///
  /// In en, this message translates to:
  /// **'Create or open a JSON file to validate it.'**
  String get validateCreatePrompt;

  /// No description provided for @validateAddContentPrompt.
  ///
  /// In en, this message translates to:
  /// **'Add JSON content in the editor to validate.'**
  String get validateAddContentPrompt;

  /// No description provided for @validateRootType.
  ///
  /// In en, this message translates to:
  /// **'Root Type'**
  String get validateRootType;

  /// No description provided for @validateKeysItems.
  ///
  /// In en, this message translates to:
  /// **'Keys / Items'**
  String get validateKeysItems;

  /// No description provided for @validateMaxDepth.
  ///
  /// In en, this message translates to:
  /// **'Max Depth'**
  String get validateMaxDepth;

  /// No description provided for @validateFileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get validateFileSize;

  /// No description provided for @validateBytes.
  ///
  /// In en, this message translates to:
  /// **'{bytes} bytes'**
  String validateBytes(int bytes);

  /// No description provided for @validateLine.
  ///
  /// In en, this message translates to:
  /// **'Line {line}'**
  String validateLine(int line);

  /// No description provided for @validateCol.
  ///
  /// In en, this message translates to:
  /// **'Col {col}'**
  String validateCol(int col);

  /// No description provided for @validateOpenEditor.
  ///
  /// In en, this message translates to:
  /// **'Open Editor'**
  String get validateOpenEditor;

  /// No description provided for @validateToastValid.
  ///
  /// In en, this message translates to:
  /// **'JSON is valid.'**
  String get validateToastValid;

  /// No description provided for @validateToastInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON detected.'**
  String get validateToastInvalid;

  /// No description provided for @validateToastEmpty.
  ///
  /// In en, this message translates to:
  /// **'No JSON content to validate.'**
  String get validateToastEmpty;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription / PRO'**
  String get settingsSubscription;

  /// No description provided for @settingsSubscriptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features'**
  String get settingsSubscriptionSubtitle;

  /// No description provided for @settingsContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get settingsContactUs;

  /// No description provided for @settingsShareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get settingsShareApp;

  /// No description provided for @settingsRateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate Us'**
  String get settingsRateUs;

  /// No description provided for @settingsLegal.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy & Terms and Conditions'**
  String get settingsLegal;

  /// No description provided for @settingsAboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get settingsAboutApp;

  /// No description provided for @settingsContactDesc.
  ///
  /// In en, this message translates to:
  /// **'Have questions or suggestions? We\'d love to hear from you.'**
  String get settingsContactDesc;

  /// No description provided for @settingsCopyEmail.
  ///
  /// In en, this message translates to:
  /// **'Copy Email'**
  String get settingsCopyEmail;

  /// No description provided for @settingsEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get settingsEmailCopied;

  /// No description provided for @settingsLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied successfully'**
  String get settingsLinkCopied;

  /// No description provided for @settingsLinkCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy link'**
  String get settingsLinkCopyFailed;

  /// No description provided for @settingsPageLink.
  ///
  /// In en, this message translates to:
  /// **'Page Link'**
  String get settingsPageLink;

  /// No description provided for @settingsCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy Link'**
  String get settingsCopyLink;

  /// No description provided for @settingsRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate {appName}'**
  String settingsRateTitle(String appName);

  /// No description provided for @settingsRateDesc.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the app? Tap a star to rate your experience.'**
  String get settingsRateDesc;

  /// No description provided for @settingsRateThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for rating us {stars}/5!'**
  String settingsRateThanks(int stars);

  /// No description provided for @settingsAboutBody.
  ///
  /// In en, this message translates to:
  /// **'A clean, fast mobile JSON Editor with live syntax highlighting, validation, and customizable themes.\n\nVersion {version}'**
  String settingsAboutBody(String version);

  /// No description provided for @appearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how JSON Editor looks on this device.'**
  String get appearanceSubtitle;

  /// No description provided for @appearanceThemeSection.
  ///
  /// In en, this message translates to:
  /// **'APP THEME'**
  String get appearanceThemeSection;

  /// No description provided for @appearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get appearanceSystem;

  /// No description provided for @appearanceSystemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Match your device appearance'**
  String get appearanceSystemSubtitle;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @appearanceDarkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Low-glare editor and menus'**
  String get appearanceDarkSubtitle;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @appearanceLightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bright canvas and high contrast'**
  String get appearanceLightSubtitle;

  /// No description provided for @appearanceEditorSection.
  ///
  /// In en, this message translates to:
  /// **'EDITOR PREFERENCES'**
  String get appearanceEditorSection;

  /// No description provided for @appearanceFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get appearanceFontSize;

  /// No description provided for @appearanceIndentation.
  ///
  /// In en, this message translates to:
  /// **'Indentation'**
  String get appearanceIndentation;

  /// No description provided for @appearanceSpaces.
  ///
  /// In en, this message translates to:
  /// **'{count} spaces'**
  String appearanceSpaces(int count);

  /// No description provided for @appearanceLineNumbers.
  ///
  /// In en, this message translates to:
  /// **'Line numbers'**
  String get appearanceLineNumbers;

  /// No description provided for @appearanceWordWrap.
  ///
  /// In en, this message translates to:
  /// **'Word wrap'**
  String get appearanceWordWrap;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageHeading.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languageHeading;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language for JSON Editor.'**
  String get languageSubtitle;

  /// No description provided for @languageSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search languages...'**
  String get languageSearchHint;

  /// No description provided for @languageSavedNote.
  ///
  /// In en, this message translates to:
  /// **'Your language preference is saved on this device.'**
  String get languageSavedNote;

  /// No description provided for @languageNoResults.
  ///
  /// In en, this message translates to:
  /// **'No languages found'**
  String get languageNoResults;

  /// No description provided for @legalTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy & Terms'**
  String get legalTitle;

  /// No description provided for @legalPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get legalPrivacyTitle;

  /// No description provided for @legalPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'All JSON files and preferences are stored locally on your device. {appName} does not upload or share your files with third parties.'**
  String legalPrivacyBody(String appName);

  /// No description provided for @legalTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get legalTermsTitle;

  /// No description provided for @legalTermsBody.
  ///
  /// In en, this message translates to:
  /// **'{appName} is provided \"as is\" without warranties of any kind. Always keep backups of critical data files.'**
  String legalTermsBody(String appName);

  /// No description provided for @subTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription / PRO'**
  String get subTitle;

  /// No description provided for @subHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock the full potential\nof JSON Editor'**
  String get subHeroTitle;

  /// No description provided for @subHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get more control, productivity and powerful tools with PRO.'**
  String get subHeroSubtitle;

  /// No description provided for @subIncludedUpper.
  ///
  /// In en, this message translates to:
  /// **'INCLUDED IN WORKSPACE'**
  String get subIncludedUpper;

  /// No description provided for @subBenefit1Title.
  ///
  /// In en, this message translates to:
  /// **'JSON Code Editor'**
  String get subBenefit1Title;

  /// No description provided for @subBenefit1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Syntax highlighting, line numbers and live validation'**
  String get subBenefit1Subtitle;

  /// No description provided for @subBenefit2Title.
  ///
  /// In en, this message translates to:
  /// **'Interactive Tree View'**
  String get subBenefit2Title;

  /// No description provided for @subBenefit2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore, search and copy nested JSON nodes effortlessly'**
  String get subBenefit2Subtitle;

  /// No description provided for @subBenefit3Title.
  ///
  /// In en, this message translates to:
  /// **'Syntax Validator'**
  String get subBenefit3Title;

  /// No description provided for @subBenefit3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Pinpoint errors with line and column diagnostics'**
  String get subBenefit3Subtitle;

  /// No description provided for @subBillingTitle.
  ///
  /// In en, this message translates to:
  /// **'Store billing not connected'**
  String get subBillingTitle;

  /// No description provided for @subBillingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans and purchases will appear here once in-app billing is configured for this release.'**
  String get subBillingSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'bn',
        'de',
        'en',
        'es',
        'fr',
        'gu',
        'hi',
        'id',
        'it',
        'ja',
        'ko',
        'mr',
        'pt',
        'ru',
        'ta',
        'te',
        'tr',
        'ur',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'mr':
      return AppLocalizationsMr();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
