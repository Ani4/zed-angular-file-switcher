#!/usr/bin/env bash
# Installs ng-switch and merges its tasks + keybindings into your Zed config.
set -euo pipefail

repo=$(cd "$(dirname "$0")" && pwd)
bin_dir="$HOME/.local/bin"
zed_dir="${XDG_CONFIG_HOME:-$HOME/.config}/zed"

mkdir -p "$bin_dir" "$zed_dir"
install -m 755 "$repo/ng-switch" "$bin_dir/ng-switch"
echo "installed $bin_dir/ng-switch"

# Merge only plain JSON; Zed also allows comments, which jq can't parse, so we never rewrite those files.
merge() {
  local src="$1" dest="$2" filter="$3"
  if [[ ! -s "$dest" ]]; then
    cp "$src" "$dest"; echo "created $dest"; return
  fi
  if ! command -v jq >/dev/null || ! jq empty "$dest" 2>/dev/null; then
    echo "skipped $dest (has comments or jq missing): paste the entries from $src manually"; return
  fi
  cp "$dest" "$dest.bak"
  jq --slurpfile new "$src" "$filter" "$dest.bak" >"$dest"
  echo "merged into $dest (backup: $dest.bak)"
}

merge "$repo/tasks.json" "$zed_dir/tasks.json" \
  '[.[] | select(.label | startswith("ng: ") | not)] + $new[0]'
merge "$repo/keymap.json" "$zed_dir/keymap.json" \
  '[.[] | select((.bindings // {} | tostring | contains("\"ng: ")) | not)] + $new[0]'

command -v jq >/dev/null || echo "note: install jq to auto-merge existing Zed configs"
[[ ":$PATH:" == *":$bin_dir:"* ]] || echo "warning: $bin_dir is not on your PATH"
