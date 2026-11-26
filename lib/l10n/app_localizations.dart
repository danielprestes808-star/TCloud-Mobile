import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of TCloudLocalizations
/// returned by `TCloudLocalizations.of(context)`.
///
/// Applications need to include `TCloudLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: TCloudLocalizations.localizationsDelegates,
///   supportedLocales: TCloudLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the TCloudLocalizations.supportedLocales
/// property.
abstract class TCloudLocalizations {
  TCloudLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static TCloudLocalizations of(BuildContext context) {
    return Localizations.of<TCloudLocalizations>(context, TCloudLocalizations)!;
  }

  static const LocalizationsDelegate<TCloudLocalizations> delegate =
      _TCloudLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'TCloud'**
  String get appTitle;

  /// No description provided for @actionCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get actionCancel;

  /// No description provided for @actionCreate.
  ///
  /// In pt, this message translates to:
  /// **'Criar'**
  String get actionCreate;

  /// No description provided for @actionDelete.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get actionDelete;

  /// No description provided for @actionSave.
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get actionSave;

  /// No description provided for @actionClose.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get actionClose;

  /// No description provided for @actionRetry.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get actionRetry;

  /// No description provided for @actionShare.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar'**
  String get actionShare;

  /// No description provided for @actionDownload.
  ///
  /// In pt, this message translates to:
  /// **'Baixar'**
  String get actionDownload;

  /// No description provided for @actionNew.
  ///
  /// In pt, this message translates to:
  /// **'Novo'**
  String get actionNew;

  /// No description provided for @actionApply.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar'**
  String get actionApply;

  /// No description provided for @actionClear.
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get actionClear;

  /// No description provided for @actionSearch.
  ///
  /// In pt, this message translates to:
  /// **'Buscar'**
  String get actionSearch;

  /// No description provided for @actionSelectAll.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar tudo'**
  String get actionSelectAll;

  /// No description provided for @actionMoreOptions.
  ///
  /// In pt, this message translates to:
  /// **'Mais'**
  String get actionMoreOptions;

  /// No description provided for @actionDone.
  ///
  /// In pt, this message translates to:
  /// **'Concluído'**
  String get actionDone;

  /// No description provided for @navPhotos.
  ///
  /// In pt, this message translates to:
  /// **'Fotos'**
  String get navPhotos;

  /// No description provided for @navFiles.
  ///
  /// In pt, this message translates to:
  /// **'Arquivos'**
  String get navFiles;

  /// No description provided for @navTransfers.
  ///
  /// In pt, this message translates to:
  /// **'Transferências'**
  String get navTransfers;

  /// No description provided for @navPeople.
  ///
  /// In pt, this message translates to:
  /// **'Pessoas'**
  String get navPeople;

  /// No description provided for @navSettings.
  ///
  /// In pt, this message translates to:
  /// **'Ajustes'**
  String get navSettings;

  /// No description provided for @settingsPrivacy.
  ///
  /// In pt, this message translates to:
  /// **'Privacidade'**
  String get settingsPrivacy;

  /// No description provided for @searchScopeAllFolders.
  ///
  /// In pt, this message translates to:
  /// **'Busca em todas as pastas'**
  String get searchScopeAllFolders;

  /// No description provided for @searchScopeThisDevice.
  ///
  /// In pt, this message translates to:
  /// **'Busca neste dispositivo'**
  String get searchScopeThisDevice;

  /// No description provided for @searchScopeThisFolder.
  ///
  /// In pt, this message translates to:
  /// **'Busca nesta pasta'**
  String get searchScopeThisFolder;

  /// No description provided for @selectionOnboardingTitle.
  ///
  /// In pt, this message translates to:
  /// **'Seleção de arquivos'**
  String get selectionOnboardingTitle;

  /// No description provided for @selectionOnboardingStepOne.
  ///
  /// In pt, this message translates to:
  /// **'Toque em Selecionar para ativar a seleção em lote.'**
  String get selectionOnboardingStepOne;

  /// No description provided for @selectionOnboardingStepTwo.
  ///
  /// In pt, this message translates to:
  /// **'Toque nos itens para selecioná-los; use as ações abaixo para organizar ou compartilhar.'**
  String get selectionOnboardingStepTwo;

