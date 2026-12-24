// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Ruang kerja JSON Anda';

  @override
  String get splashSubtitle => 'Ruang kerja JSON Anda';

  @override
  String get commonBack => 'Kembali';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonClose => 'Tutup';

  @override
  String get commonSave => 'Simpan';

  @override
  String get commonSaved => 'Tersimpan';

  @override
  String get commonDelete => 'Hapus';

  @override
  String get commonRename => 'Ganti Nama';

  @override
  String get commonOpen => 'Buka';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Lanjut';

  @override
  String get commonSkip => 'Lewati';

  @override
  String get commonSubmit => 'Kirim';

  @override
  String get commonSearch => 'Cari';

  @override
  String get commonShare => 'Bagikan';

  @override
  String get commonCopy => 'Salin';

  @override
  String get commonUndo => 'Urungkan';

  @override
  String get commonRedo => 'Ulangi';

  @override
  String get commonFormat => 'Format';

  @override
  String get commonMinify => 'Perkecil';

  @override
  String get commonValidate => 'Validasi';

  @override
  String get commonMoreOptions => 'Opsi lainnya';

  @override
  String get onboardingTitle1 => 'Edit JSON Jadi Mudah.';

  @override
  String get onboardingDesc1 =>
      'Ruang kerja bersih dan kuat untuk membuat, mengedit, dan mengelola file JSON Anda.';

  @override
  String get onboardingTitle2 => 'Semua yang Anda Butuhkan.';

  @override
  String get onboardingDesc2 =>
      'Format, validasi, rapikan, dan perkecil JSON dengan alat bawaan yang canggih.';

  @override
  String get onboardingTitle3 => 'File Anda, Ruang Anda.';

  @override
  String get onboardingDesc3 =>
      'Impor, atur, simpan, dan akses file JSON kapan pun Anda membutuhkannya.';

  @override
  String get onboardingTitle4 => 'Mulai Buat Sesuatu yang Hebat.';

  @override
  String get onboardingDesc4 =>
      'Semua yang Anda butuhkan untuk pengeditan JSON yang lancar ada di ujung jari Anda.';

  @override
  String get onboardingGetStarted => 'Mulai';

  @override
  String get onboardingChipBeautify => 'Rapikan';

  @override
  String get homeCloseSearch => 'Tutup pencarian';

  @override
  String get homeSearchFiles => 'Cari file';

  @override
  String get homeSearchHint => 'Cari file JSON...';

  @override
  String get homeWelcomeEyebrow => 'SELAMAT DATANG DI\nRUANG KERJA ANDA';

  @override
  String get homeWelcomeTitle1 => 'Buat JSON';

  @override
  String get homeWelcomeTitle2 => 'lebih sederhana.';

  @override
  String get homeWelcomeSubtitle =>
      'Buat, edit, dan jelajahi data Anda dengan mudah.';

  @override
  String get homeGetStarted => 'Mulai';

  @override
  String get homeCreateNewFile => 'Buat File Baru';

  @override
  String get homeStartFromScratch => 'Mulai dari awal';

  @override
  String get homeImportFile => 'Impor File';

  @override
  String get homeBrowseDeviceStorage => 'Telusuri penyimpanan';

  @override
  String get homeQuickAccess => 'Akses Cepat';

  @override
  String get homeRecentFiles => 'File Terbaru';

  @override
  String homeRecentFilesSubtitle(int count) {
    return '$count file · Lanjutkan pekerjaan Anda';
  }

  @override
  String get homeOpenWithUrl => 'Buka File dengan URL';

  @override
  String get homeOpenWithUrlSubtitle => 'Muat JSON langsung dari tautan web';

  @override
  String get homeExploreJson => 'Jelajahi JSON';

  @override
  String get homeEditor => 'Editor';

  @override
  String get homeTreeView => 'Tampilan Pohon';

  @override
  String get homeNoMatchingFiles => 'Tidak ada file yang cocok';

  @override
  String get homeTryDifferentFilename => 'Coba nama file lain.';

  @override
  String get navHome => 'Beranda';

  @override
  String get navNew => 'Baru';

  @override
  String get navFiles => 'File';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get dialogSaveNewFile => 'Simpan File Baru';

  @override
  String get dialogEnterFileName => 'Masukkan nama untuk file JSON baru Anda.';

  @override
  String get errorEmptyFileName => 'Harap masukkan nama file.';

  @override
  String get errorNameBeforeJson => 'Masukkan nama sebelum .json.';

  @override
  String get errorFileExists => 'File dengan nama ini sudah ada.';

  @override
  String get errorCouldNotReadFile => 'Tidak dapat membaca file yang dipilih.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'File JSON tidak valid: $message';
  }

  @override
  String get errorInvalidUtf8 =>
      'File yang dipilih bukan teks UTF-8 yang valid.';

  @override
  String errorImportFailed(String error) {
    return 'Gagal mengimpor file: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'Tempel tautan langsung ke file JSON.';

  @override
  String get errorInvalidUrl =>
      'Masukkan URL http:// atau https:// yang valid.';

  @override
  String errorHttpStatus(int code) {
    return 'Server mengembalikan HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'URL tidak mengembalikan JSON yang valid.';

  @override
  String get errorNetwork => 'Kesalahan jaringan. Periksa koneksi Anda.';

  @override
  String get errorCouldNotLoadUrl => 'Tidak dapat memuat JSON dari URL ini.';

  @override
  String get filesTitle => 'File Saya';

  @override
  String get filesSortTooltip => 'Urutkan file';

  @override
  String get sortRecentlyModified => 'Baru Diubah';

  @override
  String get sortRecentlyOpened => 'Baru Dibuka';

  @override
  String get sortNameAsc => 'Nama: A–Z';

  @override
  String get sortNameDesc => 'Nama: Z–A';

  @override
  String get sortOldestFirst => 'Terlama Dulu';

  @override
  String get sortNewestFirst => 'Terbaru Dulu';

  @override
  String get filesEmptyTitle => 'Belum ada file JSON';

  @override
  String get filesEmptySubtitle => 'Buat file baru dari layar Beranda.';

  @override
  String get filesNoMatchingSubtitle => 'Coba kata kunci pencarian lain.';

  @override
  String get filesSectionRecent => 'FILE TERBARU';

  @override
  String get filesSectionAll => 'SEMUA FILE';

  @override
  String get filesRenameTitle => 'Ganti Nama File';

  @override
  String get filesRenameEmptyError => 'Nama file tidak boleh kosong.';

  @override
  String get filesRenameInvalidCharsError =>
      'Karakter tidak valid dalam nama file.';

  @override
  String get filesDeleteTitle => 'Hapus File';

  @override
  String filesDeleteConfirm(String name) {
    return 'Yakin ingin menghapus \"$name\"?';
  }

  @override
  String get editorCodeTab => 'Kode';

  @override
  String get editorTreeTab => 'Pohon';

  @override
  String get editorFindHint => 'Cari di JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count hasil';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Belum disimpan · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Draf · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Tersimpan · $bytes B';
  }

  @override
  String get editorStructure => 'STRUKTUR';

  @override
  String get editorJsonSource => 'SUMBER JSON';

  @override
  String get editorRootKeys => 'KUNCI AKAR';

  @override
  String editorSpacesUpper(int count) {
    return '$count SPASI';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Brs $line, Kol $col';
  }

  @override
  String editorPath(String path) {
    return 'Jalur: $path';
  }

  @override
  String get editorTreeHint => 'Ketuk panah untuk membuka atau menutup grup.';

  @override
  String get editorTreeSyntaxError =>
      'Perbaiki kesalahan sintaks di tampilan Kode.';

  @override
  String get editorNothingToUndo => 'Tidak ada yang bisa diurungkan';

  @override
  String get editorNothingToRedo => 'Tidak ada yang bisa diulangi';

  @override
  String editorFormattedWith(int count) {
    return 'Diformat dengan $count spasi';
  }

  @override
  String get editorFixBeforeFormat =>
      'Perbaiki kesalahan sintaks sebelum memformat';

  @override
  String get editorMinified => 'JSON diperkecil';

  @override
  String get editorFixBeforeMinify =>
      'Perbaiki kesalahan sintaks sebelum memperkecil';

  @override
  String get editorCopiedJson => 'JSON disalin ke papan klip';

  @override
  String editorRenamedTo(String name) {
    return 'Diganti nama menjadi $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return '$name disimpan ke perangkat';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Gagal menyimpan ke perangkat: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return '$name disimpan di aplikasi';
  }

  @override
  String editorFailedSave(String error) {
    return 'Gagal menyimpan file: $error';
  }

  @override
  String get editorValidJson => 'JSON valid';

  @override
  String get editorEmpty => 'Editor kosong';

  @override
  String get editorSyntaxError => 'Kesalahan sintaks ditemukan';

  @override
  String editorIndentSet(int count) {
    return 'Indentasi diatur ke $count spasi';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return '$name dibagikan melalui $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'File ini akan dihapus secara permanen.';

  @override
  String get menuMinifyJson => 'Perkecil JSON';

  @override
  String get menuCopyJson => 'Salin JSON';

  @override
  String get menuFormatJson => 'Format JSON';

  @override
  String get menuValidateJson => 'Validasi JSON';

  @override
  String get menuShareFile => 'Bagikan file';

  @override
  String get sheetDocumentTools => 'ALAT DOKUMEN';

  @override
  String get sheetDocumentActions => 'Tindakan dokumen';

  @override
  String get sheetFormatSubtitle => 'Terapkan indentasi konsisten';

  @override
  String get sheetMinifySubtitle => 'Hapus spasi dan baris baru';

  @override
  String get sheetValidateSubtitle => 'Periksa kesalahan sintaks';

  @override
  String get sheetCopySubtitle => 'Salin teks ke papan klip';

  @override
  String get sheetShareSubtitle => 'Kirim salinan .json';

  @override
  String get sheetSaveJsonUpper => 'SIMPAN JSON';

  @override
  String get sheetRenameFileUpper => 'GANTI NAMA FILE';

  @override
  String get sheetSaveJson => 'Simpan JSON';

  @override
  String get sheetRenameJson => 'Ganti Nama JSON';

  @override
  String get sheetFileName => 'Nama file';

  @override
  String get sheetFileNameEmpty => 'Nama file tidak boleh kosong.';

  @override
  String get sheetInvalidChars => 'Hindari karakter: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Lokasi penyimpanan';

  @override
  String get sheetInApp => 'Di Aplikasi';

  @override
  String get sheetInAppSubtitle => 'Simpan pribadi di dalam JSON Editor.';

  @override
  String get sheetOnDevice => 'Di Perangkat Saya';

  @override
  String get sheetOnDeviceSubtitle => 'Pilih folder di ponsel Anda.';

  @override
  String get sheetShareCopyUpper => 'BAGIKAN SALINAN';

  @override
  String get sheetShareJson => 'Bagikan JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'Dokumen JSON · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'Tidak ada file aktif';

  @override
  String get treeNoJsonOpen => 'Tidak ada file JSON yang terbuka.';

  @override
  String get treeFileEmpty => 'File ini kosong.';

  @override
  String get treeExpandAll => 'Buka Semua';

  @override
  String get treeCollapseAll => 'Tutup Semua';

  @override
  String get treeOpenInEditor => 'Buka di Editor';

  @override
  String get treeSearchHint => 'Cari kunci atau nilai…';

  @override
  String get treeCopyNode => 'Salin simpul';

  @override
  String treeCopiedLabel(String label) {
    return '$label disalin';
  }

  @override
  String get treeCannotBuild => 'Tidak dapat membuat tampilan pohon';

  @override
  String get treeNoActiveJsonFile => 'Tidak ada File JSON Aktif';

  @override
  String get treeUnableToParse => 'Tidak dapat mengurai JSON.';

  @override
  String get treeFixInEditor => 'Perbaiki di Editor';

  @override
  String get treeCreateOpenFile => 'Buat / Buka File';

  @override
  String get validateTitle => 'Validasi JSON';

  @override
  String get validateRevalidate => 'Validasi Ulang';

  @override
  String get validateValid => 'JSON Valid';

  @override
  String get validateInvalid => 'JSON Tidak Valid';

  @override
  String get validateNoFile => 'Tidak Ada File Aktif';

  @override
  String get validateEmptyDraft => 'Draf Kosong';

  @override
  String validatePassed(String name) {
    return '$name lulus validasi tanpa kesalahan.';
  }

  @override
  String get validateErrorFound => 'Kesalahan sintaks ditemukan.';

  @override
  String get validateCreatePrompt =>
      'Buat atau buka file JSON untuk divalidasi.';

  @override
  String get validateAddContentPrompt => 'Tambahkan konten JSON di editor.';

  @override
  String get validateRootType => 'Tipe Akar';

  @override
  String get validateKeysItems => 'Kunci / Item';

  @override
  String get validateMaxDepth => 'Kedalaman Maks.';

  @override
  String get validateFileSize => 'Ukuran File';

  @override
  String validateBytes(int bytes) {
    return '$bytes byte';
  }

  @override
  String validateLine(int line) {
    return 'Baris $line';
  }

  @override
  String validateCol(int col) {
    return 'Kolom $col';
  }

  @override
  String get validateOpenEditor => 'Buka Editor';

  @override
  String get validateToastValid => 'JSON valid.';

  @override
  String get validateToastInvalid => 'JSON tidak valid terdeteksi.';

  @override
  String get validateToastEmpty => 'Tidak ada konten JSON.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsSubscription => 'Langganan / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Buka semua fitur';

  @override
  String get settingsContactUs => 'Hubungi Kami';

  @override
  String get settingsShareApp => 'Bagikan Aplikasi';

  @override
  String get settingsRateUs => 'Beri Nilai';

  @override
  String get settingsLegal => 'Privasi & Ketentuan';

  @override
  String get settingsAboutApp => 'Tentang Aplikasi';

  @override
  String get settingsContactDesc =>
      'Ada pertanyaan atau saran? Kami senang mendengarnya.';

  @override
  String get settingsCopyEmail => 'Salin Email';

  @override
  String get settingsEmailCopied => 'Email disalin';

  @override
  String get settingsLinkCopied => 'Tautan berhasil disalin';

  @override
  String get settingsLinkCopyFailed => 'Tidak dapat menyalin tautan';

  @override
  String get settingsPageLink => 'Tautan Halaman';

  @override
  String get settingsCopyLink => 'Salin Tautan';

  @override
  String settingsRateTitle(String appName) {
    return 'Beri nilai $appName';
  }

  @override
  String get settingsRateDesc =>
      'Suka aplikasi ini? Ketuk bintang untuk menilai.';

  @override
  String settingsRateThanks(int stars) {
    return 'Terima kasih atas nilai $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Editor JSON seluler cepat dengan penyorotan sintaks, validasi, dan tema.\n\nVersi $version';
  }

  @override
  String get appearanceSubtitle =>
      'Pilih tampilan JSON Editor di perangkat ini.';

  @override
  String get appearanceThemeSection => 'TEMA APLIKASI';

  @override
  String get appearanceSystem => 'Sistem';

  @override
  String get appearanceSystemSubtitle => 'Ikuti tampilan perangkat';

  @override
  String get appearanceDark => 'Gelap';

  @override
  String get appearanceDarkSubtitle => 'Editor dan menu redup';

  @override
  String get appearanceLight => 'Terang';

  @override
  String get appearanceLightSubtitle => 'Latar terang dan kontras tinggi';

  @override
  String get appearanceEditorSection => 'PREFERENSI EDITOR';

  @override
  String get appearanceFontSize => 'Ukuran font';

  @override
  String get appearanceIndentation => 'Indentasi';

  @override
  String appearanceSpaces(int count) {
    return '$count spasi';
  }

  @override
  String get appearanceLineNumbers => 'Nomor baris';

  @override
  String get appearanceWordWrap => 'Bungkus kata';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageHeading => 'Pilih bahasa Anda';

  @override
  String get languageSubtitle => 'Pilih bahasa pilihan Anda untuk JSON Editor.';

  @override
  String get languageSearchHint => 'Cari bahasa...';

  @override
  String get languageSavedNote =>
      'Preferensi bahasa disimpan di perangkat ini.';

  @override
  String get languageNoResults => 'Bahasa tidak ditemukan';

  @override
  String get legalTitle => 'Privasi & Ketentuan';

  @override
  String get legalPrivacyTitle => 'Kebijakan Privasi';

  @override
  String legalPrivacyBody(String appName) {
    return 'Semua file JSON disimpan secara lokal. $appName tidak membagikan file Anda.';
  }

  @override
  String get legalTermsTitle => 'Syarat dan Ketentuan';

  @override
  String legalTermsBody(String appName) {
    return '$appName disediakan \"apa adanya\" tanpa jaminan. Selalu simpan cadangan.';
  }

  @override
  String get subTitle => 'Langganan / PRO';

  @override
  String get subHeroTitle => 'Buka potensi penuh\nJSON Editor';

  @override
  String get subHeroSubtitle =>
      'Kontrol, produktivitas, dan alat lebih kuat dengan PRO.';

  @override
  String get subIncludedUpper => 'TERMASUK DI RUANG KERJA';

  @override
  String get subBenefit1Title => 'Editor Kode JSON';

  @override
  String get subBenefit1Subtitle =>
      'Penyorotan sintaks, nomor baris, dan validasi langsung';

  @override
  String get subBenefit2Title => 'Tampilan Pohon Interaktif';

  @override
  String get subBenefit2Subtitle =>
      'Jelajahi, cari, dan salin node JSON dengan mudah';

  @override
  String get subBenefit3Title => 'Validator Sintaks';

  @override
  String get subBenefit3Subtitle => 'Temukan kesalahan dengan baris dan kolom';

  @override
  String get subBillingTitle => 'Penagihan toko belum terhubung';

  @override
  String get subBillingSubtitle =>
      'Paket langganan akan muncul setelah penagihan dikonfigurasi.';
}
