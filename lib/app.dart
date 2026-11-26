import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'screens/login_screen.dart';
import 'services/locale_controller.dart';

import 'theme/tcloud_brand_theme.dart';

import 'theme/tcloud_theme_controller.dart';
import 'widgets/biometric_app_lock.dart';

// TCLOUD_ECOSYSTEM_THEME_BOUND_200
class TCloudApp extends StatelessWidget {
  const TCloudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      // TCLOUD_THEME_ROOT_EXACT_203
      animation: Listenable.merge([
        TCloudThemeController.instance,
        TCloudLocaleController.instance,
      ]),
      builder: (context, _) {
        final controller = TCloudThemeController.instance;
        return MaterialApp(
          darkTheme: TCloudBrandTheme.fromPreset(controller.preset),
          themeMode: controller.mode,
          locale: TCloudLocaleController.instance.locale,
          title: 'TCloud',
          debugShowCheckedModeBanner: false,
          theme: TCloudBrandTheme.fromPreset(controller.preset),
          // Sem estes delegates, diálogos e seletores nativos do Material
          // aparecem sempre em inglês, mesmo com o app em português.
          localizationsDelegates: const [
            TCloudLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: TCloudLocalizations.supportedLocales,
          home: const BiometricAppLock(child: LoginScreen()),
        );
      },
    );
  }
}
