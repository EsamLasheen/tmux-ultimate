#!/usr/bin/env bash
set -euo pipefail

plugins="$HOME/.tmux/plugins"
[ -d "$plugins" ] || exit 0

find "$plugins" -mindepth 1 -maxdepth 1 -type d -name '.git' -prune -o -type d -print |
while IFS= read -r dir; do
  [ -d "$dir/.git" ] || continue
  remote="$(git -C "$dir" remote get-url origin 2>/dev/null || true)"
  case "$remote" in
    https://git::@github.com/*)
      clean="https://github.com/${remote#https://git::@github.com/}"
      git -C "$dir" remote set-url origin "$clean"
      echo "normalized $(basename "$dir") -> $clean"
      ;;
  esac
done