  /// No description provided for @actionNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get actionNext;

  /// No description provided for @viewerSwipeHint.
  ///
  /// In pt, this message translates to:
  /// **'Arraste para o lado para ver o próximo item'**
  String get viewerSwipeHint;

  /// No description provided for @viewerZoomIn.
  ///
  /// In pt, this message translates to:
  /// **'Ampliar'**
  String get viewerZoomIn;

  /// No description provided for @viewerZoomReset.
  ///
  /// In pt, this message translates to:
  /// **'Ajustar à tela'**
  String get viewerZoomReset;

  /// No description provided for @filterPeriod.
  ///
  /// In pt, this message translates to:
  /// **'Período'**
  String get filterPeriod;

  /// No description provided for @filterSize.
  ///
  /// In pt, this message translates to:
  /// **'Tamanho'**
  String get filterSize;

  /// No description provided for @filterByPerson.
  ///
  /// In pt, this message translates to:
  /// **'Filtrar por pessoa'**
  String get filterByPerson;

  /// No description provided for @filterApply.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar filtros'**
  String get filterApply;

  /// No description provided for @filterAnyone.
  ///
  /// In pt, this message translates to:
  /// **'Qualquer pessoa'**
  String get filterAnyone;

  /// No description provided for @filterAll.
  ///
  /// In pt, this message translates to:
  /// **'Todos'**
  String get filterAll;

  /// No description provided for @emptyNoFiles.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum arquivo nesta pasta.'**
  String get emptyNoFiles;

  /// No description provided for @emptyNoResults.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum resultado para esta busca.'**
  String get emptyNoResults;

  /// No description provided for @emptyNoMedia.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma foto ou vídeo encontrado.'**
  String get emptyNoMedia;

  /// No description provided for @errorGeneric.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível concluir a operação.'**
  String get errorGeneric;

  /// No description provided for @errorLoadPeople.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar as pessoas.'**
  String get errorLoadPeople;

  /// No description provided for @errorOpenFile.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o arquivo.'**
  String get errorOpenFile;

  /// No description provided for @errorCreateFolder.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível criar a pasta.'**
  String get errorCreateFolder;

  /// No description provided for @errorMove.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível mover.'**
  String get errorMove;

  /// No description provided for @errorDelete.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível excluir.'**
  String get errorDelete;

  /// No description provided for @errorShare.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível compartilhar.'**
  String get errorShare;

  /// No description provided for @errorDownload.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível baixar.'**
  String get errorDownload;

  /// No description provided for @errorScan.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível digitalizar.'**
  String get errorScan;

  /// No description provided for @successFilesDeleted.
  ///
  /// In pt, this message translates to:
  /// **'Arquivos excluídos.'**
  String get successFilesDeleted;

  /// No description provided for @successFolderCreated.
  ///
  /// In pt, this message translates to:
  /// **'Pasta \"{name}\" criada.'**
  String successFolderCreated(String name);

  /// No description provided for @successAvailableOffline.
  ///
  /// In pt, this message translates to:
  /// **'{count} item(ns) disponível(is) offline.'**
  String successAvailableOffline(int count);

  /// No description provided for @successFavorited.
  ///
  /// In pt, this message translates to:
  /// **'{count} item(ns) favoritado(s).'**
  String successFavorited(int count);

  /// No description provided for @mediaCount.
  ///
  /// In pt, this message translates to:
  /// **'{count} mídias'**
  String mediaCount(int count);

  /// No description provided for @newAlbum.
  ///
  /// In pt, this message translates to:
  /// **'Novo álbum'**
  String get newAlbum;

  /// No description provided for @quickGuide.
  ///
  /// In pt, this message translates to:
  /// **'Ver guia rápido'**
  String get quickGuide;

  /// No description provided for @detailsAndInfo.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes e informações'**
  String get detailsAndInfo;

  /// No description provided for @shareCopy.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar uma cópia'**
  String get shareCopy;

  /// No description provided for @deleteWarning.
  ///
  /// In pt, this message translates to:
  /// **'O arquivo não é apagado imediatamente.'**
  String get deleteWarning;

