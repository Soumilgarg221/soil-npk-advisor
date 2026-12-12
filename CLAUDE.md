# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Flutter app (`soil_npk_app`, "Soil NPK Advisor") that helps farmers pick a crop: the user enters soil Nitrogen/Phosphorus/Potassium values and gets the top 5 best-matching crops, with how much of each nutrient to add. The UI can be switched between 11 Indian languages (English, Hindi, Marathi, Punjabi, Gujarati, Bengali, Odia, Telugu, Tamil, Kannada, Malayalam).

## Commands

```bash
flutter pub get              # install dependencies
flutter run                  # run on a connected device/emulator (-d <device-id> to pick one)
flutter analyze              # lint (flutter_lints; platform dirs and build/ are excluded)
flutter test                 # run all tests (test/ is currently empty, so this errors until a *_test.dart exists)
flutter test test/<file>_test.dart                 # single test file
flutter test --plain-name "<test name>"            # single test by name
```

## Architecture

All code is flat in `lib/` (no state management package, no routing package):

- `main.dart` — loads the saved language, then builds a `MaterialApp` (inside a `ValueListenableBuilder` on `appLanguage`, so switching language rebuilds everything) with a dark Material 3 green theme. `scaffoldBackgroundColor` is transparent so the shared background shows through.
- `app_background.dart` — design primitives: color constants (`kDarkGreen`, `kGreen`, `kLime`), `AppBackground` (bg image `assets/images/bg.png` + dark green gradient overlay; every screen's `Scaffold` must be wrapped in it), and `GlassCard` (translucent rounded card used for all content blocks).
- `l10n.dart` — hand-rolled localization (no `gen-l10n`/ARB): `appLanguages`, the `_strings` table (key → language code → text), `tr(context, key, {args})` with `{name}` placeholders and English fallback, the language picker bottom sheet, and persistence via `shared_preferences` (key `language`; first launch uses the phone's language if supported). Every user-visible string goes through `tr`; a new language needs a code in `appLanguages` plus entries in `_strings`, `varietyNames` and each crop's `names` (missing entries fall back to English).
- `crop_data.dart` — the domain logic and data, independent of UI:
  - `crops`: hard-coded table of crops (names per language code, emoji) mapping each variety id (e.g. `desi`/`hybrid`, `plain`/`hill`; labels in `varietyNames`) to recommended `Npk`. Values come from a reference chart and are displayed in `kUnit` (kg/acre).
  - `recommendCrops(Npk soil)`: for each crop, picks the variety with the best score and returns all crops sorted by score. Per-nutrient score compares soil with the chart value, relative to `max(rec, 10)`: a deficit lowers it fully, a surplus half as much and by at most 0.5. The crop score is the mean of N, P, K; ties keep chart order.
- `home_screen.dart` — input form (N/P/K fields with validation) plus a soil photo capture via `image_picker`. The photo is **not** analysed yet: there is a `TODO` in `_takePhoto` where an NPK detection model should fill the text fields. Submits to `ResultScreen` via a custom fade/slide `PageRouteBuilder`.
- `result_screen.dart` — stateless; calls `recommendCrops` and renders the top 5 as animated cards (match %, progress bar, per-nutrient "Add X" / "OK" chips).

To add or change crops, edit only the `crops` list in `crop_data.dart`; the UI shows the variety label only when a crop has more than one variety. Single-variety crops use the variety id `'standard'`.

## Notes

- Code mixes the deprecated `Color.withOpacity` (in `app_background.dart`) with the newer `withValues(alpha:)`; prefer `withValues`.
- Camera capture uses `image_picker`; failures (e.g. no camera on the simulator) show a snackbar.
- With Xcode 26.x, building for an iOS 18 simulator fails in `CompileAssetCatalogVariant`; run on an iOS 26 simulator instead.
