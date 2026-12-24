// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => '나만의 JSON 워크스페이스';

  @override
  String get splashSubtitle => '나만의 JSON 워크스페이스';

  @override
  String get commonBack => '뒤로';

  @override
  String get commonCancel => '취소';

  @override
  String get commonClose => '닫기';

  @override
  String get commonSave => '저장';

  @override
  String get commonSaved => '저장됨';

  @override
  String get commonDelete => '삭제';

  @override
  String get commonRename => '이름 변경';

  @override
  String get commonOpen => '열기';

  @override
  String get commonOk => '확인';

  @override
  String get commonNext => '다음';

  @override
  String get commonSkip => '건너뛰기';

  @override
  String get commonSubmit => '제출';

  @override
  String get commonSearch => '검색';

  @override
  String get commonShare => '공유';

  @override
  String get commonCopy => '복사';

  @override
  String get commonUndo => '실행 취소';

  @override
  String get commonRedo => '다시 실행';

  @override
  String get commonFormat => '포맷';

  @override
  String get commonMinify => '압축';

  @override
  String get commonValidate => '검증';

  @override
  String get commonMoreOptions => '더보기';

  @override
  String get onboardingTitle1 => '간편한 JSON 편집.';

  @override
  String get onboardingDesc1 => 'JSON 파일을 생성, 편집 및 관리할 수 있는 깔끔하고 강력한 워크스페이스.';

  @override
  String get onboardingTitle2 => '편집에 필요한 모든 것.';

  @override
  String get onboardingDesc2 => '강력한 내장 도구로 JSON 포맷, 검증, 압축을 간편하게.';

  @override
  String get onboardingTitle3 => '내 파일, 내 워크스페이스.';

  @override
  String get onboardingDesc3 => '언제든지 JSON 파일을 가져오고, 정리하고, 저장하세요.';

  @override
  String get onboardingTitle4 => '멋진 작업을 시작하세요.';

  @override
  String get onboardingDesc4 => '부드러운 JSON 편집 경험에 필요한 모든 것이 손안에 있습니다.';

  @override
  String get onboardingGetStarted => '시작하기';

  @override
  String get onboardingChipBeautify => '정리';

  @override
  String get homeCloseSearch => '검색 닫기';

  @override
  String get homeSearchFiles => '파일 검색';

  @override
  String get homeSearchHint => 'JSON 파일 검색...';

  @override
  String get homeWelcomeEyebrow => '워크스페이스에\n오신 것을 환영합니다';

  @override
  String get homeWelcomeTitle1 => 'JSON을';

  @override
  String get homeWelcomeTitle2 => '더 간단하게.';

  @override
  String get homeWelcomeSubtitle => '데이터를 손쉽게 생성, 편집 및 탐색하세요.';

  @override
  String get homeGetStarted => '시작하기';

  @override
  String get homeCreateNewFile => '새 파일 만들기';

  @override
  String get homeStartFromScratch => '처음부터 시작';

  @override
  String get homeImportFile => '파일 가져오기';

  @override
  String get homeBrowseDeviceStorage => '기기 저장소 탐색';

  @override
  String get homeQuickAccess => '빠른 실행';

  @override
  String get homeRecentFiles => '최근 파일';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count개의 파일 · 이어서 작업하기';
  }

  @override
  String get homeOpenWithUrl => 'URL로 파일 열기';

  @override
  String get homeOpenWithUrlSubtitle => '웹 링크에서 JSON 직접 불러오기';

  @override
  String get homeExploreJson => 'JSON 탐색';

  @override
  String get homeEditor => '편집기';

  @override
  String get homeTreeView => '트리 보기';

  @override
  String get homeNoMatchingFiles => '일치하는 파일 없음';

  @override
  String get homeTryDifferentFilename => '다른 파일 이름을 입력해 보세요.';

  @override
  String get navHome => '홈';

  @override
  String get navNew => '새로 만들기';

  @override
  String get navFiles => '파일';

  @override
  String get navSettings => '설정';

  @override
  String get dialogSaveNewFile => '새 파일 저장';

  @override
  String get dialogEnterFileName => '새 JSON 파일의 이름을 입력하세요.';

  @override
  String get errorEmptyFileName => '파일 이름을 입력하세요.';

  @override
  String get errorNameBeforeJson => '.json 앞에 이름을 입력하세요.';

  @override
  String get errorFileExists => '같은 이름의 파일이 이미 존재합니다.';

  @override
  String get errorCouldNotReadFile => '선택한 파일을 읽을 수 없습니다.';

  @override
  String errorInvalidJsonFile(String message) {
    return '잘못된 JSON 파일: $message';
  }

  @override
  String get errorInvalidUtf8 => '유효한 UTF-8 텍스트가 아닙니다.';

  @override
  String errorImportFailed(String error) {
    return '가져오기 실패: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'JSON 파일의 직접 링크를 붙여넣으세요.';

  @override
  String get errorInvalidUrl => '유효한 http:// 또는 https:// URL을 입력하세요.';

  @override
  String errorHttpStatus(int code) {
    return '서버가 HTTP $code을 반환했습니다.';
  }

  @override
  String get errorUrlNotJson => 'URL이 유효한 JSON을 반환하지 않았습니다.';

  @override
  String get errorNetwork => '네트워크 오류. 연결을 확인하세요.';

  @override
  String get errorCouldNotLoadUrl => '이 URL에서 JSON을 불러올 수 없습니다.';

  @override
  String get filesTitle => '내 파일';

  @override
  String get filesSortTooltip => '파일 정렬';

  @override
  String get sortRecentlyModified => '최근 수정순';

  @override
  String get sortRecentlyOpened => '최근 열기순';

  @override
  String get sortNameAsc => '이름: A–Z';

  @override
  String get sortNameDesc => '이름: Z–A';

  @override
  String get sortOldestFirst => '오래된 순';

  @override
  String get sortNewestFirst => '최신순';

  @override
  String get filesEmptyTitle => 'JSON 파일이 없습니다';

  @override
  String get filesEmptySubtitle => '홈 화면에서 새 파일을 만들어 보세요.';

  @override
  String get filesNoMatchingSubtitle => '다른 검색어를 입력해 보세요.';

  @override
  String get filesSectionRecent => '최근 파일';

  @override
  String get filesSectionAll => '모든 파일';

  @override
  String get filesRenameTitle => '파일 이름 변경';

  @override
  String get filesRenameEmptyError => '파일 이름은 비워둘 수 없습니다.';

  @override
  String get filesRenameInvalidCharsError => '잘못된 문자가 포함되어 있습니다.';

  @override
  String get filesDeleteTitle => '파일 삭제';

  @override
  String filesDeleteConfirm(String name) {
    return '\"$name\" 파일을 삭제하시겠습니까?';
  }

  @override
  String get editorCodeTab => '코드';

  @override
  String get editorTreeTab => '트리';

  @override
  String get editorFindHint => 'JSON에서 찾기...';

  @override
  String editorSearchHits(int count) {
    return '$count개 일치';
  }

  @override
  String editorUnsaved(int bytes) {
    return '미저장 · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return '초안 · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return '저장됨 · $bytes B';
  }

  @override
  String get editorStructure => '구조';

  @override
  String get editorJsonSource => 'JSON 소스';

  @override
  String get editorRootKeys => '루트 키';

  @override
  String editorSpacesUpper(int count) {
    return '$count칸';
  }

  @override
  String editorLineCol(int line, int col) {
    return '행 $line, 열 $col';
  }

  @override
  String editorPath(String path) {
    return '경로: $path';
  }

  @override
  String get editorTreeHint => '화살표를 탭하여 펼치거나 접습니다.';

  @override
  String get editorTreeSyntaxError => '코드 보기에서 구문 오류를 수정하세요.';

  @override
  String get editorNothingToUndo => '실행 취소할 내용 없음';

  @override
  String get editorNothingToRedo => '다시 실행할 내용 없음';

  @override
  String editorFormattedWith(int count) {
    return '$count칸 들여쓰기로 포맷됨';
  }

  @override
  String get editorFixBeforeFormat => '포맷하기 전에 구문 오류를 수정하세요';

  @override
  String get editorMinified => 'JSON 압축됨';

  @override
  String get editorFixBeforeMinify => '압축하기 전에 구문 오류를 수정하세요';

  @override
  String get editorCopiedJson => '클립보드에 복사됨';

  @override
  String editorRenamedTo(String name) {
    return '$name(으)로 이름 변경됨';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name 기기에 저장됨';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return '기기 저장 실패: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name 앱에 저장됨';
  }

  @override
  String editorFailedSave(String error) {
    return '저장 실패: $error';
  }

  @override
  String get editorValidJson => '유효한 JSON';

  @override
  String get editorEmpty => '편집기가 비어 있습니다';

  @override
  String get editorSyntaxError => '구문 오류 발견';

  @override
  String editorIndentSet(int count) {
    return '들여쓰기가 $count칸으로 설정됨';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$dest(으)로 $name 공유됨';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '\"$name\" 삭제?';
  }

  @override
  String get editorDeleteConfirmBody => '이 파일이 영구적으로 삭제됩니다.';

  @override
  String get menuMinifyJson => 'JSON 압축';

  @override
  String get menuCopyJson => 'JSON 복사';

  @override
  String get menuFormatJson => 'JSON 포맷';

  @override
  String get menuValidateJson => 'JSON 검증';

  @override
  String get menuShareFile => '파일 공유';

  @override
  String get sheetDocumentTools => '문서 도구';

  @override
  String get sheetDocumentActions => '문서 작업';

  @override
  String get sheetFormatSubtitle => '일관된 들여쓰기 적용';

  @override
  String get sheetMinifySubtitle => '공백 및 줄바꿈 제거';

  @override
  String get sheetValidateSubtitle => '구문 오류 확인';

  @override
  String get sheetCopySubtitle => '클립보드에 복사';

  @override
  String get sheetShareSubtitle => '.json 사본 보내기';

  @override
  String get sheetSaveJsonUpper => 'JSON 저장';

  @override
  String get sheetRenameFileUpper => '파일 이름 변경';

  @override
  String get sheetSaveJson => 'JSON 저장';

  @override
  String get sheetRenameJson => 'JSON 이름 변경';

  @override
  String get sheetFileName => '파일 이름';

  @override
  String get sheetFileNameEmpty => '파일 이름은 비워둘 수 없습니다.';

  @override
  String get sheetInvalidChars => '사용 불가 문자: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => '저장 위치';

  @override
  String get sheetInApp => '앱 내 저장';

  @override
  String get sheetInAppSubtitle => 'JSON Editor 내부에 안전하게 저장.';

  @override
  String get sheetOnDevice => '내 기기';

  @override
  String get sheetOnDeviceSubtitle => '휴대전화의 폴더 선택.';

  @override
  String get sheetShareCopyUpper => '사본 공유';

  @override
  String get sheetShareJson => 'JSON 공유';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON 문서 · $bytes B';
  }

  @override
  String get treeNoActiveFile => '활성 파일 없음';

  @override
  String get treeNoJsonOpen => '열린 JSON 파일이 없습니다.';

  @override
  String get treeFileEmpty => '이 파일은 비어 있습니다.';

  @override
  String get treeExpandAll => '모두 펼치기';

  @override
  String get treeCollapseAll => '모두 접기';

  @override
  String get treeOpenInEditor => '편집기에서 열기';

  @override
  String get treeSearchHint => '키 또는 값 검색…';

  @override
  String get treeCopyNode => '노드 복사';

  @override
  String treeCopiedLabel(String label) {
    return '$label 복사됨';
  }

  @override
  String get treeCannotBuild => '트리 보기를 만들 수 없음';

  @override
  String get treeNoActiveJsonFile => '활성 JSON 파일 없음';

  @override
  String get treeUnableToParse => 'JSON을 파싱할 수 없습니다.';

  @override
  String get treeFixInEditor => '편집기에서 수정';

  @override
  String get treeCreateOpenFile => '파일 만들기 / 열기';

  @override
  String get validateTitle => 'JSON 검증';

  @override
  String get validateRevalidate => '재검증';

  @override
  String get validateValid => '유효한 JSON';

  @override
  String get validateInvalid => '유효하지 않은 JSON';

  @override
  String get validateNoFile => '활성 파일 없음';

  @override
  String get validateEmptyDraft => '빈 초안';

  @override
  String validatePassed(String name) {
    return '$name 구문 검증 통과 (오류 없음).';
  }

  @override
  String get validateErrorFound => '구문 오류가 발견되었습니다.';

  @override
  String get validateCreatePrompt => 'JSON 파일을 만들거나 여세요.';

  @override
  String get validateAddContentPrompt => '편집기에서 JSON 내용을 추가하세요.';

  @override
  String get validateRootType => '루트 유형';

  @override
  String get validateKeysItems => '키 / 항목';

  @override
  String get validateMaxDepth => '최대 깊이';

  @override
  String get validateFileSize => '파일 크기';

  @override
  String validateBytes(int bytes) {
    return '$bytes 바이트';
  }

  @override
  String validateLine(int line) {
    return '행 $line';
  }

  @override
  String validateCol(int col) {
    return '열 $col';
  }

  @override
  String get validateOpenEditor => '편집기 열기';

  @override
  String get validateToastValid => '유효한 JSON입니다.';

  @override
  String get validateToastInvalid => '유효하지 않은 JSON입니다.';

  @override
  String get validateToastEmpty => '검증할 JSON이 없습니다.';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsAppearance => '화면';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsSubscription => '구독 / PRO';

  @override
  String get settingsSubscriptionSubtitle => '모든 기능 잠금 해제';

  @override
  String get settingsContactUs => '문의하기';

  @override
  String get settingsShareApp => '앱 공유';

  @override
  String get settingsRateUs => '평가하기';

  @override
  String get settingsLegal => '개인정보 및 약관';

  @override
  String get settingsAboutApp => '앱 정보';

  @override
  String get settingsContactDesc => '질문이나 제안이 있으시면 알려주세요.';

  @override
  String get settingsCopyEmail => '이메일 복사';

  @override
  String get settingsEmailCopied => '이메일이 복사되었습니다';

  @override
  String get settingsLinkCopied => '링크가 복사되었습니다';

  @override
  String get settingsLinkCopyFailed => '링크를 복사할 수 없습니다';

  @override
  String get settingsPageLink => '페이지 링크';

  @override
  String get settingsCopyLink => '링크 복사';

  @override
  String settingsRateTitle(String appName) {
    return '$appName 평가';
  }

  @override
  String get settingsRateDesc => '별을 탭하여 평가해 주세요.';

  @override
  String settingsRateThanks(int stars) {
    return '$stars/5 평가 감사합니다!';
  }

  @override
  String settingsAboutBody(String version) {
    return '구문 강조, 검증, 테마 기능을 갖춘 빠른 모바일 JSON 편집기.\n\n버전 $version';
  }

  @override
  String get appearanceSubtitle => 'JSON Editor의 화면 스타일을 선택하세요.';

  @override
  String get appearanceThemeSection => '앱 테마';

  @override
  String get appearanceSystem => '시스템';

  @override
  String get appearanceSystemSubtitle => '기기 설정 따르기';

  @override
  String get appearanceDark => '다크';

  @override
  String get appearanceDarkSubtitle => '어두운 편집기와 메뉴';

  @override
  String get appearanceLight => '라이트';

  @override
  String get appearanceLightSubtitle => '밝은 화면과 높은 대비';

  @override
  String get appearanceEditorSection => '편집기 설정';

  @override
  String get appearanceFontSize => '글꼴 크기';

  @override
  String get appearanceIndentation => '들여쓰기';

  @override
  String appearanceSpaces(int count) {
    return '$count칸';
  }

  @override
  String get appearanceLineNumbers => '줄 번호';

  @override
  String get appearanceWordWrap => '자동 줄바꿈';

  @override
  String get languageTitle => '언어';

  @override
  String get languageHeading => '언어 선택';

  @override
  String get languageSubtitle => 'JSON Editor에서 사용할 언어를 선택하세요.';

  @override
  String get languageSearchHint => '언어 검색...';

  @override
  String get languageSavedNote => '언어 설정은 이 기기에 저장됩니다.';

  @override
  String get languageNoResults => '언어를 찾을 수 없습니다';

  @override
  String get legalTitle => '개인정보 및 약관';

  @override
  String get legalPrivacyTitle => '개인정보 처리방침';

  @override
  String legalPrivacyBody(String appName) {
    return '모든 JSON 파일과 설정은 기기에 로컬 저장됩니다. $appName은 파일을 외부와 공유하지 않습니다.';
  }

  @override
  String get legalTermsTitle => '이용약관';

  @override
  String legalTermsBody(String appName) {
    return '$appName은 \"있는 그대로\" 제공됩니다. 중요한 파일은 항상 백업하세요.';
  }

  @override
  String get subTitle => '구독 / PRO';

  @override
  String get subHeroTitle => 'JSON Editor의 모든\n잠재력을 해제하세요';

  @override
  String get subHeroSubtitle => 'PRO로 더 강력한 제어와 도구를 누리세요.';

  @override
  String get subIncludedUpper => '워크스페이스 포함';

  @override
  String get subBenefit1Title => 'JSON 코드 편집기';

  @override
  String get subBenefit1Subtitle => '구문 강조, 줄 번호 및 실시간 검증';

  @override
  String get subBenefit2Title => '대화형 트리 보기';

  @override
  String get subBenefit2Subtitle => '중첩된 JSON 노드를 쉽게 탐색 및 복사';

  @override
  String get subBenefit3Title => '구문 검증기';

  @override
  String get subBenefit3Subtitle => '행 및 열 번호로 오류 정확히 찾기';

  @override
  String get subBillingTitle => '스토어 결제 미연결';

  @override
  String get subBillingSubtitle => '인앱 결제가 구성되면 구독 요금제가 여기에 표시됩니다.';
}
