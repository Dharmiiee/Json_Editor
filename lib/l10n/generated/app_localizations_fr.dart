// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Votre espace de travail JSON';

  @override
  String get splashSubtitle => 'Votre espace de travail JSON';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonSaved => 'Enregistré';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonRename => 'Renommer';

  @override
  String get commonOpen => 'Ouvrir';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Suivant';

  @override
  String get commonSkip => 'Passer';

  @override
  String get commonSubmit => 'Envoyer';

  @override
  String get commonSearch => 'Rechercher';

  @override
  String get commonShare => 'Partager';

  @override
  String get commonCopy => 'Copier';

  @override
  String get commonUndo => 'Annuler';

  @override
  String get commonRedo => 'Rétablir';

  @override
  String get commonFormat => 'Formater';

  @override
  String get commonMinify => 'Minifier';

  @override
  String get commonValidate => 'Valider';

  @override
  String get commonMoreOptions => 'Plus d\'options';

  @override
  String get onboardingTitle1 => 'L\'édition JSON, simplifiée.';

  @override
  String get onboardingDesc1 =>
      'Un espace de travail épuré et puissant pour créer, modifier et gérer vos fichiers JSON.';

  @override
  String get onboardingTitle2 => 'Tout ce qu\'il faut pour éditer.';

  @override
  String get onboardingDesc2 =>
      'Formatez, validez, embellissez et minifiez du JSON avec de puissants outils intégrés.';

  @override
  String get onboardingTitle3 => 'Vos fichiers, votre espace.';

  @override
  String get onboardingDesc3 =>
      'Importez, organisez, enregistrez et accédez à vos fichiers JSON à tout moment.';

  @override
  String get onboardingTitle4 => 'Créez quelque chose de génial.';

  @override
  String get onboardingDesc4 =>
      'Tout ce dont vous avez besoin pour une édition JSON fluide, à portée de main.';

  @override
  String get onboardingGetStarted => 'Commencer';

  @override
  String get onboardingChipBeautify => 'Embellir';

  @override
  String get homeCloseSearch => 'Fermer la recherche';

  @override
  String get homeSearchFiles => 'Rechercher des fichiers';

  @override
  String get homeSearchHint => 'Rechercher des fichiers JSON...';

  @override
  String get homeWelcomeEyebrow => 'BIENVENUE DANS\nVOTRE ESPACE';

  @override
  String get homeWelcomeTitle1 => 'Rendez JSON';

  @override
  String get homeWelcomeTitle2 => 'plus simple.';

  @override
  String get homeWelcomeSubtitle =>
      'Créez, modifiez et explorez vos données sans effort.';

  @override
  String get homeGetStarted => 'Commencer';

  @override
  String get homeCreateNewFile => 'Créer un fichier';

  @override
  String get homeStartFromScratch => 'Partir de zéro';

  @override
  String get homeImportFile => 'Importer un fichier';

  @override
  String get homeBrowseDeviceStorage => 'Parcourir l\'appareil';

  @override
  String get homeQuickAccess => 'Accès rapide';

  @override
  String get homeRecentFiles => 'Fichiers récents';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers · Reprenez là où vous vous êtes arrêté',
      one: '1 fichier · Reprenez là où vous vous êtes arrêté',
      zero: '0 fichier · Reprenez là où vous vous êtes arrêté',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'Ouvrir via une URL';

  @override
  String get homeOpenWithUrlSubtitle =>
      'Charger du JSON directement depuis un lien web';

  @override
  String get homeExploreJson => 'Explorer JSON';

  @override
  String get homeEditor => 'Éditeur';

  @override
  String get homeTreeView => 'Arborescence';

  @override
  String get homeNoMatchingFiles => 'Aucun fichier correspondant';

  @override
  String get homeTryDifferentFilename => 'Essayez un autre nom de fichier.';

  @override
  String get navHome => 'Accueil';

  @override
  String get navNew => 'Nouveau';

  @override
  String get navFiles => 'Fichiers';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get dialogSaveNewFile => 'Enregistrer un nouveau fichier';

  @override
  String get dialogEnterFileName =>
      'Entrez un nom pour votre nouveau fichier JSON.';

  @override
  String get errorEmptyFileName => 'Veuillez saisir un nom de fichier.';

  @override
  String get errorNameBeforeJson => 'Veuillez saisir un nom avant .json.';

  @override
  String get errorFileExists => 'Un fichier portant ce nom existe déjà.';

  @override
  String get errorCouldNotReadFile =>
      'Impossible de lire le fichier sélectionné.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Fichier JSON invalide : $message';
  }

  @override
  String get errorInvalidUtf8 =>
      'Le fichier sélectionné n\'est pas un texte UTF-8 valide.';

  @override
  String errorImportFailed(String error) {
    return 'Échec de l\'importation : $error';
  }

  @override
  String get dialogPasteJsonUrl =>
      'Collez un lien direct vers un fichier JSON.';

  @override
  String get errorInvalidUrl => 'Entrez une URL http:// ou https:// valide.';

  @override
  String errorHttpStatus(int code) {
    return 'Le serveur a renvoyé HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'L\'URL n\'a pas renvoyé de JSON valide.';

  @override
  String get errorNetwork => 'Erreur réseau. Vérifiez votre connexion.';

  @override
  String get errorCouldNotLoadUrl =>
      'Impossible de charger le JSON depuis cette URL.';

  @override
  String get filesTitle => 'Mes fichiers';

  @override
  String get filesSortTooltip => 'Trier les fichiers';

  @override
  String get sortRecentlyModified => 'Récemment modifiés';

  @override
  String get sortRecentlyOpened => 'Récemment ouverts';

  @override
  String get sortNameAsc => 'Nom : A–Z';

  @override
  String get sortNameDesc => 'Nom : Z–A';

  @override
  String get sortOldestFirst => 'Plus anciens d\'abord';

  @override
  String get sortNewestFirst => 'Plus récents d\'abord';

  @override
  String get filesEmptyTitle => 'Aucun fichier JSON';

  @override
  String get filesEmptySubtitle =>
      'Créez un nouveau fichier depuis l\'accueil.';

  @override
  String get filesNoMatchingSubtitle => 'Essayez un autre terme de recherche.';

  @override
  String get filesSectionRecent => 'FICHIERS RÉCENTS';

  @override
  String get filesSectionAll => 'TOUS LES FICHIERS';

  @override
  String get filesRenameTitle => 'Renommer le fichier';

  @override
  String get filesRenameEmptyError =>
      'Le nom du fichier ne peut pas être vide.';

  @override
  String get filesRenameInvalidCharsError =>
      'Caractères non valides dans le nom.';

  @override
  String get filesDeleteTitle => 'Supprimer le fichier';

  @override
  String filesDeleteConfirm(String name) {
    return 'Voulez-vous vraiment supprimer \"$name\" ?';
  }

  @override
  String get editorCodeTab => 'Code';

  @override
  String get editorTreeTab => 'Arbre';

  @override
  String get editorFindHint => 'Rechercher dans JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count résultats';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Non enregistré · $bytes O';
  }

  @override
  String editorDraft(int bytes) {
    return 'Brouillon · $bytes O';
  }

  @override
  String editorSaved(int bytes) {
    return 'Enregistré · $bytes O';
  }

  @override
  String get editorStructure => 'STRUCTURE';

  @override
  String get editorJsonSource => 'SOURCE JSON';

  @override
  String get editorRootKeys => 'CLÉS RACINE';

  @override
  String editorSpacesUpper(int count) {
    return '$count ESPACES';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Ln $line, Col $col';
  }

  @override
  String editorPath(String path) {
    return 'Chemin : $path';
  }

  @override
  String get editorTreeHint =>
      'Appuyez sur une flèche pour développer ou réduire un groupe.';

  @override
  String get editorTreeSyntaxError =>
      'Corrigez les erreurs de syntaxe dans Code pour voir l\'arbre.';

  @override
  String get editorNothingToUndo => 'Rien à annuler';

  @override
  String get editorNothingToRedo => 'Rien à rétablir';

  @override
  String editorFormattedWith(int count) {
    return 'Formaté avec $count espaces';
  }

  @override
  String get editorFixBeforeFormat =>
      'Corrigez les erreurs de syntaxe avant de formater';

  @override
  String get editorMinified => 'JSON minifié';

  @override
  String get editorFixBeforeMinify =>
      'Corrigez les erreurs de syntaxe avant de minifier';

  @override
  String get editorCopiedJson => 'JSON copié dans le presse-papiers';

  @override
  String editorRenamedTo(String name) {
    return 'Renommé en $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return 'Enregistré $name sur l\'appareil';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String editorSavedInApp(String name) {
    return 'Enregistré $name dans l\'app';
  }

  @override
  String editorFailedSave(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get editorValidJson => 'JSON valide';

  @override
  String get editorEmpty => 'L\'éditeur est vide';

  @override
  String get editorSyntaxError => 'Erreur de syntaxe détectée';

  @override
  String editorIndentSet(int count) {
    return 'Indentation réglée sur $count espaces';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return 'Partagé $name via $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'Supprimer \"$name\" ?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'Cela supprimera définitivement ce fichier de JSON Editor.';

  @override
  String get menuMinifyJson => 'Minifier JSON';

  @override
  String get menuCopyJson => 'Copier JSON';

  @override
  String get menuFormatJson => 'Formater JSON';

  @override
  String get menuValidateJson => 'Valider JSON';

  @override
  String get menuShareFile => 'Partager le fichier';

  @override
  String get sheetDocumentTools => 'OUTILS DU DOCUMENT';

  @override
  String get sheetDocumentActions => 'Actions du document';

  @override
  String get sheetFormatSubtitle => 'Appliquer une indentation cohérente';

  @override
  String get sheetMinifySubtitle => 'Supprimer les espaces et sauts de ligne';

  @override
  String get sheetValidateSubtitle => 'Vérifier les erreurs de syntaxe';

  @override
  String get sheetCopySubtitle => 'Copier le texte dans le presse-papiers';

  @override
  String get sheetShareSubtitle => 'Envoyer une copie .json';

  @override
  String get sheetSaveJsonUpper => 'ENREGISTRER JSON';

  @override
  String get sheetRenameFileUpper => 'RENOMMER LE FICHIER';

  @override
  String get sheetSaveJson => 'Enregistrer JSON';

  @override
  String get sheetRenameJson => 'Renommer JSON';

  @override
  String get sheetFileName => 'Nom du fichier';

  @override
  String get sheetFileNameEmpty => 'Le nom ne peut pas être vide.';

  @override
  String get sheetInvalidChars => 'Évitez : \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Destination de stockage';

  @override
  String get sheetInApp => 'Dans l\'app';

  @override
  String get sheetInAppSubtitle => 'Enregistrer en privé dans JSON Editor.';

  @override
  String get sheetOnDevice => 'Sur mon appareil';

  @override
  String get sheetOnDeviceSubtitle => 'Choisir un dossier sur votre téléphone.';

  @override
  String get sheetShareCopyUpper => 'PARTAGER UNE COPIE';

  @override
  String get sheetShareJson => 'Partager JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'Document JSON · $bytes O';
  }

  @override
  String get treeNoActiveFile => 'Aucun fichier actif';

  @override
  String get treeNoJsonOpen => 'Aucun fichier JSON ouvert.';

  @override
  String get treeFileEmpty => 'Ce fichier est vide.';

  @override
  String get treeExpandAll => 'Tout développer';

  @override
  String get treeCollapseAll => 'Tout réduire';

  @override
  String get treeOpenInEditor => 'Ouvrir dans l\'éditeur';

  @override
  String get treeSearchHint => 'Rechercher clés ou valeurs…';

  @override
  String get treeCopyNode => 'Copier le nœud';

  @override
  String treeCopiedLabel(String label) {
    return 'Copié $label';
  }

  @override
  String get treeCannotBuild => 'Impossible de créer l\'arborescence';

  @override
  String get treeNoActiveJsonFile => 'Aucun fichier JSON actif';

  @override
  String get treeUnableToParse => 'Impossible d\'analyser le JSON.';

  @override
  String get treeFixInEditor => 'Corriger dans l\'éditeur';

  @override
  String get treeCreateOpenFile => 'Créer / Ouvrir un fichier';

  @override
  String get validateTitle => 'Valider JSON';

  @override
  String get validateRevalidate => 'Revalider';

  @override
  String get validateValid => 'JSON valide';

  @override
  String get validateInvalid => 'JSON invalide';

  @override
  String get validateNoFile => 'Aucun fichier actif';

  @override
  String get validateEmptyDraft => 'Brouillon vide';

  @override
  String validatePassed(String name) {
    return '$name a réussi la validation syntaxique sans erreur.';
  }

  @override
  String get validateErrorFound => 'Une erreur de syntaxe a été trouvée.';

  @override
  String get validateCreatePrompt =>
      'Créez ou ouvrez un fichier JSON pour le valider.';

  @override
  String get validateAddContentPrompt =>
      'Ajoutez du contenu JSON dans l\'éditeur.';

  @override
  String get validateRootType => 'Type racine';

  @override
  String get validateKeysItems => 'Clés / Éléments';

  @override
  String get validateMaxDepth => 'Profondeur max.';

  @override
  String get validateFileSize => 'Taille';

  @override
  String validateBytes(int bytes) {
    return '$bytes octets';
  }

  @override
  String validateLine(int line) {
    return 'Ligne $line';
  }

  @override
  String validateCol(int col) {
    return 'Col $col';
  }

  @override
  String get validateOpenEditor => 'Ouvrir l\'éditeur';

  @override
  String get validateToastValid => 'Le JSON est valide.';

  @override
  String get validateToastInvalid => 'JSON invalide détecté.';

  @override
  String get validateToastEmpty => 'Aucun contenu JSON à valider.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsSubscription => 'Abonnement / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Débloquer toutes les fonctions';

  @override
  String get settingsContactUs => 'Nous contacter';

  @override
  String get settingsShareApp => 'Partager l\'app';

  @override
  String get settingsRateUs => 'Nous évaluer';

  @override
  String get settingsLegal => 'Confidentialité et Conditions';

  @override
  String get settingsAboutApp => 'À propos';

  @override
  String get settingsContactDesc =>
      'Des questions ou suggestions ? Nous serions ravis de vous entendre.';

  @override
  String get settingsCopyEmail => 'Copier l\'e-mail';

  @override
  String get settingsEmailCopied => 'E-mail copié dans le presse-papiers';

  @override
  String get settingsLinkCopied => 'Lien copié avec succès';

  @override
  String get settingsLinkCopyFailed => 'Impossible de copier le lien';

  @override
  String get settingsPageLink => 'Lien de la page';

  @override
  String get settingsCopyLink => 'Copier le lien';

  @override
  String settingsRateTitle(String appName) {
    return 'Évaluer $appName';
  }

  @override
  String get settingsRateDesc =>
      'Vous aimez l\'app ? Touchez une étoile pour évaluer.';

  @override
  String settingsRateThanks(int stars) {
    return 'Merci pour votre note de $stars/5 !';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Un éditeur JSON mobile rapide et épuré avec coloration syntaxique, validation et thèmes.\n\nVersion $version';
  }

  @override
  String get appearanceSubtitle => 'Choisissez l\'apparence de JSON Editor.';

  @override
  String get appearanceThemeSection => 'THÈME';

  @override
  String get appearanceSystem => 'Système';

  @override
  String get appearanceSystemSubtitle => 'Suivre l\'apparence de l\'appareil';

  @override
  String get appearanceDark => 'Sombre';

  @override
  String get appearanceDarkSubtitle => 'Éditeur et menus sombres';

  @override
  String get appearanceLight => 'Clair';

  @override
  String get appearanceLightSubtitle => 'Fond lumineux et contraste élevé';

  @override
  String get appearanceEditorSection => 'PRÉFÉRENCES DE L\'ÉDITEUR';

  @override
  String get appearanceFontSize => 'Taille de police';

  @override
  String get appearanceIndentation => 'Indentation';

  @override
  String appearanceSpaces(int count) {
    return '$count espaces';
  }

  @override
  String get appearanceLineNumbers => 'Numéros de ligne';

  @override
  String get appearanceWordWrap => 'Retour à la ligne';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageHeading => 'Choisissez votre langue';

  @override
  String get languageSubtitle =>
      'Sélectionnez votre langue préférée pour JSON Editor.';

  @override
  String get languageSearchHint => 'Rechercher des langues...';

  @override
  String get languageSavedNote =>
      'Votre préférence de langue est enregistrée sur cet appareil.';

  @override
  String get languageNoResults => 'Aucune langue trouvée';

  @override
  String get legalTitle => 'Confidentialité et Conditions';

  @override
  String get legalPrivacyTitle => 'Politique de confidentialité';

  @override
  String legalPrivacyBody(String appName) {
    return 'Tous les fichiers JSON et préférences sont stockés localement. $appName ne partage pas vos fichiers avec des tiers.';
  }

  @override
  String get legalTermsTitle => 'Conditions d\'utilisation';

  @override
  String legalTermsBody(String appName) {
    return '$appName est fourni \"tel quel\" sans garantie. Conservez toujours des sauvegardes.';
  }

  @override
  String get subTitle => 'Abonnement / PRO';

  @override
  String get subHeroTitle => 'Libérez tout le potentiel\nde JSON Editor';

  @override
  String get subHeroSubtitle =>
      'Plus de contrôle, de productivité et d\'outils puissants avec PRO.';

  @override
  String get subIncludedUpper => 'INCLUS DANS L\'ESPACE';

  @override
  String get subBenefit1Title => 'Éditeur de code JSON';

  @override
  String get subBenefit1Subtitle =>
      'Coloration syntaxique, numéros de ligne et validation';

  @override
  String get subBenefit2Title => 'Arborescence interactive';

  @override
  String get subBenefit2Subtitle =>
      'Explorez, recherchez et copiez des nœuds JSON';

  @override
  String get subBenefit3Title => 'Validateur de syntaxe';

  @override
  String get subBenefit3Subtitle =>
      'Localisez les erreurs avec ligne et colonne';

  @override
  String get subBillingTitle => 'Facturation non connectée';

  @override
  String get subBillingSubtitle =>
      'Les abonnements et achats apparaîtront ici une fois la facturation configurée.';
}
