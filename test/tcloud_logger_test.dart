import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/core/tcloud_logger.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TCloudLogger', () {
    test('mantém apenas as entradas mais recentes', () {
      final logger = TCloudLogger.createForTesting(maximumEntries: 3)
        ..mirrorToConsole = false;

      for (var index = 0; index < 5; index++) {
        logger.info('teste', 'entrada $index');
      }

      expect(logger.entries, hasLength(3));
      expect(logger.entries.first.message, 'entrada 2');
      expect(logger.entries.last.message, 'entrada 4');
    });

    test('não vaza a lista interna', () {
      final logger = TCloudLogger.createForTesting()..mirrorToConsole = false;
      logger.info('teste', 'uma');

      expect(
        () => logger.entries.add(
          TCloudLogEntry(
            level: TCloudLogLevel.info,
            scope: 'x',
            message: 'y',
            at: DateTime(2026),
          ),
        ),
        throwsUnsupportedError,
      );
    });

    test('resume nível, escopo, mensagem e erro', () {
      final logger = TCloudLogger.createForTesting()..mirrorToConsole = false;

      logger.caught(
        'sync',
        'falhou',
        StateError('sem rede'),
        StackTrace.current,
      );

      final entry = logger.entries.single;
      expect(entry.level, TCloudLogLevel.warning);
      expect(entry.levelLabel, 'W');
      expect(entry.summary, '[W][sync] falhou — Bad state: sem rede');
      expect(entry.toString(), contains('falhou'));
      expect(entry.toString(), contains('tcloud_logger_test'));
    });

    test('clear esvazia o buffer', () {
      final logger = TCloudLogger.createForTesting()..mirrorToConsole = false;
      logger.error('teste', 'erro');
      logger.clear();

      expect(logger.entries, isEmpty);
    });

    test('install captura FlutterError e restaura ao desinstalar', () {
      final logger = TCloudLogger.createForTesting()..mirrorToConsole = false;
      final original = FlutterError.onError;

      try {
        logger.install();

        FlutterError.onError!(
          FlutterErrorDetails(
            exception: StateError('quebrou'),
            stack: StackTrace.current,
          ),
        );

        expect(
          logger.entries.any(
            (entry) =>
                entry.level == TCloudLogLevel.error && entry.scope == 'flutter',
          ),
          isTrue,
        );
        expect(PlatformDispatcher.instance.onError, isNotNull);
      } finally {
        logger.uninstall();
        FlutterError.onError = original;
      }
    });
  });
}
