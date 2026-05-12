#!/usr/bin/env bash
set -euo pipefail

target="${1:-}"
file="$(
  find . -type f -not -path './.git/*' 2>/dev/null |
    fzf --reverse --preview 'sed -n "1,120p" {} 2>/dev/null' --preview-window=right:60% || true
)"
[ -n "$file" ] || exit 0
if [ -n "$target" ]; then
  tmux send-keys -t "$target" "vim $(printf '%q' "$file")" Enter
else
  exec vim "$file"
fi
