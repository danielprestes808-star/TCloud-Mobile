import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Guarda o idioma escolhido no app.
///
/// O app tem três catálogos (pt/en/es) desde a 1.1.47, mas seguia apenas o
/// idioma do sistema: quem usa o telefone em inglês não tinha como voltar ao
/// português dentro do app.
class TCloudLocaleController extends ChangeNotifier {
  TCloudLocaleController._();

  static final TCloudLocaleController instance = TCloudLocaleController._();

  static const String storageKey = 'tcloud:locale-code-v1';

  Locale? _locale;
  bool _loaded = false;

  /// `null` significa "seguir o sistema".
  Locale? get locale => _locale;

  bool get followsSystem => _locale == null;

  bool get loaded => _loaded;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(storageKey)?.trim().toLowerCase();

    _locale = _isSupported(code) ? Locale(code!) : null;
    _loaded = true;
    notifyListeners();
  }

  Future<void> select(Locale? locale) async {
    if (locale != null && !_isSupported(locale.languageCode)) {
      throw ArgumentError.value(locale, 'locale', 'Idioma não suportado');
    }

    _locale = locale;
    _loaded = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove(storageKey);
    } else {
      await prefs.setString(storageKey, locale.languageCode);
    }
  }

  static bool _isSupported(String? code) {
    if (code == null || code.isEmpty) return false;
    return const <String>{'pt', 'en', 'es'}.contains(code);
  }
}
