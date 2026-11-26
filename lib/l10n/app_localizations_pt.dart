// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class TCloudLocalizationsPt extends TCloudLocalizations {
  TCloudLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'TCloud';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionCreate => 'Criar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get actionSave => 'Salvar';

  @override
  String get actionClose => 'Fechar';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get actionShare => 'Compartilhar';

  @override
  String get actionDownload => 'Baixar';

  @override
  String get actionNew => 'Novo';

  @override
  String get actionApply => 'Aplicar';

  @override
  String get actionClear => 'Limpar';

  @override
  String get actionSearch => 'Buscar';

  @override
  String get actionSelectAll => 'Selecionar tudo';

  @override
  String get actionMoreOptions => 'Mais';

  @override
  String get actionDone => 'Concluído';

  @override
  String get navPhotos => 'Fotos';

  @override
  String get navFiles => 'Arquivos';

  @override
  String get navTransfers => 'Transferências';

  @override
  String get navPeople => 'Pessoas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get settingsPrivacy => 'Privacidade';

  @override
  String get searchScopeAllFolders => 'Busca em todas as pastas';

  @override
  String get searchScopeThisDevice => 'Busca neste dispositivo';

  @override
  String get searchScopeThisFolder => 'Busca nesta pasta';

  @override
  String get selectionOnboardingTitle => 'Seleção de arquivos';

  @override
  String get selectionOnboardingStepOne =>
      'Toque em Selecionar para ativar a seleção em lote.';

  @override
  String get selectionOnboardingStepTwo =>
      'Toque nos itens para selecioná-los; use as ações abaixo para organizar ou compartilhar.';

  @override
  String get actionNext => 'Próximo';

  @override
  String get viewerSwipeHint => 'Arraste para o lado para ver o próximo item';

  @override
  String get viewerZoomIn => 'Ampliar';

  @override
  String get viewerZoomReset => 'Ajustar à tela';

  @override
  String get filterPeriod => 'Período';

  @override
  String get filterSize => 'Tamanho';

  @override
  String get filterByPerson => 'Filtrar por pessoa';

  @override
  String get filterApply => 'Aplicar filtros';

  @override
  String get filterAnyone => 'Qualquer pessoa';

  @override
  String get filterAll => 'Todos';

  @override
  String get emptyNoFiles => 'Nenhum arquivo nesta pasta.';

  @override
  String get emptyNoResults => 'Nenhum resultado para esta busca.';

  @override
  String get emptyNoMedia => 'Nenhuma foto ou vídeo encontrado.';

  @override
  String get errorGeneric => 'Não foi possível concluir a operação.';

  @override
  String get errorLoadPeople => 'Não foi possível carregar as pessoas.';

  @override
  String get errorOpenFile => 'Não foi possível abrir o arquivo.';

  @override
  String get errorCreateFolder => 'Não foi possível criar a pasta.';

  @override
  String get errorMove => 'Não foi possível mover.';

  @override
  String get errorDelete => 'Não foi possível excluir.';

  @override
  String get errorShare => 'Não foi possível compartilhar.';

  @override
  String get errorDownload => 'Não foi possível baixar.';

  @override
  String get errorScan => 'Não foi possível digitalizar.';

  @override
  String get successFilesDeleted => 'Arquivos excluídos.';

  @override
  String successFolderCreated(String name) {
    return 'Pasta \"$name\" criada.';
  }

  @override
  String successAvailableOffline(int count) {
    return '$count item(ns) disponível(is) offline.';
  }

  @override
  String successFavorited(int count) {
    return '$count item(ns) favoritado(s).';
  }

  @override
  String mediaCount(int count) {
    return '$count mídias';
  }

  @override
  String get newAlbum => 'Novo álbum';

  @override
  String get quickGuide => 'Ver guia rápido';

  @override
  String get detailsAndInfo => 'Detalhes e informações';

  @override
  String get shareCopy => 'Compartilhar uma cópia';

  @override
  String get deleteWarning => 'O arquivo não é apagado imediatamente.';

  @override
  String get savePdfToCloud => 'Salvar PDF no TCloud';

  @override
  String get savePagesAsImages => 'Salvar páginas como imagens';

  @override
  String get extractTextOcr => 'Extrair texto (OCR)';

  @override
  String charactersCount(int count) {
    return '$count caracteres';
  }

  @override
  String duplicatesPossible(int count) {
    return '$count possível(is) duplicado(s)';
  }

  @override
  String largeFilesAbove(int count) {
    return '$count arquivo(s) acima de 100 MB';
  }

  @override
  String get reviewLargestFirst => 'Revise os maiores primeiro.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsStorage => 'Armazenamento';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsVersion => 'Versão';

  @override
  String get updateAvailable => 'Atualização disponível';

  @override
  String get updateDownload => 'Baixar atualização';

  @override
  String get updateLater => 'Depois';

  @override
  String get updatePermissionTitle => 'Permitir atualizações do TCloud';

  @override
  String get updateOpenSettings => 'Abrir configuração';

  @override
  String get updateChecking => 'Verificando atualizações...';

  @override
  String get updateCheckAgain => 'Verificar novamente';

  @override
  String get updateInstall => 'Instalar atualização';

  @override
  String get updateNow => 'Atualizar agora';

  @override
  String get errorLoadMore => 'Não foi possível carregar mais.';

  @override
  String successFileAvailableOffline(String name) {
    return '$name disponível offline.';
  }

  @override
  String get errorMakeOffline => 'Falha ao disponibilizar offline.';

  @override
  String get successFolderLinkCopied =>
      'Link da pasta copiado. Válido por 7 dias.';

  @override
  String get errorShareFolder => 'Não foi possível compartilhar a pasta.';

  @override
  String get infoAddedAt => 'Adicionado em';

  @override
  String get infoDuration => 'Duração';

  @override
  String get infoAvailability => 'Disponibilidade';

  @override
  String get infoInformation => 'Informações';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionDownloadOffline => 'Baixar / Disponível offline';

  @override
  String get actionSelect => 'Selecionar';

  @override
  String selectedCount(int count) {
    return '$count selecionado(s)';
  }

  @override
  String get actionMoveToFolder => 'Mover para pasta';

  @override
  String get actionMakeOffline => 'Disponibilizar offline';

  @override
  String get actionGroupByFace => 'Agrupar por rosto';

  @override
  String get actionShareFolder => 'Compartilhar pasta';

  @override
  String get actionSortBy => 'Ordenar por';

  @override
  String get sortRecent => 'Mais recentes';

  @override
  String get sortName => 'Nome';

  @override
  String get sortSize => 'Tamanho';

  @override
  String get sortType => 'Tipo';

  @override
  String get actionAddFile => 'Adicionar arquivo';

  @override
  String filterAllCount(int count) {
    return 'Todos ($count)';
  }

  @override
  String filterPhotosCount(int count) {
    return 'Fotos ($count)';
  }

  @override
  String filterVideosCount(int count) {
    return 'Vídeos ($count)';
  }

  @override
  String get actionClearSearchFilters => 'Limpar busca e filtros';

  @override
  String get faceDeleteTitle => 'Apagar dados de rostos?';

  @override
  String get faceDeleteAction => 'Apagar dados';

  @override
  String get faceDeleted => 'Dados de rostos apagados do aparelho.';

  @override
  String get actionNotNow => 'Agora não';

  @override
  String get faceAlbumEmpty => 'Este álbum não contém fotos ou vídeos.';

  @override
  String get faceAnalysisPaused =>
      'Análise pausada. Você pode continuar depois.';

  @override
  String get faceAnalysisInterrupted =>
      'Análise interrompida após a imagem em andamento.';

  @override
  String get faceDeleteData => 'Apagar dados de rostos';

  @override
  String get actionPause => 'Pausar';

  @override
  String get faceAnalyze => 'Analisar rostos';

  @override
  String get facePersonName => 'Nome da pessoa';

  @override
  String get errorRename => 'Não foi possível renomear.';

  @override
  String get faceNoOtherGroup => 'Não há outro grupo neste álbum.';

  @override
  String get faceCombineWith => 'Combinar com';

  @override
  String get faceCombineHint =>
      'As fotos e o nome do outro grupo serão mantidos.';

  @override
  String facePhotoCount(int count) {
    return '$count fotos';
  }

  @override
  String get errorCombineGroups => 'Não foi possível combinar os grupos.';

  @override
  String get faceNoOtherPerson => 'Não há outra pessoa neste álbum.';

  @override
  String get faceMoveToOther => 'Mover para outra pessoa';

  @override
  String get faceMoveHint => 'Os arquivos originais não serão alterados.';

  @override
  String faceItemCount(int count) {
    return '$count itens';
  }

  @override
  String get errorMoveItems => 'Não foi possível mover os itens.';

  @override
  String get errorUpdateGroup => 'Não foi possível atualizar o grupo.';

  @override
  String get faceSplitTitle => 'Separar fotos deste grupo?';

  @override
  String get faceSplitAction => 'Separar fotos';

  @override
  String get errorSplitPhotos => 'Não foi possível separar as fotos.';

  @override
  String get faceMarkReviewed => 'Marcar como revisado';

  @override
  String get faceCombineOther => 'Combinar com outra pessoa';

  @override
  String get actionRename => 'Renomear';

  @override
  String faceSplitSelected(int count) {
    return 'Separar $count item(ns)';
  }

  @override
  String get languageSystem => 'Seguir o sistema';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageDescription => 'Escolha o idioma dos textos do TCloud.';

  @override
  String get syncQueueTitle => 'Sincronização';

  @override
  String get actionRefreshQueue => 'Atualizar fila';

  @override
  String get syncStateStalled => 'Sincronização demorando mais que o normal';

  @override
  String get syncStateRunning => 'Sincronizando agora';

  @override
  String get syncStatePending => 'Arquivos aguardando';

  @override
  String get syncStateIdle => 'Tudo em dia';

  @override
  String syncProgressCounts(int done, int total, int uploaded) {
    return '$done de $total concluído(s) · $uploaded enviado(s)';
  }

  @override
  String syncPendingBackground(int pending) {
    return '$pending arquivo(s) na fila de segundo plano';
  }

  @override
  String syncFailuresNotice(int failed) {
    return '$failed com falha; o TCloud tentará novamente automaticamente.';
  }

  @override
  String syncSpeed(String perMinute) {
    return '$perMinute arquivo(s)/min';
  }

  @override
  String syncEta(int minutes) {
    return 'cerca de $minutes min restantes';
  }

  @override
  String get syncStalledDetail =>
      'O item atual será preservado na fila e retomado automaticamente sem recomeçar os concluídos.';

  @override
  String get syncRetrying => 'Sincronizando...';

  @override
  String get actionRetrySync => 'Tentar sincronizar novamente';

  @override
  String get syncQueueFilesHeader => 'ARQUIVOS';

  @override
  String get syncQueueEmpty => 'Nenhum arquivo aguardando';

  @override
  String get syncItemFallbackName => 'Arquivo';

  @override
  String get syncItemQueued => 'na fila';

  @override
  String get errorRefreshQueue => 'Não foi possível atualizar a fila.';

  @override
  String get errorSyncFailed => 'Não foi possível sincronizar.';

  @override
  String syncResultSummary(int uploaded, int failed, int pending) {
    return '$uploaded enviado(s), $failed com falha e $pending pendente(s).';
  }
}
