#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/build"
DOCS_DIR="$ROOT_DIR/docs"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/docs"

cp "$ROOT_DIR/README.md" "$BUILD_DIR/README.md"
cp "$ROOT_DIR/LICENSE" "$BUILD_DIR/LICENSE"
cp "$DOCS_DIR"/* "$BUILD_DIR/docs/"

cat > "$BUILD_DIR/manifest.txt" <<MANIFEST
Kohi build artifact
Built at: $(date -u +"%Y-%m-%dT%H:%M:%SZ")
Included files:
$(cd "$BUILD_DIR" && find . -type f | sort)
MANIFEST

echo "Build completed: $BUILD_DIR"
