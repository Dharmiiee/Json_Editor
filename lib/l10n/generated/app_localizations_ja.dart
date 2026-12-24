// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'あなたのJSONワークスペース';

  @override
  String get splashSubtitle => 'あなたのJSONワークスペース';

  @override
  String get commonBack => '戻る';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonSave => '保存';

  @override
  String get commonSaved => '保存済み';

  @override
  String get commonDelete => '削除';

  @override
  String get commonRename => '名前変更';

  @override
  String get commonOpen => '開く';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => '次へ';

  @override
  String get commonSkip => 'スキップ';

  @override
  String get commonSubmit => '送信';

  @override
  String get commonSearch => '検索';

  @override
  String get commonShare => '共有';

  @override
  String get commonCopy => 'コピー';

  @override
  String get commonUndo => '元に戻す';

  @override
  String get commonRedo => 'やり直す';

  @override
  String get commonFormat => '整形';

  @override
  String get commonMinify => '圧縮';

  @override
  String get commonValidate => '検証';

  @override
  String get commonMoreOptions => 'その他のオプション';

  @override
  String get onboardingTitle1 => 'JSON編集をもっとシンプルに。';

  @override
  String get onboardingDesc1 => 'JSONファイルを作成・編集・管理するためのシンプルで強力なワークスペース。';

  @override
  String get onboardingTitle2 => '必要な編集ツールをすべて。';

  @override
  String get onboardingDesc2 => '内蔵ツールでJSONの整形・検証・圧縮を簡単に行えます。';

  @override
  String get onboardingTitle3 => 'あなたのファイル、あなたの空間。';

  @override
  String get onboardingDesc3 => 'いつでもJSONファイルのインポート・整理・保存・アクセスができます。';

  @override
  String get onboardingTitle4 => 'さあ、始めましょう。';

  @override
  String get onboardingDesc4 => '快適なJSON編集に必要なすべてがここに。';

  @override
  String get onboardingGetStarted => '始める';

  @override
  String get onboardingChipBeautify => '整形';

  @override
  String get homeCloseSearch => '検索を閉じる';

  @override
  String get homeSearchFiles => 'ファイルを検索';

  @override
  String get homeSearchHint => 'JSONファイルを検索...';

  @override
  String get homeWelcomeEyebrow => 'ワークスペースへ\nようこそ';

  @override
  String get homeWelcomeTitle1 => 'JSONを';

  @override
  String get homeWelcomeTitle2 => 'もっと簡単に。';

  @override
  String get homeWelcomeSubtitle => 'データを手軽に作成・編集・閲覧できます。';

  @override
  String get homeGetStarted => '始める';

  @override
  String get homeCreateNewFile => '新規ファイル作成';

  @override
  String get homeStartFromScratch => 'ゼロから作成';

  @override
  String get homeImportFile => 'インポート';

  @override
  String get homeBrowseDeviceStorage => '端末から選択';

  @override
  String get homeQuickAccess => 'クイックアクセス';

  @override
  String get homeRecentFiles => '最近のファイル';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count 件のファイル · 続きから開く';
  }

  @override
  String get homeOpenWithUrl => 'URLから開く';

  @override
  String get homeOpenWithUrlSubtitle => 'WebリンクからJSONを直接読み込む';

  @override
  String get homeExploreJson => 'JSONを探索';

  @override
  String get homeEditor => 'エディタ';

  @override
  String get homeTreeView => 'ツリー表示';

  @override
  String get homeNoMatchingFiles => '一致するファイルがありません';

  @override
  String get homeTryDifferentFilename => '別のファイル名を試してください。';

  @override
  String get navHome => 'ホーム';

  @override
  String get navNew => '新規';

  @override
  String get navFiles => 'ファイル';

  @override
  String get navSettings => '設定';

  @override
  String get dialogSaveNewFile => '新規ファイルを保存';

  @override
  String get dialogEnterFileName => '新しいJSONファイルの名前を入力してください。';

  @override
  String get errorEmptyFileName => 'ファイル名を入力してください。';

  @override
  String get errorNameBeforeJson => '.json の前に名前を入力してください。';

  @override
  String get errorFileExists => '同じ名前のファイルが既に存在します。';

  @override
  String get errorCouldNotReadFile => '選択したファイルを読み込めませんでした。';

  @override
  String errorInvalidJsonFile(String message) {
    return '無効なJSONファイル: $message';
  }

  @override
  String get errorInvalidUtf8 => '選択したファイルは有効なUTF-8テキストではありません。';

  @override
  String errorImportFailed(String error) {
    return 'インポートに失敗しました: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'JSONファイルへの直接リンクを貼り付けてください。';

  @override
  String get errorInvalidUrl => '有効な http:// または https:// URL を入力してください。';

  @override
  String errorHttpStatus(int code) {
    return 'サーバーが HTTP $code を返しました。';
  }

  @override
  String get errorUrlNotJson => 'URLから有効なJSONが返されませんでした。';

  @override
  String get errorNetwork => 'ネットワークエラー。接続を確認してください。';

  @override
  String get errorCouldNotLoadUrl => 'このURLからJSONを読み込めませんでした。';

  @override
  String get filesTitle => 'マイファイル';

  @override
  String get filesSortTooltip => '並べ替え';

  @override
  String get sortRecentlyModified => '更新日順';

  @override
  String get sortRecentlyOpened => '開いた順';

  @override
  String get sortNameAsc => '名前: A–Z';

  @override
  String get sortNameDesc => '名前: Z–A';

  @override
  String get sortOldestFirst => '古い順';

  @override
  String get sortNewestFirst => '新しい順';

  @override
  String get filesEmptyTitle => 'JSONファイルがありません';

  @override
  String get filesEmptySubtitle => 'ホーム画面から新規ファイルを作成してください。';

  @override
  String get filesNoMatchingSubtitle => '別の検索語を試してください。';

  @override
  String get filesSectionRecent => '最近のファイル';

  @override
  String get filesSectionAll => 'すべてのファイル';

  @override
  String get filesRenameTitle => '名前を変更';

  @override
  String get filesRenameEmptyError => 'ファイル名を入力してください。';

  @override
  String get filesRenameInvalidCharsError => '無効な文字が含まれています。';

  @override
  String get filesDeleteTitle => 'ファイルを削除';

  @override
  String filesDeleteConfirm(String name) {
    return '\"$name\" を削除しますか？';
  }

  @override
  String get editorCodeTab => 'コード';

  @override
  String get editorTreeTab => 'ツリー';

  @override
  String get editorFindHint => 'JSON内を検索...';

  @override
  String editorSearchHits(int count) {
    return '$count 件';
  }

  @override
  String editorUnsaved(int bytes) {
    return '未保存 · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return '下書き · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return '保存済み · $bytes B';
  }

  @override
  String get editorStructure => '構造';

  @override
  String get editorJsonSource => 'JSONソース';

  @override
  String get editorRootKeys => 'ルートキー';

  @override
  String editorSpacesUpper(int count) {
    return '$count スペース';
  }

  @override
  String editorLineCol(int line, int col) {
    return '行 $line, 列 $col';
  }

  @override
  String editorPath(String path) {
    return 'パス: $path';
  }

  @override
  String get editorTreeHint => '矢印をタップして展開または折りたたみます。';

  @override
  String get editorTreeSyntaxError => 'コード表示で構文エラーを修正してください。';

  @override
  String get editorNothingToUndo => '元に戻す操作がありません';

  @override
  String get editorNothingToRedo => 'やり直す操作がありません';

  @override
  String editorFormattedWith(int count) {
    return '$count スペースで整形しました';
  }

  @override
  String get editorFixBeforeFormat => '整形する前に構文エラーを修正してください';

  @override
  String get editorMinified => 'JSONを圧縮しました';

  @override
  String get editorFixBeforeMinify => '圧縮する前に構文エラーを修正してください';

  @override
  String get editorCopiedJson => 'クリップボードにコピーしました';

  @override
  String editorRenamedTo(String name) {
    return '$name に変更しました';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name を端末に保存しました';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return '端末への保存に失敗: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name をアプリに保存しました';
  }

  @override
  String editorFailedSave(String error) {
    return '保存に失敗しました: $error';
  }

  @override
  String get editorValidJson => '有効なJSON';

  @override
  String get editorEmpty => 'エディタは空です';

  @override
  String get editorSyntaxError => '構文エラーが見つかりました';

  @override
  String editorIndentSet(int count) {
    return 'インデントを $count スペースに設定しました';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$dest で $name を共有しました';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '\"$name\" を削除しますか？';
  }

  @override
  String get editorDeleteConfirmBody => 'このファイルは完全に削除されます。';

  @override
  String get menuMinifyJson => 'JSONを圧縮';

  @override
  String get menuCopyJson => 'JSONをコピー';

  @override
  String get menuFormatJson => 'JSONを整形';

  @override
  String get menuValidateJson => 'JSONを検証';

  @override
  String get menuShareFile => 'ファイルを共有';

  @override
  String get sheetDocumentTools => 'ツール';

  @override
  String get sheetDocumentActions => 'ドキュメント操作';

  @override
  String get sheetFormatSubtitle => 'インデントを揃えて整形';

  @override
  String get sheetMinifySubtitle => '空白と改行を削除';

  @override
  String get sheetValidateSubtitle => '構文エラーをチェック';

  @override
  String get sheetCopySubtitle => 'クリップボードにコピー';

  @override
  String get sheetShareSubtitle => '.json コピーを送信';

  @override
  String get sheetSaveJsonUpper => 'JSONを保存';

  @override
  String get sheetRenameFileUpper => '名前変更';

  @override
  String get sheetSaveJson => 'JSONを保存';

  @override
  String get sheetRenameJson => 'JSONの名前変更';

  @override
  String get sheetFileName => 'ファイル名';

  @override
  String get sheetFileNameEmpty => 'ファイル名は空にできません。';

  @override
  String get sheetInvalidChars => '使用不可文字: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => '保存先';

  @override
  String get sheetInApp => 'アプリ内';

  @override
  String get sheetInAppSubtitle => 'JSON Editor内に非公開で保存。';

  @override
  String get sheetOnDevice => '端末内';

  @override
  String get sheetOnDeviceSubtitle => '端末のフォルダを選択。';

  @override
  String get sheetShareCopyUpper => 'コピーを共有';

  @override
  String get sheetShareJson => 'JSONを共有';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSONドキュメント · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'アクティブなファイルなし';

  @override
  String get treeNoJsonOpen => 'JSONファイルが開かれていません。';

  @override
  String get treeFileEmpty => 'このファイルは空です。';

  @override
  String get treeExpandAll => 'すべて展開';

  @override
  String get treeCollapseAll => 'すべて折りたたむ';

  @override
  String get treeOpenInEditor => 'エディタで開く';

  @override
  String get treeSearchHint => 'キーまたは値を検索…';

  @override
  String get treeCopyNode => 'ノードをコピー';

  @override
  String treeCopiedLabel(String label) {
    return '$label をコピーしました';
  }

  @override
  String get treeCannotBuild => 'ツリー表示を構築できません';

  @override
  String get treeNoActiveJsonFile => 'アクティブなJSONファイルなし';

  @override
  String get treeUnableToParse => 'JSONを解析できません。';

  @override
  String get treeFixInEditor => 'エディタで修正';

  @override
  String get treeCreateOpenFile => 'ファイルを作成 / 開く';

  @override
  String get validateTitle => 'JSON検証';

  @override
  String get validateRevalidate => '再検証';

  @override
  String get validateValid => '有効なJSON';

  @override
  String get validateInvalid => '無効なJSON';

  @override
  String get validateNoFile => 'アクティブなファイルなし';

  @override
  String get validateEmptyDraft => '空の下書き';

  @override
  String validatePassed(String name) {
    return '$name はエラーなしで検証に合格しました。';
  }

  @override
  String get validateErrorFound => '構文エラーが見つかりました。';

  @override
  String get validateCreatePrompt => 'JSONファイルを作成または開いてください。';

  @override
  String get validateAddContentPrompt => 'エディタにJSONを追加してください。';

  @override
  String get validateRootType => 'ルート型';

  @override
  String get validateKeysItems => 'キー / 要素';

  @override
  String get validateMaxDepth => '最大深度';

  @override
  String get validateFileSize => 'サイズ';

  @override
  String validateBytes(int bytes) {
    return '$bytes バイト';
  }

  @override
  String validateLine(int line) {
    return '行 $line';
  }

  @override
  String validateCol(int col) {
    return '列 $col';
  }

  @override
  String get validateOpenEditor => 'エディタを開く';

  @override
  String get validateToastValid => 'JSONは有効です。';

  @override
  String get validateToastInvalid => '無効なJSONが検出されました。';

  @override
  String get validateToastEmpty => '検証するJSONがありません。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsSubscription => 'サブスクリプション / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'すべての機能をアンロック';

  @override
  String get settingsContactUs => 'お問い合わせ';

  @override
  String get settingsShareApp => 'アプリを共有';

  @override
  String get settingsRateUs => '評価する';

  @override
  String get settingsLegal => 'プライバシーと利用規約';

  @override
  String get settingsAboutApp => 'アプリについて';

  @override
  String get settingsContactDesc => 'ご質問やご要望がありましたらお知らせください。';

  @override
  String get settingsCopyEmail => 'メールをコピー';

  @override
  String get settingsEmailCopied => 'メールをコピーしました';

  @override
  String get settingsLinkCopied => 'リンクをコピーしました';

  @override
  String get settingsLinkCopyFailed => 'リンクをコピーできませんでした';

  @override
  String get settingsPageLink => 'ページリンク';

  @override
  String get settingsCopyLink => 'リンクをコピー';

  @override
  String settingsRateTitle(String appName) {
    return '$appName を評価';
  }

  @override
  String get settingsRateDesc => '星をタップして評価してください。';

  @override
  String settingsRateThanks(int stars) {
    return '$stars/5 の評価ありがとうございます！';
  }

  @override
  String settingsAboutBody(String version) {
    return 'シンタックスハイライト・検証・テーマ機能を備えた高速なモバイルJSONエディタ。\n\nバージョン $version';
  }

  @override
  String get appearanceSubtitle => 'JSON Editorの外観を選択します。';

  @override
  String get appearanceThemeSection => 'アプリテーマ';

  @override
  String get appearanceSystem => 'システム';

  @override
  String get appearanceSystemSubtitle => '端末の設定に合わせる';

  @override
  String get appearanceDark => 'ダーク';

  @override
  String get appearanceDarkSubtitle => '目の疲れを抑えるダークテーマ';

  @override
  String get appearanceLight => 'ライト';

  @override
  String get appearanceLightSubtitle => '明るく高コントラストなテーマ';

  @override
  String get appearanceEditorSection => 'エディタ設定';

  @override
  String get appearanceFontSize => 'フォントサイズ';

  @override
  String get appearanceIndentation => 'インデント';

  @override
  String appearanceSpaces(int count) {
    return '$count スペース';
  }

  @override
  String get appearanceLineNumbers => '行番号';

  @override
  String get appearanceWordWrap => '折り返し';

  @override
  String get languageTitle => '言語';

  @override
  String get languageHeading => '言語を選択';

  @override
  String get languageSubtitle => 'JSON Editorで使用する言語を選択してください。';

  @override
  String get languageSearchHint => '言語を検索...';

  @override
  String get languageSavedNote => '言語設定はこの端末に保存されます。';

  @override
  String get languageNoResults => '言語が見つかりません';

  @override
  String get legalTitle => 'プライバシーと利用規約';

  @override
  String get legalPrivacyTitle => 'プライバシーポリシー';

  @override
  String legalPrivacyBody(String appName) {
    return 'すべてのJSONファイルと設定は端末にローカル保存されます。$appName はファイルを第三者と共有しません。';
  }

  @override
  String get legalTermsTitle => '利用規約';

  @override
  String legalTermsBody(String appName) {
    return '$appName は現状のまま提供されます。重要なデータはバックアップしてください。';
  }

  @override
  String get subTitle => 'サブスクリプション / PRO';

  @override
  String get subHeroTitle => 'JSON Editorの\n可能性を最大限に';

  @override
  String get subHeroSubtitle => 'PROでより高度なツールとコントロールを。';

  @override
  String get subIncludedUpper => '含まれる機能';

  @override
  String get subBenefit1Title => 'JSONコードエディタ';

  @override
  String get subBenefit1Subtitle => '構文強調・行番号・リアルタイム検証';

  @override
  String get subBenefit2Title => 'ツリービュー';

  @override
  String get subBenefit2Subtitle => 'ネストされたJSONを簡単に探索・コピー';

  @override
  String get subBenefit3Title => '構文バリデータ';

  @override
  String get subBenefit3Subtitle => '行・列番号付きでエラーを特定';

  @override
  String get subBillingTitle => 'ストア課金未接続';

  @override
  String get subBillingSubtitle => 'アプリ内課金の設定後、プランがここに表示されます。';
}
