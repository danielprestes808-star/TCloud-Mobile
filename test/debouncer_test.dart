import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/core/debouncer.dart';
import 'package:mobile/core/image_decode.dart';

void main() {
  group('Debouncer', () {
    testWidgets('executa apenas a última chamada', (tester) async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 200));
      final calls = <String>[];

      debouncer.run(() => calls.add('a'));
      await tester.pump(const Duration(milliseconds: 60));
      debouncer.run(() => calls.add('b'));
      await tester.pump(const Duration(milliseconds: 60));
      debouncer.run(() => calls.add('c'));

      expect(calls, isEmpty);
      expect(debouncer.isPending, isTrue);

      await tester.pump(const Duration(milliseconds: 200));

      expect(calls, <String>['c']);
      expect(debouncer.isPending, isFalse);

      debouncer.dispose();
    });

    testWidgets('flush aplica imediatamente e cancel descarta', (tester) async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 300));
      var flushed = 0;
      var cancelled = 0;

      debouncer.run(() => flushed++);
      debouncer.flush();

      expect(flushed, 1);

      debouncer.run(() => cancelled++);
      debouncer.cancel();
      await tester.pump(const Duration(milliseconds: 400));

      expect(cancelled, 0);
      expect(debouncer.isPending, isFalse);

      debouncer.dispose();
    });
  });

  group('TCloudImageDecode', () {
    test('converte tamanho lógico para pixels físicos', () {
      expect(TCloudImageDecode.edgeFor(50, 3), 150);
      expect(TCloudImageDecode.edgeFor(120.4, 2.625), 316);
    });

    test('ignora tamanhos desconhecidos', () {
      expect(TCloudImageDecode.edgeFor(double.infinity, 3), isNull);
      expect(TCloudImageDecode.edgeFor(0, 3), isNull);
      expect(TCloudImageDecode.edgeFor(-10, 3), isNull);
      expect(TCloudImageDecode.edgeFor(50, 0), isNull);
      expect(TCloudImageDecode.edgeFor(double.nan, 3), isNull);
    });

    test('limita decodificações muito grandes', () {
      expect(TCloudImageDecode.edgeFor(4000, 3), TCloudImageDecode.maximumEdge);
    });

    test('usa a maior restrição conhecida de layout', () {
      const constraints = BoxConstraints.tightFor(width: 80, height: 80);

      expect(TCloudImageDecode.edgeForConstraints(constraints, 2), 160);

      const unbounded = BoxConstraints(maxWidth: double.infinity);

      expect(
        TCloudImageDecode.edgeForConstraints(unbounded, 2, fallback: 40),
        80,
      );
    });
  });
}
