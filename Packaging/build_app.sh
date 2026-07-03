#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

APP_NAME="Quillet"
BUNDLE_ID="com.yangli.Quillet"
BUILD_DIR=".build/release"
DIST_DIR="dist"
APP_BUNDLE="${DIST_DIR}/${APP_NAME}.app"

echo "Building release binary..."
swift build -c release

echo "Assembling ${APP_BUNDLE}..."
rm -rf "${DIST_DIR}"
mkdir -p "${APP_BUNDLE}/Contents/MacOS"
mkdir -p "${APP_BUNDLE}/Contents/Resources"

cp "${BUILD_DIR}/${APP_NAME}" "${APP_BUNDLE}/Contents/MacOS/${APP_NAME}"
cp "Packaging/Info.plist" "${APP_BUNDLE}/Contents/Info.plist"

echo "Ad-hoc code signing..."
codesign --force --deep --sign - --identifier "${BUNDLE_ID}" "${APP_BUNDLE}"

echo "Done: ${APP_BUNDLE}"
