import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/l10n/app_localizations.dart';

void main() {
  group('TCloudLocalizations', () {
    test('expõe os três locales suportados', () {
      final codes = TCloudLocalizations.supportedLocales
          .map((locale) => locale.languageCode)
          .toSet();

      expect(codes, containsAll(<String>['pt', 'en', 'es']));
    });

    test(
      'resolve o locale pedido e cai no padrão quando desconhecido',
      () async {
        final pt = await TCloudLocalizations.delegate.load(const Locale('pt'));
        final en = await TCloudLocalizations.delegate.load(const Locale('en'));
        final es = await TCloudLocalizations.delegate.load(const Locale('es'));

        expect(pt.navPhotos, 'Fotos');
        expect(en.navPhotos, 'Photos');
        expect(es.navPhotos, 'Fotos');

        expect(pt.actionCancel, 'Cancelar');
        expect(en.actionCancel, 'Cancel');
        expect(es.actionCancel, 'Cancelar');
      },
    );

    test('interpola contadores em cada idioma', () async {
      final pt = await TCloudLocalizations.delegate.load(const Locale('pt'));
      final en = await TCloudLocalizations.delegate.load(const Locale('en'));
      final es = await TCloudLocalizations.delegate.load(const Locale('es'));

      expect(pt.mediaCount(3), contains('3'));
      expect(en.mediaCount(3), contains('3'));
      expect(es.mediaCount(3), contains('3'));

      expect(pt.successFolderCreated('Fotos'), contains('Fotos'));
      expect(en.successFolderCreated('Photos'), contains('Photos'));
    });

    test('nenhuma tradução ficou vazia', () async {
      for (final locale in TCloudLocalizations.supportedLocales) {
        final l10n = await TCloudLocalizations.delegate.load(locale);

        expect(l10n.appTitle, isNotEmpty, reason: 'appTitle em $locale');
        expect(l10n.navFiles, isNotEmpty, reason: 'navFiles em $locale');
        expect(l10n.navSettings, isNotEmpty, reason: 'navSettings em $locale');
        expect(
          l10n.errorGeneric,
          isNotEmpty,
          reason: 'errorGeneric em $locale',
        );
        expect(
          l10n.emptyNoFiles,
          isNotEmpty,
          reason: 'emptyNoFiles em $locale',
        );
        expect(
          l10n.actionCancel,
          isNotEmpty,
          reason: 'actionCancel em $locale',
        );
      }
    });
  });
}
