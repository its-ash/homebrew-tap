#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <app> <version> [local_asset]"
  echo "  app: nodio, widgets, cleaner, xsh, recovra, or faceshift"
  exit 1
fi

APP="$1"
VERSION="$2"
LOCAL_ASSET="${3:-}"

case "$APP" in
  nodio)
    REPO="its-ash/homebrew-tap"
    CASK_FILE="Casks/nodio.rb"
    ZIP_NAME="Nodio-${VERSION}-macos.dmg"
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/nodio-v${VERSION}/${ZIP_NAME}"
    AUDIT_NAME="nodio"
    ;;
  widgets)
    REPO="its-ash/homebrew-tap"
    CASK_FILE="Casks/widgets.rb"
    ZIP_NAME="Widgets-${VERSION}-macos.zip"
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/widgets-v${VERSION}/${ZIP_NAME}"
    AUDIT_NAME="widgets"
    ;;
  cleaner)
    REPO="its-ash/cleaner"
    CASK_FILE="Casks/cleaner.rb"
    ZIP_NAME="Cleaner-${VERSION}-macos.zip"
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ZIP_NAME}"
    AUDIT_NAME="cleaner"
    ;;
  xsh)
    REPO="its-ash/xsh"
    CASK_FILE="Casks/xsh.rb"
    ZIP_NAME="xsh-v${VERSION}-aarch64-apple-darwin.dmg"
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ZIP_NAME}"
    AUDIT_NAME="xsh"
    ;;
  recovra)
    REPO="its-ash/recovra"
    CASK_FILE="Casks/recovra.rb"
    ZIP_NAME="Recovra-${VERSION}-macos.zip"
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ZIP_NAME}"
    AUDIT_NAME="recovra"
    ;;
  faceshift)
    REPO="its-ash/faceshift"
    CASK_FILE="Casks/faceshift.rb"
    ZIP_NAME="FaceShift-${VERSION}-macos.zip"
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ZIP_NAME}"
    AUDIT_NAME="faceshift"
    ;;
  *)
    echo "Unknown app: $APP. Use 'nodio', 'widgets', 'cleaner', 'xsh', 'recovra', or 'faceshift'" >&2
    exit 1
    ;;
esac

[[ -f "$CASK_FILE" ]] || { echo "Missing cask file: $CASK_FILE" >&2; exit 1; }

TMP_FILE="$(mktemp)"
TAP_BACKUP=""
TAP_TARGET=""
cleanup() {
  rm -f "$TMP_FILE"
  if [[ -n "$TAP_BACKUP" && -n "$TAP_TARGET" ]]; then
    mv -f "$TAP_BACKUP" "$TAP_TARGET" 2>/dev/null || rm -f "$TAP_BACKUP"
  fi
}
trap cleanup EXIT

echo "Downloading $DOWNLOAD_URL..."
curl -fsSL --retry 6 --retry-delay 2 --retry-all-errors -o "$TMP_FILE" "$DOWNLOAD_URL"

SIZE=$(stat -f%z "$TMP_FILE")
if [[ "$SIZE" -lt 10240 ]]; then
  echo "Downloaded file too small (${SIZE} bytes); aborting." >&2
  exit 1
fi

SHA=$(shasum -a 256 "$TMP_FILE" | awk '{print $1}')
if [[ -n "$LOCAL_ASSET" && -f "$LOCAL_ASSET" ]]; then
  LOCAL_SHA=$(shasum -a 256 "$LOCAL_ASSET" | awk '{print $1}')
  if [[ "$SHA" != "$LOCAL_SHA" ]]; then
    echo "SHA-256 mismatch: remote=$SHA local=$LOCAL_SHA" >&2
    exit 1
  fi
fi
echo "sha256: $SHA"

echo "Updating $CASK_FILE -> version $VERSION, sha256 $SHA"
perl -i -pe "s/^  version .*/  version \"$VERSION\"/" "$CASK_FILE"
perl -i -pe "s/^  sha256 .*/  sha256 \"$SHA\"/" "$CASK_FILE"

grep -q "version \"$VERSION\"" "$CASK_FILE" || { echo "Failed to update version in $CASK_FILE" >&2; exit 1; }
grep -q "sha256 \"$SHA\"" "$CASK_FILE" || { echo "Failed to update sha256 in $CASK_FILE" >&2; exit 1; }

echo "Verifying cask..."
brew style "$CASK_FILE" || true
BREW_TAP="$(brew --repository its-ash/tap 2>/dev/null || true)"
if [[ -n "$BREW_TAP" && -d "$BREW_TAP/Casks" ]]; then
  if [[ "$(cd "$BREW_TAP" && pwd -P)" != "$(pwd -P)" && -f "$BREW_TAP/$CASK_FILE" ]]; then
    TAP_TARGET="$BREW_TAP/$CASK_FILE"
    TAP_BACKUP="$(mktemp)"
    cp "$TAP_TARGET" "$TAP_BACKUP"
    cp "$CASK_FILE" "$TAP_TARGET"
  fi
  brew audit --cask "its-ash/tap/$AUDIT_NAME" || true
fi

echo "Done. Commit and push to publish."
