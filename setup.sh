#!/bin/bash
set -e

echo "=== Getting dependencies for Model package ==="
cd lib/model
flutter pub get
cd ../..

echo "=== Getting dependencies for ViewModel package ==="
cd lib/viewmodel
flutter pub get
cd ../..

echo "=== Getting dependencies for View package ==="
cd lib/view
flutter pub get
flutter gen-l10n
cd ../..

echo "=== Getting dependencies for Root project ==="
flutter pub get

echo "=== Running build_runner for Root project ==="
flutter pub run build_runner build --delete-conflicting-outputs

echo "=== Setup complete! ==="
