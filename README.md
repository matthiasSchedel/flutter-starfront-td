# Starfront TD

Flutter + Flame tower defense prototype targeting iOS first.

## Run

```bash
flutter pub get
flutter run
```

## iOS Build Notes

- For Xcode, open `ios/Runner.xcworkspace` (not `ios/Runner.xcodeproj`).
- CocoaPods integration is required for Flutter plugins:

```bash
cd ios
pod install
```

- Simulator build:

```bash
flutter build ios --simulator --no-codesign
```
