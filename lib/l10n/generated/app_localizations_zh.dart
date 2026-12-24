// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => '您的 JSON 工作区';

  @override
  String get splashSubtitle => '您的 JSON 工作区';

  @override
  String get commonBack => '返回';

  @override
  String get commonCancel => '取消';

  @override
  String get commonClose => '关闭';

  @override
  String get commonSave => '保存';

  @override
  String get commonSaved => '已保存';

  @override
  String get commonDelete => '删除';

  @override
  String get commonRename => '重命名';

  @override
  String get commonOpen => '打开';

  @override
  String get commonOk => '确定';

  @override
  String get commonNext => '下一步';

  @override
  String get commonSkip => '跳过';

  @override
  String get commonSubmit => '提交';

  @override
  String get commonSearch => '搜索';

  @override
  String get commonShare => '分享';

  @override
  String get commonCopy => '复制';

  @override
  String get commonUndo => '撤销';

  @override
  String get commonRedo => '重做';

  @override
  String get commonFormat => '格式化';

  @override
  String get commonMinify => '压缩';

  @override
  String get commonValidate => '验证';

  @override
  String get commonMoreOptions => '更多选项';

  @override
  String get onboardingTitle1 => 'JSON 编辑，化繁为简。';

  @override
  String get onboardingDesc1 => '简洁强大的工作区，用于创建、编辑和管理您的 JSON 文件。';

  @override
  String get onboardingTitle2 => '编辑所需，一应俱全。';

  @override
  String get onboardingDesc2 => '使用强大的内置工具格式化、验证、美化和压缩 JSON。';

  @override
  String get onboardingTitle3 => '您的文件，您的空间。';

  @override
  String get onboardingDesc3 => '随时导入、整理、保存和访问您的 JSON 文件。';

  @override
  String get onboardingTitle4 => '开始创造精彩。';

  @override
  String get onboardingDesc4 => '流畅 JSON 编辑体验所需的一切，尽在指尖。';

  @override
  String get onboardingGetStarted => '开始使用';

  @override
  String get onboardingChipBeautify => '美化';

  @override
  String get homeCloseSearch => '关闭搜索';

  @override
  String get homeSearchFiles => '搜索文件';

  @override
  String get homeSearchHint => '搜索 JSON 文件...';

  @override
  String get homeWelcomeEyebrow => '欢迎来到\n您的工作区';

  @override
  String get homeWelcomeTitle1 => '让 JSON';

  @override
  String get homeWelcomeTitle2 => '变得简单。';

  @override
  String get homeWelcomeSubtitle => '轻松创建、编辑和探索您的数据。';

  @override
  String get homeGetStarted => '开始使用';

  @override
  String get homeCreateNewFile => '新建文件';

  @override
  String get homeStartFromScratch => '从头开始';

  @override
  String get homeImportFile => '导入文件';

  @override
  String get homeBrowseDeviceStorage => '浏览设备存储';

  @override
  String get homeQuickAccess => '快速访问';

  @override
  String get homeRecentFiles => '最近文件';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count 个文件 · 从上次位置继续';
  }

  @override
  String get homeOpenWithUrl => '通过 URL 打开';

  @override
  String get homeOpenWithUrlSubtitle => '直接从网页链接加载 JSON';

  @override
  String get homeExploreJson => '探索 JSON';

  @override
  String get homeEditor => '编辑器';

  @override
  String get homeTreeView => '树形视图';

  @override
  String get homeNoMatchingFiles => '没有匹配的文件';

  @override
  String get homeTryDifferentFilename => '请尝试其他文件名。';

  @override
  String get navHome => '首页';

  @override
  String get navNew => '新建';

  @override
  String get navFiles => '文件';

  @override
  String get navSettings => '设置';

  @override
  String get dialogSaveNewFile => '保存新文件';

  @override
  String get dialogEnterFileName => '请输入新 JSON 文件的名称。';

  @override
  String get errorEmptyFileName => '请输入文件名。';

  @override
  String get errorNameBeforeJson => '请在 .json 前输入名称。';

  @override
  String get errorFileExists => '同名文件已存在。';

  @override
  String get errorCouldNotReadFile => '无法读取所选文件。';

  @override
  String errorInvalidJsonFile(String message) {
    return '无效的 JSON 文件：$message';
  }

  @override
  String get errorInvalidUtf8 => '所选文件不是有效的 UTF-8 文本。';

  @override
  String errorImportFailed(String error) {
    return '导入文件失败：$error';
  }

  @override
  String get dialogPasteJsonUrl => '粘贴 JSON 文件的直链。';

  @override
  String get errorInvalidUrl => '请输入有效的 http:// 或 https:// URL。';

  @override
  String errorHttpStatus(int code) {
    return '服务器返回 HTTP $code。';
  }

  @override
  String get errorUrlNotJson => '该 URL 未返回有效的 JSON。';

  @override
  String get errorNetwork => '网络错误，请检查连接。';

  @override
  String get errorCouldNotLoadUrl => '无法从此 URL 加载 JSON。';

  @override
  String get filesTitle => '我的文件';

  @override
  String get filesSortTooltip => '排序文件';

  @override
  String get sortRecentlyModified => '最近修改';

  @override
  String get sortRecentlyOpened => '最近打开';

  @override
  String get sortNameAsc => '名称：A–Z';

  @override
  String get sortNameDesc => '名称：Z–A';

  @override
  String get sortOldestFirst => '最早优先';

  @override
  String get sortNewestFirst => '最新优先';

  @override
  String get filesEmptyTitle => '暂无 JSON 文件';

  @override
  String get filesEmptySubtitle => '从首页创建一个新文件。';

  @override
  String get filesNoMatchingSubtitle => '请尝试其他搜索词。';

  @override
  String get filesSectionRecent => '最近文件';

  @override
  String get filesSectionAll => '所有文件';

  @override
  String get filesRenameTitle => '重命名文件';

  @override
  String get filesRenameEmptyError => '文件名不能为空。';

  @override
  String get filesRenameInvalidCharsError => '文件名包含无效字符。';

  @override
  String get filesDeleteTitle => '删除文件';

  @override
  String filesDeleteConfirm(String name) {
    return '确定要删除“$name”吗？';
  }

  @override
  String get editorCodeTab => '代码';

  @override
  String get editorTreeTab => '树形';

  @override
  String get editorFindHint => '在 JSON 中查找...';

  @override
  String editorSearchHits(int count) {
    return '$count 处匹配';
  }

  @override
  String editorUnsaved(int bytes) {
    return '未保存 · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return '草稿 · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return '已保存 · $bytes B';
  }

  @override
  String get editorStructure => '结构';

  @override
  String get editorJsonSource => 'JSON 源码';

  @override
  String get editorRootKeys => '根键';

  @override
  String editorSpacesUpper(int count) {
    return '$count 空格';
  }

  @override
  String editorLineCol(int line, int col) {
    return '行 $line, 列 $col';
  }

  @override
  String editorPath(String path) {
    return '路径：$path';
  }

  @override
  String get editorTreeHint => '点击箭头展开或折叠组。';

  @override
  String get editorTreeSyntaxError => '请在代码视图中修复语法错误以查看树形结构。';

  @override
  String get editorNothingToUndo => '没有可撤销的操作';

  @override
  String get editorNothingToRedo => '没有可重做的操作';

  @override
  String editorFormattedWith(int count) {
    return '已使用 $count 个空格格式化';
  }

  @override
  String get editorFixBeforeFormat => '格式化前请先修复语法错误';

  @override
  String get editorMinified => '已压缩 JSON';

  @override
  String get editorFixBeforeMinify => '压缩前请先修复语法错误';

  @override
  String get editorCopiedJson => 'JSON 已复制到剪贴板';

  @override
  String editorRenamedTo(String name) {
    return '已重命名为 $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return '已将 $name 保存到设备';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return '保存到设备失败：$error';
  }

  @override
  String editorSavedInApp(String name) {
    return '已将 $name 保存到应用';
  }

  @override
  String editorFailedSave(String error) {
    return '保存文件失败：$error';
  }

  @override
  String get editorValidJson => '有效的 JSON';

  @override
  String get editorEmpty => '编辑器为空';

  @override
  String get editorSyntaxError => '发现语法错误';

  @override
  String editorIndentSet(int count) {
    return '缩进已设为 $count 个空格';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '已通过 $dest 分享 $name';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '删除“$name”？';
  }

  @override
  String get editorDeleteConfirmBody => '这将从 JSON Editor 中永久删除该文件。';

  @override
  String get menuMinifyJson => '压缩 JSON';

  @override
  String get menuCopyJson => '复制 JSON';

  @override
  String get menuFormatJson => '格式化 JSON';

  @override
  String get menuValidateJson => '验证 JSON';

  @override
  String get menuShareFile => '分享文件';

  @override
  String get sheetDocumentTools => '文档工具';

  @override
  String get sheetDocumentActions => '文档操作';

  @override
  String get sheetFormatSubtitle => '应用统一缩进';

  @override
  String get sheetMinifySubtitle => '移除空格和换行';

  @override
  String get sheetValidateSubtitle => '检查语法错误';

  @override
  String get sheetCopySubtitle => '复制文本到剪贴板';

  @override
  String get sheetShareSubtitle => '发送 .json 副本';

  @override
  String get sheetSaveJsonUpper => '保存 JSON';

  @override
  String get sheetRenameFileUpper => '重命名文件';

  @override
  String get sheetSaveJson => '保存 JSON';

  @override
  String get sheetRenameJson => '重命名 JSON';

  @override
  String get sheetFileName => '文件名';

  @override
  String get sheetFileNameEmpty => '文件名不能为空。';

  @override
  String get sheetInvalidChars => '避免使用字符：\\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => '存储位置';

  @override
  String get sheetInApp => '应用内';

  @override
  String get sheetInAppSubtitle => '私密保存在 JSON Editor 内。';

  @override
  String get sheetOnDevice => '我的设备';

  @override
  String get sheetOnDeviceSubtitle => '选择手机上的文件夹。';

  @override
  String get sheetShareCopyUpper => '分享副本';

  @override
  String get sheetShareJson => '分享 JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON 文档 · $bytes B';
  }

  @override
  String get treeNoActiveFile => '无活动文件';

  @override
  String get treeNoJsonOpen => '未打开 JSON 文件。';

  @override
  String get treeFileEmpty => '此文件为空。';

  @override
  String get treeExpandAll => '全部展开';

  @override
  String get treeCollapseAll => '全部折叠';

  @override
  String get treeOpenInEditor => '在编辑器中打开';

  @override
  String get treeSearchHint => '搜索键或值…';

  @override
  String get treeCopyNode => '复制节点';

  @override
  String treeCopiedLabel(String label) {
    return '已复制 $label';
  }

  @override
  String get treeCannotBuild => '无法构建树形视图';

  @override
  String get treeNoActiveJsonFile => '无活动 JSON 文件';

  @override
  String get treeUnableToParse => '无法解析 JSON。';

  @override
  String get treeFixInEditor => '在编辑器中修复';

  @override
  String get treeCreateOpenFile => '创建 / 打开文件';

  @override
  String get validateTitle => '验证 JSON';

  @override
  String get validateRevalidate => '重新验证';

  @override
  String get validateValid => '有效的 JSON';

  @override
  String get validateInvalid => '无效的 JSON';

  @override
  String get validateNoFile => '无活动文件';

  @override
  String get validateEmptyDraft => '空草稿';

  @override
  String validatePassed(String name) {
    return '$name 已通过语法验证，无错误。';
  }

  @override
  String get validateErrorFound => '发现语法错误。';

  @override
  String get validateCreatePrompt => '创建或打开一个 JSON 文件以验证。';

  @override
  String get validateAddContentPrompt => '在编辑器中添加 JSON 内容。';

  @override
  String get validateRootType => '根类型';

  @override
  String get validateKeysItems => '键 / 项';

  @override
  String get validateMaxDepth => '最大深度';

  @override
  String get validateFileSize => '文件大小';

  @override
  String validateBytes(int bytes) {
    return '$bytes 字节';
  }

  @override
  String validateLine(int line) {
    return '第 $line 行';
  }

  @override
  String validateCol(int col) {
    return '第 $col 列';
  }

  @override
  String get validateOpenEditor => '打开编辑器';

  @override
  String get validateToastValid => 'JSON 有效。';

  @override
  String get validateToastInvalid => '检测到无效的 JSON。';

  @override
  String get validateToastEmpty => '没有可验证的 JSON 内容。';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsSubscription => '订阅 / PRO';

  @override
  String get settingsSubscriptionSubtitle => '解锁全部功能';

  @override
  String get settingsContactUs => '联系我们';

  @override
  String get settingsShareApp => '分享应用';

  @override
  String get settingsRateUs => '给我们评分';

  @override
  String get settingsLegal => '隐私政策与条款';

  @override
  String get settingsAboutApp => '关于应用';

  @override
  String get settingsContactDesc => '有问题或建议？欢迎随时联系我们。';

  @override
  String get settingsCopyEmail => '复制邮箱';

  @override
  String get settingsEmailCopied => '邮箱已复制到剪贴板';

  @override
  String get settingsLinkCopied => '链接复制成功';

  @override
  String get settingsLinkCopyFailed => '无法复制链接';

  @override
  String get settingsPageLink => '页面链接';

  @override
  String get settingsCopyLink => '复制链接';

  @override
  String settingsRateTitle(String appName) {
    return '评价 $appName';
  }

  @override
  String get settingsRateDesc => '喜欢这款应用吗？轻点星星评分。';

  @override
  String settingsRateThanks(int stars) {
    return '感谢您为我们评分 $stars/5！';
  }

  @override
  String settingsAboutBody(String version) {
    return '简洁快速的移动 JSON 编辑器，支持语法高亮、验证和自定义主题。\n\n版本 $version';
  }

  @override
  String get appearanceSubtitle => '选择 JSON Editor 在此设备上的外观。';

  @override
  String get appearanceThemeSection => '应用主题';

  @override
  String get appearanceSystem => '跟随系统';

  @override
  String get appearanceSystemSubtitle => '匹配设备外观';

  @override
  String get appearanceDark => '深色';

  @override
  String get appearanceDarkSubtitle => '低眩光编辑器与菜单';

  @override
  String get appearanceLight => '浅色';

  @override
  String get appearanceLightSubtitle => '明亮画布与高对比度';

  @override
  String get appearanceEditorSection => '编辑器偏好';

  @override
  String get appearanceFontSize => '字体大小';

  @override
  String get appearanceIndentation => '缩进';

  @override
  String appearanceSpaces(int count) {
    return '$count 空格';
  }

  @override
  String get appearanceLineNumbers => '行号';

  @override
  String get appearanceWordWrap => '自动换行';

  @override
  String get languageTitle => '语言';

  @override
  String get languageHeading => '选择您的语言';

  @override
  String get languageSubtitle => '选择 JSON Editor 的首选语言。';

  @override
  String get languageSearchHint => '搜索语言...';

  @override
  String get languageSavedNote => '您的语言偏好已保存在此设备上。';

  @override
  String get languageNoResults => '未找到语言';

  @override
  String get legalTitle => '隐私政策与条款';

  @override
  String get legalPrivacyTitle => '隐私政策';

  @override
  String legalPrivacyBody(String appName) {
    return '所有 JSON 文件和偏好设置均存储在本地设备。$appName 不会上传或共享您的文件。';
  }

  @override
  String get legalTermsTitle => '条款和条件';

  @override
  String legalTermsBody(String appName) {
    return '$appName 按“原样”提供，不作任何保证。请始终备份重要文件。';
  }

  @override
  String get subTitle => '订阅 / PRO';

  @override
  String get subHeroTitle => '释放 JSON Editor\n的全部潜能';

  @override
  String get subHeroSubtitle => '通过 PRO 获得更多控制权、效率与强大工具。';

  @override
  String get subIncludedUpper => '工作区包含';

  @override
  String get subBenefit1Title => 'JSON 代码编辑器';

  @override
  String get subBenefit1Subtitle => '语法高亮、行号与实时验证';

  @override
  String get subBenefit2Title => '交互式树形视图';

  @override
  String get subBenefit2Subtitle => '轻松探索、搜索和复制嵌套 JSON 节点';

  @override
  String get subBenefit3Title => '语法验证器';

  @override
  String get subBenefit3Subtitle => '通过行列诊断精准定位错误';

  @override
  String get subBillingTitle => '商店计费未连接';

  @override
  String get subBillingSubtitle => '配置应用内计费后，订阅方案将显示在此处。';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => '您的 JSON 工作區';

  @override
  String get splashSubtitle => '您的 JSON 工作區';

  @override
  String get commonBack => '返回';

  @override
  String get commonCancel => '取消';

  @override
  String get commonClose => '關閉';

  @override
  String get commonSave => '儲存';

  @override
  String get commonSaved => '已儲存';

  @override
  String get commonDelete => '刪除';

  @override
  String get commonRename => '重新命名';

  @override
  String get commonOpen => '開啟';

  @override
  String get commonOk => '確定';

  @override
  String get commonNext => '下一步';

  @override
  String get commonSkip => '略過';

  @override
  String get commonSubmit => '提交';

  @override
  String get commonSearch => '搜尋';

  @override
  String get commonShare => '分享';

  @override
  String get commonCopy => '複製';

  @override
  String get commonUndo => '復原';

  @override
  String get commonRedo => '重做';

  @override
  String get commonFormat => '格式化';

  @override
  String get commonMinify => '壓縮';

  @override
  String get commonValidate => '驗證';

  @override
  String get commonMoreOptions => '更多選項';

  @override
  String get onboardingTitle1 => 'JSON 編輯，化繁為簡。';

  @override
  String get onboardingDesc1 => '簡潔強大的工作區，用於建立、編輯及管理您的 JSON 檔案。';

  @override
  String get onboardingTitle2 => '編輯所需，一應俱全。';

  @override
  String get onboardingDesc2 => '使用強大的內建工具格式化、驗證、美化及壓縮 JSON。';

  @override
  String get onboardingTitle3 => '您的檔案，您的空間。';

  @override
  String get onboardingDesc3 => '隨時匯入、整理、儲存及存取您的 JSON 檔案。';

  @override
  String get onboardingTitle4 => '開始創造精彩。';

  @override
  String get onboardingDesc4 => '流暢 JSON 編輯體驗所需的一切，盡在指尖。';

  @override
  String get onboardingGetStarted => '開始使用';

  @override
  String get onboardingChipBeautify => '美化';

  @override
  String get homeCloseSearch => '關閉搜尋';

  @override
  String get homeSearchFiles => '搜尋檔案';

  @override
  String get homeSearchHint => '搜尋 JSON 檔案...';

  @override
  String get homeWelcomeEyebrow => '歡迎來到\n您的工作區';

  @override
  String get homeWelcomeTitle1 => '讓 JSON';

  @override
  String get homeWelcomeTitle2 => '變得簡單。';

  @override
  String get homeWelcomeSubtitle => '輕鬆建立、編輯及探索您的資料。';

  @override
  String get homeGetStarted => '開始使用';

  @override
  String get homeCreateNewFile => '新增檔案';

  @override
  String get homeStartFromScratch => '從頭開始';

  @override
  String get homeImportFile => '匯入檔案';

  @override
  String get homeBrowseDeviceStorage => '瀏覽裝置儲存空間';

  @override
  String get homeQuickAccess => '快速存取';

  @override
  String get homeRecentFiles => '最近檔案';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count 個檔案 · 從上次位置繼續';
  }

  @override
  String get homeOpenWithUrl => '透過 URL 開啟';

  @override
  String get homeOpenWithUrlSubtitle => '直接從網頁連結載入 JSON';

  @override
  String get homeExploreJson => '探索 JSON';

  @override
  String get homeEditor => '編輯器';

  @override
  String get homeTreeView => '樹狀檢視';

  @override
  String get homeNoMatchingFiles => '沒有符合的檔案';

  @override
  String get homeTryDifferentFilename => '請嘗試其他檔案名稱。';

  @override
  String get navHome => '首頁';

  @override
  String get navNew => '新增';

  @override
  String get navFiles => '檔案';

  @override
  String get navSettings => '設定';

  @override
  String get dialogSaveNewFile => '儲存新檔案';

  @override
  String get dialogEnterFileName => '請輸入新 JSON 檔案的名稱。';

  @override
  String get errorEmptyFileName => '請輸入檔案名稱。';

  @override
  String get errorNameBeforeJson => '請在 .json 前輸入名稱。';

  @override
  String get errorFileExists => '同名檔案已存在。';

  @override
  String get errorCouldNotReadFile => '無法讀取所選檔案。';

  @override
  String errorInvalidJsonFile(String message) {
    return '無效的 JSON 檔案：$message';
  }

  @override
  String get errorInvalidUtf8 => '所選檔案不是有效的 UTF-8 文字。';

  @override
  String errorImportFailed(String error) {
    return '匯入檔案失敗：$error';
  }

  @override
  String get dialogPasteJsonUrl => '貼上 JSON 檔案的直連網址。';

  @override
  String get errorInvalidUrl => '請輸入有效的 http:// 或 https:// URL。';

  @override
  String errorHttpStatus(int code) {
    return '伺服器傳回 HTTP $code。';
  }

  @override
  String get errorUrlNotJson => '該 URL 未傳回有效的 JSON。';

  @override
  String get errorNetwork => '網路錯誤，請檢查連線。';

  @override
  String get errorCouldNotLoadUrl => '無法從此 URL 載入 JSON。';

  @override
  String get filesTitle => '我的檔案';

  @override
  String get filesSortTooltip => '排序檔案';

  @override
  String get sortRecentlyModified => '最近修改';

  @override
  String get sortRecentlyOpened => '最近開啟';

  @override
  String get sortNameAsc => '名稱：A–Z';

  @override
  String get sortNameDesc => '名稱：Z–A';

  @override
  String get sortOldestFirst => '最舊優先';

  @override
  String get sortNewestFirst => '最新優先';

  @override
  String get filesEmptyTitle => '尚無 JSON 檔案';

  @override
  String get filesEmptySubtitle => '從首頁建立新檔案。';

  @override
  String get filesNoMatchingSubtitle => '請嘗試其他搜尋詞。';

  @override
  String get filesSectionRecent => '最近檔案';

  @override
  String get filesSectionAll => '所有檔案';

  @override
  String get filesRenameTitle => '重新命名檔案';

  @override
  String get filesRenameEmptyError => '檔案名稱不能為空。';

  @override
  String get filesRenameInvalidCharsError => '檔案名稱包含無效字元。';

  @override
  String get filesDeleteTitle => '刪除檔案';

  @override
  String filesDeleteConfirm(String name) {
    return '確定要刪除「$name」嗎？';
  }

  @override
  String get editorCodeTab => '程式碼';

  @override
  String get editorTreeTab => '樹狀';

  @override
  String get editorFindHint => '在 JSON 中尋找...';

  @override
  String editorSearchHits(int count) {
    return '$count 處符合';
  }

  @override
  String editorUnsaved(int bytes) {
    return '未儲存 · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return '草稿 · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return '已儲存 · $bytes B';
  }

  @override
  String get editorStructure => '結構';

  @override
  String get editorJsonSource => 'JSON 原始碼';

  @override
  String get editorRootKeys => '根鍵';

  @override
  String editorSpacesUpper(int count) {
    return '$count 空格';
  }

  @override
  String editorLineCol(int line, int col) {
    return '行 $line, 列 $col';
  }

  @override
  String editorPath(String path) {
    return '路徑：$path';
  }

  @override
  String get editorTreeHint => '點選箭頭展開或收合群組。';

  @override
  String get editorTreeSyntaxError => '請在程式碼檢視中修正語法錯誤以檢視樹狀結構。';

  @override
  String get editorNothingToUndo => '沒有可復原的操作';

  @override
  String get editorNothingToRedo => '沒有可重做的操作';

  @override
  String editorFormattedWith(int count) {
    return '已使用 $count 個空格格式化';
  }

  @override
  String get editorFixBeforeFormat => '格式化前請先修正語法錯誤';

  @override
  String get editorMinified => '已壓縮 JSON';

  @override
  String get editorFixBeforeMinify => '壓縮前請先修正語法錯誤';

  @override
  String get editorCopiedJson => 'JSON 已複製到剪貼簿';

  @override
  String editorRenamedTo(String name) {
    return '已重新命名為 $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return '已將 $name 儲存到裝置';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return '儲存到裝置失敗：$error';
  }

  @override
  String editorSavedInApp(String name) {
    return '已將 $name 儲存到應用程式';
  }

  @override
  String editorFailedSave(String error) {
    return '儲存檔案失敗：$error';
  }

  @override
  String get editorValidJson => '有效的 JSON';

  @override
  String get editorEmpty => '編輯器為空';

  @override
  String get editorSyntaxError => '發現語法錯誤';

  @override
  String editorIndentSet(int count) {
    return '縮排已設為 $count 個空格';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '已透過 $dest 分享 $name';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '刪除「$name」？';
  }

  @override
  String get editorDeleteConfirmBody => '這將從 JSON Editor 中永久刪除該檔案。';

  @override
  String get menuMinifyJson => '壓縮 JSON';

  @override
  String get menuCopyJson => '複製 JSON';

  @override
  String get menuFormatJson => '格式化 JSON';

  @override
  String get menuValidateJson => '驗證 JSON';

  @override
  String get menuShareFile => '分享檔案';

  @override
  String get sheetDocumentTools => '文件工具';

  @override
  String get sheetDocumentActions => '文件操作';

  @override
  String get sheetFormatSubtitle => '套用統一縮排';

  @override
  String get sheetMinifySubtitle => '移除空格與換行';

  @override
  String get sheetValidateSubtitle => '檢查語法錯誤';

  @override
  String get sheetCopySubtitle => '複製文字到剪貼簿';

  @override
  String get sheetShareSubtitle => '傳送 .json 副本';

  @override
  String get sheetSaveJsonUpper => '儲存 JSON';

  @override
  String get sheetRenameFileUpper => '重新命名檔案';

  @override
  String get sheetSaveJson => '儲存 JSON';

  @override
  String get sheetRenameJson => '重新命名 JSON';

  @override
  String get sheetFileName => '檔案名稱';

  @override
  String get sheetFileNameEmpty => '檔案名稱不能為空。';

  @override
  String get sheetInvalidChars => '避免使用字元：\\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => '儲存位置';

  @override
  String get sheetInApp => '應用程式內';

  @override
  String get sheetInAppSubtitle => '私密儲存在 JSON Editor 內。';

  @override
  String get sheetOnDevice => '我的裝置';

  @override
  String get sheetOnDeviceSubtitle => '選擇手機上的資料夾。';

  @override
  String get sheetShareCopyUpper => '分享副本';

  @override
  String get sheetShareJson => '分享 JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON 文件 · $bytes B';
  }

  @override
  String get treeNoActiveFile => '無使用中檔案';

  @override
  String get treeNoJsonOpen => '未開啟 JSON 檔案。';

  @override
  String get treeFileEmpty => '此檔案為空。';

  @override
  String get treeExpandAll => '全部展開';

  @override
  String get treeCollapseAll => '全部收合';

  @override
  String get treeOpenInEditor => '在編輯器中開啟';

  @override
  String get treeSearchHint => '搜尋鍵或值…';

  @override
  String get treeCopyNode => '複製節點';

  @override
  String treeCopiedLabel(String label) {
    return '已複製 $label';
  }

  @override
  String get treeCannotBuild => '無法建立樹狀檢視';

  @override
  String get treeNoActiveJsonFile => '無使用中 JSON 檔案';

  @override
  String get treeUnableToParse => '無法解析 JSON。';

  @override
  String get treeFixInEditor => '在編輯器中修正';

  @override
  String get treeCreateOpenFile => '建立 / 開啟檔案';

  @override
  String get validateTitle => '驗證 JSON';

  @override
  String get validateRevalidate => '重新驗證';

  @override
  String get validateValid => '有效的 JSON';

  @override
  String get validateInvalid => '無效的 JSON';

  @override
  String get validateNoFile => '無使用中檔案';

  @override
  String get validateEmptyDraft => '空草稿';

  @override
  String validatePassed(String name) {
    return '$name 已通過語法驗證，無錯誤。';
  }

  @override
  String get validateErrorFound => '發現語法錯誤。';

  @override
  String get validateCreatePrompt => '建立或開啟一個 JSON 檔案以驗證。';

  @override
  String get validateAddContentPrompt => '在編輯器中新增 JSON 內容。';

  @override
  String get validateRootType => '根類型';

  @override
  String get validateKeysItems => '鍵 / 項目';

  @override
  String get validateMaxDepth => '最大深度';

  @override
  String get validateFileSize => '檔案大小';

  @override
  String validateBytes(int bytes) {
    return '$bytes 位元組';
  }

  @override
  String validateLine(int line) {
    return '第 $line 行';
  }

  @override
  String validateCol(int col) {
    return '第 $col 列';
  }

  @override
  String get validateOpenEditor => '開啟編輯器';

  @override
  String get validateToastValid => 'JSON 有效。';

  @override
  String get validateToastInvalid => '偵測到無效的 JSON。';

  @override
  String get validateToastEmpty => '沒有可驗證的 JSON 內容。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsAppearance => '外觀';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsSubscription => '訂閱 / PRO';

  @override
  String get settingsSubscriptionSubtitle => '解鎖全部功能';

  @override
  String get settingsContactUs => '聯絡我們';

  @override
  String get settingsShareApp => '分享應用程式';

  @override
  String get settingsRateUs => '給我們評分';

  @override
  String get settingsLegal => '隱私權政策與條款';

  @override
  String get settingsAboutApp => '關於應用程式';

  @override
  String get settingsContactDesc => '有問題或建議嗎？歡迎隨時聯絡我們。';

  @override
  String get settingsCopyEmail => '複製電子郵件';

  @override
  String get settingsEmailCopied => '電子郵件已複製到剪貼簿';

  @override
  String get settingsLinkCopied => '連結複製成功';

  @override
  String get settingsLinkCopyFailed => '無法複製連結';

  @override
  String get settingsPageLink => '頁面連結';

  @override
  String get settingsCopyLink => '複製連結';

  @override
  String settingsRateTitle(String appName) {
    return '評價 $appName';
  }

  @override
  String get settingsRateDesc => '喜歡這款應用程式嗎？點選星星評分。';

  @override
  String settingsRateThanks(int stars) {
    return '感謝您為我們評分 $stars/5！';
  }

  @override
  String settingsAboutBody(String version) {
    return '簡潔快速的行動 JSON 編輯器，支援語法突顯、驗證及自訂主題。\n\n版本 $version';
  }

  @override
  String get appearanceSubtitle => '選擇 JSON Editor 在此裝置上的外觀。';

  @override
  String get appearanceThemeSection => '應用程式主題';

  @override
  String get appearanceSystem => '跟隨系統';

  @override
  String get appearanceSystemSubtitle => '符合裝置外觀';

  @override
  String get appearanceDark => '深色';

  @override
  String get appearanceDarkSubtitle => '低眩光編輯器與選單';

  @override
  String get appearanceLight => '淺色';

  @override
  String get appearanceLightSubtitle => '明亮畫布與高對比度';

  @override
  String get appearanceEditorSection => '編輯器偏好設定';

  @override
  String get appearanceFontSize => '字體大小';

  @override
  String get appearanceIndentation => '縮排';

  @override
  String appearanceSpaces(int count) {
    return '$count 空格';
  }

  @override
  String get appearanceLineNumbers => '行號';

  @override
  String get appearanceWordWrap => '自動換行';

  @override
  String get languageTitle => '語言';

  @override
  String get languageHeading => '選擇您的語言';

  @override
  String get languageSubtitle => '選擇 JSON Editor 的偏好語言。';

  @override
  String get languageSearchHint => '搜尋語言...';

  @override
  String get languageSavedNote => '您的語言偏好已儲存在此裝置上。';

  @override
  String get languageNoResults => '找不到語言';

  @override
  String get legalTitle => '隱私權政策與條款';

  @override
  String get legalPrivacyTitle => '隱私權政策';

  @override
  String legalPrivacyBody(String appName) {
    return '所有 JSON 檔案與偏好設定皆儲存在本機裝置。$appName 不會上傳或分享您的檔案。';
  }

  @override
  String get legalTermsTitle => '條款與條件';

  @override
  String legalTermsBody(String appName) {
    return '$appName 按「原樣」提供，不作任何保證。請務必備份重要檔案。';
  }

  @override
  String get subTitle => '訂閱 / PRO';

  @override
  String get subHeroTitle => '釋放 JSON Editor\n的全部潛能';

  @override
  String get subHeroSubtitle => '透過 PRO 獲得更多控制權、效率與強大工具。';

  @override
  String get subIncludedUpper => '工作區包含';

  @override
  String get subBenefit1Title => 'JSON 程式碼編輯器';

  @override
  String get subBenefit1Subtitle => '語法突顯、行號與即時驗證';

  @override
  String get subBenefit2Title => '互動式樹狀檢視';

  @override
  String get subBenefit2Subtitle => '輕鬆探索、搜尋及複製巢狀 JSON 節點';

  @override
  String get subBenefit3Title => '語法驗證器';

  @override
  String get subBenefit3Subtitle => '透過行列診斷精準定位錯誤';

  @override
  String get subBillingTitle => '商店計費未連線';

  @override
  String get subBillingSubtitle => '設定應用程式內計費後，訂閱方案將顯示於此。';
}
