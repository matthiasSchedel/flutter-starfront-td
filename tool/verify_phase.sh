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
elif [[ "$phase" == "phase3" ]]; then
  flutter test integration_test/smoke_phase3_combat_test.dart
elif [[ "$phase" == "phase4" ]]; then
  flutter test integration_test/smoke_phase4_abilities_test.dart
elif [[ "$phase" == "phase5" ]]; then
  flutter test integration_test/smoke_phase5_campaign_test.dart
elif [[ "$phase" == "phase6" ]]; then
  flutter test integration_test/smoke_phase6_responsive_test.dart
elif [[ "$phase" == "phase7" ]]; then
  flutter test integration_test/smoke_phase7_release_test.dart
fi
