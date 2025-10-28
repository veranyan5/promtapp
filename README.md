# Prompt App

Simple 2-screen Flutter app (Prompt → Result) using `flutter_bloc`.

## Features
- Prompt screen with input and Generate button
- Result screen with loading state, success image, error with Retry
- "Try another" triggers re-generation; "New prompt" returns keeping entered text
- Mock API with 2–3s delay and ~50% failure
- Basic fade-in animation for result image

## Tech
- Flutter 3+, Dart null-safety
- State management: flutter_bloc
- Navigation: classic Navigator

## Run
```bash
flutter pub get
flutter run
```

## Notes
- All UI is in English
- Placeholder image loads from Unsplash URL

## Screencast
Record a short 30–40s video on iOS Simulator showing:
1) entering prompt and generation (loader → image)
2) Try another
3) error handling
4) New prompt with text preserved

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
