#!/usr/bin/env bash
set -euo pipefail

if command -v fzf >/dev/null 2>&1; then
  selected="$(tmux list-sessions -F '#{session_name}' 2>/dev/null | fzf --reverse --print-query --prompt='session> ' | tail -1 || true)"
else
  tmux list-sessions
  printf 'session> '
  read -r selected
fi

[ -n "${selected:-}" ] || exit 0
if tmux has-session -t "$selected" 2>/dev/null; then
  tmux switch-client -t "$selected"
else
  tmux new-session -d -s "$selected" -c "$HOME"
  tmux switch-client -t "$selected" 2>/dev/null || tmux attach -t "$selected"
fi
