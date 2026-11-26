// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class TCloudLocalizationsEs extends TCloudLocalizations {
  TCloudLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'TCloud';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionCreate => 'Crear';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionRetry => 'Intentar de nuevo';

  @override
  String get actionShare => 'Compartir';

  @override
  String get actionDownload => 'Descargar';

  @override
  String get actionNew => 'Nuevo';

  @override
  String get actionApply => 'Aplicar';

  @override
  String get actionClear => 'Limpiar';

  @override
  String get actionSearch => 'Buscar';

  @override
  String get actionSelectAll => 'Seleccionar todo';

  @override
  String get actionMoreOptions => 'Más';

  @override
  String get actionDone => 'Listo';

  @override
  String get navPhotos => 'Fotos';

  @override
  String get navFiles => 'Archivos';

  @override
  String get navTransfers => 'Transferencias';

  @override
  String get navPeople => 'Personas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get searchScopeAllFolders => 'Búsqueda en todas las carpetas';

  @override
  String get searchScopeThisDevice => 'Búsqueda en este dispositivo';

  @override
  String get searchScopeThisFolder => 'Búsqueda en esta carpeta';

  @override
  String get selectionOnboardingTitle => 'Selección de archivos';

  @override
  String get selectionOnboardingStepOne =>
      'Toca Seleccionar para activar la selección múltiple.';

  @override
  String get selectionOnboardingStepTwo =>
      'Toca los elementos para seleccionarlos; usa las acciones de abajo para organizarlos o compartirlos.';

  @override
  String get actionNext => 'Siguiente';

  @override
  String get viewerSwipeHint =>
      'Desliza hacia un lado para ver el siguiente elemento';

  @override
  String get viewerZoomIn => 'Ampliar';

  @override
  String get viewerZoomReset => 'Ajustar a la pantalla';

  @override
  String get filterPeriod => 'Período';

  @override
  String get filterSize => 'Tamaño';

  @override
  String get filterByPerson => 'Filtrar por persona';

  @override
  String get filterApply => 'Aplicar filtros';

  @override
  String get filterAnyone => 'Cualquier persona';

  @override
  String get filterAll => 'Todos';

  @override
  String get emptyNoFiles => 'No hay archivos en esta carpeta.';

  @override
  String get emptyNoResults => 'No hay resultados para esta búsqueda.';

  @override
  String get emptyNoMedia => 'No se encontraron fotos ni vídeos.';

  @override
  String get errorGeneric => 'No se pudo completar la operación.';

  @override
  String get errorLoadPeople => 'No se pudieron cargar las personas.';

  @override
  String get errorOpenFile => 'No se pudo abrir el archivo.';

  @override
  String get errorCreateFolder => 'No se pudo crear la carpeta.';

  @override
  String get errorMove => 'No se pudo mover.';

  @override
  String get errorDelete => 'No se pudo eliminar.';

  @override
  String get errorShare => 'No se pudo compartir.';

  @override
  String get errorDownload => 'No se pudo descargar.';

  @override
  String get errorScan => 'No se pudo escanear.';

  @override
  String get successFilesDeleted => 'Archivos eliminados.';

  @override
  String successFolderCreated(String name) {
    return 'Carpeta \"$name\" creada.';
  }

  @override
  String successAvailableOffline(int count) {
    return '$count elemento(s) disponible(s) sin conexión.';
  }

  @override
  String successFavorited(int count) {
    return '$count elemento(s) marcado(s) como favorito.';
  }

  @override
  String mediaCount(int count) {
    return '$count elementos multimedia';
  }

  @override
  String get newAlbum => 'Nuevo álbum';

  @override
  String get quickGuide => 'Ver guía rápida';

  @override
  String get detailsAndInfo => 'Detalles e información';

  @override
  String get shareCopy => 'Compartir una copia';

  @override
  String get deleteWarning => 'El archivo no se elimina de inmediato.';

  @override
  String get savePdfToCloud => 'Guardar PDF en TCloud';

  @override
  String get savePagesAsImages => 'Guardar páginas como imágenes';

  @override
  String get extractTextOcr => 'Extraer texto (OCR)';

  @override
  String charactersCount(int count) {
    return '$count caracteres';
  }

  @override
  String duplicatesPossible(int count) {
    return '$count posible(s) duplicado(s)';
  }

  @override
  String largeFilesAbove(int count) {
    return '$count archivo(s) de más de 100 MB';
  }

  @override
  String get reviewLargestFirst => 'Revisa primero los más grandes.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsStorage => 'Almacenamiento';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String get updateDownload => 'Descargar actualización';

  @override
  String get updateLater => 'Después';

  @override
  String get updatePermissionTitle => 'Permitir actualizaciones de TCloud';

  @override
  String get updateOpenSettings => 'Abrir configuración';

  @override
  String get updateChecking => 'Buscando actualizaciones...';

  @override
  String get updateCheckAgain => 'Buscar de nuevo';

  @override
  String get updateInstall => 'Instalar actualización';

  @override
  String get updateNow => 'Actualizar ahora';

  @override
  String get errorLoadMore => 'No se pudo cargar más.';

  @override
  String successFileAvailableOffline(String name) {
    return '$name está disponible sin conexión.';
  }

  @override
  String get errorMakeOffline => 'No se pudo poner a disposición sin conexión.';

  @override
  String get successFolderLinkCopied =>
      'Enlace de la carpeta copiado. Válido por 7 días.';

  @override
  String get errorShareFolder => 'No se pudo compartir la carpeta.';

  @override
  String get infoAddedAt => 'Añadido el';

  @override
  String get infoDuration => 'Duración';

  @override
  String get infoAvailability => 'Disponibilidad';

  @override
  String get infoInformation => 'Información';

  @override
  String get actionOpen => 'Abrir';

  @override
  String get actionDownloadOffline => 'Descargar / Disponible sin conexión';

  @override
  String get actionSelect => 'Seleccionar';

  @override
  String selectedCount(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get actionMoveToFolder => 'Mover a carpeta';

  @override
  String get actionMakeOffline => 'Poner a disposición sin conexión';

  @override
  String get actionGroupByFace => 'Agrupar por rostro';

  @override
  String get actionShareFolder => 'Compartir carpeta';

  @override
  String get actionSortBy => 'Ordenar por';

  @override
  String get sortRecent => 'Más recientes';

  @override
  String get sortName => 'Nombre';

  @override
  String get sortSize => 'Tamaño';

  @override
  String get sortType => 'Tipo';

  @override
  String get actionAddFile => 'Añadir archivo';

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
  String get actionClearSearchFilters => 'Limpiar búsqueda y filtros';

  @override
  String get faceDeleteTitle => '¿Eliminar los datos de rostros?';

  @override
  String get faceDeleteAction => 'Eliminar datos';

  @override
  String get faceDeleted => 'Datos de rostros eliminados del dispositivo.';

  @override
  String get actionNotNow => 'Ahora no';

  @override
  String get faceAlbumEmpty => 'Este álbum no contiene fotos ni vídeos.';

  @override
  String get faceAnalysisPaused =>
      'Análisis en pausa. Puedes continuar después.';

  @override
  String get faceAnalysisInterrupted =>
      'Análisis interrumpido tras la imagen en curso.';

  @override
  String get faceDeleteData => 'Eliminar datos de rostros';

  @override
  String get actionPause => 'Pausar';

  @override
  String get faceAnalyze => 'Analizar rostros';

  @override
  String get facePersonName => 'Nombre de la persona';

  @override
  String get errorRename => 'No se pudo renombrar.';

  @override
  String get faceNoOtherGroup => 'No hay otro grupo en este álbum.';

  @override
  String get faceCombineWith => 'Combinar con';

  @override
  String get faceCombineHint =>
      'Se mantendrán las fotos y el nombre del otro grupo.';

  @override
  String facePhotoCount(int count) {
    return '$count fotos';
  }

  @override
  String get errorCombineGroups => 'No se pudieron combinar los grupos.';

  @override
  String get faceNoOtherPerson => 'No hay otra persona en este álbum.';

  @override
  String get faceMoveToOther => 'Mover a otra persona';

  @override
  String get faceMoveHint => 'Los archivos originales no se modificarán.';

  @override
  String faceItemCount(int count) {
    return '$count elementos';
  }

  @override
  String get errorMoveItems => 'No se pudieron mover los elementos.';

  @override
  String get errorUpdateGroup => 'No se pudo actualizar el grupo.';

  @override
  String get faceSplitTitle => '¿Separar fotos de este grupo?';

  @override
  String get faceSplitAction => 'Separar fotos';

  @override
  String get errorSplitPhotos => 'No se pudieron separar las fotos.';

  @override
  String get faceMarkReviewed => 'Marcar como revisado';

  @override
  String get faceCombineOther => 'Combinar con otra persona';

  @override
  String get actionRename => 'Renombrar';

  @override
  String faceSplitSelected(int count) {
    return 'Separar $count elemento(s)';
  }

  @override
  String get languageSystem => 'Seguir el sistema';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageDescription => 'Elige el idioma de los textos de TCloud.';

  @override
  String get syncQueueTitle => 'Sincronización';

  @override
  String get actionRefreshQueue => 'Actualizar cola';

  @override
  String get syncStateStalled => 'Sincronización más lenta de lo normal';

  @override
  String get syncStateRunning => 'Sincronizando ahora';

  @override
  String get syncStatePending => 'Archivos en espera';

  @override
  String get syncStateIdle => 'Todo al día';

  @override
  String syncProgressCounts(int done, int total, int uploaded) {
    return '$done de $total concluido(s) · $uploaded enviado(s)';
  }

  @override
  String syncPendingBackground(int pending) {
    return '$pending archivo(s) en la cola en segundo plano';
  }

  @override
  String syncFailuresNotice(int failed) {
    return '$failed con fallo; TCloud volverá a intentarlo automáticamente.';
  }

  @override
  String syncSpeed(String perMinute) {
    return '$perMinute archivo(s)/min';
  }

  @override
  String syncEta(int minutes) {
    return 'cerca de $minutes min restantes';
  }

  @override
  String get syncStalledDetail =>
      'El elemento actual se conserva en la cola y se reanuda automáticamente sin reiniciar los concluidos.';

  @override
  String get syncRetrying => 'Sincronizando...';

  @override
  String get actionRetrySync => 'Intentar sincronizar de nuevo';

  @override
  String get syncQueueFilesHeader => 'ARCHIVOS';

  @override
  String get syncQueueEmpty => 'Ningún archivo en espera';

  @override
  String get syncItemFallbackName => 'Archivo';

  @override
  String get syncItemQueued => 'en la cola';

  @override
  String get errorRefreshQueue => 'No se pudo actualizar la cola.';

  @override
  String get errorSyncFailed => 'No se pudo sincronizar.';

  @override
  String syncResultSummary(int uploaded, int failed, int pending) {
    return '$uploaded enviado(s), $failed con fallo y $pending pendiente(s).';
  }
}
