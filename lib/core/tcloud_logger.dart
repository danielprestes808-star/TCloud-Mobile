import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

enum TCloudLogLevel { debug, info, warning, error }

@immutable
class TCloudLogEntry {
  const TCloudLogEntry({
    required this.level,
    required this.scope,
    required this.message,
    required this.at,
    this.error,
    this.stackTrace,
  });

  final TCloudLogLevel level;
  final String scope;
  final String message;
  final DateTime at;
  final Object? error;
  final StackTrace? stackTrace;

  String get levelLabel => switch (level) {
    TCloudLogLevel.debug => 'D',
    TCloudLogLevel.info => 'I',
    TCloudLogLevel.warning => 'W',
    TCloudLogLevel.error => 'E',
  };

  String get summary {
    final buffer = StringBuffer('[$levelLabel][$scope] $message');
    if (error != null) buffer.write(' — $error');
    return buffer.toString();
  }

  @override
  String toString() {
    final trace = stackTrace == null ? '' : '\n$stackTrace';
    return '${at.toIso8601String()} $summary$trace';
  }
}

/// Diário de bordo do app em memória.
///
/// O app não tem crash reporting: sem isso, falhas silenciosas de sincronização,
/// miniatura ou player não deixavam rastro nenhum. As entradas ficam em um
/// buffer circular consultável pela tela de diagnóstico e vão para o console em
/// modo debug. Nada é enviado para fora do aparelho.
class TCloudLogger {
  TCloudLogger._({this.maximumEntries = 200});

  static final TCloudLogger instance = TCloudLogger._();

  /// Visível para testes que precisam de um buffer isolado.
  @visibleForTesting
  static TCloudLogger createForTesting({int maximumEntries = 50}) =>
      TCloudLogger._(maximumEntries: maximumEntries);

  final int maximumEntries;

  final Queue<TCloudLogEntry> _entries = Queue<TCloudLogEntry>();

  /// Quando `false`, nada é impresso no console (o buffer continua ativo).
  bool mirrorToConsole = kDebugMode;

  List<TCloudLogEntry> get entries =>
      List<TCloudLogEntry>.unmodifiable(_entries);

  void clear() => _entries.clear();

  void log(
    TCloudLogLevel level,
    String scope,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    final entry = TCloudLogEntry(
      level: level,
      scope: scope,
      message: message,
      at: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );

    _entries.addLast(entry);
    while (_entries.length > maximumEntries) {
      _entries.removeFirst();
    }

    if (mirrorToConsole) {
      debugPrint(entry.summary);
    }
  }

  void debug(String scope, String message, {Object? error}) =>
      log(TCloudLogLevel.debug, scope, message, error: error);

  void info(String scope, String message, {Object? error}) =>
      log(TCloudLogLevel.info, scope, message, error: error);

  void warning(
    String scope,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) => log(
    TCloudLogLevel.warning,
    scope,
    message,
    error: error,
    stackTrace: stackTrace,
  );

  void error(
    String scope,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) => log(
    TCloudLogLevel.error,
    scope,
    message,
    error: error,
    stackTrace: stackTrace,
  );

  /// Registra um erro capturado por `catch`. Mantém o fluxo de quem chamou.
  void caught(
    String scope,
    String message,
    Object error,
    StackTrace? stackTrace,
  ) => warning(scope, message, error: error, stackTrace: stackTrace);

  /// Instala os capturadores globais de erro.
  ///
  /// Sem eles, exceções não tratadas em callbacks e isolates ficam invisíveis
  /// e a tela fica em branco sem nenhuma pista.
  void install() {
    final previousFlutterOnError = FlutterError.onError;

    FlutterError.onError = (details) {
      error(
        'flutter',
        details.exceptionAsString(),
        error: details.exception,
        stackTrace: details.stack,
      );
      previousFlutterOnError?.call(details);
    };

    PlatformDispatcher.instance.onError = (error, stackTrace) {
      this.error(
        'platform',
        'Erro não tratado fora do framework',
        error: error,
        stackTrace: stackTrace,
      );
      return true;
    };

    ErrorWidget.builder = (details) {
      if (kDebugMode) {
        return ErrorWidget(details.exception);
      }
      return const _TCloudErrorFallback();
    };
  }

  /// Restaura os capturadores padrão. Usado em testes.
  @visibleForTesting
  void uninstall() {
    FlutterError.onError = FlutterError.presentError;
    PlatformDispatcher.instance.onError = null;
    ErrorWidget.builder = (details) => ErrorWidget(details.exception);
  }
}

class _TCloudErrorFallback extends StatelessWidget {
  const _TCloudErrorFallback();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Color(0xFF101828),
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Algo saiu do esperado nesta área.\n'
            'Volte e abra a tela novamente.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFE4E7EC), fontSize: 13),
          ),
        ),
      ),
    );
  }
}
