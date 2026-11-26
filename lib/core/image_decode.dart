import 'package:flutter/widgets.dart';

/// Tamanho de decodificação de miniaturas.
///
/// `Image.file` e `Image.memory` decodificam no tamanho original do arquivo
/// quando nenhum `cacheWidth`/`cacheHeight` é informado. Em grades com dezenas
/// de fotos isso reserva dezenas de MB por rolagem e provoca engasgos.
/// Decodificar no tamanho lógico exibido, multiplicado pela densidade da tela,
/// mantém a nitidez e reduz muito o consumo de memória.
abstract final class TCloudImageDecode {
  /// Limite superior para evitar decodificações gigantes em telas grandes.
  static const int maximumEdge = 2048;

  /// Retorna o lado em pixels físicos para [logicalSize] ou `null` quando o
  /// tamanho não é conhecido (infinito, nulo ou inválido).
  static int? edgeFor(double logicalSize, double devicePixelRatio) {
    if (!logicalSize.isFinite || logicalSize <= 0) return null;
    if (!devicePixelRatio.isFinite || devicePixelRatio <= 0) return null;

    final pixels = (logicalSize * devicePixelRatio).round();

    if (pixels <= 0) return null;

    return pixels > maximumEdge ? maximumEdge : pixels;
  }

  /// Atalho a partir do contexto de layout: usa a maior restrição conhecida.
  static int? edgeForConstraints(
    BoxConstraints constraints,
    double devicePixelRatio, {
    double fallback = 0,
  }) {
    final width = constraints.maxWidth.isFinite && constraints.maxWidth > 0
        ? constraints.maxWidth
        : fallback;

    return edgeFor(width, devicePixelRatio);
  }
}
