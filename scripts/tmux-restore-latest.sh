#!/usr/bin/env bash
set -euo pipefail

state="${TMUX_ULTIMATE_STATE:-$HOME/.local/state/tmux-ultimate}"
resurrect="${TMUX_RESURRECT_DIR:-$HOME/.tmux/resurrect}"
latest="$state/snapshots/latest.tar.gz"
restore_script="$HOME/.tmux/plugins/tmux-resurrect/scripts/restore.sh"

mkdir -p "$resurrect"
chmod 700 "$resurrect" 2>/dev/null || true

if [ -r "$latest" ]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  tar -C "$tmp" -xzf "$latest"
  if find "$tmp" -maxdepth 1 -type f -name 'tmux_resurrect_*.txt' | grep -q .; then
    cp -a "$tmp"/. "$resurrect"/
  fi
fi

if [ -x "$restore_script" ]; then
  exec "$restore_script"
fi

echo "tmux-resurrect restore script is not installed" >&2
exit 1
