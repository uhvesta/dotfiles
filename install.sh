#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${DOTFILES_REPO_URL:-https://github.com/uhvesta/dotfiles.git}"
TARGET_DIR="${HERDR_APP_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}/herdr-app}"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
TMP_DIR=""

cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [[ -n "$SCRIPT_DIR" && -d "$SCRIPT_DIR/herdr-app" ]]; then
  SRC_DIR="$SCRIPT_DIR/herdr-app"
else
  TMP_DIR="$(mktemp -d)"
  echo "Cloning $REPO_URL into $TMP_DIR..."
  git clone --depth 1 "$REPO_URL" "$TMP_DIR" >/dev/null
  SRC_DIR="$TMP_DIR/herdr-app"
fi

if [[ ! -d "$SRC_DIR" ]]; then
  echo "Error: source directory not found: $SRC_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR/layouts" "$TARGET_DIR/mods"

copy_with_backup() {
  local src="$1"
  local dst="$2"
  if [[ -f "$dst" ]] && ! cmp -s "$src" "$dst"; then
    local backup="${dst}.bak-${TIMESTAMP}"
    cp "$dst" "$backup"
    echo "Backed up $dst -> $backup"
  fi
  cp "$src" "$dst"
  echo "Installed $dst"
}

echo "Installing Herdr config to $TARGET_DIR..."

for file in keys.json settings.json; do
  if [[ -f "$SRC_DIR/$file" ]]; then
    copy_with_backup "$SRC_DIR/$file" "$TARGET_DIR/$file"
  fi
done

if [[ -d "$SRC_DIR/layouts" ]]; then
  for layout in "$SRC_DIR"/layouts/*; do
    [[ -e "$layout" ]] || continue
    copy_with_backup "$layout" "$TARGET_DIR/layouts/$(basename "$layout")"
  done
fi

if [[ -d "$SRC_DIR/mods" ]]; then
  for mod in "$SRC_DIR"/mods/*; do
    [[ -d "$mod" ]] || continue
    mod_name="$(basename "$mod")"
    dst_mod="$TARGET_DIR/mods/$mod_name"
    mkdir -p "$dst_mod"
    cp -R "$mod/." "$dst_mod/"
    echo "Installed mod $dst_mod"

    if command -v herdr-app >/dev/null 2>&1; then
      herdr-app check "$dst_mod"
    fi
  done
fi

echo "Done."
