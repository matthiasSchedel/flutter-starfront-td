import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sprite manifest keys map to existing files', () {
    final manifest = File('assets/sprites/sprite_manifest.json');
    expect(manifest.existsSync(), isTrue);

    final decoded =
        jsonDecode(manifest.readAsStringSync()) as Map<String, dynamic>;
    expect(decoded.isNotEmpty, isTrue);

    for (final path in decoded.values) {
      expect(
        File(path as String).existsSync(),
        isTrue,
        reason: 'Missing file: $path',
      );
    }
  });
}
