#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
TAG="android-vts-17.0_r1"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
curl -L --fail --retry 3 "https://android.googlesource.com/platform/external/aac/+archive/refs/tags/${TAG}/xhe-aac.tar.gz" -o "$TMP/source.tar.gz"
mkdir "$TMP/source"
tar -xzf "$TMP/source.tar.gz" -C "$TMP/source"
test -f "$TMP/source/xHEAACEnc/include/xHEAACEnc.h"
mkdir -p "$ROOT/vendor"
test ! -e "$ROOT/vendor/xhe-aac"
mv "$TMP/source" "$ROOT/vendor/xhe-aac"
