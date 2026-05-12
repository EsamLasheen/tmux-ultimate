#!/usr/bin/env bash
set -euo pipefail

uid="$(id -u)"
dir="/tmp/tmux-$uid"
[ -d "$dir" ] || exit 0
[ -O "$dir" ] || exit 0
chmod 700 "$dir" 2>/dev/null || true

find "$dir" -maxdepth 1 -type s -print | while IFS= read -r sock; do
  if ! tmux -S "$sock" list-sessions >/dev/null 2>&1; then
    rm -f -- "$sock"
  fi
done
