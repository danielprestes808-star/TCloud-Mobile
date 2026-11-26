import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/app.dart';
import 'package:mobile/l10n/app_localizations.dart';
import 'package:mobile/services/locale_controller.dart';
import 'package:mobile/widgets/biometric_app_lock.dart';
import 'package:mobile/widgets/tcloud_language_selector.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    TCloudLocaleController.instance.select(null);
  });

  testWidgets('seletor troca o idioma e persiste a escolha', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt', 'BR'),
        localizationsDelegates: TCloudLocalizations.localizationsDelegates,
        supportedLocales: TCloudLocalizations.supportedLocales,
        home: const Scaffold(body: TCloudLanguageSelector()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Seguir o sistema'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(TCloudLocaleController.instance.locale?.languageCode, 'en');

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(TCloudLocaleController.storageKey), 'en');
  });

  testWidgets('app aplica o idioma escolhido', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      TCloudLocaleController.storageKey: 'en',
    });
    await TCloudLocaleController.instance.load();

    await tester.pumpWidget(const TCloudApp());
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(BiometricAppLock));
    expect(TCloudLocalizations.of(context).navPhotos, 'Photos');
    expect(TCloudLocaleController.instance.locale?.languageCode, 'en');
  });

  test('idioma não suportado é rejeitado', () async {
    expect(
      () => TCloudLocaleController.instance.select(const Locale('fr')),
      throwsArgumentError,
    );
  });
}
