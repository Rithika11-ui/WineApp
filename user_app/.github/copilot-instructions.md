# Copilot Instructions for user_app

## Project Overview
This is a Flutter-based e-commerce user application. The app follows standard Flutter architecture with a single `lib/main.dart` entry point. Currently implements the default counter demo, serving as a starting point for e-commerce features.

## Architecture
- **Root Widget**: `MyApp` in `lib/main.dart` - MaterialApp with theme configuration
- **State Management**: Basic setState for counter demo; expand to Provider/BloC for e-commerce features
- **UI Structure**: Scaffold-based screens with AppBar and body content
- **Platform Support**: Android, iOS, Web, Windows, Linux, macOS (standard Flutter multi-platform)

## Key Files
- `lib/main.dart`: Main app widget and counter demo
- `pubspec.yaml`: Dependencies (flutter, cupertino_icons, flutter_lints)
- `analysis_options.yaml`: Linting rules via flutter_lints
- `test/widget_test.dart`: Basic widget test for counter functionality

## Development Workflows
- **Run App**: `flutter run` (auto-detects connected device/emulator)
- **Run Tests**: `flutter test` (runs widget tests)
- **Analyze Code**: `flutter analyze` (linting and static analysis)
- **Build APK**: `flutter build apk --release`
- **Build iOS**: `flutter build ios --release` (requires macOS)
- **Hot Reload**: Press 'r' in terminal during `flutter run` for UI changes
- **Clean Build**: `flutter clean` then `flutter pub get`

## Coding Conventions
- **Linting**: Uses `flutter_lints` package for code quality
- **Imports**: Standard Flutter imports from `package:flutter/material.dart`
- **Stateful Widgets**: Use `StatefulWidget` with private `_State` class (e.g., `_MyHomePageState`)
- **Theming**: ColorScheme with seedColor in `ThemeData`
- **Testing**: Widget tests using `flutter_test` package with `WidgetTester`

## Adding E-commerce Features
- **Screens**: Create new widgets in `lib/` subdirectories (e.g., `lib/screens/`, `lib/widgets/`)
- **Models**: Add data models in `lib/models/` for products, users, carts
- **Services**: Implement API calls in `lib/services/` for backend integration
- **State**: Integrate state management (Provider, Riverpod) as features grow
- **Navigation**: Use `Navigator` for screen transitions; consider `go_router` for complex routing

## Dependencies
- Minimal setup: Only essential Flutter packages
- Add e-commerce packages as needed: `http` for API calls, `provider` for state, `cached_network_image` for product images

## Build Configuration
- **Android**: Standard Gradle setup in `android/`
- **iOS**: Standard Xcode project in `ios/`
- **Versioning**: 1.0.0+1 in `pubspec.yaml`
- **SDK**: Dart ^3.10.4, Flutter SDK

Reference `README.md` for basic Flutter getting started. Expand this file as the app grows with specific e-commerce patterns.