  /// No description provided for @savePdfToCloud.
  ///
  /// In pt, this message translates to:
  /// **'Salvar PDF no TCloud'**
  String get savePdfToCloud;

  /// No description provided for @savePagesAsImages.
  ///
  /// In pt, this message translates to:
  /// **'Salvar páginas como imagens'**
  String get savePagesAsImages;

  /// No description provided for @extractTextOcr.
  ///
  /// In pt, this message translates to:
  /// **'Extrair texto (OCR)'**
  String get extractTextOcr;

  /// No description provided for @charactersCount.
  ///
  /// In pt, this message translates to:
  /// **'{count} caracteres'**
  String charactersCount(int count);

  /// No description provided for @duplicatesPossible.
  ///
  /// In pt, this message translates to:
  /// **'{count} possível(is) duplicado(s)'**
  String duplicatesPossible(int count);

  /// No description provided for @largeFilesAbove.
  ///
  /// In pt, this message translates to:
  /// **'{count} arquivo(s) acima de 100 MB'**
  String largeFilesAbove(int count);

  /// No description provided for @reviewLargestFirst.
  ///
  /// In pt, this message translates to:
  /// **'Revise os maiores primeiro.'**
  String get reviewLargestFirst;

  /// No description provided for @settingsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In pt, this message translates to:
  /// **'Aparência'**
  String get settingsAppearance;

  /// No description provided for @settingsTheme.
  ///
  /// In pt, this message translates to:
  /// **'Tema'**
  String get settingsTheme;

  /// No description provided for @settingsLanguage.
  ///
  /// In pt, this message translates to:
  /// **'Idioma'**
  String get settingsLanguage;

  /// No description provided for @settingsStorage.
  ///
  /// In pt, this message translates to:
  /// **'Armazenamento'**
  String get settingsStorage;

  /// No description provided for @settingsAbout.
  ///
  /// In pt, this message translates to:
  /// **'Sobre'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In pt, this message translates to:
  /// **'Versão'**
  String get settingsVersion;

  /// No description provided for @updateAvailable.
  ///
  /// In pt, this message translates to:
  /// **'Atualização disponível'**
  String get updateAvailable;

  /// No description provided for @updateDownload.
  ///
  /// In pt, this message translates to:
  /// **'Baixar atualização'**
  String get updateDownload;

  /// No description provided for @updateLater.
  ///
  /// In pt, this message translates to:
  /// **'Depois'**
  String get updateLater;

  /// No description provided for @updatePermissionTitle.
  ///
  /// In pt, this message translates to:
  /// **'Permitir atualizações do TCloud'**
  String get updatePermissionTitle;

  /// No description provided for @updateOpenSettings.
  ///
  /// In pt, this message translates to:
  /// **'Abrir configuração'**
  String get updateOpenSettings;

  /// No description provided for @updateChecking.
  ///
  /// In pt, this message translates to:
  /// **'Verificando atualizações...'**
  String get updateChecking;

  /// No description provided for @updateCheckAgain.
  ///
  /// In pt, this message translates to:
  /// **'Verificar novamente'**
  String get updateCheckAgain;

  /// No description provided for @updateInstall.
  ///
  /// In pt, this message translates to:
  /// **'Instalar atualização'**
  String get updateInstall;

  /// No description provided for @updateNow.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar agora'**
  String get updateNow;

  /// No description provided for @errorLoadMore.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar mais.'**
  String get errorLoadMore;

  /// No description provided for @successFileAvailableOffline.
  ///
  /// In pt, this message translates to:
  /// **'{name} disponível offline.'**
  String successFileAvailableOffline(String name);

  /// No description provided for @errorMakeOffline.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao disponibilizar offline.'**
  String get errorMakeOffline;

  /// No description provided for @successFolderLinkCopied.
  ///
  /// In pt, this message translates to:
  /// **'Link da pasta copiado. Válido por 7 dias.'**
  String get successFolderLinkCopied;

  /// No description provided for @errorShareFolder.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível compartilhar a pasta.'**
  String get errorShareFolder;

