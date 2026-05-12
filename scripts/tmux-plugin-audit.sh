#!/usr/bin/env bash
set -euo pipefail

plugins="$HOME/.tmux/plugins"
[ -d "$plugins" ] || { echo "no plugin directory"; exit 0; }

bad=0
find "$plugins" -mindepth 1 -maxdepth 1 -type d | sort | while IFS= read -r dir; do
  name="$(basename "$dir")"
  if [ ! -d "$dir/.git" ]; then
    echo "WARN $name is not a git checkout"
    bad=1
    continue
  fi
  remote="$(git -C "$dir" remote get-url origin 2>/dev/null || true)"
  case "$remote" in
    https://github.com/*|git@github.com:*) ;;
    *) echo "WARN $name has unexpected remote: $remote"; bad=1 ;;
  esac
  if [ -n "$(git -C "$dir" status --porcelain 2>/dev/null)" ]; then
    echo "WARN $name has local modifications"
    bad=1
  fi
  printf 'OK %s %s %s\n' "$name" "$(git -C "$dir" rev-parse --short HEAD 2>/dev/null)" "$remote"
done

exit "$bad"
