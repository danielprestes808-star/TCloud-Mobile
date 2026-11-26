import 'dart:async';

/// Agrupa chamadas seguidas e executa apenas a última depois do intervalo.
///
/// Usado por campos de busca: sem isso cada tecla digitada refiltra toda a
/// biblioteca e reconstrói a tela, o que trava em bibliotecas grandes.
class Debouncer {
  Debouncer({this.duration = const Duration(milliseconds: 250)});

  final Duration duration;

  Timer? _timer;
  void Function()? _pending;

  /// `true` enquanto existe uma execução agendada.
  bool get isPending => _timer?.isActive ?? false;

  /// Agenda [action], descartando qualquer ação anterior ainda pendente.
  void run(void Function() action) {
    _timer?.cancel();
    _pending = action;
    _timer = Timer(duration, () {
      _timer = null;
      final pending = _pending;
      _pending = null;
      pending?.call();
    });
  }

  /// Executa agora a ação pendente, se houver.
  void flush() {
    if (!isPending) return;
    _timer?.cancel();
    _timer = null;
    final pending = _pending;
    _pending = null;
    pending?.call();
  }

  /// Descarta a ação pendente sem executá-la.
  void cancel() {
    _timer?.cancel();
    _timer = null;
    _pending = null;
  }

  void dispose() => cancel();
}
