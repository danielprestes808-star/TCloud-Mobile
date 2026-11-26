import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/locale_controller.dart';

/// Seletor de idioma do app, com opção de seguir o sistema.
class TCloudLanguageSelector extends StatelessWidget {
  const TCloudLanguageSelector({super.key});

  static const List<Locale> _options = <Locale>[
    Locale('pt'),
    Locale('en'),
    Locale('es'),
  ];

  String _label(TCloudLocalizations l10n, Locale locale) {
    return switch (locale.languageCode) {
      'pt' => l10n.languagePortuguese,
      'en' => l10n.languageEnglish,
      'es' => l10n.languageSpanish,
      _ => locale.languageCode,
    };
  }

  @override
  Widget build(BuildContext context) {
    final controller = TCloudLocaleController.instance;
    final l10n = TCloudLocalizations.of(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final selected = controller.locale?.languageCode;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.settingsLanguage,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.languageDescription,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: Text(l10n.languageSystem),
                        selected: selected == null,
                        onSelected: (_) => controller.select(null),
                      ),
                      for (final locale in _options)
                        ChoiceChip(
                          label: Text(_label(l10n, locale)),
                          selected: selected == locale.languageCode,
                          onSelected: (_) => controller.select(locale),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
