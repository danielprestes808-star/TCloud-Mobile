import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/widgets/tcloud_feedback.dart';

void main() {
  testWidgets('a new snackbar replaces the current notification', (
    tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (buildContext) {
            context = buildContext;
            return Scaffold(
              body: Column(
                children: [
                  TextButton(
                    onPressed: () => showTCloudSnack(context, 'Primeiro aviso'),
                    child: const Text('Mostrar primeiro'),
                  ),
                  TextButton(
                    onPressed: () =>
                        showTCloudSnack(context, 'Aviso mais novo'),
                    child: const Text('Mostrar próximo'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Mostrar primeiro'));
    await tester.pump();
    expect(find.text('Primeiro aviso'), findsOneWidget);

    await tester.tap(find.text('Mostrar próximo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Primeiro aviso'), findsNothing);
    expect(find.text('Aviso mais novo'), findsOneWidget);
    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.behavior, SnackBarBehavior.floating);
    expect(snackBar.duration, const Duration(seconds: 2));
  });
}
