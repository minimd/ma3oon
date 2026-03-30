# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Ma3oon is a Flutter app featuring an interactive icon button grid with custom animations, shadow effects, and haptic feedback. Currently a single-file app (`lib/main.dart`) with no external dependencies beyond Flutter SDK.

## Commands

```bash
flutter pub get          # Install dependencies
flutter run              # Run on connected device/emulator
flutter analyze          # Lint (uses flutter_lints 6.0.0)
dart format lib/         # Format code
flutter test             # Run tests (none exist yet)
flutter build <platform> # Build for ios/android/web/macos/windows/linux
```

## Architecture

All code lives in `lib/main.dart` (~230 lines):

- **MainApp** — root MaterialApp with gray background, hosts the grid
- **IconButtonGrid** — 4-column non-scrollable grid of 16 icon buttons
- **_CircleIconButton** — animated circular icon button with gesture detection, haptic feedback (heavy on tap down, light on tap up), and 100ms/200ms easing animations
- **LongShadowCirclePainter** — CustomPainter rendering 45° long shadows and white highlight glows

No state management library — uses built-in StatefulWidget with AnimationController. No routing or navigation.
