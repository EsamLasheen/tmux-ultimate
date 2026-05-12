#!/usr/bin/env bash
set -euo pipefail

latest="$(find "$HOME/.tmux/backups" -maxdepth 1 -type d -name 'install-*' 2>/dev/null | sort | tail -1)"
[ -n "$latest" ] || { echo "no install backup found" >&2; exit 1; }

for archive in "$latest"/*.tar.gz; do
  [ -e "$archive" ] || continue
  tar -C "$HOME" -xzf "$archive"
done

tmux source-file "$HOME/.tmux.conf" 2>/dev/null || true
echo "rolled back from $latest"
