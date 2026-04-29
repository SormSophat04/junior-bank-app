# kid_bank_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Build APK

This app uses Android flavors (`dev`, `prod`), so always pass `--flavor` with
the matching Dart entrypoint when running or building.

```bash
flutter run --flavor dev -t lib/dev_main.dart
flutter run --flavor prod -t lib/prod_main.dart

flutter build apk --flavor dev -t lib/dev_main.dart
flutter build apk --flavor prod -t lib/prod_main.dart
```
