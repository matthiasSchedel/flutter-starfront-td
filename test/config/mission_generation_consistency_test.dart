import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/generate_missions.dart' as generator;

void main() {
  test('mission generator output is deterministic', () {
    final expected = _normalize(generator.generateMissionDataSource());
    final current = _normalize(
      File(
        'lib/config/generated/mission_generated_data.dart',
      ).readAsStringSync(),
    );
    expect(current, expected);
  });
}

String _normalize(String input) {
  return input.replaceAll(RegExp(r'\s+'), '');
}
