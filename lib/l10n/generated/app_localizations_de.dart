// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Ihr JSON-Arbeitsbereich';

  @override
  String get splashSubtitle => 'Ihr JSON-Arbeitsbereich';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonSaved => 'Gespeichert';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonRename => 'Umbenennen';

  @override
  String get commonOpen => 'Öffnen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Weiter';

  @override
  String get commonSkip => 'Überspringen';

  @override
  String get commonSubmit => 'Absenden';

  @override
  String get commonSearch => 'Suchen';

  @override
  String get commonShare => 'Teilen';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonUndo => 'Rückgängig';

  @override
  String get commonRedo => 'Wiederholen';

  @override
  String get commonFormat => 'Formatieren';

  @override
  String get commonMinify => 'Minifizieren';

  @override
  String get commonValidate => 'Validieren';

  @override
  String get commonMoreOptions => 'Weitere Optionen';

  @override
  String get onboardingTitle1 => 'JSON-Bearbeitung, vereinfacht.';

  @override
  String get onboardingDesc1 =>
      'Ein übersichtlicher und leistungsstarker Arbeitsbereich für Ihre JSON-Dateien.';

  @override
  String get onboardingTitle2 => 'Alles, was Sie brauchen.';

  @override
  String get onboardingDesc2 =>
      'Formatieren, validieren, verschönern und minifizieren Sie JSON mit integrierten Tools.';

  @override
  String get onboardingTitle3 => 'Ihre Dateien, Ihr Bereich.';

  @override
  String get onboardingDesc3 =>
      'Importieren, organisieren, speichern und öffnen Sie Ihre JSON-Dateien jederzeit.';

  @override
  String get onboardingTitle4 => 'Legen Sie los.';

  @override
  String get onboardingDesc4 =>
      'Alles für eine reibungslose JSON-Bearbeitung direkt griffbereit.';

  @override
  String get onboardingGetStarted => 'Loslegen';

  @override
  String get onboardingChipBeautify => 'Verschönern';

  @override
  String get homeCloseSearch => 'Suche schließen';

  @override
  String get homeSearchFiles => 'Dateien suchen';

  @override
  String get homeSearchHint => 'JSON-Dateien suchen...';

  @override
  String get homeWelcomeEyebrow => 'WILLKOMMEN IN\nIHREM BEREICH';

  @override
  String get homeWelcomeTitle1 => 'Machen Sie JSON';

  @override
  String get homeWelcomeTitle2 => 'ganz einfach.';

  @override
  String get homeWelcomeSubtitle =>
      'Erstellen, bearbeiten und erkunden Sie Ihre Daten mühelos.';

  @override
  String get homeGetStarted => 'Loslegen';

  @override
  String get homeCreateNewFile => 'Neue Datei erstellen';

  @override
  String get homeStartFromScratch => 'Neu beginnen';

  @override
  String get homeImportFile => 'Datei importieren';

  @override
  String get homeBrowseDeviceStorage => 'Gerätespeicher durchsuchen';

  @override
  String get homeQuickAccess => 'Schnellzugriff';

  @override
  String get homeRecentFiles => 'Zuletzt verwendet';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien · Dort weitermachen, wo Sie aufgehört haben',
      one: '1 Datei · Dort weitermachen, wo Sie aufgehört haben',
      zero: '0 Dateien · Dort weitermachen, wo Sie aufgehört haben',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'Datei per URL öffnen';

  @override
  String get homeOpenWithUrlSubtitle => 'JSON direkt über einen Weblink laden';

  @override
  String get homeExploreJson => 'JSON erkunden';

  @override
  String get homeEditor => 'Editor';

  @override
  String get homeTreeView => 'Baumansicht';

  @override
  String get homeNoMatchingFiles => 'Keine passenden Dateien';

  @override
  String get homeTryDifferentFilename =>
      'Versuchen Sie einen anderen Dateinamen.';

  @override
  String get navHome => 'Start';

  @override
  String get navNew => 'Neu';

  @override
  String get navFiles => 'Dateien';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get dialogSaveNewFile => 'Neue Datei speichern';

  @override
  String get dialogEnterFileName =>
      'Geben Sie einen Namen für die neue JSON-Datei ein.';

  @override
  String get errorEmptyFileName => 'Bitte geben Sie einen Dateinamen ein.';

  @override
  String get errorNameBeforeJson =>
      'Bitte geben Sie einen Namen vor .json ein.';

  @override
  String get errorFileExists =>
      'Eine Datei mit diesem Namen existiert bereits.';

  @override
  String get errorCouldNotReadFile =>
      'Die ausgewählte Datei konnte nicht gelesen werden.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Ungültige JSON-Datei: $message';
  }

  @override
  String get errorInvalidUtf8 =>
      'Die ausgewählte Datei ist kein gültiger UTF-8-Text.';

  @override
  String errorImportFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get dialogPasteJsonUrl =>
      'Fügen Sie einen direkten Link zu einer JSON-Datei ein.';

  @override
  String get errorInvalidUrl =>
      'Geben Sie eine gültige http:// oder https:// URL ein.';

  @override
  String errorHttpStatus(int code) {
    return 'Server hat HTTP $code zurückgegeben.';
  }

  @override
  String get errorUrlNotJson => 'Die URL hat kein gültiges JSON zurückgegeben.';

  @override
  String get errorNetwork => 'Netzwerkfehler. Prüfen Sie Ihre Verbindung.';

  @override
  String get errorCouldNotLoadUrl =>
      'JSON konnte nicht von dieser URL geladen werden.';

  @override
  String get filesTitle => 'Meine Dateien';

  @override
  String get filesSortTooltip => 'Dateien sortieren';

  @override
  String get sortRecentlyModified => 'Zuletzt geändert';

  @override
  String get sortRecentlyOpened => 'Zuletzt geöffnet';

  @override
  String get sortNameAsc => 'Name: A–Z';

  @override
  String get sortNameDesc => 'Name: Z–A';

  @override
  String get sortOldestFirst => 'Älteste zuerst';

  @override
  String get sortNewestFirst => 'Neueste zuerst';

  @override
  String get filesEmptyTitle => 'Noch keine JSON-Dateien';

  @override
  String get filesEmptySubtitle =>
      'Erstellen Sie eine neue Datei auf dem Startbildschirm.';

  @override
  String get filesNoMatchingSubtitle =>
      'Versuchen Sie einen anderen Suchbegriff.';

  @override
  String get filesSectionRecent => 'ZULETZT VERWENDET';

  @override
  String get filesSectionAll => 'ALLE DATEIEN';

  @override
  String get filesRenameTitle => 'Datei umbenennen';

  @override
  String get filesRenameEmptyError => 'Der Dateiname darf nicht leer sein.';

  @override
  String get filesRenameInvalidCharsError => 'Ungültige Zeichen im Dateinamen.';

  @override
  String get filesDeleteTitle => 'Datei löschen';

  @override
  String filesDeleteConfirm(String name) {
    return 'Möchten Sie \"$name\" wirklich löschen?';
  }

  @override
  String get editorCodeTab => 'Code';

  @override
  String get editorTreeTab => 'Baum';

  @override
  String get editorFindHint => 'In JSON suchen...';

  @override
  String editorSearchHits(int count) {
    return '$count Treffer';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Ungespeichert · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Entwurf · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Gespeichert · $bytes B';
  }

  @override
  String get editorStructure => 'STRUKTUR';

  @override
  String get editorJsonSource => 'JSON-QUELLE';

  @override
  String get editorRootKeys => 'STAMMSCHLÜSSEL';

  @override
  String editorSpacesUpper(int count) {
    return '$count LEERZ.';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Z $line, Sp $col';
  }

  @override
  String editorPath(String path) {
    return 'Pfad: $path';
  }

  @override
  String get editorTreeHint =>
      'Tippen Sie auf einen Pfeil zum Auf- oder Zuklappen.';

  @override
  String get editorTreeSyntaxError =>
      'Beheben Sie Syntaxfehler in der Code-Ansicht.';

  @override
  String get editorNothingToUndo => 'Nichts zum Rückgängigmachen';

  @override
  String get editorNothingToRedo => 'Nichts zum Wiederholen';

  @override
  String editorFormattedWith(int count) {
    return 'Mit $count Leerzeichen formatiert';
  }

  @override
  String get editorFixBeforeFormat =>
      'Beheben Sie Syntaxfehler vor dem Formatieren';

  @override
  String get editorMinified => 'JSON minifiziert';

  @override
  String get editorFixBeforeMinify =>
      'Beheben Sie Syntaxfehler vor dem Minifizieren';

  @override
  String get editorCopiedJson => 'JSON in Zwischenablage kopiert';

  @override
  String editorRenamedTo(String name) {
    return 'Umbenannt in $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name auf Gerät gespeichert';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Speichern auf Gerät fehlgeschlagen: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name in App gespeichert';
  }

  @override
  String editorFailedSave(String error) {
    return 'Speichern fehlgeschlagen: $error';
  }

  @override
  String get editorValidJson => 'Gültiges JSON';

  @override
  String get editorEmpty => 'Editor ist leer';

  @override
  String get editorSyntaxError => 'Syntaxfehler gefunden';

  @override
  String editorIndentSet(int count) {
    return 'Einrückung auf $count Leerzeichen gesetzt';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$name über $dest geteilt';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'Dies entfernt die Datei dauerhaft aus JSON Editor.';

  @override
  String get menuMinifyJson => 'JSON minifizieren';

  @override
  String get menuCopyJson => 'JSON kopieren';

  @override
  String get menuFormatJson => 'JSON formatieren';

  @override
  String get menuValidateJson => 'JSON validieren';

  @override
  String get menuShareFile => 'Datei teilen';

  @override
  String get sheetDocumentTools => 'DOKUMENT-TOOLS';

  @override
  String get sheetDocumentActions => 'Dokumentaktionen';

  @override
  String get sheetFormatSubtitle => 'Einheitliche Einrückung anwenden';

  @override
  String get sheetMinifySubtitle => 'Leerzeichen und Zeilenumbrüche entfernen';

  @override
  String get sheetValidateSubtitle => 'Auf Syntaxfehler prüfen';

  @override
  String get sheetCopySubtitle => 'Text in Zwischenablage kopieren';

  @override
  String get sheetShareSubtitle => 'Eine .json-Kopie senden';

  @override
  String get sheetSaveJsonUpper => 'JSON SPEICHERN';

  @override
  String get sheetRenameFileUpper => 'DATEI UMBENENNEN';

  @override
  String get sheetSaveJson => 'JSON speichern';

  @override
  String get sheetRenameJson => 'JSON umbenennen';

  @override
  String get sheetFileName => 'Dateiname';

  @override
  String get sheetFileNameEmpty => 'Der Dateiname darf nicht leer sein.';

  @override
  String get sheetInvalidChars => 'Vermeiden Sie: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Speicherziel';

  @override
  String get sheetInApp => 'In der App';

  @override
  String get sheetInAppSubtitle => 'Privat in JSON Editor speichern.';

  @override
  String get sheetOnDevice => 'Auf meinem Gerät';

  @override
  String get sheetOnDeviceSubtitle => 'Einen Ordner auf dem Gerät wählen.';

  @override
  String get sheetShareCopyUpper => 'KOPIE TEILEN';

  @override
  String get sheetShareJson => 'JSON teilen';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON-Dokument · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'Keine aktive Datei';

  @override
  String get treeNoJsonOpen => 'Keine JSON-Datei geöffnet.';

  @override
  String get treeFileEmpty => 'Diese Datei ist leer.';

  @override
  String get treeExpandAll => 'Alle aufklappen';

  @override
  String get treeCollapseAll => 'Alle zuklappen';

  @override
  String get treeOpenInEditor => 'Im Editor öffnen';

  @override
  String get treeSearchHint => 'Schlüssel oder Werte suchen…';

  @override
  String get treeCopyNode => 'Knoten kopieren';

  @override
  String treeCopiedLabel(String label) {
    return '$label kopiert';
  }

  @override
  String get treeCannotBuild => 'Baumansicht nicht möglich';

  @override
  String get treeNoActiveJsonFile => 'Keine aktive JSON-Datei';

  @override
  String get treeUnableToParse => 'JSON konnte nicht analysiert werden.';

  @override
  String get treeFixInEditor => 'Im Editor beheben';

  @override
  String get treeCreateOpenFile => 'Datei erstellen / öffnen';

  @override
  String get validateTitle => 'JSON validieren';

  @override
  String get validateRevalidate => 'Neu validieren';

  @override
  String get validateValid => 'Gültiges JSON';

  @override
  String get validateInvalid => 'Ungültiges JSON';

  @override
  String get validateNoFile => 'Keine aktive Datei';

  @override
  String get validateEmptyDraft => 'Leerer Entwurf';

  @override
  String validatePassed(String name) {
    return '$name hat die Syntaxprüfung ohne Fehler bestanden.';
  }

  @override
  String get validateErrorFound => 'Ein Syntaxfehler wurde gefunden.';

  @override
  String get validateCreatePrompt =>
      'Erstellen oder öffnen Sie eine JSON-Datei.';

  @override
  String get validateAddContentPrompt =>
      'Fügen Sie JSON-Inhalt im Editor hinzu.';

  @override
  String get validateRootType => 'Stammtyp';

  @override
  String get validateKeysItems => 'Schlüssel / Elemente';

  @override
  String get validateMaxDepth => 'Max. Tiefe';

  @override
  String get validateFileSize => 'Dateigröße';

  @override
  String validateBytes(int bytes) {
    return '$bytes Bytes';
  }

  @override
  String validateLine(int line) {
    return 'Zeile $line';
  }

  @override
  String validateCol(int col) {
    return 'Spalte $col';
  }

  @override
  String get validateOpenEditor => 'Editor öffnen';

  @override
  String get validateToastValid => 'JSON ist gültig.';

  @override
  String get validateToastInvalid => 'Ungültiges JSON erkannt.';

  @override
  String get validateToastEmpty => 'Kein JSON-Inhalt vorhanden.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsAppearance => 'Erscheinungsbild';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsSubscription => 'Abonnement / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Alle Funktionen freischalten';

  @override
  String get settingsContactUs => 'Kontakt';

  @override
  String get settingsShareApp => 'App teilen';

  @override
  String get settingsRateUs => 'Bewerten';

  @override
  String get settingsLegal => 'Datenschutz & Bedingungen';

  @override
  String get settingsAboutApp => 'Über die App';

  @override
  String get settingsContactDesc =>
      'Fragen oder Anregungen? Wir freuen uns über Ihre Nachricht.';

  @override
  String get settingsCopyEmail => 'E-Mail kopieren';

  @override
  String get settingsEmailCopied => 'E-Mail in Zwischenablage kopiert';

  @override
  String get settingsLinkCopied => 'Link erfolgreich kopiert';

  @override
  String get settingsLinkCopyFailed => 'Link konnte nicht kopiert werden';

  @override
  String get settingsPageLink => 'Seitenlink';

  @override
  String get settingsCopyLink => 'Link kopieren';

  @override
  String settingsRateTitle(String appName) {
    return '$appName bewerten';
  }

  @override
  String get settingsRateDesc =>
      'Gefällt Ihnen die App? Tippen Sie auf einen Stern.';

  @override
  String settingsRateThanks(int stars) {
    return 'Danke für Ihre Bewertung ($stars/5)!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Ein schneller mobiler JSON-Editor mit Syntaxhervorhebung, Validierung und Themes.\n\nVersion $version';
  }

  @override
  String get appearanceSubtitle => 'Wählen Sie das Aussehen von JSON Editor.';

  @override
  String get appearanceThemeSection => 'APP-DESIGN';

  @override
  String get appearanceSystem => 'System';

  @override
  String get appearanceSystemSubtitle => 'An Gerätedesign anpassen';

  @override
  String get appearanceDark => 'Dunkel';

  @override
  String get appearanceDarkSubtitle => 'Blendfreier Editor und Menüs';

  @override
  String get appearanceLight => 'Hell';

  @override
  String get appearanceLightSubtitle => 'Helle Oberfläche mit hohem Kontrast';

  @override
  String get appearanceEditorSection => 'EDITOR-EINSTELLUNGEN';

  @override
  String get appearanceFontSize => 'Schriftgröße';

  @override
  String get appearanceIndentation => 'Einrückung';

  @override
  String appearanceSpaces(int count) {
    return '$count Leerzeichen';
  }

  @override
  String get appearanceLineNumbers => 'Zeilennummern';

  @override
  String get appearanceWordWrap => 'Zeilenumbruch';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageHeading => 'Wählen Sie Ihre Sprache';

  @override
  String get languageSubtitle =>
      'Wählen Sie Ihre bevorzugte Sprache für JSON Editor.';

  @override
  String get languageSearchHint => 'Sprachen suchen...';

  @override
  String get languageSavedNote =>
      'Ihre Sprachauswahl wird auf diesem Gerät gespeichert.';

  @override
  String get languageNoResults => 'Keine Sprachen gefunden';

  @override
  String get legalTitle => 'Datenschutz & Bedingungen';

  @override
  String get legalPrivacyTitle => 'Datenschutzrichtlinie';

  @override
  String legalPrivacyBody(String appName) {
    return 'Alle JSON-Dateien und Einstellungen werden lokal gespeichert. $appName teilt keine Dateien mit Dritten.';
  }

  @override
  String get legalTermsTitle => 'Nutzungsbedingungen';

  @override
  String legalTermsBody(String appName) {
    return '$appName wird ohne Mängelgewähr bereitgestellt. Erstellen Sie stets Backups.';
  }

  @override
  String get subTitle => 'Abonnement / PRO';

  @override
  String get subHeroTitle => 'Schalten Sie das volle\nPotenzial frei';

  @override
  String get subHeroSubtitle =>
      'Mehr Kontrolle, Produktivität und starke Tools mit PRO.';

  @override
  String get subIncludedUpper => 'IM ARBEITSBEREICH ENTHALTEN';

  @override
  String get subBenefit1Title => 'JSON-Code-Editor';

  @override
  String get subBenefit1Subtitle =>
      'Syntaxhervorhebung, Zeilennummern & Validierung';

  @override
  String get subBenefit2Title => 'Interaktive Baumansicht';

  @override
  String get subBenefit2Subtitle =>
      'JSON-Knoten mühelos erkunden, suchen und kopieren';

  @override
  String get subBenefit3Title => 'Syntax-Validator';

  @override
  String get subBenefit3Subtitle =>
      'Fehler mit Zeilen- und Spaltenangabe finden';

  @override
  String get subBillingTitle => 'Abrechnung nicht verbunden';

  @override
  String get subBillingSubtitle =>
      'Abonnements erscheinen hier, sobald die In-App-Abrechnung aktiviert ist.';
}
