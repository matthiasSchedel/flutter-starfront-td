# Starfront TD Release Checklist

## Build and quality gates
- [ ] `./tool/verify_phase.sh phase7` passes locally.
- [ ] `flutter build ios --simulator --no-codesign` succeeds.
- [ ] No analyzer warnings or test skips in release branch.

## Content and balancing
- [ ] All 30 missions are playable from campaign progression.
- [ ] Boss cadence verified on every 5th wave.
- [ ] Economy pacing checked on easy/normal/hard for first and last mission.
- [ ] Ability cooldowns and early-send bonus verified against expected formulas.

## Assets and presentation
- [ ] `assets/sprites/sprite_manifest.json` resolves all required gameplay sprites.
- [ ] Missing sprite fallback behavior validated in tests.
- [ ] iOS app icon and splash generation config present in `pubspec.yaml`.
- [ ] Landscape-only orientation confirmed on iPhone and iPad.

## Store-readiness placeholders
- [ ] Bundle identifier set to `com.matthiasschedel.starfronttd`.
- [ ] App metadata placeholders documented in `docs/app_store_placeholders.md`.
- [ ] Privacy policy URL placeholder available before TestFlight submission.

## Launch operations
- [ ] Crash/analytics hook points are wired (no-op implementations replaceable).
- [ ] Final regression smoke: main menu -> faction -> campaign -> mission -> campaign.
- [ ] Git history includes one commit per implementation phase.
