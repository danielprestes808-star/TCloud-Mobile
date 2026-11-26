import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/models/tcloud_file.dart';
import 'package:mobile/models/tcloud_transfer.dart';
import 'package:mobile/services/library_preferences_service.dart';
import 'package:mobile/services/transfer_center.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LibraryPreferencesService', () {
    setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

    test('favoritar alterna e persiste a identidade do conteúdo', () async {
      final prefs = LibraryPreferencesService.instance;
      final file = _file(1);

      expect(await prefs.isFavorite(file), isFalse);
      expect(await prefs.toggleFavorite(file), isTrue);
      expect(await prefs.isFavorite(file), isTrue);

      final reloaded = await SharedPreferences.getInstance();
      expect(
        reloaded.getStringList('tcloud_library_favorites_v1'),
        hasLength(1),
      );

      expect(await prefs.toggleFavorite(file), isFalse);
      expect(await prefs.isFavorite(file), isFalse);
    });

    test('lixeira acumula, restaura e esvazia', () async {
      final prefs = LibraryPreferencesService.instance;
      final first = _file(1);
      final second = _file(2);

      await prefs.moveToTrash([first, second]);
      expect(await prefs.trash(), hasLength(2));

      await prefs.restoreFromTrash([first]);
      final remaining = await prefs.trash();
      expect(remaining, hasLength(1));
      expect(remaining.contains(first.contentIdentity), isFalse);

      await prefs.emptyTrash();
      expect(await prefs.trash(), isEmpty);
    });
  });

  group('TransferCenter', () {
    final center = TransferCenter.instance;

    setUp(() => center.transfers.clear());
    tearDown(() => center.transfers.clear());

    test('conta execuções e falhas', () {
      center
        ..add(_transfer(TCloudTransferStatus.running))
        ..add(_transfer(TCloudTransferStatus.running))
        ..add(_transfer(TCloudTransferStatus.failed))
        ..add(_transfer(TCloudTransferStatus.completed));

      expect(center.transfers, hasLength(4));
      expect(center.runningCount, 2);
      expect(center.failedCount, 1);
    });

    test('limita o histórico e notifica mudanças', () {
      var notifications = 0;
      void listener() => notifications++;

      center.addListener(listener);
      try {
        for (var index = 0; index < 120; index++) {
          center.add(_transfer(TCloudTransferStatus.completed));
        }

        expect(center.transfers, hasLength(100));
        expect(notifications, 120);

        center.clearCompleted();
        expect(center.transfers, isEmpty);
        expect(notifications, 121);
      } finally {
        center.removeListener(listener);
      }
    });
  });
}

TCloudFile _file(int messageId) => TCloudFile(
  messageId: messageId,
  chatId: 10,
  messageThreadId: 0,
  fileId: messageId,
  name: 'arquivo-$messageId',
  size: 100,
  kind: 'imagem',
);

TCloudTransfer _transfer(TCloudTransferStatus status) => TCloudTransfer(
  name: 'transferencia-$status',
  direction: 'upload',
  status: status,
);
