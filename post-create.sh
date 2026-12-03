#!/usr/bin/env bash
# Runs once when the Codespace is created. Installs Flutter, Firebase CLI, FlutterFire CLI
# and Claude Code. Android SDK is intentionally NOT installed here: GitHub Actions builds
# the APK. Develop and test on Flutter Web in the Codespace.
set -euo pipefail

if [ ! -d "$HOME/flutter" ]; then
  git clone https://github.com/flutter/flutter.git -b stable "$HOME/flutter"
fi
export PATH="$PATH:$HOME/flutter/bin:$HOME/.pub-cache/bin"

flutter config --no-analytics --enable-web
flutter precache --web
dart pub global activate flutterfire_cli

npm install -g firebase-tools @anthropic-ai/claude-code

git config --global core.autocrlf input
flutter --version
