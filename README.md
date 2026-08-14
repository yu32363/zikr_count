# Zikr Count

A simple, distraction-free digital tasbih (dhikr counter) for Android, built with Flutter. Designed with a dark theme so it's easy on the eyes for use before sleep or in low light.

## Features

- **Big tap target** — a large button sized to fill half the screen, so you don't need to look closely while counting.
- **5 core adhkar** — Subhanallah, Alhamdulillah, La ilaha illallah, Allahu Akbar, and Astaghfirullah, each shown in Arabic script with a localized name and meaning.
- **Swipe to switch** between words (each keeps its own count independently), or tap to jump to any word from a picker sheet.
- **Counts up to 99,999** per word, wrapping to 0 on overflow — no decrement.
- **Automatic daily reset** at the start of each new local calendar day; a manual reset is also available (with confirmation).
- **Daily summary page** showing all counts for the day, with a save-to-gallery button.
- **6 languages** — English (default), Chinese, French, Russian, Spanish, and Thai — with fonts bundled locally (no network access required, no `INTERNET` permission).
- **Optional haptic feedback** on tap (off by default).
- Support-the-developer dialog with a Bitcoin donation address.

## Tech stack

- [Flutter](https://flutter.dev) / Dart
- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) for state management
- [shared_preferences](https://pub.dev/packages/shared_preferences) for local persistence (counts, settings)
- [gal](https://pub.dev/packages/gal) for saving the summary image to the device gallery
- [flutter_launcher_icons](https://pub.dev/packages/flutter_launcher_icons) for the app icon
- Flutter's official `gen-l10n` / ARB-based localization
- Bundled fonts: [Prompt](https://fonts.google.com/specimen/Prompt), [Tajawal](https://fonts.google.com/specimen/Tajawal), [Noto Sans](https://fonts.google.com/noto/specimen/Noto+Sans), and [Noto Sans SC](https://fonts.google.com/noto/specimen/Noto+Sans+SC) (all SIL Open Font License — see `assets/fonts/licenses/`)

## Project structure

```
lib/
  models/       Data models (ZikrWord, ZikrState, AppSettings)
  services/     Persistence, date handling, gallery save
  providers/    Riverpod state (counts/selection, settings)
  theme/        Colors, dark ThemeData, per-locale font mapping
  screens/      Count tab, Summary tab, root navigation shell
  widgets/      Shared widgets (language dropdown)
  l10n/         ARB translation files (en, zh, fr, ru, es, th)
tool/           One-off scripts (app icon, feature graphic, launcher icons)
assets/
  fonts/        Bundled font files + OFL licenses
  icon/         Generated app icon, adaptive icon, and Play Store graphics
```

## Getting started

```
flutter pub get
flutter gen-l10n
flutter run
```

Run tests and static analysis with:

```
flutter analyze
flutter test
```

## Building a release

Release builds are signed using a keystore referenced from `android/key.properties` (not committed — see `.gitignore`). To build the Play Store bundle:

```
flutter build appbundle --release
```

The signed `.aab` is written to `build/app/outputs/bundle/release/app-release.aab`.
