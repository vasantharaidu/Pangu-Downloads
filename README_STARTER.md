# Pangu starter (Firebase side, Phase 0)

Copy these files into the root of the Pangu-Downloads repository:

    .firebaserc
    firebase.json
    .gitignore
    firebase/firestore.rules
    firebase/firestore.indexes.json

Firebase project: `pangu-app-a625d` (Spark plan). The earlier `splitmate-expenses` project is not used by Pangu.

Deploy the rules (after `firebase login`):

    firebase deploy --only firestore:rules,firestore:indexes

Run the emulators locally:

    firebase emulators:start

Notes
- These files have not been run against the emulator yet (no Firebase CLI in the authoring sandbox).
- `firebase.json` expects the Flutter web build at `app/build/web`; adjust if the app folder is named differently.
- Never commit google-services.json, GoogleService-Info.plist, firebase_options*.dart, keystores or service-account keys. `.gitignore` already excludes them.

GitHub Actions (added)
- `.github/workflows/ci.yml` runs analyze/test for `packages/ledger_core`, `app/`, and the Firestore rules tests. Each job switches itself on only once its folder exists, so it will not fail on an empty repo.
- `.github/workflows/release.yml` builds the APK and web bundle when you push a tag like `v0.1.0`, and attaches them (plus SHA256SUMS) to a GitHub Release.
- Neither workflow has been run yet. The repository is public, so never put keystores or keys in it; release signing will use encrypted GitHub Secrets (Phase 12).

Codespaces (develop entirely in GitHub, nothing to install on your PC)
- `.devcontainer/` installs Flutter, Firebase CLI, FlutterFire CLI and Claude Code when a Codespace is created.
- The Codespace has no Android SDK on purpose. Develop and test on Flutter Web there; GitHub Actions builds the APK.
- Firebase config files are git-ignored, so CI restores them from GitHub Secrets: `FIREBASE_OPTIONS_DART_B64` and `GOOGLE_SERVICES_JSON_B64` (base64 of `lib/firebase_options.dart` and `android/app/google-services.json`).
- Android signing uses a keystore stored as secrets: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`. The Gradle side must read `android/key.properties` (Claude Code adds this in Phase 0).
- None of this has been run yet.
