# Starfront TD

iOS-first tower defense game built with Flutter + Flame.

Starfront TD ships a full 30-mission campaign with faction-based towers, branching upgrades, enemy variety, global abilities, progression persistence, and generated first-pass art integrated directly into gameplay and UI.

## Screenshots

### Faction Selection

![Faction Selection](docs/screenshots/faction-select.png)

### Mission Briefing

![Mission Briefing](docs/screenshots/mission-briefing.png)

### In-Game Combat

![Gameplay](docs/screenshots/gameplay.png)

## Highlights

- Flutter + Flame architecture with BLoC state management
- 3 factions, 6 tower bases, branching upgrade paths
- 30 authored missions with deterministic generated config
- Enemy archetypes with resistances, healer/shield/boss behavior
- Manual early-send wave overlap, global abilities, economy progression
- Hive persistence for profile/progression/unlocks
- Generated art pipeline with sprite manifest fallback behavior

## Local Setup

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

## Run

```bash
flutter run
```

Debug test scenario icon visibility (enabled by default):

```bash
flutter run --dart-define=DEBUG_TEST_SCENARIO=true
flutter run --dart-define=DEBUG_TEST_SCENARIO=false
```

## Verification

```bash
flutter analyze
flutter test
flutter test integration_test/smoke_phase7_release_test.dart -d <simulator-id>
```

## iOS Notes

- Open `ios/Runner.xcworkspace` in Xcode (not `ios/Runner.xcodeproj`).
- Install CocoaPods dependencies before native iOS builds:

```bash
cd ios
pod install
```

- Simulator build command:

```bash
flutter build ios --simulator --no-codesign
```

## Secrets

- Local secrets belong in `.env` only.
- `.env` and `.env.*` are ignored.
- `.env.example` is committed as the template:

```bash
OPENAI_API_KEY=
```
