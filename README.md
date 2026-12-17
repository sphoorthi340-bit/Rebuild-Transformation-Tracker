# Project Rebuild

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
