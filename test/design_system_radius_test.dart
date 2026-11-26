import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('screen corner radii use design-system tokens', () async {
    final screenDirectory = Directory('lib/screens');
    final violations = <String>[];
    final literalRadius = RegExp(
      r'BorderRadius\.circular\(\s*\d+(?:\.\d+)?\s*\)',
    );

    await for (final entity in screenDirectory.list(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final source = await entity.readAsString();
      if (literalRadius.hasMatch(source)) violations.add(entity.path);
    }

    expect(violations, isEmpty);
  });
}
