#!/usr/bin/env bash
# Build Spaceman from this checkout, install it to /Applications and start it.
# Local ("Sign to Run Locally") signing; no Apple developer account needed.
# Requires Xcode (not only the Command Line Tools). See PROJECT.md.
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Building (Release) ..."
xcodebuild -project Spaceman.xcodeproj -scheme Spaceman -configuration Release \
  -derivedDataPath build.noindex CODE_SIGN_IDENTITY="-" DEVELOPMENT_TEAM="" \
  -quiet build

app="build.noindex/Build/Products/Release/Spaceman.app"
[ -d "$app" ] || { echo "Build output not found: $app" >&2; exit 1; }

echo "Stopping a running Spaceman ..."
pkill -x Spaceman || true
sleep 1

echo "Installing to /Applications ..."
rm -rf /Applications/Spaceman.app
cp -R "$app" /Applications/

# Sparkle ships signed with its vendor's Team ID; re-sign everything locally
# so macOS loads it into the locally signed app.
echo "Signing locally ..."
codesign --force --deep --sign - --preserve-metadata=entitlements /Applications/Spaceman.app

open /Applications/Spaceman.app
echo "Done."
