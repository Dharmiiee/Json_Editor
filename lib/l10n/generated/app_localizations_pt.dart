// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'JSON Editor';

  @override
  String get appSubtitle => 'Seu espaço de trabalho JSON';

  @override
  String get splashSubtitle => 'Seu espaço de trabalho JSON';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonSaved => 'Salvo';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonRename => 'Renomear';

  @override
  String get commonOpen => 'Abrir';

  @override
  String get commonOk => 'OK';

  @override
  String get commonNext => 'Próximo';

  @override
  String get commonSkip => 'Pular';

  @override
  String get commonSubmit => 'Enviar';

  @override
  String get commonSearch => 'Pesquisar';

  @override
  String get commonShare => 'Compartilhar';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonUndo => 'Desfazer';

  @override
  String get commonRedo => 'Refazer';

  @override
  String get commonFormat => 'Formatar';

  @override
  String get commonMinify => 'Minificar';

  @override
  String get commonValidate => 'Validar';

  @override
  String get commonMoreOptions => 'Mais opções';

  @override
  String get onboardingTitle1 => 'Edição JSON simplificada.';

  @override
  String get onboardingDesc1 =>
      'Um espaço limpo e poderoso para criar, editar e gerenciar seus arquivos JSON.';

  @override
  String get onboardingTitle2 => 'Tudo para editar.';

  @override
  String get onboardingDesc2 =>
      'Formate, valide, embeleze e minifique JSON com ferramentas integradas.';

  @override
  String get onboardingTitle3 => 'Seus arquivos, seu espaço.';

  @override
  String get onboardingDesc3 =>
      'Importe, organize, salve e acesse seus arquivos JSON quando precisar.';

  @override
  String get onboardingTitle4 => 'Comece a criar algo incrível.';

  @override
  String get onboardingDesc4 =>
      'Tudo o que você precisa para editar JSON com facilidade.';

  @override
  String get onboardingGetStarted => 'Começar';

  @override
  String get onboardingChipBeautify => 'Embelezar';

  @override
  String get homeCloseSearch => 'Fechar pesquisa';

  @override
  String get homeSearchFiles => 'Pesquisar arquivos';

  @override
  String get homeSearchHint => 'Pesquisar arquivos JSON...';

  @override
  String get homeWelcomeEyebrow => 'BEM-VINDO AO\nSEU ESPAÇO';

  @override
  String get homeWelcomeTitle1 => 'Torne o JSON';

  @override
  String get homeWelcomeTitle2 => 'simples.';

  @override
  String get homeWelcomeSubtitle =>
      'Crie, edite e explore seus dados sem esforço.';

  @override
  String get homeGetStarted => 'Começar';

  @override
  String get homeCreateNewFile => 'Criar novo arquivo';

  @override
  String get homeStartFromScratch => 'Começar do zero';

  @override
  String get homeImportFile => 'Importar arquivo';

  @override
  String get homeBrowseDeviceStorage => 'Explorar armazenamento';

  @override
  String get homeQuickAccess => 'Acesso rápido';

  @override
  String get homeRecentFiles => 'Arquivos recentes';

  @override
  String homeRecentFilesSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos · Continue de onde parou',
      one: '1 arquivo · Continue de onde parou',
      zero: '0 arquivos · Continue de onde parou',
    );
    return '$_temp0';
  }

  @override
  String get homeOpenWithUrl => 'Abrir arquivo por URL';

  @override
  String get homeOpenWithUrlSubtitle => 'Carregar JSON diretamente de um link';

  @override
  String get homeExploreJson => 'Explorar JSON';

  @override
  String get homeEditor => 'Editor';

  @override
  String get homeTreeView => 'Árvore';

  @override
  String get homeNoMatchingFiles => 'Nenhum arquivo encontrado';

  @override
  String get homeTryDifferentFilename => 'Tente outro nome de arquivo.';

  @override
  String get navHome => 'Início';

  @override
  String get navNew => 'Novo';

  @override
  String get navFiles => 'Arquivos';

  @override
  String get navSettings => 'Configurações';

  @override
  String get dialogSaveNewFile => 'Salvar novo arquivo';

  @override
  String get dialogEnterFileName => 'Digite um nome para o novo arquivo JSON.';

  @override
  String get errorEmptyFileName => 'Digite um nome de arquivo.';

  @override
  String get errorNameBeforeJson => 'Digite um nome antes de .json.';

  @override
  String get errorFileExists => 'Já existe um arquivo com este nome.';

  @override
  String get errorCouldNotReadFile =>
      'Não foi possível ler o arquivo selecionado.';

  @override
  String errorInvalidJsonFile(String message) {
    return 'Arquivo JSON inválido: $message';
  }

  @override
  String get errorInvalidUtf8 => 'O arquivo selecionado não é UTF-8 válido.';

  @override
  String errorImportFailed(String error) {
    return 'Falha ao importar arquivo: $error';
  }

  @override
  String get dialogPasteJsonUrl => 'Cole um link direto para um arquivo JSON.';

  @override
  String get errorInvalidUrl => 'Digite uma URL http:// ou https:// válida.';

  @override
  String errorHttpStatus(int code) {
    return 'O servidor retornou HTTP $code.';
  }

  @override
  String get errorUrlNotJson => 'A URL não retornou um JSON válido.';

  @override
  String get errorNetwork => 'Erro de rede. Verifique sua conexão.';

  @override
  String get errorCouldNotLoadUrl =>
      'Não foi possível carregar JSON desta URL.';

  @override
  String get filesTitle => 'Meus arquivos';

  @override
  String get filesSortTooltip => 'Ordenar arquivos';

  @override
  String get sortRecentlyModified => 'Modificados recentemente';

  @override
  String get sortRecentlyOpened => 'Abertos recentemente';

  @override
  String get sortNameAsc => 'Nome: A–Z';

  @override
  String get sortNameDesc => 'Nome: Z–A';

  @override
  String get sortOldestFirst => 'Mais antigos primeiro';

  @override
  String get sortNewestFirst => 'Mais recentes primeiro';

  @override
  String get filesEmptyTitle => 'Nenhum arquivo JSON ainda';

  @override
  String get filesEmptySubtitle => 'Crie um novo arquivo na tela inicial.';

  @override
  String get filesNoMatchingSubtitle => 'Tente outro termo de pesquisa.';

  @override
  String get filesSectionRecent => 'ARQUIVOS RECENTES';

  @override
  String get filesSectionAll => 'TODOS OS ARQUIVOS';

  @override
  String get filesRenameTitle => 'Renomear arquivo';

  @override
  String get filesRenameEmptyError => 'O nome não pode ficar vazio.';

  @override
  String get filesRenameInvalidCharsError => 'Caracteres inválidos no nome.';

  @override
  String get filesDeleteTitle => 'Excluir arquivo';

  @override
  String filesDeleteConfirm(String name) {
    return 'Tem certeza de que deseja excluir \"$name\"?';
  }

  @override
  String get editorCodeTab => 'Código';

  @override
  String get editorTreeTab => 'Árvore';

  @override
  String get editorFindHint => 'Localizar em JSON...';

  @override
  String editorSearchHits(int count) {
    return '$count resultados';
  }

  @override
  String editorUnsaved(int bytes) {
    return 'Não salvo · $bytes B';
  }

  @override
  String editorDraft(int bytes) {
    return 'Rascunho · $bytes B';
  }

  @override
  String editorSaved(int bytes) {
    return 'Salvo · $bytes B';
  }

  @override
  String get editorStructure => 'ESTRUTURA';

  @override
  String get editorJsonSource => 'FONTE JSON';

  @override
  String get editorRootKeys => 'CHAVES RAIZ';

  @override
  String editorSpacesUpper(int count) {
    return '$count ESPAÇOS';
  }

  @override
  String editorLineCol(int line, int col) {
    return 'Ln $line, Col $col';
  }

  @override
  String editorPath(String path) {
    return 'Caminho: $path';
  }

  @override
  String get editorTreeHint => 'Toque na seta para expandir ou recolher.';

  @override
  String get editorTreeSyntaxError => 'Corrija erros de sintaxe em Código.';

  @override
  String get editorNothingToUndo => 'Nada para desfazer';

  @override
  String get editorNothingToRedo => 'Nada para refazer';

  @override
  String editorFormattedWith(int count) {
    return 'Formatado com $count espaços';
  }

  @override
  String get editorFixBeforeFormat => 'Corrija erros antes de formatar';

  @override
  String get editorMinified => 'JSON minificado';

  @override
  String get editorFixBeforeMinify => 'Corrija erros antes de minificar';

  @override
  String get editorCopiedJson => 'JSON copiado para a área de transferência';

  @override
  String editorRenamedTo(String name) {
    return 'Renomeado para $name';
  }

  @override
  String editorSavedToDevice(String name) {
    return 'Salvo $name no dispositivo';
  }

  @override
  String editorFailedSaveDevice(String error) {
    return 'Falha ao salvar no dispositivo: $error';
  }

  @override
  String editorSavedInApp(String name) {
    return 'Salvo $name no app';
  }

  @override
  String editorFailedSave(String error) {
    return 'Falha ao salvar arquivo: $error';
  }

  @override
  String get editorValidJson => 'JSON válido';

  @override
  String get editorEmpty => 'O editor está vazio';

  @override
  String get editorSyntaxError => 'Erro de sintaxe encontrado';

  @override
  String editorIndentSet(int count) {
    return 'Indentação definida para $count espaços';
  }

  @override
  String editorSharedVia(String name, String dest) {
    return 'Compartilhado $name via $dest';
  }

  @override
  String editorDeleteConfirmTitle(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get editorDeleteConfirmBody =>
      'Isso removerá permanentemente este arquivo.';

  @override
  String get menuMinifyJson => 'Minificar JSON';

  @override
  String get menuCopyJson => 'Copiar JSON';

  @override
  String get menuFormatJson => 'Formatar JSON';

  @override
  String get menuValidateJson => 'Validar JSON';

  @override
  String get menuShareFile => 'Compartilhar arquivo';

  @override
  String get sheetDocumentTools => 'FERRAMENTAS';

  @override
  String get sheetDocumentActions => 'Ações do documento';

  @override
  String get sheetFormatSubtitle => 'Aplicar indentação consistente';

  @override
  String get sheetMinifySubtitle => 'Remover espaços e quebras de linha';

  @override
  String get sheetValidateSubtitle => 'Verificar erros de sintaxe';

  @override
  String get sheetCopySubtitle => 'Copiar texto para a área de transferência';

  @override
  String get sheetShareSubtitle => 'Enviar uma cópia .json';

  @override
  String get sheetSaveJsonUpper => 'SALVAR JSON';

  @override
  String get sheetRenameFileUpper => 'RENOMEAR ARQUIVO';

  @override
  String get sheetSaveJson => 'Salvar JSON';

  @override
  String get sheetRenameJson => 'Renomear JSON';

  @override
  String get sheetFileName => 'Nome do arquivo';

  @override
  String get sheetFileNameEmpty => 'O nome não pode ficar vazio.';

  @override
  String get sheetInvalidChars => 'Evite caracteres: \\ / : * ? \" < > |';

  @override
  String get sheetStorageDestination => 'Destino de armazenamento';

  @override
  String get sheetInApp => 'No app';

  @override
  String get sheetInAppSubtitle => 'Salvar em privado no JSON Editor.';

  @override
  String get sheetOnDevice => 'No meu dispositivo';

  @override
  String get sheetOnDeviceSubtitle => 'Escolha uma pasta no telefone.';

  @override
  String get sheetShareCopyUpper => 'COMPARTILHAR CÓPIA';

  @override
  String get sheetShareJson => 'Compartilhar JSON';

  @override
  String sheetJsonDocBytes(int bytes) {
    return 'Documento JSON · $bytes B';
  }

  @override
  String get treeNoActiveFile => 'Sem arquivo ativo';

  @override
  String get treeNoJsonOpen => 'Nenhum arquivo JSON aberto.';

  @override
  String get treeFileEmpty => 'Este arquivo está vazio.';

  @override
  String get treeExpandAll => 'Expandir tudo';

  @override
  String get treeCollapseAll => 'Recolher tudo';

  @override
  String get treeOpenInEditor => 'Abrir no editor';

  @override
  String get treeSearchHint => 'Pesquisar chaves ou valores…';

  @override
  String get treeCopyNode => 'Copiar nó';

  @override
  String treeCopiedLabel(String label) {
    return 'Copiado $label';
  }

  @override
  String get treeCannotBuild => 'Não foi possível criar a árvore';

  @override
  String get treeNoActiveJsonFile => 'Sem arquivo JSON ativo';

  @override
  String get treeUnableToParse => 'Não foi possível analisar JSON.';

  @override
  String get treeFixInEditor => 'Corrigir no editor';

  @override
  String get treeCreateOpenFile => 'Criar / Abrir arquivo';

  @override
  String get validateTitle => 'Validar JSON';

  @override
  String get validateRevalidate => 'Revalidar';

  @override
  String get validateValid => 'JSON válido';

  @override
  String get validateInvalid => 'JSON inválido';

  @override
  String get validateNoFile => 'Sem arquivo ativo';

  @override
  String get validateEmptyDraft => 'Rascunho vazio';

  @override
  String validatePassed(String name) {
    return '$name passou na validação sem erros.';
  }

  @override
  String get validateErrorFound => 'Um erro de sintaxe foi encontrado.';

  @override
  String get validateCreatePrompt => 'Crie ou abra um arquivo JSON.';

  @override
  String get validateAddContentPrompt => 'Adicione conteúdo JSON no editor.';

  @override
  String get validateRootType => 'Tipo raiz';

  @override
  String get validateKeysItems => 'Chaves / Itens';

  @override
  String get validateMaxDepth => 'Profundidade máx.';

  @override
  String get validateFileSize => 'Tamanho';

  @override
  String validateBytes(int bytes) {
    return '$bytes bytes';
  }

  @override
  String validateLine(int line) {
    return 'Linha $line';
  }

  @override
  String validateCol(int col) {
    return 'Col $col';
  }

  @override
  String get validateOpenEditor => 'Abrir editor';

  @override
  String get validateToastValid => 'JSON é válido.';

  @override
  String get validateToastInvalid => 'JSON inválido detectado.';

  @override
  String get validateToastEmpty => 'Sem conteúdo JSON.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsSubscription => 'Assinatura / PRO';

  @override
  String get settingsSubscriptionSubtitle => 'Desbloqueie todos os recursos';

  @override
  String get settingsContactUs => 'Fale conosco';

  @override
  String get settingsShareApp => 'Compartilhar app';

  @override
  String get settingsRateUs => 'Avalie-nos';

  @override
  String get settingsLegal => 'Privacidade e Termos';

  @override
  String get settingsAboutApp => 'Sobre o app';

  @override
  String get settingsContactDesc =>
      'Dúvidas ou sugestões? Adoraríamos ouvir você.';

  @override
  String get settingsCopyEmail => 'Copiar e-mail';

  @override
  String get settingsEmailCopied => 'E-mail copiado';

  @override
  String get settingsLinkCopied => 'Link copiado com sucesso';

  @override
  String get settingsLinkCopyFailed => 'Não foi possível copiar o link';

  @override
  String get settingsPageLink => 'Link da página';

  @override
  String get settingsCopyLink => 'Copiar link';

  @override
  String settingsRateTitle(String appName) {
    return 'Avaliar $appName';
  }

  @override
  String get settingsRateDesc => 'Gostando do app? Toque em uma estrela.';

  @override
  String settingsRateThanks(int stars) {
    return 'Obrigado pela nota $stars/5!';
  }

  @override
  String settingsAboutBody(String version) {
    return 'Um editor JSON rápido e limpo com destaque de sintaxe, validação e temas.\n\nVersão $version';
  }

  @override
  String get appearanceSubtitle => 'Escolha a aparência do JSON Editor.';

  @override
  String get appearanceThemeSection => 'TEMA DO APP';

  @override
  String get appearanceSystem => 'Sistema';

  @override
  String get appearanceSystemSubtitle => 'Seguir aparência do dispositivo';

  @override
  String get appearanceDark => 'Escuro';

  @override
  String get appearanceDarkSubtitle => 'Editor e menus com baixo brilho';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceLightSubtitle => 'Tela clara e alto contraste';

  @override
  String get appearanceEditorSection => 'PREFERÊNCIAS DO EDITOR';

  @override
  String get appearanceFontSize => 'Tamanho da fonte';

  @override
  String get appearanceIndentation => 'Indentação';

  @override
  String appearanceSpaces(int count) {
    return '$count espaços';
  }

  @override
  String get appearanceLineNumbers => 'Números de linha';

  @override
  String get appearanceWordWrap => 'Quebra de linha';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageHeading => 'Escolha seu idioma';

  @override
  String get languageSubtitle =>
      'Selecione seu idioma preferido para JSON Editor.';

  @override
  String get languageSearchHint => 'Pesquisar idiomas...';

  @override
  String get languageSavedNote => 'Sua preferência é salva neste dispositivo.';

  @override
  String get languageNoResults => 'Nenhum idioma encontrado';

  @override
  String get legalTitle => 'Privacidade e Termos';

  @override
  String get legalPrivacyTitle => 'Política de Privacidade';

  @override
  String legalPrivacyBody(String appName) {
    return 'Todos os arquivos JSON são armazenados localmente. $appName não compartilha seus arquivos.';
  }

  @override
  String get legalTermsTitle => 'Termos e Condições';

  @override
  String legalTermsBody(String appName) {
    return '$appName é fornecido \"como está\", sem garantias. Faça backups regulares.';
  }

  @override
  String get subTitle => 'Assinatura / PRO';

  @override
  String get subHeroTitle => 'Desbloqueie todo o\npotencial do JSON Editor';

  @override
  String get subHeroSubtitle =>
      'Mais controle, produtividade e ferramentas com PRO.';

  @override
  String get subIncludedUpper => 'INCLUÍDO NO ESPAÇO';

  @override
  String get subBenefit1Title => 'Editor de código JSON';

  @override
  String get subBenefit1Subtitle =>
      'Destaque de sintaxe, linhas e validação ao vivo';

  @override
  String get subBenefit2Title => 'Árvore interativa';

  @override
  String get subBenefit2Subtitle =>
      'Explore, pesquise e copie nós JSON facilmente';

  @override
  String get subBenefit3Title => 'Validador de sintaxe';

  @override
  String get subBenefit3Subtitle => 'Encontre erros com linha e coluna';

  @override
  String get subBillingTitle => 'Cobrança não conectada';

  @override
  String get subBillingSubtitle =>
      'Os planos aparecerão aqui quando a cobrança estiver configurada.';
}
