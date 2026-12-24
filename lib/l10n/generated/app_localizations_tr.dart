// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'JSON çalışma alanınız';

  @override
  String get splashSubtitle => 'JSON çalışma alanınız';

  @override
  String get commonBack => 'Geri';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonClose => 'Kapat';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonSaved => 'Kaydedildi';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonRename => 'Yeniden Adlandır';

  @override
  String get commonOpen => 'Aç';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonNext => 'İleri';

  @override
  String get commonSkip => 'Atla';

  @override
  String get commonSubmit => 'Gönder';

  @override
  String get commonSearch => 'Ara';

  @override
  String get commonShare => 'Paylaş';

  @override
  String get commonCopy => 'Kopyala';

  @override
  String get commonUndo => 'Geri Al';

  @override
  String get commonRedo => 'Yinele';

  @override
  String get commonFormat => 'Biçimlendir';

  @override
  String get commonMinify => 'Küçült';

  @override
  String get commonValidate => 'Doğrula';

  @override
  String get commonMoreOptions => 'Diğer seçenekler';

  @override
  String get onboardingTitle1 => 'JSON Düzenleme, Basitleştirildi.';

  @override
  String get onboardingDesc1 =>
      'JSON dosyalarınızı oluşturmak, düzenlemek ve yönetmek için sade ve güçlü bir alan.';

  @override
  String get onboardingTitle2 => 'İhtiyacınız Olan Her Şey.';

  @override
  String get onboardingDesc2 =>
      'Yerleşik araçlarla JSON\'u biçimlendirin, doğrulayın, güzelleştirin ve küçültün.';

  @override
  String get onboardingTitle3 => 'Dosyalarınız, Alanınız.';

  @override
  String get onboardingDesc3 =>
      'JSON dosyalarınızı istediğiniz zaman içe aktarın, düzenleyin ve kaydedin.';

  @override
  String get onboardingTitle4 => 'Harika Bir Şeyler Oluşturun.';

  @override
  String get onboardingDesc4 =>
      'Sorunsuz bir JSON düzenleme deneyimi parmaklarınızın ucunda.';

  @override
  String get onboardingGetStarted => 'Başla';

  @override
  String get onboardingChipBeautify => 'Güzelleştir';

  @override
  String get homeCloseSearch => 'Aramayı kapat';

  @override
  String get homeSearchFiles => 'Dosya ara';

  @override
  String get homeSearchHint => 'JSON dosyalarını ara...';

  @override
  String get homeWelcomeEyebrow => 'ÇALIŞMA ALANINIZA\nHOŞ GELDİNİZ';

  @override
  String get homeWelcomeTitle1 => 'JSON\'u';

  @override
  String get homeWelcomeTitle2 => 'basitleştirin.';

  @override
  String get homeWelcomeSubtitle =>
      'Verilerinizi zahmetsizce oluşturun, düzenleyin ve keşfedin.';

  @override
  String get homeGetStarted => 'Başla';

  @override
  String get homeCreateNewFile => 'Yeni Dosya Oluştur';

  @override
  String get homeStartFromScratch => 'Sıfırdan başla';

  @override
  String get homeImportFile => 'Dosya İçe Aktar';

  @override
  String get homeBrowseDeviceStorage => 'Cihaz depolamasını tara';

  @override
  String get homeQuickAccess => 'Hızlı Erişim';

  @override
  String get homeRecentFiles => 'Son Dosyalar';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count dosya · Kaldığınız yerden devam edin';
  }

  @override
  String get homeOpenWithUrl => 'URL ile Dosya Aç';

  @override
  String get homeOpenWithUrlSubtitle =>
      'Web bağlantısından doğrudan JSON yükle';

  @override
  String get homeExploreJson => 'JSON Keşfet';

  @override
  String get homeEditor => 'Düzenleyici';

  @override
  String get homeTreeView => 'Ağaç Görünümü';

  @override
  String get homeNoMatchingFiles => 'Eşleşen dosya yok';

  @override
  String get homeTryDifferentFilename => 'Farklı bir dosya adı deneyin.';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navNew => 'Yeni';

  @override
  String get navFiles => 'Dosyalar';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get dialogSaveNewFile => 'Yeni Dosyayı Kaydet';

  @override
  String get dialogEnterFileName => 'Yeni JSON dosyanız için bir ad girin.';

  @override
  String get errorEmptyFileName => 'Lütfen bir dosya adı girin.';

  @override
  String get errorNameBeforeJson => 'Lütfen .json öncesinde bir ad girin.';

  @override
  String get errorFileExists => 'Bu adda bir dosya zaten var.';

  @override
  String get errorCouldNotReadFile => 'Seçilen dosya okunamadı.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Geçersiz JSON dosyası: $message';
  }

  @override
  String get errorInvalidUtf8 => 'Seçilen dosya geçerli bir UTF-8 metni değil.';

  @override
  String errorImportFailed(String error) {
    return 'Dosya içe aktarılamadı: $error';
  }

  @override
  String get dialogPasteJsonUrl =>
      'Bir JSON dosyasının doğrudan bağlantısını yapıştırın.';

  @override
  String get errorInvalidUrl => 'Geçerli bir http:// veya https:// URL girin.';

  @override
  String errorHttpStatus(int code) {
    return 'Sunucu HTTP $code döndürdü.';
  }

  @override
  String get errorUrlNotJson => 'URL geçerli JSON döndürmedi.';

  @override
  String get errorNetwork => 'Ağ hatası. Bağlantınızı kontrol edin.';

  @override
  String get errorCouldNotLoadUrl => 'Bu URL\'den JSON yüklenemedi.';

  @override
  String get filesTitle => 'Dosyalarım';

  @override
  String get filesSortTooltip => 'Dosyaları sırala';

  @override
  String get sortRecentlyModified => 'Son Değiştirilen';

  @override
  String get sortRecentlyOpened => 'Son Açılan';

  @override
  String get sortNameAsc => 'Ad: A–Z';

  @override
  String get sortNameDesc => 'Ad: Z–A';

  @override
  String get sortOldestFirst => 'Önce En Eski';

  @override
  String get sortNewestFirst => 'Önce En Yeni';

  @override
  String get filesEmptyTitle => 'Henüz JSON dosyası yok';

  @override
  String get filesEmptySubtitle => 'Ana ekrandan yeni bir dosya oluşturun.';

  @override
  String get filesNoMatchingSubtitle => 'Farklı bir arama terimi deneyin.';

  @override
  String get filesSectionRecent => 'SON DOSYALAR';

  @override
  String get filesSectionAll => 'TÜM DOSYALAR';

  @override
  String get filesRenameTitle => 'Dosyayı Yeniden Adlandır';

  @override
  String get filesRenameEmptyError => 'Dosya adı boş olamaz.';

  @override
  String get filesRenameInvalidCharsError =>
      'Dosya adında geçersiz karakterler.';

  @override
  String get filesDeleteTitle => 'Dosyayı Sil';

  @override
  String filesDeleteConfirm(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get editorCodeTab => 'Kod';

  @override
  String get editorTreeTab => 'Ağaç';

  @override
  String get editorFindHint => 'JSON\'da bul...';

  @override
  String editorSearchHits(int count) {
    return '$count sonuç';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Kaydedilmedi · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Taslak · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Kaydedildi · $bytes B';
  }

  @override
  String get editorStructure => 'YAPI';

  @override
  String get editorJsonSource => 'JSON KAYNAĞI';

  @override
  String get editorRootKeys => 'KÖK ANAHTARLAR';

  @override
  String editorSpacesUpper(int count) {
    return '$count BOŞLUK';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'St $line, Süt $col';
  }

  @override
  String editorPath(String path) {
    return 'Yol: $path';
  }

  @override
  String get editorTreeHint =>
      'Grubu genişletmek veya daraltmak için oka dokunun.';

  @override
  String get editorTreeSyntaxError =>
      'Ağacı görmek için Kod görünümündeki hataları düzeltin.';

  @override
  String get editorNothingToUndo => 'Geri alınacak bir şey yok';

  @override
  String get editorNothingToRedo => 'Yinelenecek bir şey yok';

  @override
  String editorFormattedWith(int count) {
    return '$count boşlukla biçimlendirildi';
  }

  @override
  String get editorFixBeforeFormat =>
      'Biçimlendirmeden önce sözdizimi hatalarını düzeltin';

  @override
  String get editorMinified => 'JSON küçültüldü';

  @override
  String get editorFixBeforeMinify =>
      'Küçültmeden önce sözdizimi hatalarını düzeltin';

  @override
  String get editorCopiedJson => 'JSON panoya kopyalandı';

  @override
  String editorRenamedTo(String name) {
    return '$name olarak yeniden adlandırıldı';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name cihaza kaydedildi';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Cihaza kaydedilemedi: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name uygulamaya kaydedildi';
  }

  @override
  String editorFailedSave(String error) {
    return 'Dosya kaydedilemedi: $error';
  }

  @override
  String get editorValidJson => 'Geçerli JSON';

  @override
  String get editorEmpty => 'Düzenleyici boş';

  @override
  String get editorSyntaxError => 'Sözdizimi hatası bulundu';

  @override
  String editorIndentSet(int count) {
    return 'Girinti $count boşluk olarak ayarlandı';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$name, $dest ile paylaşıldı';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get editorDeleteConfirmBody => 'Bu dosya kalıcı olarak silinecektir.';

  @override
  String get menuMinifyJson => 'JSON Küçült';

  @override
  String get menuCopyJson => 'JSON Kopyala';

  @override
  String get menuFormatJson => 'JSON Biçimlendir';

  @override
  String get menuValidateJson => 'JSON Doğrula';

  @override
  String get menuShareFile => 'Dosyayı paylaş';

  @override
  String get sheetDocumentTools => 'BELGE ARAÇLARI';

  @override
  String get sheetDocumentActions => 'Belge işlemleri';

  @override
  String get sheetFormatSubtitle => 'Tutarlı girinti uygula';

  @override
  String get sheetMinifySubtitle => 'Boşlukları ve satır sonlarını kaldır';

  @override
  String get sheetValidateSubtitle => 'Sözdizimi hatalarını kontrol et';

  @override
  String get sheetCopySubtitle => 'Metni panoya kopyala';

  @override
  String get sheetShareSubtitle => '.json kopyası gönder';

  @override
  String get sheetSaveJsonUpper => 'JSON KAYDET';

  @override
  String get sheetRenameFileUpper => 'YENİDEN ADLANDIR';

  @override
  String get sheetSaveJson => 'JSON Kaydet';

  @override
  String get sheetRenameJson => 'JSON Yeniden Adlandır';

  @override
  String get sheetFileName => 'Dosya adı';

  @override
  String get sheetFileNameEmpty => 'Dosya adı boş olamaz.';

  @override
  String get sheetInvalidChars =>
      'Şu karakterlerden kaçının: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Kayıt konumu';

  @override
  String get sheetInApp => 'Uygulama İçi';

  @override
  String get sheetInAppSubtitle => 'JSON Editor içinde özel olarak kaydet.';

  @override
  String get sheetOnDevice => 'Cihazımda';

  @override
  String get sheetOnDeviceSubtitle => 'Telefonunuzda bir klasör seçin.';

  @override
  String get sheetShareCopyUpper => 'KOPYA PAYLAŞ';

  @override
  String get sheetShareJson => 'JSON Paylaş';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'JSON belgesi · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'Etkin dosya yok';

  @override
  String get treeNoJsonOpen => 'Açık JSON dosyası yok.';

  @override
  String get treeFileEmpty => 'Bu dosya boş.';

  @override
  String get treeExpandAll => 'Tümünü Genişlet';

  @override
  String get treeCollapseAll => 'Tümünü Daralt';

  @override
  String get treeOpenInEditor => 'Düzenleyicide Aç';

  @override
  String get treeSearchHint => 'Anahtar veya değer ara…';

  @override
  String get treeCopyNode => 'Düğümü kopyala';

  @override
  String treeCopiedLabel(String label) {
    return '$label kopyalandı';
  }

  @override
  String get treeCannotBuild => 'Ağaç görünümü oluşturulamıyor';

  @override
  String get treeNoActiveJsonFile => 'Etkin JSON Dosyası Yok';

  @override
  String get treeUnableToParse => 'JSON ayrıştırılamadı.';

  @override
  String get treeFixInEditor => 'Düzenleyicide Düzelt';

  @override
  String get treeCreateOpenFile => 'Dosya Oluştur / Aç';

  @override
  String get validateTitle => 'JSON Doğrula';

  @override
  String get validateRevalidate => 'Yeniden Doğrula';

  @override
  String get validateValid => 'Geçerli JSON';

  @override
  String get validateInvalid => 'Geçersiz JSON';

  @override
  String get validateNoFile => 'Etkin Dosya Yok';

  @override
  String get validateEmptyDraft => 'Boş Taslak';

  @override
  String validatePassed(String name) {
    return '$name hatasız doğrulandı.';
  }

  @override
  String get validateErrorFound => 'Bir sözdizimi hatası bulundu.';

  @override
  String get validateCreatePrompt =>
      'Doğrulamak için bir JSON dosyası oluşturun veya açın.';

  @override
  String get validateAddContentPrompt => 'Düzenleyicide JSON içeriği ekleyin.';

  @override
  String get validateRootType => 'Kök Türü';

  @override
  String get validateKeysItems => 'Anahtarlar / Öğeler';

  @override
  String get validateMaxDepth => 'Maks. Derinlik';

  @override
  String get validateFileSize => 'Dosya Boyutu';

  @override
  String validateBytes(int bytes) {
    return '$bytes bayt';
  }

  @override
  String validateLine(int line) {
    return 'Satır $line';
  }

  @override
  String validateCol(int col) {
    return 'Sütun $col';
  }

  @override
  String get validateOpenEditor => 'Düzenleyiciyi Aç';

  @override
  String get validateToastValid => 'JSON geçerli.';

  @override
  String get validateToastInvalid => 'Geçersiz JSON algılandı.';

  @override
  String get validateToastEmpty => 'Doğrulanacak JSON içeriği yok.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsSubscription => 'Abonelik / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Tüm özelliklerin kilidini aç';

  @override
  String get settingsContactUs => 'Bize Ulaşın';

  @override
  String get settingsShareApp => 'Uygulamayı Paylaş';

  @override
  String get settingsRateUs => 'Bizi Değerlendirin';

  @override
  String get settingsLegal => 'Gizlilik ve Şartlar';

  @override
  String get settingsAboutApp => 'Uygulama Hakkında';

  @override
  String get settingsContactDesc =>
      'Sorularınız veya önerileriniz mi var? Sizden haber almak isteriz.';

  @override
  String get settingsCopyEmail => 'E-postayı Kopyala';

  @override
  String get settingsEmailCopied => 'E-posta kopyalandı';

  @override
  String get settingsLinkCopied => 'Bağlantı kopyalandı';

  @override
  String get settingsLinkCopyFailed => 'Bağlantı kopyalanamadı';

  @override
  String get settingsPageLink => 'Sayfa Bağlantısı';

  @override
  String get settingsCopyLink => 'Bağlantıyı Kopyala';

  @override
  String settingsRateTitle(String appName) {
    return '$appName uygulamasını değerlendir';
  }

  @override
  String get settingsRateDesc =>
      'Uygulamayı beğendiniz mi? Bir yıldıza dokunun.';

  @override
  String settingsRateThanks(int stars) {
    return '$stars/5 puanınız için teşekkürler!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Sözdizimi vurgulama, doğrulama ve temalara sahip hızlı mobil JSON düzenleyici.\n\nSürüm $version';
  }

  @override
  String get appearanceSubtitle => 'JSON Editor\'ün görünümünü seçin.';

  @override
  String get appearanceThemeSection => 'UYGULAMA TEMASI';

  @override
  String get appearanceSystem => 'Sistem';

  @override
  String get appearanceSystemSubtitle => 'Cihaz görünümünü takip et';

  @override
  String get appearanceDark => 'Koyu';

  @override
  String get appearanceDarkSubtitle => 'Düşük parlamalı düzenleyici';

  @override
  String get appearanceLight => 'Açık';

  @override
  String get appearanceLightSubtitle => 'Parlak ve yüksek kontrast';

  @override
  String get appearanceEditorSection => 'DÜZENLEYİCİ TERCİHLERİ';

  @override
  String get appearanceFontSize => 'Yazı tipi boyutu';

  @override
  String get appearanceIndentation => 'Girinti';

  @override
  String appearanceSpaces(int count) {
    return '$count boşluk';
  }

  @override
  String get appearanceLineNumbers => 'Satır numaraları';

  @override
  String get appearanceWordWrap => 'Satır kaydırma';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageHeading => 'Dilinizi seçin';

  @override
  String get languageSubtitle =>
      'JSON Editor için tercih ettiğiniz dili seçin.';

  @override
  String get languageSearchHint => 'Dil ara...';

  @override
  String get languageSavedNote => 'Dil tercihiniz bu cihazda kaydedilir.';

  @override
  String get languageNoResults => 'Dil bulunamadı';

  @override
  String get legalTitle => 'Gizlilik ve Şartlar';

  @override
  String get legalPrivacyTitle => 'Gizlilik Politikası';

  @override
  String legalPrivacyBody(String appName) {
    return 'Tüm JSON dosyaları cihazınızda yerel olarak saklanır. $appName dosyalarınızı paylaşmaz.';
  }

  @override
  String get legalTermsTitle => 'Şartlar ve Koşullar';

  @override
  String legalTermsBody(String appName) {
    return '$appName herhangi bir garanti olmaksızın \"olduğu gibi\" sunulur.';
  }

  @override
  String get subTitle => 'Abonelik / PRO';

  @override
  String get subHeroTitle => 'JSON Editor\'ün tüm\npotansiyelini açın';

  @override
  String get subHeroSubtitle =>
      'PRO ile daha fazla kontrol, verimlilik ve güçlü araçlar.';

  @override
  String get subIncludedUpper => 'ÇALIŞMA ALANINA DAHİL';

  @override
  String get subBenefit1Title => 'JSON Kod Düzenleyici';

  @override
  String get subBenefit1Subtitle =>
      'Sözdizimi vurgulama, satır numaraları ve canlı doğrulama';

  @override
  String get subBenefit2Title => 'Etkileşimli Ağaç Görünümü';

  @override
  String get subBenefit2Subtitle =>
      'İç içe JSON düğümlerini kolayca keşfedin ve kopyalayın';

  @override
  String get subBenefit3Title => 'Sözdizimi Doğrulayıcı';

  @override
  String get subBenefit3Subtitle => 'Satır ve sütun bilgisiyle hataları bulun';

  @override
  String get subBillingTitle => 'Mağaza faturalandırması bağlı değil';

  @override
  String get subBillingSubtitle =>
      'Uygulama içi satın alma yapılandırıldığında planlar burada görünecek.';
}
