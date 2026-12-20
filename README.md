# Project Rebuild

[Open the Flutter sample](https://sphoorthi340-bit.github.io/Tech-Portfolio-Website/demos/rebuild/) · [How it works](https://sphoorthi340-bit.github.io/Tech-Portfolio-Website/projects/rebuild/)

A Flutter personal tracking prototype with dashboard, workouts, nutrition, progress and journal tabs, plus supporting screens. Existing Firebase Auth and Firestore code requires an owner-selected development project. No clinical benefits, rendering complexity or measured frame rates are claimed.

## Local build without an account

Use Flutter 3.35.7 / Dart 3.9.2 or a compatible SDK (the project requires Dart 3.9.2+).

```sh
flutter pub get
flutter test
flutter build web --no-web-resources-cdn
flutter run -d chrome
```

A clean checkout now builds and opens **Local setup required** without creating a Firebase session. It no longer imports an absent ignored `firebase_options.dart`. This setup screen is not an offline version of the tracking features.

## Owner-selected Firebase configuration

No project is configured or connected by these changes. After owner review, copy `firebase.local.example.json` to ignored `firebase.local.json` and supply the intended development project's Firebase client configuration. The four required fields are API key, app ID, messaging sender ID and project ID; web Auth may also require auth domain, and storage may require bucket. Do not put service-account keys or privileged credentials in this file.

```sh
flutter run -d chrome --dart-define-from-file=firebase.local.json
```

The configuration is explicit per build, replacing the previous generated Dart-options import. Use the app ID for the platform you are building. Existing native Google services files alone do not activate this path. Missing/partial options keep the app in setup mode; Firebase initialization failures show an actionable setup screen. Native platform setup, allowed Auth domains/providers and Firestore rules must be verified by the owner before real data is entered. Do not connect production for a demo.

The application has not been given Firestore rules or access-control certification by these local checks. Password reset remains an explicitly labelled placeholder. Auth operations now release loading state after failure and dispose text controllers; actual sign-up, sign-in and profile-write behavior still need an isolated Firebase/emulator integration check.

## Verification

The five replacement tests use the correct `project_rebuild` package name and cover absent/partial configuration, explicit project selection, account-free app setup, a 320px failure screen and invalid-video error/disposal. No live Auth or Firestore requests are involved. `flutter analyze` reports no issues after fixing async context access, nullable video controllers and deprecated opacity calls. The web build packages renderer resources locally rather than requiring a renderer CDN.

Existing screenshots in `assets/images/` document earlier screens; they are not performance or current integration test evidence. Preserve repository history and keep local Firebase files ignored.

## Remaining integration/security work

Several existing feature screens write to shared top-level Firestore collections. Per-user data isolation and rules need a dedicated review and emulator tests before personal or multi-user tracking data is entered. No rules have been deployed or verified here. Live sign-in, sign-up, profile writes and physical-device media playback remain untested.

## Account-free Flutter sample build

![Actual Flutter dashboard with local fictional data](docs/preview/rebuild-1440.png)

Open the populated dashboard, browse a sample exercise, complete it and add a fictional daily journal check-in. The activity and journal counters update in the real navigation shell. Reset clears changes; refresh creates a new in-memory session. No Firebase initialization occurs in this explicit build.

```sh
flutter pub get
flutter test --dart-define=SHOWCASE_DEMO=true
flutter build web --dart-define=SHOWCASE_DEMO=true --base-href /Tech-Portfolio-Website/demos/rebuild/ --no-web-resources-cdn --pwa-strategy=none
```

Use Flutter 3.35.7 as pinned in CI. The output is `build/web`. Serve it at the configured prefix; use `/` for a standalone root. GitHub Pages distributes this build through the existing portfolio site. Path routing stays inside Flutter and the index is refreshed safely; no service worker intercepts other portfolio pages. Roboto is bundled locally under its included OFL license, avoiding a required font download.

```mermaid
flowchart LR
  Main[Explicit SHOWCASE_DEMO build] --> Local[In-memory AppData documents and streams]
  Local --> Widgets[Existing Dashboard / Workouts / Nutrition / Progress / Journal widgets]
  Widgets --> Edits[Local sample edits and reset]
  Normal[Normal configured build] --> Firebase[Original Firebase initialization and Firestore adapter]
```

`lib/app_data.dart` supplies the existing feature widgets through document/query adapters. Normal authenticated builds retain Firestore. Direct Firebase features were inventoried in Dashboard, exercise lists, Workouts, Nutrition, Progress, Journal, Glowup, Schedule and Settings. The five core tabs use the adapter; extra drawer features are explicitly unavailable in sample mode, so they cannot silently initialize Firebase. Missing exercise videos are omitted. The former nonexistent background image is replaced by an in-app gradient.

Validation: Flutter analysis reports no issues; eight sample-mode tests pass, including real widget navigation, activity completion, journal save/reset and existing setup/video cases. The web build succeeds. Desktop and 390 px emulated browser checks load the real Flutter renderer with zero external requests, zero Firebase calls and no JavaScript errors. Physical-phone verification remains unavailable. Real Firestore rules and authenticated user-data isolation remain separate requirements before storing real information.

The demo retains the app's existing physical/mental tracking design and does not claim health outcomes or exercise safety validation. Use fictional entries only. Rollback replaces the portfolio's Flutter artifact with its preceding reviewed build; local edits are disposable by design.
