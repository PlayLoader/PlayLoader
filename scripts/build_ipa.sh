#!/bin/bash
# Build PlayLoader as an unsigned .ipa from the Swift Playgrounds package.
# Run on macOS with Xcode installed. The .ipa must be re-signed by
# SideStore, Sideloadly or Feather before it can be installed.
set -euo pipefail

SCHEME="${SCHEME:-PlayLoader}"
CONFIGURATION="${CONFIGURATION:-Release}"
BUILD_DIR="${BUILD_DIR:-build}"
IPA="${IPA:-PlayLoader.ipa}"

DERIVED="$BUILD_DIR/DerivedData"
LOG="$BUILD_DIR/xcodebuild.log"

mkdir -p "$BUILD_DIR"

echo "== Xcode =="
xcodebuild -version

echo "== Schemes =="
xcodebuild -list -json > "$BUILD_DIR/schemes.json" 2>/dev/null || true
cat "$BUILD_DIR/schemes.json" 2>/dev/null || true

# swift-rsd builds in Swift 6 language mode, where RSDCore hits a strict
# concurrency error on Xcode 16.4 (LockdownClient.swift: "non-sendable result
# type '[String : Any]' cannot be sent from nonisolated context"). Build the
# whole graph in Swift 5 mode so that check is a warning, not an error.
echo "== Building $SCHEME ($CONFIGURATION) =="
rm -rf "$DERIVED"
if ! xcodebuild \
  -scheme "$SCHEME" \
  -configuration "$CONFIGURATION" \
  -destination 'generic/platform=iOS' \
  -derivedDataPath "$DERIVED" \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  SWIFT_VERSION=5.0 \
  build 2>&1 | tee "$LOG"; then
  echo "== Build failed, last 60 lines =="
  tail -n 60 "$LOG"
  exit 1
fi

echo "== Products =="
ls -la "$DERIVED/Build/Products" 2>/dev/null || true

APP="$(find "$DERIVED/Build/Products" -maxdepth 4 -type d -name '*.app' | head -n 1)"
if [ -z "$APP" ]; then
  echo "ERROR: no .app bundle found in $DERIVED/Build/Products"
  echo "The Swift Playgrounds product type did not produce an app bundle."
  echo "See the log at $LOG"
  exit 1
fi

echo "== App bundle: $APP =="
plutil -p "$APP/Info.plist" | head -n 40 || true

rm -rf Payload "$IPA"
mkdir -p Payload
cp -R "$APP" "Payload/$(basename "$APP")"
rm -rf "Payload/$(basename "$APP")/_CodeSignature"

ditto -c -k --sequesterRsrc --keepParent Payload "$IPA"

echo "== Done: $IPA =="
ls -lh "$IPA"
