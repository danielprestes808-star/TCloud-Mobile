import 'package:flutter/widgets.dart';

/// Métricas que acompanham a escala de fonte do sistema.
///
/// Várias barras de chips usavam altura fixa (34/44/54 px) com texto dentro.
/// Em fonte 200% o conteúdo estourava a caixa. Estas alturas crescem junto com
/// a escala, mantendo o limite para não empurrar o conteúdo da tela.
abstract final class TCloudLayoutMetrics {
  static const double maximumScaleFactor = 2;

  /// Fator de escala atual, limitado a [maximumScaleFactor].
  static double scaleFactor(BuildContext context) {
    final factor = MediaQuery.textScalerOf(context).scale(1);

    if (!factor.isFinite || factor <= 0) return 1;

    return factor.clamp(1, maximumScaleFactor);
  }

  /// Altura base multiplicada pela escala de fonte do sistema.
  static double scaledHeight(BuildContext context, double base) =>
      base * scaleFactor(context);
}