  /// No description provided for @infoAddedAt.
  ///
  /// In pt, this message translates to:
  /// **'Adicionado em'**
  String get infoAddedAt;

  /// No description provided for @infoDuration.
  ///
  /// In pt, this message translates to:
  /// **'Duração'**
  String get infoDuration;

  /// No description provided for @infoAvailability.
  ///
  /// In pt, this message translates to:
  /// **'Disponibilidade'**
  String get infoAvailability;

  /// No description provided for @infoInformation.
  ///
  /// In pt, this message translates to:
  /// **'Informações'**
  String get infoInformation;

  /// No description provided for @actionOpen.
  ///
  /// In pt, this message translates to:
  /// **'Abrir'**
  String get actionOpen;

  /// No description provided for @actionDownloadOffline.
  ///
  /// In pt, this message translates to:
  /// **'Baixar / Disponível offline'**
  String get actionDownloadOffline;

  /// No description provided for @actionSelect.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar'**
  String get actionSelect;

  /// No description provided for @selectedCount.
  ///
  /// In pt, this message translates to:
  /// **'{count} selecionado(s)'**
  String selectedCount(int count);

  /// No description provided for @actionMoveToFolder.
  ///
  /// In pt, this message translates to:
  /// **'Mover para pasta'**
  String get actionMoveToFolder;

  /// No description provided for @actionMakeOffline.
  ///
  /// In pt, this message translates to:
  /// **'Disponibilizar offline'**
  String get actionMakeOffline;

  /// No description provided for @actionGroupByFace.
  ///
  /// In pt, this message translates to:
  /// **'Agrupar por rosto'**
  String get actionGroupByFace;

  /// No description provided for @actionShareFolder.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar pasta'**
  String get actionShareFolder;

  /// No description provided for @actionSortBy.
  ///
  /// In pt, this message translates to:
  /// **'Ordenar por'**
  String get actionSortBy;

  /// No description provided for @sortRecent.
  ///
  /// In pt, this message translates to:
  /// **'Mais recentes'**
  String get sortRecent;

  /// No description provided for @sortName.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get sortName;

  /// No description provided for @sortSize.
  ///
  /// In pt, this message translates to:
  /// **'Tamanho'**
  String get sortSize;

  /// No description provided for @sortType.
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get sortType;

  /// No description provided for @actionAddFile.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar arquivo'**
  String get actionAddFile;

  /// No description provided for @filterAllCount.
  ///
  /// In pt, this message translates to:
  /// **'Todos ({count})'**
  String filterAllCount(int count);

  /// No description provided for @filterPhotosCount.
  ///
  /// In pt, this message translates to:
  /// **'Fotos ({count})'**
  String filterPhotosCount(int count);

  /// No description provided for @filterVideosCount.
  ///
  /// In pt, this message translates to:
  /// **'Vídeos ({count})'**
  String filterVideosCount(int count);

  /// No description provided for @actionClearSearchFilters.
  ///
  /// In pt, this message translates to:
  /// **'Limpar busca e filtros'**
  String get actionClearSearchFilters;

  /// No description provided for @faceDeleteTitle.
  ///
  /// In pt, this message translates to:
  /// **'Apagar dados de rostos?'**
  String get faceDeleteTitle;

  /// No description provided for @faceDeleteAction.
  ///
  /// In pt, this message translates to:
  /// **'Apagar dados'**
  String get faceDeleteAction;

  /// No description provided for @faceDeleted.
  ///
  /// In pt, this message translates to:
  /// **'Dados de rostos apagados do aparelho.'**
  String get faceDeleted;

  /// No description provided for @actionNotNow.
  ///
  /// In pt, this message translates to:
  /// **'Agora não'**
  String get actionNotNow;

  /// No description provided for @faceAlbumEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Este álbum não contém fotos ou vídeos.'**
  String get faceAlbumEmpty;

  /// No description provided for @faceAnalysisPaused.
  ///
  /// In pt, this message translates to:
  /// **'Análise pausada. Você pode continuar depois.'**
  String get faceAnalysisPaused;

