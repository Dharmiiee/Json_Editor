// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Tu espacio de trabajo JSON';

  @override
  String get splashSubtitle => 'Tu espacio de trabajo JSON';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonSaved => 'Guardado';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonRename => 'Renombrar';

  @override
  String get commonOpen => 'Abrir';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get commonSkip => 'Omitir';

  @override
  String get commonSubmit => 'Enviar';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonShare => 'Compartir';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonUndo => 'Deshacer';

  @override
  String get commonRedo => 'Rehacer';

  @override
  String get commonFormat => 'Formatear';

  @override
  String get commonMinify => 'Minificar';

  @override
  String get commonValidate => 'Validar';

  @override
  String get commonMoreOptions => 'Más opciones';

  @override
  String get onboardingTitle1 => 'Edición JSON simplificada.';

  @override
  String get onboardingDesc1 =>
      'Un espacio de trabajo limpio y potente para crear, editar y gestionar tus archivos JSON.';

  @override
  String get onboardingTitle2 => 'Todo lo que necesitas para editar.';

  @override
  String get onboardingDesc2 =>
      'Formatea, valida, embellece y minifica JSON con potentes herramientas integradas.';

  @override
  String get onboardingTitle3 => 'Tus archivos, tu espacio.';

  @override
  String get onboardingDesc3 =>
      'Importa, organiza, guarda y accede a tus archivos JSON cuando los necesites.';

  @override
  String get onboardingTitle4 => 'Empieza a crear algo increíble.';

  @override
  String get onboardingDesc4 =>
      'Todo lo que necesitas para una edición JSON más fluida, al alcance de tu mano.';

  @override
  String get onboardingGetStarted => 'Comenzar';

  @override
  String get onboardingChipBeautify => 'Embellecer';

  @override
  String get homeCloseSearch => 'Cerrar búsqueda';

  @override
  String get homeSearchFiles => 'Buscar archivos';

  @override
  String get homeSearchHint => 'Buscar archivos JSON...';

  @override
  String get homeWelcomeEyebrow => 'BIENVENIDO A\nTU ESPACIO';

  @override
  String get homeWelcomeTitle1 => 'Haz que JSON';

  @override
  String get homeWelcomeTitle2 => 'sea sencillo.';

  @override
  String get homeWelcomeSubtitle =>
      'Crea, edita y explora tus datos sin esfuerzo.';

  @override
  String get homeGetStarted => 'Comenzar';

  @override
  String get homeCreateNewFile => 'Crear archivo nuevo';

  @override
  String get homeStartFromScratch => 'Empezar desde cero';

  @override
  String get homeImportFile => 'Importar archivo';

  @override
  String get homeBrowseDeviceStorage => 'Explorar almacenamiento';

  @override
  String get homeQuickAccess => 'Acceso rápido';

  @override
  String get homeRecentFiles => 'Archivos recientes';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos · Continúa donde lo dejaste',
      one: '1 archivo · Continúa donde lo dejaste',
      zero: '0 archivos · Continúa donde lo dejaste',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'Abrir archivo con URL';

  @override
  String get homeOpenWithUrlSubtitle =>
      'Cargar JSON directamente desde un enlace web';

  @override
  String get homeExploreJson => 'Explorar JSON';

  @override
  String get homeEditor => 'Editor';

  @override
  String get homeTreeView => 'Vista de árbol';

  @override
  String get homeNoMatchingFiles => 'No hay archivos coincidentes';

  @override
  String get homeTryDifferentFilename => 'Prueba con otro nombre de archivo.';

  @override
  String get navHome => 'Inicio';

  @override
  String get navNew => 'Nuevo';

  @override
  String get navFiles => 'Archivos';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get dialogSaveNewFile => 'Guardar archivo nuevo';

  @override
  String get dialogEnterFileName =>
      'Introduce un nombre para tu nuevo archivo JSON.';

  @override
  String get errorEmptyFileName => 'Por favor, introduce un nombre de archivo.';

  @override
  String get errorNameBeforeJson => 'Introduce un nombre antes de .json.';

  @override
  String get errorFileExists => 'Ya existe un archivo con este nombre.';

  @override
  String get errorCouldNotReadFile =>
      'No se pudo leer el archivo seleccionado.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Archivo JSON no válido: $message';
  }

  @override
  String get errorInvalidUtf8 =>
      'El archivo seleccionado no es texto UTF-8 válido.';

  @override
  String errorImportFailed(String error) {
    return 'Error al importar archivo: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'Pega un enlace directo a un archivo JSON.';

  @override
  String get errorInvalidUrl => 'Introduce una URL http:// o https:// válida.';

  @override
  String errorHttpStatus(int code) {
    return 'El servidor devolvió HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'La URL no devolvió un JSON válido.';

  @override
  String get errorNetwork => 'Error de red. Comprueba tu conexión.';

  @override
  String get errorCouldNotLoadUrl => 'No se pudo cargar JSON desde esta URL.';

  @override
  String get filesTitle => 'Mis archivos';

  @override
  String get filesSortTooltip => 'Ordenar archivos';

  @override
  String get sortRecentlyModified => 'Modificados recientemente';

  @override
  String get sortRecentlyOpened => 'Abiertos recientemente';

  @override
  String get sortNameAsc => 'Nombre: A–Z';

  @override
  String get sortNameDesc => 'Nombre: Z–A';

  @override
  String get sortOldestFirst => 'Más antiguos primero';

  @override
  String get sortNewestFirst => 'Más recientes primero';

  @override
  String get filesEmptyTitle => 'Aún no hay archivos JSON';

  @override
  String get filesEmptySubtitle =>
      'Crea un archivo nuevo desde la pantalla de inicio.';

  @override
  String get filesNoMatchingSubtitle => 'Prueba con otro término de búsqueda.';

  @override
  String get filesSectionRecent => 'ARCHIVOS RECIENTES';

  @override
  String get filesSectionAll => 'TODOS LOS ARCHIVOS';

  @override
  String get filesRenameTitle => 'Renombrar archivo';

  @override
  String get filesRenameEmptyError =>
      'El nombre de archivo no puede estar vacío.';

  @override
  String get filesRenameInvalidCharsError =>
      'Caracteres no válidos en el nombre.';

  @override
  String get filesDeleteTitle => 'Eliminar archivo';

  @override
  String filesDeleteConfirm(String name) {
    return '¿Seguro que quieres eliminar \"$name\"?';
  }

  @override
  String get editorCodeTab => 'Código';

  @override
  String get editorTreeTab => 'Árbol';

  @override
  String get editorFindHint => 'Buscar en JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count resultados';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Sin guardar · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Borrador · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Guardado · $bytes B';
  }

  @override
  String get editorStructure => 'ESTRUCTURA';

  @override
  String get editorJsonSource => 'FUENTE JSON';

  @override
  String get editorRootKeys => 'CLAVES RAÍZ';

  @override
  String editorSpacesUpper(int count) {
    return '$count ESPACIOS';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Ln $line, Col $col';
  }

  @override
  String editorPath(String path) {
    return 'Ruta: $path';
  }

  @override
  String get editorTreeHint =>
      'Toca una flecha para expandir o contraer un grupo.';

  @override
  String get editorTreeSyntaxError =>
      'Corrige los errores de sintaxis en Código para ver el árbol.';

  @override
  String get editorNothingToUndo => 'Nada que deshacer';

  @override
  String get editorNothingToRedo => 'Nada que rehacer';

  @override
  String editorFormattedWith(int count) {
    return 'Formateado con $count espacios';
  }

  @override
  String get editorFixBeforeFormat =>
      'Corrige los errores de sintaxis antes de formatear';

  @override
  String get editorMinified => 'JSON minificado';

  @override
  String get editorFixBeforeMinify =>
      'Corrige los errores de sintaxis antes de minificar';

  @override
  String get editorCopiedJson => 'JSON copiado al portapapeles';

  @override
  String editorRenamedTo(String name) {
    return 'Renombrado a $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return 'Guardado $name en el dispositivo';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Error al guardar en el dispositivo: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return 'Guardado $name en la app';
  }

  @override
  String editorFailedSave(String error) {
    return 'Error al guardar archivo: $error';
  }

  @override
  String get editorValidJson => 'JSON válido';

  @override
  String get editorEmpty => 'El editor está vacío';

  @override
  String get editorSyntaxError => 'Error de sintaxis encontrado';

  @override
  String editorIndentSet(int count) {
    return 'Sangría establecida en $count espacios';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return 'Compartido $name por $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'Esto eliminará permanentemente este archivo de JSON Editor.';

  @override
  String get menuMinifyJson => 'Minificar JSON';

  @override
  String get menuCopyJson => 'Copiar JSON';

  @override
  String get menuFormatJson => 'Formatear JSON';

  @override
  String get menuValidateJson => 'Validar JSON';

  @override
  String get menuShareFile => 'Compartir archivo';

  @override
  String get sheetDocumentTools => 'HERRAMIENTAS';

  @override
  String get sheetDocumentActions => 'Acciones del documento';

  @override
  String get sheetFormatSubtitle => 'Aplicar sangría uniforme';

  @override
  String get sheetMinifySubtitle => 'Eliminar espacios y saltos de línea';

  @override
  String get sheetValidateSubtitle => 'Comprobar errores de sintaxis';

  @override
  String get sheetCopySubtitle => 'Copiar texto al portapapeles';

  @override
  String get sheetShareSubtitle => 'Enviar una copia .json';

  @override
  String get sheetSaveJsonUpper => 'GUARDAR JSON';

  @override
  String get sheetRenameFileUpper => 'RENOMBRAR ARCHIVO';

  @override
  String get sheetSaveJson => 'Guardar JSON';

  @override
  String get sheetRenameJson => 'Renombrar JSON';

  @override
  String get sheetFileName => 'Nombre del archivo';

  @override
  String get sheetFileNameEmpty => 'El nombre no puede estar vacío.';

  @override
  String get sheetInvalidChars => 'Evita caracteres: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Destino de almacenamiento';

  @override
  String get sheetInApp => 'En la app';

  @override
  String get sheetInAppSubtitle => 'Guardar en privado dentro de JSON Editor.';

  @override
  String get sheetOnDevice => 'En mi dispositivo';

  @override
  String get sheetOnDeviceSubtitle => 'Elige una carpeta en tu teléfono.';

  @override
  String get sheetShareCopyUpper => 'COMPARTIR COPIA';

  @override
  String get sheetShareJson => 'Compartir JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'Documento JSON · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'Sin archivo activo';

  @override
  String get treeNoJsonOpen => 'No hay ningún archivo JSON abierto.';

  @override
  String get treeFileEmpty => 'Este archivo está vacío.';

  @override
  String get treeExpandAll => 'Expandir todo';

  @override
  String get treeCollapseAll => 'Contraer todo';

  @override
  String get treeOpenInEditor => 'Abrir en editor';

  @override
  String get treeSearchHint => 'Buscar claves o valores…';

  @override
  String get treeCopyNode => 'Copiar nodo';

  @override
  String treeCopiedLabel(String label) {
    return 'Copiado $label';
  }

  @override
  String get treeCannotBuild => 'No se puede crear la vista de árbol';

  @override
  String get treeNoActiveJsonFile => 'Sin archivo JSON activo';

  @override
  String get treeUnableToParse => 'No se pudo analizar JSON.';

  @override
  String get treeFixInEditor => 'Corregir en editor';

  @override
  String get treeCreateOpenFile => 'Crear / Abrir archivo';

  @override
  String get validateTitle => 'Validar JSON';

  @override
  String get validateRevalidate => 'Revalidar';

  @override
  String get validateValid => 'JSON válido';

  @override
  String get validateInvalid => 'JSON inválido';

  @override
  String get validateNoFile => 'Sin archivo activo';

  @override
  String get validateEmptyDraft => 'Borrador vacío';

  @override
  String validatePassed(String name) {
    return '$name pasó la validación de sintaxis sin errores.';
  }

  @override
  String get validateErrorFound => 'Se encontró un error de sintaxis.';

  @override
  String get validateCreatePrompt =>
      'Crea o abre un archivo JSON para validarlo.';

  @override
  String get validateAddContentPrompt =>
      'Añade contenido JSON en el editor para validar.';

  @override
  String get validateRootType => 'Tipo raíz';

  @override
  String get validateKeysItems => 'Claves / Elementos';

  @override
  String get validateMaxDepth => 'Profundidad máx.';

  @override
  String get validateFileSize => 'Tamaño';

  @override
  String validateBytes(int bytes) {
    return '$bytes bytes';
  }

  @override
  String validateLine(int line) {
    return 'Línea $line';
  }

  @override
  String validateCol(int col) {
    return 'Col $col';
  }

  @override
  String get validateOpenEditor => 'Abrir editor';

  @override
  String get validateToastValid => 'El JSON es válido.';

  @override
  String get validateToastInvalid => 'Se detectó JSON inválido.';

  @override
  String get validateToastEmpty => 'No hay contenido JSON para validar.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsSubscription => 'Suscripción / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Desbloquea todas las funciones';

  @override
  String get settingsContactUs => 'Contáctanos';

  @override
  String get settingsShareApp => 'Compartir app';

  @override
  String get settingsRateUs => 'Califícanos';

  @override
  String get settingsLegal => 'Política de privacidad y Términos';

  @override
  String get settingsAboutApp => 'Acerca de la app';

  @override
  String get settingsContactDesc =>
      '¿Tienes preguntas o sugerencias? Nos encantaría saber de ti.';

  @override
  String get settingsCopyEmail => 'Copiar correo';

  @override
  String get settingsEmailCopied => 'Correo copiado al portapapeles';

  @override
  String get settingsLinkCopied => 'Enlace copiado correctamente';

  @override
  String get settingsLinkCopyFailed => 'No se pudo copiar el enlace';

  @override
  String get settingsPageLink => 'Enlace de página';

  @override
  String get settingsCopyLink => 'Copiar enlace';

  @override
  String settingsRateTitle(String appName) {
    return 'Calificar $appName';
  }

  @override
  String get settingsRateDesc =>
      '¿Disfrutas la app? Toca una estrella para calificar tu experiencia.';

  @override
  String settingsRateThanks(int stars) {
    return '¡Gracias por calificarnos con $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Un editor JSON móvil limpio y rápido con resaltado de sintaxis, validación y temas personalizables.\n\nVersión $version';
  }

  @override
  String get appearanceSubtitle =>
      'Elige cómo se ve JSON Editor en este dispositivo.';

  @override
  String get appearanceThemeSection => 'TEMA DE LA APP';

  @override
  String get appearanceSystem => 'Sistema';

  @override
  String get appearanceSystemSubtitle =>
      'Igualar la apariencia del dispositivo';

  @override
  String get appearanceDark => 'Oscuro';

  @override
  String get appearanceDarkSubtitle => 'Editor y menús de bajo brillo';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceLightSubtitle => 'Lienzo brillante y alto contraste';

  @override
  String get appearanceEditorSection => 'PREFERENCIAS DEL EDITOR';

  @override
  String get appearanceFontSize => 'Tamaño de fuente';

  @override
  String get appearanceIndentation => 'Sangría';

  @override
  String appearanceSpaces(int count) {
    return '$count espacios';
  }

  @override
  String get appearanceLineNumbers => 'Números de línea';

  @override
  String get appearanceWordWrap => 'Ajuste de línea';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageHeading => 'Elige tu idioma';

  @override
  String get languageSubtitle =>
      'Selecciona tu idioma preferido para JSON Editor.';

  @override
  String get languageSearchHint => 'Buscar idiomas...';

  @override
  String get languageSavedNote =>
      'Tu preferencia de idioma se guarda en este dispositivo.';

  @override
  String get languageNoResults => 'No se encontraron idiomas';

  @override
  String get legalTitle => 'Política de privacidad y Términos';

  @override
  String get legalPrivacyTitle => 'Política de privacidad';

  @override
  String legalPrivacyBody(String appName) {
    return 'Todos los archivos JSON y preferencias se guardan localmente en tu dispositivo. $appName no sube ni comparte tus archivos con terceros.';
  }

  @override
  String get legalTermsTitle => 'Términos y condiciones';

  @override
  String legalTermsBody(String appName) {
    return '$appName se proporciona \"tal cual\" sin garantías de ningún tipo. Mantén siempre copias de seguridad de archivos importantes.';
  }

  @override
  String get subTitle => 'Suscripción / PRO';

  @override
  String get subHeroTitle => 'Desbloquea todo el potencial\nde JSON Editor';

  @override
  String get subHeroSubtitle =>
      'Obtén más control, productividad y herramientas potentes con PRO.';

  @override
  String get subIncludedUpper => 'INCLUIDO EN EL ESPACIO';

  @override
  String get subBenefit1Title => 'Editor de código JSON';

  @override
  String get subBenefit1Subtitle =>
      'Resaltado de sintaxis, números de línea y validación en vivo';

  @override
  String get subBenefit2Title => 'Vista de árbol interactiva';

  @override
  String get subBenefit2Subtitle =>
      'Explora, busca y copia nodos JSON anidados sin esfuerzo';

  @override
  String get subBenefit3Title => 'Validador de sintaxis';

  @override
  String get subBenefit3Subtitle =>
      'Localiza errores con diagnósticos de línea y columna';

  @override
  String get subBillingTitle => 'Facturación no conectada';

  @override
  String get subBillingSubtitle =>
      'Los planes de suscripción y compras aparecerán aquí cuando se configure la facturación en esta versión.';
}
