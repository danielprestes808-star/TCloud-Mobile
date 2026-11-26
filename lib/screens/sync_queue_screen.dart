import 'dart:async';

import 'package:flutter/material.dart';

import '../design_system/tcloud_design_system.dart';
import '../core/tcloud_theme.dart';
import '../l10n/app_localizations.dart';
import '../services/gallery_sync_service.dart';
import '../services/tcloud_repository.dart';
import '../widgets/tcloud_feedback.dart';
import '../widgets/tcloud_states.dart';

class SyncQueueScreen extends StatefulWidget {
  const SyncQueueScreen({super.key});

  @override
  State<SyncQueueScreen> createState() => _SyncQueueScreenState();
}

class _SyncQueueScreenState extends State<SyncQueueScreen> {
  final _sync = GallerySyncService.instance;
  Timer? _timer;
  Map<String, dynamic> _snapshot = const <String, dynamic>{};
  bool _loading = true;
  bool _refreshing = false;
  bool _retrying = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _refresh();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    if (_refreshing) return;
    _refreshing = true;
    try {
      final next = await _sync.syncActivitySnapshot();
      if (!mounted) return;
      setState(() {
        _snapshot = next;
        _loading = false;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error =
            '${TCloudLocalizations.of(context).errorRefreshQueue} ($error)';
      });
    } finally {
      _refreshing = false;
    }
  }

  Future<void> _retryPendingSync() async {
    if (_retrying) return;
    setState(() {
      _retrying = true;
      _error = null;
    });
    try {
      final folders = await TCloudRepository.instance.discoverFolders();
      final result = await _sync.syncNow(folders);
      await _refresh();
      if (!mounted) return;
      final l10n = TCloudLocalizations.of(context);
      showTCloudSnackBar(
        context,
        SnackBar(
          content: Text(
            '${l10n.syncQueueTitle}: '
            '${l10n.syncResultSummary(result.uploaded, result.failed, result.pending)}',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _error =
            '${TCloudLocalizations.of(context).errorSyncFailed} ($error)',
      );
    } finally {
      if (mounted) setState(() => _retrying = false);
    }
  }

  int _asInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final total = _asInt(_snapshot['total']);
    final uploaded = _asInt(_snapshot['uploaded']);
    final failed = _asInt(_snapshot['failed']);
    final pending = _asInt(_snapshot['pendingNative']);
    final running = _snapshot['running'] == true;
    final stalled = _snapshot['stalled'] == true;
    final filesPerMinute =
        (_snapshot['filesPerMinute'] as num?)?.toDouble() ?? 0;
    final etaSeconds = _asInt(_snapshot['etaSeconds']);

    final done = uploaded + failed;
    final progress = total > 0 ? (done / total).clamp(0.0, 1.0) : null;

    final rawItems = (_snapshot['items'] as List?) ?? const <dynamic>[];
    final items = rawItems.whereType<Map>().map((raw) {
      return raw.map((key, value) => MapEntry(key.toString(), value));
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(TCloudLocalizations.of(context).syncQueueTitle),
        actions: [
          IconButton(
            tooltip: TCloudLocalizations.of(context).actionRefreshQueue,
            onPressed: _refreshing ? null : _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _loading
          ? const TCloudSkeletonList()
          : RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: TCloudTheme.surface,
                      borderRadius: BorderRadius.circular(
                        TCloudDesign.radiusXl,
                      ),
                      border: Border.all(color: TCloudTheme.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_error != null) ...[
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(
                                TCloudDesign.radiusLg,
                              ),
                            ),
                            child: Text(
                              _error!,
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onErrorContainer,
                              ),
                            ),
                          ),
                        ],
                        Text(
                          stalled
                              ? TCloudLocalizations.of(context).syncStateStalled
                              : running
                              ? TCloudLocalizations.of(context).syncStateRunning
                              : pending > 0
                              ? TCloudLocalizations.of(context).syncStatePending
                              : TCloudLocalizations.of(context).syncStateIdle,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        LinearProgressIndicator(value: progress),
                        const SizedBox(height: 10),
                        Text(
                          total > 0
                              ? TCloudLocalizations.of(
                                  context,
                                ).syncProgressCounts(done, total, uploaded)
                              : TCloudLocalizations.of(
                                  context,
                                ).syncPendingBackground(pending),
                          style: TextStyle(color: TCloudTheme.textSecondary),
                        ),
                        if (failed > 0)
                          Text(
                            TCloudLocalizations.of(
                              context,
                            ).syncFailuresNotice(failed),
                            style: TextStyle(color: TCloudTheme.textSecondary),
                          ),
                        if (running && filesPerMinute > 0) ...[
                          const SizedBox(height: 4),
                          Text(
                            '${TCloudLocalizations.of(context).syncSpeed(filesPerMinute.toStringAsFixed(1))}'
                            '${etaSeconds > 0 ? ' · ${TCloudLocalizations.of(context).syncEta((etaSeconds / 60).ceil())}' : ''}',
                            style: TextStyle(color: TCloudTheme.textSecondary),
                          ),
                        ],
                        if (stalled) ...[
                          const SizedBox(height: 10),
                          Text(
                            TCloudLocalizations.of(context).syncStalledDetail,
                          ),
                        ],
                        if (pending > 0 || failed > 0 || _error != null) ...[
                          const SizedBox(height: 12),
                          FilledButton.tonalIcon(
                            onPressed: _retrying ? null : _retryPendingSync,
                            icon: _retrying
                                ? const SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.sync_rounded),
                            label: Text(
                              _retrying
                                  ? TCloudLocalizations.of(context).syncRetrying
                                  : TCloudLocalizations.of(
                                      context,
                                    ).actionRetrySync,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    TCloudLocalizations.of(context).syncQueueFilesHeader,
                    style: TextStyle(
                      color: TCloudTheme.textSecondary,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (items.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.cloud_done_outlined),
                      title: Text(
                        TCloudLocalizations.of(context).syncQueueEmpty,
                      ),
                    )
                  else
                    ...items.map((item) {
                      final name =
                          item['name']?.toString() ??
                          TCloudLocalizations.of(context).syncItemFallbackName;
                      final album = item['album']?.toString() ?? '';
                      final state =
                          item['state']?.toString() ??
                          TCloudLocalizations.of(context).syncItemQueued;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Icon(
                            state == 'concluido'
                                ? Icons.check_circle_outline
                                : state == 'erro'
                                ? Icons.error_outline
                                : state == 'enviando'
                                ? Icons.cloud_upload_outlined
                                : Icons.schedule_outlined,
                          ),
                          title: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            album.isEmpty ? state : '$album · $state',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: state == 'enviando'
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : null,
                        ),
                      );
                    }),
                ],
              ),
            ),
    );
  }
}
