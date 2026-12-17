#!/bin/sh
set -e

APP_HOME=$(pwd)
GRADLE_VERSION="8.7"
GRADLE_ZIP_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
DIST_DIR="$HOME/.gradle/wrapper/dists/gradle-${GRADLE_VERSION}-bin"

if [ ! -d "$DIST_DIR" ]; then
  mkdir -p "$DIST_DIR"
  curl -fsSL "$GRADLE_ZIP_URL" -o "$DIST_DIR/gradle.zip"
  unzip -q -o "$DIST_DIR/gradle.zip" -d "$DIST_DIR"
fi

GRADLE_BIN=$(find "$DIST_DIR" -maxdepth 3 -type f -name "gradle" | head -n 1)
exec "$GRADLE_BIN" -p "$APP_HOME" "$@"