  /// No description provided for @faceAnalysisInterrupted.
  ///
  /// In pt, this message translates to:
  /// **'Análise interrompida após a imagem em andamento.'**
  String get faceAnalysisInterrupted;

  /// No description provided for @faceDeleteData.
  ///
  /// In pt, this message translates to:
  /// **'Apagar dados de rostos'**
  String get faceDeleteData;

  /// No description provided for @actionPause.
  ///
  /// In pt, this message translates to:
  /// **'Pausar'**
  String get actionPause;

  /// No description provided for @faceAnalyze.
  ///
  /// In pt, this message translates to:
  /// **'Analisar rostos'**
  String get faceAnalyze;

  /// No description provided for @facePersonName.
  ///
  /// In pt, this message translates to:
  /// **'Nome da pessoa'**
  String get facePersonName;

  /// No description provided for @errorRename.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível renomear.'**
  String get errorRename;

  /// No description provided for @faceNoOtherGroup.
  ///
  /// In pt, this message translates to:
  /// **'Não há outro grupo neste álbum.'**
  String get faceNoOtherGroup;

  /// No description provided for @faceCombineWith.
  ///
  /// In pt, this message translates to:
  /// **'Combinar com'**
  String get faceCombineWith;

  /// No description provided for @faceCombineHint.
  ///
  /// In pt, this message translates to:
  /// **'As fotos e o nome do outro grupo serão mantidos.'**
  String get faceCombineHint;

  /// No description provided for @facePhotoCount.
  ///
  /// In pt, this message translates to:
  /// **'{count} fotos'**
  String facePhotoCount(int count);

  /// No description provided for @errorCombineGroups.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível combinar os grupos.'**
  String get errorCombineGroups;

  /// No description provided for @faceNoOtherPerson.
  ///
  /// In pt, this message translates to:
  /// **'Não há outra pessoa neste álbum.'**
  String get faceNoOtherPerson;

  /// No description provided for @faceMoveToOther.
  ///
  /// In pt, this message translates to:
  /// **'Mover para outra pessoa'**
  String get faceMoveToOther;

  /// No description provided for @faceMoveHint.
  ///
  /// In pt, this message translates to:
  /// **'Os arquivos originais não serão alterados.'**
  String get faceMoveHint;

  /// No description provided for @faceItemCount.
  ///
  /// In pt, this message translates to:
  /// **'{count} itens'**
  String faceItemCount(int count);

  /// No description provided for @errorMoveItems.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível mover os itens.'**
  String get errorMoveItems;

  /// No description provided for @errorUpdateGroup.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar o grupo.'**
  String get errorUpdateGroup;

  /// No description provided for @faceSplitTitle.
  ///
  /// In pt, this message translates to:
  /// **'Separar fotos deste grupo?'**
  String get faceSplitTitle;

  /// No description provided for @faceSplitAction.
  ///
  /// In pt, this message translates to:
  /// **'Separar fotos'**
  String get faceSplitAction;

  /// No description provided for @errorSplitPhotos.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível separar as fotos.'**
  String get errorSplitPhotos;

  /// No description provided for @faceMarkReviewed.
  ///
  /// In pt, this message translates to:
  /// **'Marcar como revisado'**
  String get faceMarkReviewed;

  /// No description provided for @faceCombineOther.
  ///
  /// In pt, this message translates to:
  /// **'Combinar com outra pessoa'**
  String get faceCombineOther;

  /// No description provided for @actionRename.
  ///
  /// In pt, this message translates to:
  /// **'Renomear'**
  String get actionRename;

  /// No description provided for @faceSplitSelected.
  ///
  /// In pt, this message translates to:
  /// **'Separar {count} item(ns)'**
  String faceSplitSelected(int count);

  /// No description provided for @languageSystem.
  ///
  /// In pt, this message translates to:
  /// **'Seguir o sistema'**
  String get languageSystem;

  /// No description provided for @languagePortuguese.
  ///
  /// In pt, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// No description provided for @languageEnglish.
  ///
  /// In pt, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In pt, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageDescription.
  ///
  /// In pt, this message translates to:
  /// **'Escolha o idioma dos textos do TCloud.'**
  String get languageDescription;

