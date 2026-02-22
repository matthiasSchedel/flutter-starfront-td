#!/usr/bin/env bash
set -euo pipefail

phase="${1:-phase1}"

flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test

if [[ "$phase" == "phase1" ]]; then
  flutter test integration_test/smoke_phase1_test.dart
elif [[ "$phase" == "phase2" ]]; then
  flutter test integration_test/smoke_phase2_towers_test.dart
fi
