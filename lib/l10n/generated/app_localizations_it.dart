// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Il tuo spazio di lavoro JSON';

  @override
  String get splashSubtitle => 'Il tuo spazio di lavoro JSON';

  @override
  String get commonBack => 'Indietro';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonSaved => 'Salvato';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonRename => 'Rinomina';

  @override
  String get commonOpen => 'Apri';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Avanti';

  @override
  String get commonSkip => 'Salta';

  @override
  String get commonSubmit => 'Invia';

  @override
  String get commonSearch => 'Cerca';

  @override
  String get commonShare => 'Condividi';

  @override
  String get commonCopy => 'Copia';

  @override
  String get commonUndo => 'Annulla';

  @override
  String get commonRedo => 'Ripeti';

  @override
  String get commonFormat => 'Formatta';

  @override
  String get commonMinify => 'Minifica';

  @override
  String get commonValidate => 'Valida';

  @override
  String get commonMoreOptions => 'Altre opzioni';

  @override
  String get onboardingTitle1 => 'Editing JSON semplificato.';

  @override
  String get onboardingDesc1 =>
      'Uno spazio pulito e potente per creare, modificare e gestire i tuoi file JSON.';

  @override
  String get onboardingTitle2 => 'Tutto ciò che serve.';

  @override
  String get onboardingDesc2 =>
      'Formatta, valida, abbellisci e minifica JSON con strumenti integrati.';

  @override
  String get onboardingTitle3 => 'I tuoi file, il tuo spazio.';

  @override
  String get onboardingDesc3 =>
      'Importa, organizza, salva e accedi ai tuoi file JSON quando vuoi.';

  @override
  String get onboardingTitle4 => 'Inizia a creare.';

  @override
  String get onboardingDesc4 =>
      'Tutto il necessario per un editing JSON fluido a portata di mano.';

  @override
  String get onboardingGetStarted => 'Inizia';

  @override
  String get onboardingChipBeautify => 'Abbellisci';

  @override
  String get homeCloseSearch => 'Chiudi ricerca';

  @override
  String get homeSearchFiles => 'Cerca file';

  @override
  String get homeSearchHint => 'Cerca file JSON...';

  @override
  String get homeWelcomeEyebrow => 'BENVENUTO NEL\nTUO SPAZIO';

  @override
  String get homeWelcomeTitle1 => 'Rendi JSON';

  @override
  String get homeWelcomeTitle2 => 'semplice.';

  @override
  String get homeWelcomeSubtitle =>
      'Crea, modifica ed esplora i tuoi dati facilmente.';

  @override
  String get homeGetStarted => 'Inizia';

  @override
  String get homeCreateNewFile => 'Crea nuovo file';

  @override
  String get homeStartFromScratch => 'Inizia da zero';

  @override
  String get homeImportFile => 'Importa file';

  @override
  String get homeBrowseDeviceStorage => 'Sfoglia dispositivo';

  @override
  String get homeQuickAccess => 'Accesso rapido';

  @override
  String get homeRecentFiles => 'File recenti';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file · Riprendi da dove avevi lasciato',
      one: '1 file · Riprendi da dove avevi lasciato',
      zero: '0 file · Riprendi da dove avevi lasciato',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'Apri file da URL';

  @override
  String get homeOpenWithUrlSubtitle => 'Carica JSON da un link web';

  @override
  String get homeExploreJson => 'Esplora JSON';

  @override
  String get homeEditor => 'Editor';

  @override
  String get homeTreeView => 'Vista ad albero';

  @override
  String get homeNoMatchingFiles => 'Nessun file corrispondente';

  @override
  String get homeTryDifferentFilename => 'Prova un altro nome file.';

  @override
  String get navHome => 'Home';

  @override
  String get navNew => 'Nuovo';

  @override
  String get navFiles => 'File';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get dialogSaveNewFile => 'Salva nuovo file';

  @override
  String get dialogEnterFileName => 'Inserisci un nome per il nuovo file JSON.';

  @override
  String get errorEmptyFileName => 'Inserisci un nome file.';

  @override
  String get errorNameBeforeJson => 'Inserisci un nome prima di .json.';

  @override
  String get errorFileExists => 'Esiste già un file con questo nome.';

  @override
  String get errorCouldNotReadFile =>
      'Impossibile leggere il file selezionato.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'File JSON non valido: $message';
  }

  @override
  String get errorInvalidUtf8 => 'Il file non è un testo UTF-8 valido.';

  @override
  String errorImportFailed(String error) {
    return 'Importazione non riuscita: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'Incolla un link diretto a un file JSON.';

  @override
  String get errorInvalidUrl => 'Inserisci un URL http:// o https:// valido.';

  @override
  String errorHttpStatus(int code) {
    return 'Il server ha restituito HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'L\'URL non ha restituito JSON valido.';

  @override
  String get errorNetwork => 'Errore di rete. Controlla la connessione.';

  @override
  String get errorCouldNotLoadUrl => 'Impossibile caricare JSON da questo URL.';

  @override
  String get filesTitle => 'I miei file';

  @override
  String get filesSortTooltip => 'Ordina file';

  @override
  String get sortRecentlyModified => 'Modificati di recente';

  @override
  String get sortRecentlyOpened => 'Aperti di recente';

  @override
  String get sortNameAsc => 'Nome: A–Z';

  @override
  String get sortNameDesc => 'Nome: Z–A';

  @override
  String get sortOldestFirst => 'Più vecchi prima';

  @override
  String get sortNewestFirst => 'Più recenti prima';

  @override
  String get filesEmptyTitle => 'Nessun file JSON';

  @override
  String get filesEmptySubtitle => 'Crea un nuovo file dalla schermata Home.';

  @override
  String get filesNoMatchingSubtitle => 'Prova un altro termine di ricerca.';

  @override
  String get filesSectionRecent => 'FILE RECENTI';

  @override
  String get filesSectionAll => 'TUTTI I FILE';

  @override
  String get filesRenameTitle => 'Rinomina file';

  @override
  String get filesRenameEmptyError => 'Il nome non può essere vuoto.';

  @override
  String get filesRenameInvalidCharsError => 'Caratteri non validi nel nome.';

  @override
  String get filesDeleteTitle => 'Elimina file';

  @override
  String filesDeleteConfirm(String name) {
    return 'Vuoi davvero eliminare \"$name\"?';
  }

  @override
  String get editorCodeTab => 'Codice';

  @override
  String get editorTreeTab => 'Albero';

  @override
  String get editorFindHint => 'Trova in JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count risultati';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Non salvato · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Bozza · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Salvato · $bytes B';
  }

  @override
  String get editorStructure => 'STRUTTURA';

  @override
  String get editorJsonSource => 'SORGENTE JSON';

  @override
  String get editorRootKeys => 'CHIAVI RADICE';

  @override
  String editorSpacesUpper(int count) {
    return '$count SPAZI';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Rg $line, Col $col';
  }

  @override
  String editorPath(String path) {
    return 'Percorso: $path';
  }

  @override
  String get editorTreeHint => 'Tocca una freccia per espandere o comprimere.';

  @override
  String get editorTreeSyntaxError =>
      'Correggi gli errori di sintassi in Codice.';

  @override
  String get editorNothingToUndo => 'Nulla da annullare';

  @override
  String get editorNothingToRedo => 'Nulla da ripetere';

  @override
  String editorFormattedWith(int count) {
    return 'Formattato con $count spazi';
  }

  @override
  String get editorFixBeforeFormat => 'Correggi gli errori prima di formattare';

  @override
  String get editorMinified => 'JSON minificato';

  @override
  String get editorFixBeforeMinify => 'Correggi gli errori prima di minificare';

  @override
  String get editorCopiedJson => 'JSON copiato negli appunti';

  @override
  String editorRenamedTo(String name) {
    return 'Rinominato in $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return 'Salvato $name sul dispositivo';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Errore salvataggio: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return 'Salvato $name nell\'app';
  }

  @override
  String editorFailedSave(String error) {
    return 'Errore salvataggio file: $error';
  }

  @override
  String get editorValidJson => 'JSON valido';

  @override
  String get editorEmpty => 'L\'editor è vuoto';

  @override
  String get editorSyntaxError => 'Errore di sintassi trovato';

  @override
  String editorIndentSet(int count) {
    return 'Indentazione impostata a $count spazi';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return 'Condiviso $name tramite $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'Questo rimuoverà definitivamente il file.';

  @override
  String get menuMinifyJson => 'Minifica JSON';

  @override
  String get menuCopyJson => 'Copia JSON';

  @override
  String get menuFormatJson => 'Formatta JSON';

  @override
  String get menuValidateJson => 'Valida JSON';

  @override
  String get menuShareFile => 'Condividi file';

  @override
  String get sheetDocumentTools => 'STRUMENTI';

  @override
  String get sheetDocumentActions => 'Azioni documento';

  @override
  String get sheetFormatSubtitle => 'Applica indentazione uniforme';

  @override
  String get sheetMinifySubtitle => 'Rimuovi spazi e interruzioni di riga';

  @override
  String get sheetValidateSubtitle => 'Controlla errori di sintassi';

  @override
  String get sheetCopySubtitle => 'Copia testo negli appunti';

  @override
  String get sheetShareSubtitle => 'Invia una copia .json';

  @override
  String get sheetSaveJsonUpper => 'SALVA JSON';

  @override
  String get sheetRenameFileUpper => 'RINOMINA FILE';

  @override
  String get sheetSaveJson => 'Salva JSON';

  @override
  String get sheetRenameJson => 'Rinomina JSON';

  @override
  String get sheetFileName => 'Nome file';

  @override
  String get sheetFileNameEmpty => 'Il nome non può essere vuoto.';

  @override
  String get sheetInvalidChars => 'Evita i caratteri: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Destinazione';

  @override
  String get sheetInApp => 'Nell\'app';

  @override
  String get sheetInAppSubtitle => 'Salva privatamente in JSON Editor.';

  @override
  String get sheetOnDevice => 'Sul dispositivo';

  @override
  String get sheetOnDeviceSubtitle => 'Scegli una cartella sul telefono.';

  @override
  String get sheetShareCopyUpper => 'CONDIVIDI COPIA';

  @override
  String get sheetShareJson => 'Condividi JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'Documento JSON · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'Nessun file attivo';

  @override
  String get treeNoJsonOpen => 'Nessun file JSON aperto.';

  @override
  String get treeFileEmpty => 'Questo file è vuoto.';

  @override
  String get treeExpandAll => 'Espandi tutto';

  @override
  String get treeCollapseAll => 'Comprimi tutto';

  @override
  String get treeOpenInEditor => 'Apri nell\'editor';

  @override
  String get treeSearchHint => 'Cerca chiavi o valori…';

  @override
  String get treeCopyNode => 'Copia nodo';

  @override
  String treeCopiedLabel(String label) {
    return 'Copiato $label';
  }

  @override
  String get treeCannotBuild => 'Impossibile creare la vista ad albero';

  @override
  String get treeNoActiveJsonFile => 'Nessun file JSON attivo';

  @override
  String get treeUnableToParse => 'Impossibile analizzare JSON.';

  @override
  String get treeFixInEditor => 'Correggi nell\'editor';

  @override
  String get treeCreateOpenFile => 'Crea / Apri file';

  @override
  String get validateTitle => 'Valida JSON';

  @override
  String get validateRevalidate => 'Rivalida';

  @override
  String get validateValid => 'JSON valido';

  @override
  String get validateInvalid => 'JSON non valido';

  @override
  String get validateNoFile => 'Nessun file attivo';

  @override
  String get validateEmptyDraft => 'Bozza vuota';

  @override
  String validatePassed(String name) {
    return '$name ha superato la validazione senza errori.';
  }

  @override
  String get validateErrorFound => 'Trovato un errore di sintassi.';

  @override
  String get validateCreatePrompt => 'Crea o apri un file JSON.';

  @override
  String get validateAddContentPrompt =>
      'Aggiungi contenuto JSON nell\'editor.';

  @override
  String get validateRootType => 'Tipo radice';

  @override
  String get validateKeysItems => 'Chiavi / Elementi';

  @override
  String get validateMaxDepth => 'Profondità max';

  @override
  String get validateFileSize => 'Dimensione';

  @override
  String validateBytes(int bytes) {
    return '$bytes byte';
  }

  @override
  String validateLine(int line) {
    return 'Riga $line';
  }

  @override
  String validateCol(int col) {
    return 'Col $col';
  }

  @override
  String get validateOpenEditor => 'Apri editor';

  @override
  String get validateToastValid => 'JSON valido.';

  @override
  String get validateToastInvalid => 'JSON non valido rilevato.';

  @override
  String get validateToastEmpty => 'Nessun contenuto JSON.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsSubscription => 'Abbonamento / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Sblocca tutte le funzioni';

  @override
  String get settingsContactUs => 'Contattaci';

  @override
  String get settingsShareApp => 'Condividi app';

  @override
  String get settingsRateUs => 'Valutaci';

  @override
  String get settingsLegal => 'Privacy e Termini';

  @override
  String get settingsAboutApp => 'Info app';

  @override
  String get settingsContactDesc => 'Domande o suggerimenti? Scrivici pure.';

  @override
  String get settingsCopyEmail => 'Copia email';

  @override
  String get settingsEmailCopied => 'Email copiata negli appunti';

  @override
  String get settingsLinkCopied => 'Link copiato';

  @override
  String get settingsLinkCopyFailed => 'Impossibile copiare il link';

  @override
  String get settingsPageLink => 'Link pagina';

  @override
  String get settingsCopyLink => 'Copia link';

  @override
  String settingsRateTitle(String appName) {
    return 'Valuta $appName';
  }

  @override
  String get settingsRateDesc => 'Ti piace l\'app? Tocca una stella.';

  @override
  String settingsRateThanks(int stars) {
    return 'Grazie per il voto $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Un editor JSON veloce e pulito con evidenziazione sintassi, validazione e temi.\n\nVersione $version';
  }

  @override
  String get appearanceSubtitle => 'Scegli l\'aspetto di JSON Editor.';

  @override
  String get appearanceThemeSection => 'TEMA APP';

  @override
  String get appearanceSystem => 'Sistema';

  @override
  String get appearanceSystemSubtitle => 'Segui l\'aspetto del dispositivo';

  @override
  String get appearanceDark => 'Scuro';

  @override
  String get appearanceDarkSubtitle => 'Editor e menu a basso abbagliamento';

  @override
  String get appearanceLight => 'Chiaro';

  @override
  String get appearanceLightSubtitle => 'Sfondo luminoso e alto contrasto';

  @override
  String get appearanceEditorSection => 'PREFERENZE EDITOR';

  @override
  String get appearanceFontSize => 'Dimensione font';

  @override
  String get appearanceIndentation => 'Indentazione';

  @override
  String appearanceSpaces(int count) {
    return '$count spazi';
  }

  @override
  String get appearanceLineNumbers => 'Numeri di riga';

  @override
  String get appearanceWordWrap => 'A capo automatico';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageHeading => 'Scegli la tua lingua';

  @override
  String get languageSubtitle =>
      'Seleziona la tua lingua preferita per JSON Editor.';

  @override
  String get languageSearchHint => 'Cerca lingue...';

  @override
  String get languageSavedNote =>
      'La preferenza è salvata su questo dispositivo.';

  @override
  String get languageNoResults => 'Nessuna lingua trovata';

  @override
  String get legalTitle => 'Privacy e Termini';

  @override
  String get legalPrivacyTitle => 'Informativa sulla privacy';

  @override
  String legalPrivacyBody(String appName) {
    return 'Tutti i file JSON sono salvati localmente. $appName non condivide i tuoi file.';
  }

  @override
  String get legalTermsTitle => 'Termini e condizioni';

  @override
  String legalTermsBody(String appName) {
    return '$appName è fornito \"così com\'è\" senza garanzie. Mantieni sempre dei backup.';
  }

  @override
  String get subTitle => 'Abbonamento / PRO';

  @override
  String get subHeroTitle => 'Sblocca tutto il\npotenziale di JSON Editor';

  @override
  String get subHeroSubtitle =>
      'Più controllo, produttività e strumenti con PRO.';

  @override
  String get subIncludedUpper => 'INCLUSO NELLO SPAZIO';

  @override
  String get subBenefit1Title => 'Editor di codice JSON';

  @override
  String get subBenefit1Subtitle =>
      'Evidenziazione sintassi, numeri di riga e validazione';

  @override
  String get subBenefit2Title => 'Vista ad albero interattiva';

  @override
  String get subBenefit2Subtitle => 'Esplora, cerca e copia nodi JSON';

  @override
  String get subBenefit3Title => 'Validatore di sintassi';

  @override
  String get subBenefit3Subtitle => 'Trova errori con riga e colonna';

  @override
  String get subBillingTitle => 'Fatturazione non connessa';

  @override
  String get subBillingSubtitle =>
      'I piani appariranno qui una volta configurata la fatturazione.';
}
