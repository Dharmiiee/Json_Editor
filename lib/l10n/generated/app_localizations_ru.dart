// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Ваше рабочее пространство JSON';

  @override
  String get splashSubtitle => 'Ваше рабочее пространство JSON';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonSaved => 'Сохранено';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonRename => 'Переименовать';

  @override
  String get commonOpen => 'Открыть';

  @override
  String get commonOk => 'ОК';

  @override
  String get commonNext => 'Далее';

  @override
  String get commonSkip => 'Пропустить';

  @override
  String get commonSubmit => 'Отправить';

  @override
  String get commonSearch => 'Поиск';

  @override
  String get commonShare => 'Поделиться';

  @override
  String get commonCopy => 'Копировать';

  @override
  String get commonUndo => 'Отменить';

  @override
  String get commonRedo => 'Повторить';

  @override
  String get commonFormat => 'Форматировать';

  @override
  String get commonMinify => 'Минифицировать';

  @override
  String get commonValidate => 'Проверить';

  @override
  String get commonMoreOptions => 'Ещё';

  @override
  String get onboardingTitle1 => 'Редактирование JSON — просто.';

  @override
  String get onboardingDesc1 =>
      'Чистое и мощное пространство для создания, редактирования и управления файлами JSON.';

  @override
  String get onboardingTitle2 => 'Всё для редактирования.';

  @override
  String get onboardingDesc2 =>
      'Форматируйте, проверяйте и минифицируйте JSON встроенными инструментами.';

  @override
  String get onboardingTitle3 => 'Ваши файлы, ваше пространство.';

  @override
  String get onboardingDesc3 =>
      'Импортируйте, организуйте и сохраняйте файлы JSON в любое время.';

  @override
  String get onboardingTitle4 => 'Начните создавать.';

  @override
  String get onboardingDesc4 =>
      'Всё необходимое для удобной работы с JSON под рукой.';

  @override
  String get onboardingGetStarted => 'Начать';

  @override
  String get onboardingChipBeautify => 'Украсить';

  @override
  String get homeCloseSearch => 'Закрыть поиск';

  @override
  String get homeSearchFiles => 'Поиск файлов';

  @override
  String get homeSearchHint => 'Поиск JSON-файлов...';

  @override
  String get homeWelcomeEyebrow => 'ДОБРО ПОЖАЛОВАТЬ В\nВАШЕ ПРОСТРАНСТВО';

  @override
  String get homeWelcomeTitle1 => 'Сделайте JSON';

  @override
  String get homeWelcomeTitle2 => 'простым.';

  @override
  String get homeWelcomeSubtitle =>
      'Создавайте, редактируйте и изучайте данные легко.';

  @override
  String get homeGetStarted => 'Начать';

  @override
  String get homeCreateNewFile => 'Создать файл';

  @override
  String get homeStartFromScratch => 'Начать с нуля';

  @override
  String get homeImportFile => 'Импорт файла';

  @override
  String get homeBrowseDeviceStorage => 'Выбрать на устройстве';

  @override
  String get homeQuickAccess => 'Быстрый доступ';

  @override
  String get homeRecentFiles => 'Недавние файлы';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count файл(ов) · Продолжить работу';
  }

  @override
  String get homeOpenWithUrl => 'Открыть по URL';

  @override
  String get homeOpenWithUrlSubtitle => 'Загрузить JSON напрямую по ссылке';

  @override
  String get homeExploreJson => 'Обзор JSON';

  @override
  String get homeEditor => 'Редактор';

  @override
  String get homeTreeView => 'Дерево';

  @override
  String get homeNoMatchingFiles => 'Файлы не найдены';

  @override
  String get homeTryDifferentFilename => 'Попробуйте другое имя файла.';

  @override
  String get navHome => 'Главная';

  @override
  String get navNew => 'Новый';

  @override
  String get navFiles => 'Файлы';

  @override
  String get navSettings => 'Настройки';

  @override
  String get dialogSaveNewFile => 'Сохранить новый файл';

  @override
  String get dialogEnterFileName => 'Введите имя для нового файла JSON.';

  @override
  String get errorEmptyFileName => 'Введите имя файла.';

  @override
  String get errorNameBeforeJson => 'Введите имя перед .json.';

  @override
  String get errorFileExists => 'Файл с таким именем уже существует.';

  @override
  String get errorCouldNotReadFile => 'Не удалось прочитать выбранный файл.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Неверный JSON-файл: $message';
  }

  @override
  String get errorInvalidUtf8 => 'Файл не является корректным текстом UTF-8.';

  @override
  String errorImportFailed(String error) {
    return 'Ошибка импорта: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'Вставьте прямую ссылку на JSON-файл.';

  @override
  String get errorInvalidUrl => 'Введите корректный http:// или https:// URL.';

  @override
  String errorHttpStatus(int code) {
    return 'Сервер вернул HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'URL не вернул корректный JSON.';

  @override
  String get errorNetwork => 'Ошибка сети. Проверьте подключение.';

  @override
  String get errorCouldNotLoadUrl => 'Не удалось загрузить JSON по этому URL.';

  @override
  String get filesTitle => 'Мои файлы';

  @override
  String get filesSortTooltip => 'Сортировка файлов';

  @override
  String get sortRecentlyModified => 'Недавно изменённые';

  @override
  String get sortRecentlyOpened => 'Недавно открытые';

  @override
  String get sortNameAsc => 'Имя: А–Я';

  @override
  String get sortNameDesc => 'Имя: Я–А';

  @override
  String get sortOldestFirst => 'Сначала старые';

  @override
  String get sortNewestFirst => 'Сначала новые';

  @override
  String get filesEmptyTitle => 'JSON-файлов пока нет';

  @override
  String get filesEmptySubtitle => 'Создайте новый файл на главном экране.';

  @override
  String get filesNoMatchingSubtitle => 'Попробуйте другой запрос.';

  @override
  String get filesSectionRecent => 'НЕДАВНИЕ ФАЙЛЫ';

  @override
  String get filesSectionAll => 'ВСЕ ФАЙЛЫ';

  @override
  String get filesRenameTitle => 'Переименовать файл';

  @override
  String get filesRenameEmptyError => 'Имя файла не может быть пустым.';

  @override
  String get filesRenameInvalidCharsError =>
      'Недопустимые символы в имени файла.';

  @override
  String get filesDeleteTitle => 'Удалить файл';

  @override
  String filesDeleteConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get editorCodeTab => 'Код';

  @override
  String get editorTreeTab => 'Дерево';

  @override
  String get editorFindHint => 'Найти в JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count совп.';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Не сохр. · $bytes Б';
  }

  @override
  String editorDraft(int bytes) {
    return 'Черновик · $bytes Б';
  }

  @override
  String editorSaved(int bytes) {
    return 'Сохр. · $bytes Б';
  }

  @override
  String get editorStructure => 'СТРУКТУРА';

  @override
  String get editorJsonSource => 'ИСХОДНИК JSON';

  @override
  String get editorRootKeys => 'КОРНЕВЫЕ КЛЮЧИ';

  @override
  String editorSpacesUpper(int count) {
    return '$count ПРОБ.';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Стр $line, Кол $col';
  }

  @override
  String editorPath(String path) {
    return 'Путь: $path';
  }

  @override
  String get editorTreeHint =>
      'Нажмите на стрелку, чтобы развернуть или свернуть.';

  @override
  String get editorTreeSyntaxError => 'Исправьте ошибки синтаксиса в коде.';

  @override
  String get editorNothingToUndo => 'Нечего отменять';

  @override
  String get editorNothingToRedo => 'Нечего повторять';

  @override
  String editorFormattedWith(int count) {
    return 'Отформатировано ($count проб.)';
  }

  @override
  String get editorFixBeforeFormat => 'Исправьте ошибки перед форматированием';

  @override
  String get editorMinified => 'JSON минифицирован';

  @override
  String get editorFixBeforeMinify => 'Исправьте ошибки перед минификацией';

  @override
  String get editorCopiedJson => 'JSON скопирован в буфер обмена';

  @override
  String editorRenamedTo(String name) {
    return 'Переименовано в $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name сохранён на устройство';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Ошибка сохранения: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name сохранён в приложении';
  }

  @override
  String editorFailedSave(String error) {
    return 'Ошибка сохранения файла: $error';
  }

  @override
  String get editorValidJson => 'Корректный JSON';

  @override
  String get editorEmpty => 'Редактор пуст';

  @override
  String get editorSyntaxError => 'Найдена ошибка синтаксиса';

  @override
  String editorIndentSet(int count) {
    return 'Отступ: $count пробела(ов)';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$name отправлен через $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get editorDeleteConfirmBody => 'Файл будет безвозвратно удалён.';

  @override
  String get menuMinifyJson => 'Минифицировать JSON';

  @override
  String get menuCopyJson => 'Копировать JSON';

  @override
  String get menuFormatJson => 'Форматировать JSON';

  @override
  String get menuValidateJson => 'Проверить JSON';

  @override
  String get menuShareFile => 'Поделиться файлом';

  @override
  String get sheetDocumentTools => 'ИНСТРУМЕНТЫ';

  @override
  String get sheetDocumentActions => 'Действия с документом';

  @override
  String get sheetFormatSubtitle => 'Применить единый отступ';

  @override
  String get sheetMinifySubtitle => 'Удалить пробелы и переносы строк';

  @override
  String get sheetValidateSubtitle => 'Проверить синтаксические ошибки';

  @override
  String get sheetCopySubtitle => 'Скопировать текст в буфер';

  @override
  String get sheetShareSubtitle => 'Отправить копию .json';

  @override
  String get sheetSaveJsonUpper => 'СОХРАНИТЬ JSON';

  @override
  String get sheetRenameFileUpper => 'ПЕРЕИМЕНОВАТЬ';

  @override
  String get sheetSaveJson => 'Сохранить JSON';

  @override
  String get sheetRenameJson => 'Переименовать JSON';

  @override
  String get sheetFileName => 'Имя файла';

  @override
  String get sheetFileNameEmpty => 'Имя файла не может быть пустым.';

  @override
  String get sheetInvalidChars => 'Избегайте символов: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Место сохранения';

  @override
  String get sheetInApp => 'В приложении';

  @override
  String get sheetInAppSubtitle => 'Сохранить приватно в JSON Editor.';

  @override
  String get sheetOnDevice => 'На устройстве';

  @override
  String get sheetOnDeviceSubtitle => 'Выбрать папку на телефоне.';

  @override
  String get sheetShareCopyUpper => 'ПОДЕЛИТЬСЯ КОПИЕЙ';

  @override
  String get sheetShareJson => 'Поделиться JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON-документ · $bytes Б';
  }

  @override
  String get treeNoActiveFile => 'Нет активного файла';

  @override
  String get treeNoJsonOpen => 'Файл JSON не открыт.';

  @override
  String get treeFileEmpty => 'Этот файл пуст.';

  @override
  String get treeExpandAll => 'Развернуть всё';

  @override
  String get treeCollapseAll => 'Свернуть всё';

  @override
  String get treeOpenInEditor => 'Открыть в редакторе';

  @override
  String get treeSearchHint => 'Поиск ключей или значений…';

  @override
  String get treeCopyNode => 'Копировать узел';

  @override
  String treeCopiedLabel(String label) {
    return 'Скопировано: $label';
  }

  @override
  String get treeCannotBuild => 'Не удалось построить дерево';

  @override
  String get treeNoActiveJsonFile => 'Нет активного JSON-файла';

  @override
  String get treeUnableToParse => 'Не удалось разобрать JSON.';

  @override
  String get treeFixInEditor => 'Исправить в редакторе';

  @override
  String get treeCreateOpenFile => 'Создать / Открыть файл';

  @override
  String get validateTitle => 'Проверка JSON';

  @override
  String get validateRevalidate => 'Перепроверить';

  @override
  String get validateValid => 'Корректный JSON';

  @override
  String get validateInvalid => 'Неверный JSON';

  @override
  String get validateNoFile => 'Нет активного файла';

  @override
  String get validateEmptyDraft => 'Пустой черновик';

  @override
  String validatePassed(String name) {
    return '$name прошёл проверку без ошибок.';
  }

  @override
  String get validateErrorFound => 'Найдена синтаксическая ошибка.';

  @override
  String get validateCreatePrompt => 'Создайте или откройте файл JSON.';

  @override
  String get validateAddContentPrompt => 'Добавьте JSON в редакторе.';

  @override
  String get validateRootType => 'Корневой тип';

  @override
  String get validateKeysItems => 'Ключи / Элементы';

  @override
  String get validateMaxDepth => 'Макс. глубина';

  @override
  String get validateFileSize => 'Размер файла';

  @override
  String validateBytes(int bytes) {
    return '$bytes байт';
  }

  @override
  String validateLine(int line) {
    return 'Строка $line';
  }

  @override
  String validateCol(int col) {
    return 'Колонка $col';
  }

  @override
  String get validateOpenEditor => 'Открыть редактор';

  @override
  String get validateToastValid => 'JSON корректен.';

  @override
  String get validateToastInvalid => 'Обнаружен неверный JSON.';

  @override
  String get validateToastEmpty => 'Нет JSON для проверки.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsAppearance => 'Внешний вид';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsSubscription => 'Подписка / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Открыть все функции';

  @override
  String get settingsContactUs => 'Связаться с нами';

  @override
  String get settingsShareApp => 'Поделиться приложением';

  @override
  String get settingsRateUs => 'Оценить нас';

  @override
  String get settingsLegal => 'Конфиденциальность и условия';

  @override
  String get settingsAboutApp => 'О приложении';

  @override
  String get settingsContactDesc =>
      'Есть вопросы или предложения? Напишите нам.';

  @override
  String get settingsCopyEmail => 'Копировать email';

  @override
  String get settingsEmailCopied => 'Email скопирован';

  @override
  String get settingsLinkCopied => 'Ссылка скопирована';

  @override
  String get settingsLinkCopyFailed => 'Не удалось скопировать ссылку';

  @override
  String get settingsPageLink => 'Ссылка на страницу';

  @override
  String get settingsCopyLink => 'Копировать ссылку';

  @override
  String settingsRateTitle(String appName) {
    return 'Оценить $appName';
  }

  @override
  String get settingsRateDesc => 'Нравится приложение? Нажмите на звезду.';

  @override
  String settingsRateThanks(int stars) {
    return 'Спасибо за оценку $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Быстрый мобильный JSON-редактор с подсветкой синтаксиса, проверкой и темами.\n\nВерсия $version';
  }

  @override
  String get appearanceSubtitle => 'Выберите внешний вид JSON Editor.';

  @override
  String get appearanceThemeSection => 'ТЕМА ПРИЛОЖЕНИЯ';

  @override
  String get appearanceSystem => 'Системная';

  @override
  String get appearanceSystemSubtitle => 'Как на устройстве';

  @override
  String get appearanceDark => 'Тёмная';

  @override
  String get appearanceDarkSubtitle => 'Комфортный тёмный редактор';

  @override
  String get appearanceLight => 'Светлая';

  @override
  String get appearanceLightSubtitle => 'Светлый фон и высокий контраст';

  @override
  String get appearanceEditorSection => 'НАСТРОЙКИ РЕДАКТОРА';

  @override
  String get appearanceFontSize => 'Размер шрифта';

  @override
  String get appearanceIndentation => 'Отступ';

  @override
  String appearanceSpaces(int count) {
    return '$count проб.';
  }

  @override
  String get appearanceLineNumbers => 'Номера строк';

  @override
  String get appearanceWordWrap => 'Перенос строк';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageHeading => 'Выберите язык';

  @override
  String get languageSubtitle =>
      'Выберите предпочитаемый язык для JSON Editor.';

  @override
  String get languageSearchHint => 'Поиск языков...';

  @override
  String get languageSavedNote => 'Выбранный язык сохраняется на устройстве.';

  @override
  String get languageNoResults => 'Языки не найдены';

  @override
  String get legalTitle => 'Конфиденциальность и условия';

  @override
  String get legalPrivacyTitle => 'Политика конфиденциальности';

  @override
  String legalPrivacyBody(String appName) {
    return 'Все файлы хранятся локально. $appName не передаёт ваши файлы третьим лицам.';
  }

  @override
  String get legalTermsTitle => 'Условия использования';

  @override
  String legalTermsBody(String appName) {
    return '$appName предоставляется «как есть» без гарантий. Делайте резервные копии.';
  }

  @override
  String get subTitle => 'Подписка / PRO';

  @override
  String get subHeroTitle => 'Раскройте весь\nпотенциал JSON Editor';

  @override
  String get subHeroSubtitle =>
      'Больше контроля, продуктивности и инструментов с PRO.';

  @override
  String get subIncludedUpper => 'ВКЛЮЧЕНО';

  @override
  String get subBenefit1Title => 'Редактор кода JSON';

  @override
  String get subBenefit1Subtitle =>
      'Подсветка синтаксиса, номера строк и проверка';

  @override
  String get subBenefit2Title => 'Интерактивное дерево';

  @override
  String get subBenefit2Subtitle =>
      'Удобный просмотр, поиск и копирование узлов';

  @override
  String get subBenefit3Title => 'Валидатор синтаксиса';

  @override
  String get subBenefit3Subtitle => 'Точное указание строки и колонки ошибки';

  @override
  String get subBillingTitle => 'Биллинг не подключён';

  @override
  String get subBillingSubtitle =>
      'Планы подписки появятся после настройки оплаты.';
}