  /// No description provided for @syncQueueTitle.
  ///
  /// In pt, this message translates to:
  /// **'Sincronização'**
  String get syncQueueTitle;

  /// No description provided for @actionRefreshQueue.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar fila'**
  String get actionRefreshQueue;

  /// No description provided for @syncStateStalled.
  ///
  /// In pt, this message translates to:
  /// **'Sincronização demorando mais que o normal'**
  String get syncStateStalled;

  /// No description provided for @syncStateRunning.
  ///
  /// In pt, this message translates to:
  /// **'Sincronizando agora'**
  String get syncStateRunning;

  /// No description provided for @syncStatePending.
  ///
  /// In pt, this message translates to:
  /// **'Arquivos aguardando'**
  String get syncStatePending;

  /// No description provided for @syncStateIdle.
  ///
  /// In pt, this message translates to:
  /// **'Tudo em dia'**
  String get syncStateIdle;

  /// No description provided for @syncProgressCounts.
  ///
  /// In pt, this message translates to:
  /// **'{done} de {total} concluído(s) · {uploaded} enviado(s)'**
  String syncProgressCounts(int done, int total, int uploaded);

  /// No description provided for @syncPendingBackground.
  ///
  /// In pt, this message translates to:
  /// **'{pending} arquivo(s) na fila de segundo plano'**
  String syncPendingBackground(int pending);

  /// No description provided for @syncFailuresNotice.
  ///
  /// In pt, this message translates to:
  /// **'{failed} com falha; o TCloud tentará novamente automaticamente.'**
  String syncFailuresNotice(int failed);

  /// No description provided for @syncSpeed.
  ///
  /// In pt, this message translates to:
  /// **'{perMinute} arquivo(s)/min'**
  String syncSpeed(String perMinute);

  /// No description provided for @syncEta.
  ///
  /// In pt, this message translates to:
  /// **'cerca de {minutes} min restantes'**
  String syncEta(int minutes);

  /// No description provided for @syncStalledDetail.
  ///
  /// In pt, this message translates to:
  /// **'O item atual será preservado na fila e retomado automaticamente sem recomeçar os concluídos.'**
  String get syncStalledDetail;

  /// No description provided for @syncRetrying.
  ///
  /// In pt, this message translates to:
  /// **'Sincronizando...'**
  String get syncRetrying;

  /// No description provided for @actionRetrySync.
  ///
  /// In pt, this message translates to:
  /// **'Tentar sincronizar novamente'**
  String get actionRetrySync;

  /// No description provided for @syncQueueFilesHeader.
  ///
  /// In pt, this message translates to:
  /// **'ARQUIVOS'**
  String get syncQueueFilesHeader;

  /// No description provided for @syncQueueEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum arquivo aguardando'**
  String get syncQueueEmpty;

  /// No description provided for @syncItemFallbackName.
  ///
  /// In pt, this message translates to:
  /// **'Arquivo'**
  String get syncItemFallbackName;

  /// No description provided for @syncItemQueued.
  ///
  /// In pt, this message translates to:
  /// **'na fila'**
  String get syncItemQueued;

  /// No description provided for @errorRefreshQueue.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar a fila.'**
  String get errorRefreshQueue;

  /// No description provided for @errorSyncFailed.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível sincronizar.'**
  String get errorSyncFailed;

  /// No description provided for @syncResultSummary.
  ///
  /// In pt, this message translates to:
  /// **'{uploaded} enviado(s), {failed} com falha e {pending} pendente(s).'**
  String syncResultSummary(int uploaded, int failed, int pending);
}

class _TCloudLocalizationsDelegate
    extends LocalizationsDelegate<TCloudLocalizations> {
  const _TCloudLocalizationsDelegate();

  @override
  Future<TCloudLocalizations> load(Locale locale) {
    return SynchronousFuture<TCloudLocalizations>(
      lookupTCloudLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_TCloudLocalizationsDelegate old) => false;
}

TCloudLocalizations lookupTCloudLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return TCloudLocalizationsEn();
    case 'es':
      return TCloudLocalizationsEs();
    case 'pt':
      return TCloudLocalizationsPt();
  }

  throw FlutterError(
    'TCloudLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
