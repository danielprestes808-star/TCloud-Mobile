import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/core/layout_metrics.dart';
import 'package:mobile/l10n/app_localizations.dart';
import 'package:mobile/models/tcloud_file.dart';
import 'package:mobile/models/tcloud_folder.dart';
import 'package:mobile/screens/folder_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const tdlibChannel = MethodChannel('com.tcloud.mobile/tdlib');
  final binding = TestDefaultBinaryMessengerBinding.instance;

  setUp(() {
    final folder = TCloudFolder(chatId: 10, title: 'Camera');
    final cacheKey = base64Url
        .encode(utf8.encode(folder.title.toLowerCase()))
        .replaceAll('=', '');
    SharedPreferences.setMockInitialValues(<String, Object>{
      'tcloud_file_page_v12_numbered_duplicates_$cacheKey': jsonEncode(
        <String, Object?>{
          'files': <Map<String, dynamic>>[
            TCloudFile(
              messageId: 1,
              chatId: 10,
              messageThreadId: 0,
              fileId: 1,
              name: 'um nome bem comprido de arquivo para testar a escala',
              size: 123456,
              kind: 'imagem',
            ).toJson(),
            TCloudFile(
              messageId: 2,
              chatId: 10,
              messageThreadId: 0,
              fileId: 2,
              name: 'outro arquivo',
              size: 654321,
              kind: 'video',
            ).toJson(),
          ],
          'nextFromMessageId': 0,
          'nextFromMessageIds': <String, int>{},
          'hasMore': false,
        },
      ),
    });
    binding.defaultBinaryMessenger.setMockMethodCallHandler(tdlibChannel, (
      call,
    ) async {
      if (call.method == 'execute') {
        return <String, Object>{'_type': 'Error', 'message': 'offline'};
      }
      return null;
    });
  });

  tearDown(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(tdlibChannel, null);
  });

  group('TCloudLayoutMetrics', () {
    testWidgets('cresce com a escala e respeita o limite', (tester) async {
      late double base;
      late double double2x;
      late double tooLarge;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(),
          child: Builder(
            builder: (context) {
              base = TCloudLayoutMetrics.scaledHeight(context, 54);
              return MediaQuery(
                data: const MediaQueryData(textScaler: TextScaler.linear(2)),
                child: Builder(
                  builder: (context) {
                    double2x = TCloudLayoutMetrics.scaledHeight(context, 54);
                    return MediaQuery(
                      data: const MediaQueryData(
                        textScaler: TextScaler.linear(6),
                      ),
                      child: Builder(
                        builder: (context) {
                          tooLarge = TCloudLayoutMetrics.scaledHeight(
                            context,
                            54,
                          );
                          return const SizedBox.shrink();
                        },
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      );

      expect(base, 54);
      expect(double2x, 108);
      expect(tooLarge, 54 * TCloudLayoutMetrics.maximumScaleFactor);
    });
  });

  testWidgets('pasta renderiza em fonte 200% sem overflow', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: MaterialApp(
          locale: const Locale('pt', 'BR'),
          localizationsDelegates: TCloudLocalizations.localizationsDelegates,
          supportedLocales: TCloudLocalizations.supportedLocales,
          home: const FolderScreen(
            folder: TCloudFolder(chatId: 10, title: 'Camera'),
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
    expect(find.byType(FolderScreen), findsOneWidget);

    await tester.tap(find.byTooltip('Lista'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
